#!/usr/bin/env python3
"""Validate stage receipts and evidence, never auto-approve or execute destructive commands."""
import argparse,json,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
STAGES=json.loads((ROOT/'_config/pipeline.json').read_text())
BY={s['id']:s for s in STAGES}
def check(id,seen=None):
 s=BY[id]; base=ROOT/'stages'/id/'output'; f=base/'receipt.json'
 if not f.is_file(): return ['missing receipt']
 try: r=json.loads(f.read_text())
 except Exception as e: return [str(e)]
 errors=[]
 if r.get('stage')!=id:errors.append('wrong stage')
 if r.get('status')!='complete' or r.get('review')!='accepted' or not r.get('reviewer'):errors.append('not complete + human accepted')
 if r.get('blockers'):errors.append('open blockers')
 if not r.get('commit'):errors.append('missing commit/worktree identity')
 checks=r.get('checks',[])
 if not checks or any(c.get('result')!='pass' or not c.get('evidence') for c in checks):errors.append('missing or failed check evidence')
 arts=set(r.get('artifacts',[]))
 for a in s['required_artifacts']:
  p=base/a
  if a not in arts or not p.is_file() or p.stat().st_size==0:errors.append('missing artifact '+a)
 for d in s['depends_on']:
  if check(d):errors.append('dependency not accepted: '+d)
 return errors
p=argparse.ArgumentParser();p.add_argument('action',choices=['status','verify','advance']);p.add_argument('stage',nargs='?');a=p.parse_args()
if a.action=='status':
 for s in STAGES:
  e=check(s['id']);print(s['id'], 'ACCEPTED' if not e else 'PENDING: '+e[0])
else:
 if a.stage not in BY:p.error('valid stage required')
 errors=check(a.stage)
 if errors:
  print(chr(10).join(errors));sys.exit(1)
 print('Receipt structure and prerequisites valid; evidence still requires human review.')
 if a.action=='advance':
  i=[s['id'] for s in STAGES].index(a.stage)
  print('Next:',STAGES[i+1]['id'] if i+1<len(STAGES) else 'All stage receipts structurally accepted')
