# Guía para replicar los vídeos de Grumpy's Academy (curso de Python)

Documento para Claude. Con esta guía, los dos logos, el audio y el guion se genera el MP4 sin más preguntas, salvo que falte algo de la sección 1.

## 1. Qué hay que adjuntar

| Archivo                        | Obligatorio | Nota                                                    |
| ------------------------------ | ----------- | ------------------------------------------------------- |
| Esta guía                      | Sí          |                                                         |
| Audio                          | Sí          | Un MP3 o varios numerados (`1.mp3`, `2.mp3`…), en orden |
| Guion o lección (`.md`/`.txt`) | Sí          | Fuente de los textos, ejemplos y salidas                |
| `grumpys-logo.png`             | Sí          | Logo completo, fondo transparente                       |
| `python-logo.svg`              | Sí          | Se convierte a `py.png`                                 |

Petición tipo: «Sigue la guía y genera el vídeo de esta lección».

## 2. Entregables

1. `<slug>.mp4`: 1920×1080, 30 fps, H.264 + AAC, voz a −16 LUFS.
2. `descripcion-<slug>.md` (plantilla en la sección 8).

## 3. Estilo visual

Es la estética aprobada como punto de partida en estos vídeos. No es copia exacta del diseño Remotion original: si se aportan `components.tsx`, `theme.ts` o capturas, mandan sobre esta sección.

- Fondo `#F6F8FB` con rejilla de puntos. Cabecera blanca de 128 px: logo de Python y «Python · Primeros Pasos» (cambiar según la unidad) a la izquierda, logo de Grumpy's a la derecha.
- Cada escena: barra corta de color, antetítulo en mayúsculas, título grande y una entradilla. Contenido desde y=340, margen izquierdo 150 px.
- Fuentes: Inter (títulos y texto), DejaVu Sans Mono (código).
- Colores: texto `#14213D`, azul `#2563EB` (conceptos, ejemplo, resumen), violeta `#7C3AED` (convenciones, caracteres), verde azulado `#0F8B8D` (operadores, métodos), ámbar `#C77700` (metáforas, índices), rojo `#D3342F` (errores, advertencias).
- Código en panel oscuro, salida en tarjeta blanca, notas en tarjeta con borde de color, etiquetas amarillas `#FFC93C`.
- Barra de progreso inferior con el color de la escena.
- Animación sobria: cada elemento aparece (0,4 s) cuando la voz lo nombra; resaltado de la línea de código en curso.

## 4. Estructura del vídeo

Intro (título y temas) → conceptos en el orden del guion → ejemplo guiado → errores (si el guion los trata) → resumen → mini-proyecto sin voz (8 s) → outro con logo (6 s).

## 5. Proceso

1. Leer la lección/guion entero. Comprobar que ejemplos y salidas son correctos ejecutándolos en Python; avisar de cualquier discrepancia.
2. Medir duraciones y pausas con `ffprobe` y `silencedetect`.
3. Transcribir con `transcribir.py` para saber en qué segundo se dice cada cosa:
   ```
   pip install sherpa-onnx cairosvg --break-system-packages
   curl -sSLO https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/sherpa-onnx-whisper-small.tar.bz2
   tar xjf sherpa-onnx-whisper-small.tar.bz2
   ```
   Transcribir por tandas (cada orden se corta a los 300 s). Si el modelo no se puede descargar, repartir los tiempos con las pausas y decirlo al entregar.
4. `python3 -c "import cairosvg;cairosvg.svg2png(url='python-logo.svg',write_to='py.png',output_height=240)"`
5. Crear `motor.py` (copiar tal cual), `lesson_config.py` y `escenas.py` (escribir para la lección).
6. `python3 motor.py check` → revisar `sheet.png` (último instante de cada escena, hasta 15).
7. `python3 motor.py go`. Si imprime `PENDIENTE`, repetir hasta `HECHO`. Antes de volver a renderizar tras un cambio, borrar `seg*.mp4`.

## 6. Cómo escribir las escenas

`c(i, s)` es el segundo `s` del audio número `i`. `END` es el final de la voz.

| Función                                                      | Uso                                      |
| ------------------------------------------------------------ | ---------------------------------------- |
| `scene(inicio, antetítulo, título, color, entradilla, E)`    | Declara una escena; en orden cronológico |
| `T(at,x,y,texto,size,color,fuente)`                          | Texto. Fuentes: `b`, `r`, `m`, `mb`      |
| `code(at,y,[(at,línea)],x,w,size,hl=[(desde,hasta,índice)])` | Panel de código                          |
| `out(at,y,[(at,línea)],x,w,size)`                            | Salida                                   |
| `note(at,x,y,título,[líneas],color,w)`                       | Tarjeta                                  |
| `cells(at,y,palabra,x,s,neg,marks)`                          | Casillas con índices                     |
| `R(at,caja,fill,outline,r)`                                  | Rectángulo                               |

