"""SM1 Rev B / units 1.27 mm. USB left, components on top."""
from pathlib import Path
from math import hypot,ceil
import heapq,csv,zipfile,xml.etree.ElementTree as E
from shapely.geometry import LineString,Point
from shapely.strtree import STRtree
ROOT=Path(__file__).resolve().parents[1]
H=ROOT/'hardware'
S=0.3175
W,Y=256,168
parts={}; pads={}; nets={}; types={}
def put(ref,val,kind,x,y,ns,offsets,box,dr=.9,d=1.8):
    types[kind]=(offsets,box,dr,d)
    x,y=int(x*4),int(y*4)
    parts[ref]=(val,kind,x,y,ns.split())
    assert len(offsets)==len(ns.split())
    for i,((a,b),n) in enumerate(zip(offsets,ns.split()),1):
        p=(x+a*4,y+b*4)
        assert p not in pads
        pads[p]=(n,d/2,ref,i)
        nets.setdefault(n,[]).append(p)
def row(n,step=2):return [(step*i,0) for i in range(n)]
holes=[(4,38),(60,38),(4,4),(60,4)]
put('J1','PV 6V','TERM',10,37,'GND PV',row(2,4),(-2,-3.3,6,3.3),1.3,2.6)
put('F1','PTC 1A hold','FUSE',10,31,'PV FUSED',row(2,4),(-2,-1.3,6,1.3),1,2)
put('D1','1N5819','DO41',10,26,'VIN FUSED',row(2,10),(-1,-1.4,11,1.4),1.1,2.15)
put('U1','BQ25185 3V BUCK','SOLAR',5,21,'VIN VUSB DM DP GND BAT V33 EN',row(8),(-4.5,-14,18.5,2),1,1.8)
put('U2','INA219 QT OPT','SENSE',45,21,'V33 GND SCL SDA NODE V33',row(6),(-5,-14,15,2),1,1.8)
put('JP1','BYPASS','HDR2',48,27,'NODE V33',row(2),(-1,-1,3,1),1,1.8)
put('JP2','SHUTDOWN','HDR2',27,21,'EN GND',row(2),(-1,-1,3,1),1,1.8)
put('R1','1M 1%','AXIAL',24,30,'BAT ADC',row(2,8),(-1,-1,9,1),.85,1.7)
put('R2','1M 1%','AXIAL',24,35,'GND ADC',row(2,8),(-1,-1,9,1),.85,1.7)
put('C1','100n X7R','CAP',36,35,'ADC GND',row(2),(-1.3,-1,3.3,1),.85,1.7)
put('C2','47u 10V','POLAR',54,27,'NODE GND',row(2),(-1.65,-2.65,3.65,2.65),1,1.85)
put('J2','NODE 3V3','TERM',50,37,'GND NODE',row(2,4),(-2,-3.3,6,3.3),1.3,2.6)
put('J3','TELEMETRY','HDR4',38,30,'GND ADC SCL SDA',row(4),(-1,-1,7,1),1,1.8)

