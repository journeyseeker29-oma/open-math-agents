"""Exact PR screen: for each id, list open/merged PRs whose title contains the id as a whole token
(id itself, or id.R<k>... = someone reduced it). Usage: python -X utf8 .oma/xscreen.py id1 id2 ..."""
import json, re, subprocess, sys, time
for pid in sys.argv[1:]:
    q = 'repo:lefttosolve2/open-math-agents is:pr in:title "%s"' % pid
    r = subprocess.run(['gh', 'api', '-X', 'GET', 'search/issues', '-f', 'q=' + q, '-f', 'per_page=100'],
                       capture_output=True, text=True, encoding='utf8')
    hits = []
    if r.returncode == 0:
        for it in json.loads(r.stdout).get('items', []):
            toks = re.findall(r'[A-Za-z0-9_.\-]+', it['title'])
            for t in toks:
                t = t.rstrip('.')
                if t == pid or t.startswith(pid + '.R'):
                    hits.append('#%d %s %s' % (it['number'], it['state'], it['title'][:90]))
                    break
    else:
        hits.append('SEARCH FAILED')
    print(('FREE ' if not hits else 'TAKEN') + ' ' + pid)
    for h in hits:
        print('      ' + h)
    time.sleep(2.1)
