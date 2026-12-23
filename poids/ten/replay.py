"""Run all ten-term direction checks. Requires Python 3.9+, C++17 and GMP."""
import sys, subprocess, tempfile, os
from pathlib import Path
if not __debug__: raise RuntimeError('Assertions required')
os.chdir(Path(__file__).resolve().parent)
def lines(path):
    return [l for l in Path(path).read_text().splitlines() if l.strip()]
def run(args,src=None,dst=None):
    if dst:
        with open(dst,"w") as out:
            run0(args,src,out)
    else:run0(args,src,None)
def run0(args,src,out):
    if src:
        with open(src) as f:subprocess.run(args,check=True,stdin=f,stdout=out)
    else:subprocess.run(args,check=True,stdout=out)
def py(f,*args,dst=None):run([sys.executable,f,*map(str,args)],None,dst)
def compile_tools(B):
    flags=[os.environ.get('CXX','c++'),'-O3','-std=c++17']
    for tool in ('two','four','spec','three','mixed','rectverify'):
        run(flags+[tool+'.cpp','-o',B/tool]+(['-lgmpxx','-lgmp'] if tool in ('three','mixed','rectverify') else []))
def replay(B):
    compile_tools(B)
    D=str(3**6*5**5*7**4)
    print('Binary direction checks', flush=True)
    py('p2.py',dst='p2.in')
    py('inputs.py','two')
    run([B/'two',D],'two.in','fail2')
    py('inputs.py','special')
    run([B/'spec'],'spec.in','spec.log')
    assert lines('spec.log')[-1]=='All six passed.'
    py('gen4.py',dst='four.in')
    py('mk4.py',dst='norm4.in')
    run([B/'four',D,'11','100000'],'norm4.in','fail4')
    assert len(lines('fail4'))==1843
    py('long4.py')
    run([B/'four',D,'11','10000000'],'more4.in','left4')
    assert not lines('left4')
    print('Ternary direction checks',flush=True)
    py('three.py')
    run([B/'three','200000'],'three.in','fail3')
    assert len(lines('fail3'))==52
    py('mixed_input.py',dst='mix.in')
    run([B/'mixed'],'mix.in','remain')
    assert len(lines('remain'))==28
    py('rectplan.py')
    run([B/'rectverify'],'rect.in','rect_out')
    tasks=lines('rect.in')
    actual=lines('rect_out')
    assert len(tasks)==24 and len(actual)==25
    for task,s in zip(tasks,actual):
        i,c,b=map(int,task.split()[:3])
        assert s==f'checked {i} {c*b}'
    print(actual[-1],flush=True)
    refine(B)
    print('All ten-term direction checks passed.',flush=True)
def refine(B):
    from concurrent.futures import ThreadPoolExecutor
    print('Refinement to order 9',flush=True)
    py('populate9.py')
    def finish(i):
        if i in (28,50):
            print('Finishing family',i,'with a separate long-orbit checker',flush=True)
        run([B/'three','200000'],f'n9_{i}.in',f'r9_{i}')
        if i in (28,50):
            run(['sh',f'../ten_long{i}/replay{i}.sh'])
        elif i in (32,51,52):
            py('more9.py',i)
            run([B/'three','80000000'],f'more9_{i}.in',f'rest{i}')
            assert not lines(f'rest{i}')
        else: assert not lines(f'r9_{i}')
        print('order 9 verified for family',i,flush=True)
    with ThreadPoolExecutor(max_workers=3) as pool:
        list(pool.map(finish, [50,28,52,51,32,30]))
    print('All order-9 checks passed.',flush=True)
if __name__=='__main__':
    with tempfile.TemporaryDirectory() as b:replay(Path(b))
