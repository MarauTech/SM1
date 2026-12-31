"""Engineering plot of the top side, prior to flood fill."""
from pathlib import Path
import xml.etree.ElementTree as ET
root=Path(__file__).resolve().parents[1]
board=ET.parse(root/'hardware/SM1.brd').find('.//board')
out=['<svg xmlns="http://www.w3.org/2000/svg" width="1300" height="853" viewBox="0 0 81.28 53.34"><rect width="100%" height="100%" fill="#103d36"/>']
def dot(x,y,r,c):
    out.append(f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}"/>')
def draw(node,dx=0,dy=0):
    for o in node:
        g=o.get
        def x(k='x'):return dx+float(g(k))
        def y(k='y'):return 53.34-dy-float(g(k))
        if g('layer')=='20':continue
        color={'1':'#236154','16':'#15493f'}.get(g('layer'),'#fffde6')
        if o.tag=='wire':
            out.append(f'<path d="M{x("x1")} {y("y1")} L{x("x2")} {y("y2")}" fill="none" stroke="{color}" stroke-width="{g("width")}" stroke-linecap="round"/>')
        if o.tag=='text':
            out.append(f'<text x="{x()}" y="{y()}" font-family="Arial, sans-serif" font-weight="bold" font-size="{float(g("size"))*1.32}" fill="#fffde6">{o.text}</text>')
        if o.tag=='circle':
            out.append(f'<circle cx="{x()}" cy="{y()}" r="{g("radius")}" stroke="#fffde6" fill="none" stroke-width="{g("width")}"/>')
        if o.tag in ('hole','pad','via'):
            if o.tag!='hole':dot(x(),y(),float(g('diameter'))/2,'#eec577' if o.tag=='pad' else '#38665a')
            dot(x(),y(),float(g('drill'))/2,'#041515')
for sig in board.find('signals'):draw(sig)
draw(board.find('plain'))
for e in board.find('elements'):
    draw(board.find(".//package[@name='"+e.get('package')+"']"),float(e.get('x')),float(e.get('y')))
out.append('</svg>')
(root/'docs/sm1.svg').write_text('\n'.join(out),encoding='utf8')