# Routing. Every path changes layers only at a plated lead or a through via.
tracks=[];vias=[]
def route():
    costs=[.25,.45,1.0]
    blocked={(z,w):set() for z in range(2) for w in costs}
    vb=set()
    def block(x,y,r,zs=(0,1)):
        for w in costs+[1.2]:
            radius=(r+w/2+.29)/S
            m=ceil(radius)
            for u in range(x-m,x+m+1):
                for v in range(y-m,y+m+1):
                    if (u-x)**2+(v-y)**2<radius**2:
                        if w==1.2:vb.add((u,v))
                        else:
                            for z in zs:blocked[z,w].add((u,v))
    for x,y in holes:block(x*4,y*4,3.1)
    for (x,y),(n,r,_,_) in pads.items():block(x,y,r)
    base={k:v.copy() for k,v in blocked.items()}
    for n in sorted(nets,key=lambda n:0 if n in ['VIN','PV','FUSED','V33','NODE','GND'] else 1 if n in ['V5','MCU5','V33'] else 2):
        ps=nets[n]
        if len(ps)<2:continue
        w=1.0 if n in ['VIN','PV','FUSED','V33','NODE','GND'] else .45 if n in ['MCU5','V5','V33'] else .25
        allow=set()
        for x,y in ps:
            for a in range(x-6,x+7):
                for b in range(y-6,y+7):
                    if hypot(x-a,y-b)<(pads[x,y][1]+w/2+.29)/S and all(hypot(a-i,b-j)*S>=r+w/2+.29 for (i,j),(nn,r,_,_) in pads.items() if nn!=n):
                        allow.add((a,b))
        tree={(ps[0][0],ps[0][1],z) for z in range(2)}
        todo=set(ps[1:]); paths=[]
        while todo:
            start=min(sorted(todo),key=lambda p:min(hypot(p[0]-x,p[1]-y) for x,y,z in tree))
            todo.remove(start)
            q=[];dist={};prev={}
            for z in [0,1]:
                a=(*start,z);dist[a]=0;heapq.heappush(q,(0,a))
            while q:
                cost,a=heapq.heappop(q)
                if a in tree:break
                if cost!=dist[a]:continue
                x,y,z=a
                for dx,dy in [(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,1),(-1,-1),(1,-1),(0,0)]:
                    p=(x+dx,y+dy)
                    if not(5<=p[0]<=W-5 and 5<=p[1]<=Y-5):continue
                    via=not(dx or dy)
                    if via and (p in vb or p in blocked[1-z,w]):continue
                    if p in blocked[z,w] and p not in allow:continue
                    b=(*p,1-z if via else z)
                    turn=a in prev and (x-prev[a][0],y-prev[a][1])!=(dx,dy)
                    c=cost+(350 if via else (14 if dx*dy else 10)+(5 if turn else 0))
                    if c<dist.get(b,1e9):
                        dist[b]=c;prev[b]=a;heapq.heappush(q,(c,b))
            else:raise RuntimeError((n,start))
            path=[a]
            while a in prev:a=prev[a];path.append(a)
            tree.update(path);tree.update((*start,z) for z in [0,1])
            paths.append(path)
            last=path[0];direct=None
            for a,b in zip(path,path[1:]):
                delta=(b[0]-a[0],b[1]-a[1])
                if delta!=direct and a!=last:
                    tracks.append((n,last[2],w,last[:2],a[:2]));last=a
                if a[2]!=b[2]:
                    vias.append((n,a[:2]));last=b
                    block(*a[:2],.6)
                direct=delta
            if last!=path[-1]:tracks.append((n,last[2],w,last[:2],path[-1][:2]))
        for path in paths:
            for x,y,z in path:block(x,y,w/2,[z])
def check():
    for layer in [0,1]:
        objs=[(n,Point(x*S,y*S),r,ref) for (x,y),(n,r,ref,i) in pads.items()]
        objs += [(n,Point(x*S,y*S),.6,'via') for n,(x,y) in vias]
        objs += [('HOLE',Point(x*4*S,y*4*S),3,'mount') for x,y in holes]
        objs += [(n,LineString([(x*S,y*S) for x,y in [a,b]]),w/2,'track') for n,z,w,a,b in tracks if z==layer]
        tree=STRtree([g for _,g,_,_ in objs])
        for i,(n,g,r,t) in enumerate(objs):
            for j in tree.query(g.buffer(r+4)):
                m,h,s,u=objs[j]
                if i<j and n!=m and g.distance(h)-r-s<.19999:raise ValueError((n,t,g,m,u,h,g.distance(h)-r-s))
    for n,ps in nets.items():
        seen={(*ps[0],0)}
        edges=[((*p,0),(*p,1)) for p in ps+[p for m,p in vias if m==n]]
        for m,z,w,a,b in tracks:
            if m!=n:continue
            k=max(abs(b[0]-a[0]),abs(b[1]-a[1]))
            path=[(a[0]+(b[0]-a[0])*i//k,a[1]+(b[1]-a[1])*i//k,z) for i in range(k+1)]
            edges.extend(zip(path,path[1:]))
        while True:
            l=len(seen)
            for a,b in edges:
                if a in seen or b in seen:seen.update([a,b])
            if l==len(seen):break
        assert all((*p,0) in seen for p in ps),n
    print(len(parts),'parts',len(nets),'nets',len(tracks),'tracks',len(vias),'vias. Clearance and connectivity pass.')
if __name__=='__main__':
    route()
    import json
    (H/'routing.json').write_text(json.dumps([tracks,vias]))
    check()
