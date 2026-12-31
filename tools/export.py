from board import *
import json
import board
board.tracks,board.vias=json.loads((H/'routing.json').read_text())
tracks,vias=board.tracks,board.vias
# Stitch large open areas on both sides, away from drill hits and foreign traces.
for xx in (11,24,34,47,57,70):
    for yy in (2,7.7,30,44):
        x,y=round(xx/S),round(yy/S)
        p=Point(x*S,y*S)
        if any(p.distance(Point(i*S,j*S))<r+1.25 for (i,j),(_,r,_,_) in pads.items()):continue
        if any(p.distance(Point(i*S,j*S))<2.1 for _,(i,j) in vias):continue
        if any(p.distance(Point(i*1.27,j*1.27))<4.2 for i,j in holes):continue
        if any(p.distance(LineString([(i*S,j*S) for i,j in (a,b)]))<w/2+1.1 for n,z,w,a,b in tracks):continue
        if yy==2 and xx in (24,34,47,57):continue
        if yy==30 and xx in (34,47):continue
        if yy==44: continue
        vias.append(('GND',(x,y)))
board.check()
def el(parent,tag,**kw):
    return E.SubElement(parent,tag,{k:str(round(v,5) if isinstance(v,float) else v) for k,v in kw.items()})
def line(p,l,a,b,w=.15):
    el(p,'wire',x1=a[0],y1=a[1],x2=b[0],y2=b[1],width=w,layer=l)
def box(p,l,x,y,r,t):
    v=[(x,y),(r,y),(r,t),(x,t),(x,y)]
    for a,b in zip(v,v[1:]):line(p,l,a,b)
def label(p,l,x,y,s,size=1.1):
    el(p,'text',layer=l,x=x,y=y,size=size,ratio=12).text=s
def pinname(k,i):
    return dict(SOLAR='VIN VUSB DM DP GND BAT 3V3 EN',SENSE='VCC GND SCL SDA IN- IN+',HDR4='GND ADC SCL SDA',DO41='K A',POLAR='+ -',TERM='GND POS').get(k,'1 2').split()[i-1]