Para diseños nuevos (etiquetas unidas a valores, rejilla de errores) se combinan `R` y `T`.

Reglas de maquetación: código a la izquierda (ancho ~960), salida y notas a la derecha (x=1160, ancho 610). Nada por debajo de y=1040. Máximo 7 líneas por panel. Las barras invertidas van dobladas en Python (`'\\n'`).

## 7. Cuidados

- La voz manda: las escenas cambian cuando cambia la locución, nunca con duraciones fijas. Un desfase así ya ocurrió en el montaje de «Variables y asignación».
- La transcripción confunde símbolos y código («2.3» por `[:3]`, «Aper» por `upper`). Los textos en pantalla salen del guion, no de la transcripción.
- No inventar ejemplos; lo que se añada se indica al entregar.
- Revisar fotogramas no equivale a ver el vídeo con sonido: decirlo al entregar.

## 8. Plantilla de la descripción

```
# <Título>
<Gancho de 1–2 frases>
En este vídeo se explican:
• <5–6 ideas>
CAPÍTULOS
0:00 Inicio
m:ss <cada escena, con su tiempo de inicio real>
PRACTICA
<mini-proyecto>
SIGUIENTE LECCIÓN
<nombre>.
Curso de Python de Grumpy's Academy. Si te ha servido, suscríbete para no perderte las siguientes lecciones.
https://grumpys-academy.netlify.app/
#Python #AprenderPython #Programación #GrumpyAcademy #PythonParaPrincipiantes
Etiquetas sugeridas
python, aprender python, python desde cero, python para principiantes, <específicas>
```

## 9. Código

### `motor.py`

