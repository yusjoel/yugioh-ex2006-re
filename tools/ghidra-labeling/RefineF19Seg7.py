# -*- coding: ascii -*-
#@runtime Jython
# Reviewed manifest loader. No semantic setter is in this stub.
import os,json,hashlib,re

def sha(path):
    h=hashlib.sha256()
    with open(path,'rb') as f:
        while True:
            b=f.read(1048576)
            if not b:break
            h.update(b)
    return h.hexdigest()

args=list(getScriptArgs())
if len(args)!=5 or args[0] not in ('trial','apply','check') or any(re.match('^[0-9a-f]{64}$',args[i]) is None for i in (2,4)):
    raise RuntimeError('Exact current mode and two hash-bound records')
SOURCE=os.path.realpath(str(getSourceFile().getAbsolutePath()))
ROOT=os.path.realpath(os.path.join(os.path.dirname(SOURCE),'..','..'))
RUN=os.path.join(ROOT,'output','refine-run-20261130-f19')
ip=os.path.realpath(args[1]);rp=os.path.realpath(args[3])
if os.path.dirname(ip)!=RUN or os.path.dirname(rp)!=RUN or sha(ip)!=args[2] or sha(rp)!=args[4]:
    raise RuntimeError('Current input/review custody')
M=json.loads(open(ip,'rb').read());R=json.loads(open(rp,'rb').read())
def rec(path):return dict(path=os.path.relpath(path,ROOT).replace(os.sep,'/'),size=long(os.path.getsize(path)),sha256=sha(path))
if R['status']!='PASS' or type(R['finding_count']) is not int or R['finding_count']!=0 or R['mode']!=args[0] or R['current_inputs']!=rec(ip):
    raise RuntimeError('Independent implementation admission required before loading controller')
if rec(SOURCE)!=M['records']['canonical_script'] or R['current_canonical_script']!=rec(SOURCE):
    raise RuntimeError('Current canonical script identity')
row=M['records']['controller'];path=os.path.realpath(os.path.join(ROOT,row['path']))
if os.path.dirname(path)!=RUN or re.match('^root_f19_seg7_native_controller_v[1-9][0-9]*[.]py$',os.path.basename(path)) is None or rec(path)!=row or R['current_controller']!=row:
    raise RuntimeError('Exact reviewed Root controller')
scope={'__name__':'f19_seg7_manifest_bound_controller'}
exec(compile(open(path,'rb').read(),path,'exec'),scope)
scope['run'](args,currentProgram,toAddr,monitor,SOURCE,this)
