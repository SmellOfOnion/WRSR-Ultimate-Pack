import sys;sys.path.insert(0,"S:/Claude/5 WRSR Ultimate/narzedzia/py/port1209")
from q import *
def show(pe,a,b,t=''):
    print('---',t,'%X'%a)
    for x,n,m,o in dis(pe,a,b): print('  %X %-18s %s %s'%(x,pe.img[x:x+n].hex(),m,o))