```python
import subprocess,sys,os,glob,time
from PIL import Image,ImageDraw,ImageFont
W,H,FPS=1920,1080,30
BG,INK,MUTED,PANEL,CODE,TAG='#F6F8FB','#14213D','#56647D','#14213D','#F4F7FB','#FFC93C'
BLUE,VIOLET,TEAL,AMBER,RED,GREEN='#2563EB','#7C3AED','#0F8B8D','#C77700','#D3342F','#127A5A'
import lesson_config as cfg   # AUDIOS, COLA, OUTPUT, SERIE, OUTRO
GAP=.6; ST={}; t=0
for i,f in enumerate(cfg.AUDIOS,1):
    ST[i]=t; t+=float(subprocess.check_output(['ffprobe','-v','error','-show_entries','format=duration','-of','csv=p=0',f]))+GAP
END=t; TOTAL=END+cfg.COLA
def c(i,s=0): return ST[i]+s
P={'b':'/usr/share/fonts/opentype/inter/InterDisplay-Bold.otf','r':'/usr/share/fonts/opentype/inter/Inter-Medium.otf',
   'm':'/usr/share/fonts/truetype/dejavu/DejaVuSansMono.ttf','mb':'/usr/share/fonts/truetype/dejavu/DejaVuSansMono-Bold.ttf'}
F={}
def font(n,s):
    if (n,s) not in F: F[n,s]=ImageFont.truetype(P[n],s)
    return F[n,s]
def ease(x): x=max(0,min(1,x)); return x*x*(3-2*x)

# ---- elementos: (inicio, fin, función(d,alpha)) ----
def T(at,x,y,s,size=36,fill=INK,n='r',end=1e9,anchor='la'):
    def f(d,a): d.text((x,y+(1-a)*16),s,font=font(n,size),fill=fill+'%02X'%int(255*a),anchor=anchor)
    return [(at,end,f)]
def R(at,xy,fill=None,outline=None,r=18,end=1e9,width=5):
    def f(d,a):
        al='%02X'%int(255*a)
        d.rounded_rectangle(xy,r,fill=fill+al if fill else None,outline=outline+al if outline else None,width=width)
    return [(at,end,f)]
def code(at,y,lines,x=150,w=960,size=36,hl=()):
    lh=int(size*1.75); E=R(at,(x,y,x+w,y+len(lines)*lh+56),PANEL)
    for a,b,i in hl: E+=R(a,(x+18,y+26+i*lh,x+w-18,y+26+(i+1)*lh),'#2E477A',r=10,end=b)
    for i,(a,s) in enumerate(lines): E+=T(a,x+40,y+38+i*lh,s,size,CODE,'m')
    return E
def out(at,y,lines,x=1160,w=610,size=34):
    lh=int(size*1.6); E=R(at,(x,y,x+w,y+len(lines)*lh+80),'#FFFFFF')+T(at,x+30,y+18,'Salida',24,MUTED)
    for i,(a,s) in enumerate(lines): E+=T(a,x+30,y+64+i*lh,s,size,INK,'m')
    return E
def note(at,x,y,title,body,col,w=610,end=1e9):
    h=92+len(body)*46
    E=R(at,(x,y,x+w,y+h),'#FFFFFF',end=end)+R(at,(x,y,x+10,y+h),col,r=4,end=end)+T(at,x+40,y+22,title,38,col,'b',end)
    for i,s in enumerate(body): E+=T(at,x+40,y+84+i*46,s,29,INK,'r',end)
    return E
def cells(at,y,word,x=150,s=130,neg=None,marks=()):
    E=[]
    for i,ch in enumerate(word):
        X=x+i*(s+14)
        E+=R(at,(X,y,X+s,y+s),'#FFFFFF',INK,width=3)
        for a,b,idx in marks:
            if i in idx: E+=R(a,(X,y,X+s,y+s),TAG,INK,width=3,end=b)
        E+=T(at,X+s/2,y+s/2,ch,62,INK,'mb',anchor='mm')+T(at,X+s/2,y+s+40,str(i),34,BLUE,'mb',anchor='mm')
        if neg: E+=T(neg,X+s/2,y+s+90,str(i-len(word)),34,RED,'mb',anchor='mm')
    return E

S=[]
def scene(at,eb,title,col,lead,E): S.append((at,eb,title,col,lead,E))
exec(open('escenas.py').read())
LOGO=Image.open('grumpys-logo.png').convert('RGBA')
PY=Image.open('py.png').convert('RGBA')
def rs(im,h): return im.resize((round(im.width*h/im.height),h),Image.LANCZOS)
HL,PH,OL=rs(LOGO,96),rs(PY,58),rs(LOGO,440)
def base(t,i):
    at,eb,title,col,lead,E=S[i]
    img=Image.new('RGB',(W,H),BG); d=ImageDraw.Draw(img,'RGBA')
    for x in range(40,W,48):
        for y in range(160,H,48): d.point((x,y),fill='#C3CDDA')
    d.rectangle((0,0,W,128),fill='#FFFFFF'); d.line((0,128,W,128),fill='#DDE3EC',width=2)
    img.paste(PH,(70,35),PH); d.text((148,64),cfg.SERIE,font=font('b',30),fill=INK,anchor='lm')
    img.paste(HL,(W-70-HL.width,16),HL)
    if eb=='OUTRO':
        d.rounded_rectangle((360,190,1560,990),32,fill='#FFFFFF'); img.paste(OL,((W-OL.width)//2,230),OL)
        for y,s,n,z,fc in [(760,cfg.OUTRO[0],'b',70,INK),(860,cfg.OUTRO[1],'r',40,BLUE),(930,'grumpys-academy.netlify.app','m',32,MUTED)]:
            d.text((960,y),s,font=font(n,z),fill=fc,anchor='mm')
    elif eb:
        a=int(255*ease((t-at)/.4))
        d.rounded_rectangle((150,160,222,168),4,fill=col); d.text((240,150),eb,font=font('b',24),fill=col)
        d.text((150,192),title,font=font('b',62),fill=INK+'%02X'%a); d.text((152,276),lead,font=font('r',30),fill=MUTED+'%02X'%a)
    for a0,a1,f in E:
        if a0<=t<a1:
            a=ease((t-a0)/.4)
            if a>0: f(d,a)
    d.rectangle((0,H-12,W,H),fill='#DDE3EC')
    return img
CUES=[sorted({s[0]}|{e[0] for e in s[5]}|{e[1] for e in s[5] if e[1]<1e8}) for s in S]
cache=[None,None]
def raw(n):
    t=n/FPS; i=max(k for k in range(len(S)) if S[k][0]<=t)
    past=[q for q in CUES[i] if q<=t]
    key=(i,len(past)) if not past or t-past[-1]>.5 else (i,n)
    if key!=cache[0]: cache[0]=key; cache[1]=base(t,i)
    img=cache[1].copy(); ImageDraw.Draw(img).rectangle((0,H-12,int(W*t/TOTAL),H),fill=S[i][3])
    return img
NF=int(TOTAL*FPS); SEG=2400
if sys.argv[1]=='check':
    ts=[S[k+1][0]-.8 if k+1<len(S) else TOTAL-1 for k in range(len(S))]
    sheet=Image.new('RGB',(1920,1800),'white')
    for k,t in enumerate(ts[:15]): sheet.paste(raw(int(t*FPS)).resize((640,360)),((k%3)*640,(k//3)*360))
    sheet.save('sheet.png'); print(TOTAL,len(S))
else:
    import time; t0=time.time()
    for k in range((NF+SEG-1)//SEG):
        dst=f'seg{k:02d}.mp4'
        if os.path.exists(dst): continue
        if time.time()-t0>200: print('PENDIENTE'); sys.exit()
        p=subprocess.Popen(['ffmpeg','-y','-loglevel','error','-f','rawvideo','-pix_fmt','rgb24','-s',f'{W}x{H}','-r',str(FPS),'-i','-','-c:v','libx264','-preset','veryfast','-crf','21','-pix_fmt','yuv420p','tmp.mp4'],stdin=subprocess.PIPE)
        for n in range(k*SEG,min(NF,(k+1)*SEG)): p.stdin.write(raw(n).tobytes())
        p.stdin.close(); p.wait(); os.rename('tmp.mp4',dst); print(dst,int(time.time()-t0),flush=True)
    args=['ffmpeg','-y','-loglevel','error']; fc=''; lab=''
    for i,f in enumerate(cfg.AUDIOS):
        args+=['-i',f]; fc+=f'[{i}:a]aresample=44100,aformat=channel_layouts=mono,apad=pad_dur={GAP}[a{i}];'; lab+=f'[a{i}]'
    subprocess.run(args+['-filter_complex',fc+lab+f'concat=n={len(cfg.AUDIOS)}:v=0:a=1,loudnorm=I=-16:TP=-1.5,apad[o]','-map','[o]','-ar','44100','-c:a','aac','-b:a','160k','-t',str(NF/FPS),'voz.m4a'],check=True)
    open('l.txt','w').write(''.join(f"file 'seg{k:02d}.mp4'\n" for k in range((NF+SEG-1)//SEG)))
    subprocess.run(['ffmpeg','-y','-loglevel','error','-f','concat','-i','l.txt','-i','voz.m4a','-c','copy','-movflags','+faststart',cfg.OUTPUT],check=True)
    print('HECHO',TOTAL)
```

