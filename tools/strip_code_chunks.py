import re,sys,glob
for p in glob.glob(sys.argv[1]+'/*.qmd'):
    t=open(p).read()
    out=[];lines=t.split('\n');i=0
    while i<len(lines):
        m=re.match(r'^```\{(r|python|bash)([^}]*)\}\s*$',lines[i])
        if m:
            lang=m.group(1);opts=m.group(2);j=i+1;body=[]
            while not lines[j].startswith('```'): body.append(lines[j]);j+=1
            hide=('echo=FALSE' in opts.replace(' ','') or 'include=FALSE' in opts.replace(' ','') or any(re.match(r'#\|\s*(echo|include):\s*false',b) for b in body))
            body=[b for b in body if not b.startswith('#|')]
            if not hide: out+=['```'+lang]+body+['```']
            i=j+1;continue
        out.append(lines[i]);i+=1
    open(p,'w').write('\n'.join(out))