def export(sch):
    root=E.Element('eagle',version='7.7.0')
    d=el(root,'drawing');el(d,'settings')
    el(d,'grid',distance=1,unitdist='mm',unit='mm',style='lines',multiple=1,display='no',altdistance=.1,altunitdist='mm',altunit='mm')
    ls=el(d,'layers')
    for num,name in {1:'Top',16:'Bottom',17:'Pads',18:'Vias',19:'Unrouted',20:'Dimension',21:'tPlace',22:'bPlace',25:'tNames',27:'tValues',29:'tStop',30:'bStop',31:'tCream',32:'bCream',44:'Drills',45:'Holes',51:'tDocu',91:'Nets',92:'Busses',93:'Pins',94:'Symbols',95:'Names',96:'Values'}.items():
        el(ls,'layer',number=num,name=name,color={1:4,16:1,91:2}.get(num,7),fill=1,visible='yes',active='yes')
    c=el(d,'schematic' if sch else 'board')
    if not sch:
        plain=el(c,'plain');box(plain,20,0,0,W*S,Y*S)
        for x,y in holes:el(plain,'hole',x=x*1.27,y=(42-y)*1.27,drill=3.2)
        # Solar disk, horizon, copper-free lettering on top silkscreen.
        import math
        import math
        def silk(x,y,s,h=1.1):
            label(plain,21,x,round(53.34-y,4),s,h)
        def rule(x,y,u,v,w=.18):
            line(plain,21,(x,53.34-y),(u,53.34-v),w)
        silk(27,5.9,'MarauTech',2.55)
        silk(47.7,5.9,'/  SM1',2.55)
        rule(13,5,24,5,.35)
        rule(57.5,5,68.3,5,.35)
        for x,name,desc,id in [(3,'BQ25185','3V3 BUCK  /  USB LEFT','U1'),(53,'INA219 QT','NODE CURRENT  /  0x40','U2')]:
            silk(x,12.4,id,1.15)
            silk(x,17,name,2.1)
            silk(x,20.5,desc,1.02)
            rule(x,14,x+6,14,.32)
        silk(5.9,24.5,'1',1)
        silk(56.7,24.5,'1',1)
        for i in range(16):
            a=i*math.pi/8
            def ray(r):return (40.64+r*math.cos(a),53.34-15.5+r*math.sin(a))
            line(plain,21,ray(3.9),ray(5.6),.42)
        el(plain,'circle',layer=21,x=40.64,y=53.34-15.5,radius=2.95,width=.65)
        silk(35,24,'SOLAR MESH',1.25)
        silk(39.2,27.2,'JP2  OFF',1.05)
        for x,y,s in [(3,33.4,'D1  K'),(3,39.8,'F1'),(3,43,'J1'),(28.6,35.6,'R1'),(28.6,42,'R2'),(45,42,'C1'),(47,35.4,'J3'),(59.6,31.8,'JP1'),(58.8,37.9,'BYPASS'),(73.7,34.8,'C2'),(74.8,43,'J2'),(47.85,41.7,'G'),(50.4,41.7,'A'),(52.95,41.7,'C'),(55.45,41.7,'D')]:
            silk(x,y,s,1)
        for x,s in [(10.5,'6V  PV'),(61.3,'3V3 OUT')]:
            silk(x,42.22,s,1.04)
            silk(x+1.8,52.85,'-',1.15)
            silk(x+6.85,52.85,'+',1.15)
        silk(31,50,'SM1   /   REV B',1.3)
        for j in range(4):
            rule(24+j*1.25,50,25+j*1.25,48,.4)
            rule(51+j*1.25,50,52+j*1.25,48,.4)
    lib=el(el(c,'libraries'),'library',name='SM1')
    pk=el(lib,'packages')
    if sch:sy=el(lib,'symbols');ds=el(lib,'devicesets')
    for k,(ofs,(a,b,r,t),dr,diam) in types.items():
        p=el(pk,'package',name=k)
        box(p,21,a*1.27,-t*1.27,r*1.27,-b*1.27)
        for i,(x,y) in enumerate(ofs,1):
            el(p,'pad',name=i,x=x*1.27,y=-y*1.27,drill=dr,diameter=diam,shape='round')
        if k=='POLAR':label(p,21,-.5,1.55,'+',1)

        if k=='DO41':line(p,21,(2,-1.7),(2,1.7),.45)
        if not sch:continue
        sym=el(sy,'symbol',name=k)
        box(sym,94,0,2.54,20.32,-len(ofs)*2.54)
        label(sym,95,0,3.2,'>NAME',1.6);label(sym,96,0,-len(ofs)*2.54-2.54,'>VALUE',1.4)
        dev=el(ds,'deviceset',name=k,prefix='X',uservalue='yes')
        el(el(dev,'gates'),'gate',name='G$1',symbol=k,x=0,y=0)
        device=el(el(dev,'devices'),'device',name='',package=k)
        cons=el(device,'connects')
        for i in range(1,len(ofs)+1):
            pn=pinname(k,i)
            el(sym,'pin',name=pn,x=-5.08,y=-(i-1)*2.54,length='middle',direction='pas')
            el(cons,'connect',gate='G$1',pin=pn,pad=i)
        el(el(device,'technologies'),'technology',name='')
    el(c,'attributes')
    if sch:el(c,'variantdefs')
    el(el(c,'classes'),'class',number=0,name='default',width=0,drill=0)
    if not sch:
        rules=el(c,'designrules',name='SM1')
        for key in ['mdWireWire','mdWirePad','mdWireVia','mdPadPad','mdPadVia','mdViaVia','msWidth','msDrill']:
            el(rules,'param',name=key,value='0.2mm' if key!='msDrill' else '0.3mm')
        el(c,'autorouter')
        elems=el(c,'elements');signals=el(c,'signals')
        for ref,(val,k,x,y,ns) in parts.items():el(elems,'element',name=ref,library='SM1',package=k,value=val,x=x*S,y=(Y-y)*S)
        for n,points in nets.items():
            sig=el(signals,'signal',name=n)
            for p in points:el(sig,'contactref',element=pads[p][2],pad=pads[p][3])
            if n=='GND':
                for layer in (1,16):
                    poly=el(sig,'polygon',width=.3,layer=layer,isolate=.35,thermals='yes',orphans='no',rank=1)
                    for x,y in [(9,1),(72.28,1),(72.28,9),(80.28,9),(80.28,44.34),(72.28,44.34),(72.28,52.34),(9,52.34),(9,44.34),(1,44.34),(1,9),(9,9)]:
                        el(poly,'vertex',x=x,y=y)
            for m,z,w,a,b in tracks:
                if n==m:line(sig,1 if z==0 else 16,(a[0]*S,(Y-a[1])*S),(b[0]*S,(Y-b[1])*S),w)
            for m,(x,y) in vias:
                if m==n:el(sig,'via',x=x*S,y=(Y-y)*S,extent='1-16',drill=.55,diameter=1.2)
    else:
        pa=el(c,'parts');sheet=el(el(c,'sheets'),'sheet')
        plain=el(sheet,'plain');inst=el(sheet,'instances');el(sheet,'busses');sn=el(sheet,'nets')
        columns=[['J1','F1','D1','U1'],['U2','JP1','JP2','C2','J2'],['R1','R2','C1','J3']]
        pos={}
        label(plain,94,5,205,'MARAU TECH   /   SM1      •      SOLAR MESH      /      REV B',3)
        for j,col in enumerate(columns):
            x=25.4+j*48.26;y=177.8
            label(plain,94,x-17.78,190.5,['SOLAR INPUT','NODE POWER','TELEMETRY'][j],2)
            for ref in col:
                val,k,_,_,ns=parts[ref];pos[ref]=(x,y)
                el(pa,'part',name=ref,library='SM1',deviceset=k,device='',value=val)
                el(inst,'instance',part=ref,gate='G$1',x=x,y=y)
                y-=(len(ns)+6)*2.54
        for n,points in nets.items():
            net=el(sn,'net',name=n,**{'class':0})
            for p in points:
                _,_,ref,i=pads[p];x,y=pos[ref];y-=(i-1)*2.54
                seg=el(net,'segment')
                el(seg,'pinref',part=ref,gate='G$1',pin=pinname(parts[ref][1],i))
                line(seg,91,(x-5.08,y),(x-17.78,y),.1524)
                el(seg,'label',x=x-17.78,y=y,size=1.27,layer=95)
    E.indent(root)
    file=H/('SM1.sch' if sch else 'SM1.brd')
    file.write_bytes(b'<?xml version="1.0" encoding="utf-8"?>\n<!DOCTYPE eagle SYSTEM "eagle.dtd">\n'+E.tostring(root,encoding='utf-8'))
    E.parse(file)
export(True);export(False)
with zipfile.ZipFile(H/'MarauTech-SM1-B.zip','w',zipfile.ZIP_DEFLATED) as z:
    for ext in ['sch','brd']:z.write(H/('SM1.'+ext),'SM1.'+ext)
with (H/'BOM.csv').open('w',newline='') as f:
    w=csv.writer(f);w.writerow(['Ref','Value','Package','Pitch mm','Drill mm','Pad mm','Pin order','Nets'])
    for ref,(val,k,x,y,ns) in parts.items():
        ofs,_,dr,d=types[k]
        w.writerow([ref,val,k,round(hypot(*ofs[1])*1.27,3),dr,d,' '.join(pinname(k,i+1) for i in range(len(ns))),' '.join(ns)])