### `transcribir.py`

```python
# uso: python3 transcribir.py a.mp3 b.mp3 ...   -> imprime: archivo inicio fin texto
import sys,subprocess,re,numpy as np,sherpa_onnx
M='sherpa-onnx-whisper-small/small-'
r=sherpa_onnx.OfflineRecognizer.from_whisper(encoder=M+'encoder.int8.onnx',decoder=M+'decoder.int8.onnx',tokens=M+'tokens.txt',language='es',num_threads=1)
for f in sys.argv[1:]:
    pcm=np.frombuffer(subprocess.run(['ffmpeg','-v','error','-i',f,'-ac','1','-ar','16000','-f','f32le','-'],capture_output=True).stdout,np.float32)
    log=subprocess.run(['ffmpeg','-i',f,'-af','silencedetect=noise=-35dB:d=0.3','-f','null','-'],capture_output=True,text=True).stderr
    cuts=[float(e)-float(d)/2 for e,d in re.findall(r'silence_end: ([\d.]+) \| silence_duration: ([\d.]+)',log)]
    L=len(pcm)/16000; a=0; segs=[]
    pts=cuts+[L]
    for j,c in enumerate(pts):
        if j==len(pts)-1 or pts[j+1]-a>13: segs.append((a,c)); a=c
    for a,b in segs:
        if b-a<.5: continue
        s=r.create_stream(); s.accept_waveform(16000,pcm[int(a*16000):int(b*16000)]); r.decode_stream(s)
        print(f,round(a,1),round(b,1),s.result.text.strip(),flush=True)
```

### `lesson_config.py`

```python
AUDIOS=['1.mp3','2.mp3']            # en orden de locución (puede ser uno solo)
COLA=14                              # segundos sin voz tras el último audio (mini-proyecto + outro)
OUTPUT='video.mp4'
SERIE='Python  ·  Primeros Pasos'
OUTRO=('¡Nos vemos en la próxima!','Siguiente: <próxima lección>')
```

### `escenas.py`

```python
# Escena intro (sin antetítulo)
E=T(0,150,330,'Título',140,INK,'b')+T(.2,150,490,'de la lección',140,BLUE,'b')+T(1,156,690,'Subtítulo',44,MUTED)
scene(0,None,None,BLUE,None,E)
# Escena normal
E=code(c(1,3),350,[(c(1,4),"nombre = 'Ana'"),(c(1,8),'print(nombre)')],hl=[(c(1,8),c(1,12),1)])
E+=out(c(1,9),350,[(c(1,10),'Ana')])
E+=note(c(1,12),1160,620,'Idea clave',['Texto corto, máximo 3 líneas.'],BLUE)
E+=cells(c(1,14),700,'Ana',marks=[(c(1,16),c(1,18),[0])])
scene(c(1,3),'CONCEPTOS BASE','Título de escena',BLUE,'Una frase de entradilla.',E)
# Mini-proyecto y outro, después de la voz
E=note(END,150,340,'Tu turno',['Enunciado.'],AMBER,w=900)
scene(END,'MINI-PROYECTO','Nombre',AMBER,'Pausa el vídeo e inténtalo.',E)
scene(END+8,'OUTRO',None,BLUE,None,[])
```
