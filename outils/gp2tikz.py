#!/usr/bin/env python3
"""gp2tikz — traduit un script gnuplot en code pgfplots (TikZ).

gnuplot fait tous les calculs (variables, boucles, fonctions) : on remplace
chaque « plot » par « set table » puis on lit les courbes échantillonnées et
les « show label / arrow / object ». Le reste (axes, graduations, grille) est
lu dans le texte du script.

render(gp_path, width_cm) -> (options_par_panneau, lignes_par_panneau, layout)
tikz(...) assemble le tikzpicture; merge(...) fusionne vide/solution.
"""
import re, subprocess, os, math, functools

COL = {'black': (0, 0, 0), 'white': (255, 255, 255), 'red': (198, 40, 40), 'blue': (0, 0, 255),
       'green': (0, 160, 0), 'gray30': (77, 77, 77), 'gray40': (102, 102, 102), 'gray50': (127, 127, 127),
       'gray60': (153, 153, 153), 'gray70': (179, 179, 179), 'gray': (190, 190, 190), 'grey': (190, 190, 190),
       'dark-blue': (0, 0, 139), 'forest-green': (34, 139, 34), 'dark-green': (0, 100, 0), 'navy': (0, 0, 128),
       'dark-magenta': (192, 0, 255), 'steelblue': (48, 96, 160), 'dark-cyan': (0, 139, 139),
       'orange': (255, 165, 0), 'cyan': (0, 200, 200), 'magenta': (255, 0, 255), 'light-green': (144, 238, 144),
       'purple': (148, 0, 211), 'dark-red': (139, 0, 0), 'brown': (165, 42, 42), 'dark-orange': (192, 64, 0),
       'dark-violet': (148, 0, 211), 'royalblue': (65, 105, 225), 'dark-gray': (160, 160, 160)}
DEFAULT_LC = ['bleu', 'reponse', 'black']

def color(c):
    if c is None: return None
    c = c.strip().strip('"\'')
    if c.startswith('#'):
        h = c[1:7]
        rgb = tuple(int(h[i:i + 2], 16) for i in (0, 2, 4))
    else:
        rgb = COL.get(c.lower())
        if rgb is None: return 'black'
    r, g, b = rgb
    if r > 150 and g < 90 and b < 90: return 'reponse'
    if rgb == (0, 0, 255): return 'bleu'
    if rgb == (0, 0, 0): return 'black'
    if rgb == (255, 255, 255): return 'white'
    return '{rgb,255:red,%d;green,%d;blue,%d}' % rgb

def num(x):
    x = float(x)
    if abs(x) < 5e-5: return '0'
    s = '%.4f' % x
    s = s.rstrip('0').rstrip('.')
    return s

# ---------------- découpage du script ----------------
def split_top(s, sep):
    out, cur, d, q = [], '', 0, None
    for ch in s:
        if q:
            cur += ch
            if ch == q: q = None
            continue
        if ch in '"\'':
            q = ch; cur += ch; continue
        if ch in '([{': d += 1
        if ch in ')]}': d -= 1
        if ch == sep and d == 0:
            out.append(cur); cur = ''; continue
        cur += ch
    out.append(cur)
    return out

def strip_comment(l):
    q = None
    for i, ch in enumerate(l):
        if q:
            if ch == q: q = None
        elif ch in '"\'': q = ch
        elif ch == '#': return l[:i]
    return l

def statements(src):
    lines, buf = [], ''
    for l in src.split('\n'):
        l = strip_comment(l).rstrip()
        if l.endswith('\\'):
            buf += l[:-1] + ' '; continue
        buf += l
        lines.append(buf); buf = ''
    st = []
    for l in lines:
        if re.match(r'\s*do\s+for', l) or '{' in l and re.match(r'\s*(do|if|while)\b', l):
            st.append(l); continue      # boucle : gnuplot s'en occupe
        for p in split_top(l, ';'):
            if p.strip(): st.append(p.strip())
    return st

def is_plot(s): return re.match(r'(plot|replot)\b', s) is not None

# ---------------- exécution gnuplot ----------------
@functools.lru_cache(maxsize=None)
def run(path):
    src = open(path).read()
    st = statements(src)
    out, panels, flags, k = [], [], {}, 0
    F = dict(border=True, xtics='auto', ytics='auto', grid=False, xzero=False, yzero=False,
             size=None, xlabel=None, ylabel=None, title=None, origin=None, psize=None,
             parametric=False, layout=None)
    mp_count = 0
    for s in st:
        w = s.split()
        if re.match(r'set\s+term', s) or re.match(r'set\s+output', s): continue
        if re.match(r'set\s+multiplot', s):
            m = re.search(r'layout\s+(\d+)\s*,\s*(\d+)', s)
            F['layout'] = (int(m.group(1)), int(m.group(2))) if m else 'free'
            continue
        if re.match(r'unset\s+multiplot', s): continue
        if is_plot(s):
            out.append('set table $T%d' % k)
            out.append(s)
            out.append('unset table')
            out.append('print "@@P %d"' % k)
            out.append('show label'); out.append('show arrow'); out.append('show object')
            out.append('show xrange'); out.append('show yrange')
            out.append('print "@@D"'); out.append('print $T%d' % k); out.append('print "@@E"')
            panels.append(dict(F, plot=s))
            k += 1
            continue
        out.append(s)
        # suivi des réglages simples
        neg = w[0].startswith('un')
        if w[0] in ('set', 'unset') and len(w) > 1:
            kw = w[1]
            rest = s.split(None, 2)[2] if len(w) > 2 else ''
            if kw.startswith('bor'): F['border'] = not neg
            elif kw in ('xtics', 'xtic', 'xtic'): F['xtics'] = None if neg else rest
            elif kw in ('ytics', 'ytic'): F['ytics'] = None if neg else rest
            elif kw == 'tics' and neg: F['xtics'] = F['ytics'] = None
            elif kw == 'grid': F['grid'] = not neg
            elif kw == 'xzeroaxis': F['xzero'] = not neg
            elif kw == 'yzeroaxis': F['yzero'] = not neg
            elif kw == 'zeroaxis': F['xzero'] = F['yzero'] = not neg
            elif kw == 'size':
                if neg: F['size'] = None; F['psize'] = None
                elif 'square' in rest: F['size'] = 'square'
                elif 'ratio' in rest:
                    m = re.search(r'ratio\s+(-?[\d.]+)', rest); F['size'] = float(m.group(1)) if m else None
                else:
                    m = re.match(r'([\d.]+)\s*,\s*([\d.]+)', rest)
                    if m: F['psize'] = (float(m.group(1)), float(m.group(2)))
            elif kw == 'origin':
                m = re.match(r'([\d.]+)\s*,\s*([\d.]+)', rest)
                if m: F['origin'] = (float(m.group(1)), float(m.group(2)))
            elif kw == 'xlabel': F['xlabel'] = None if neg else rest
            elif kw == 'ylabel': F['ylabel'] = None if neg else rest
            elif kw == 'title': F['title'] = None if neg else rest
            elif kw.startswith('param'): F['parametric'] = not neg
    script = 'set terminal unknown\n' + '\n'.join(out) + '\n'
    r = subprocess.run(['gnuplot'], input=script, capture_output=True, text=True, timeout=60)
    txt = r.stdout + r.stderr
    m = re.search(r'size\s+(\d+)\s*,\s*(\d+)', src)
    W, H = (int(m.group(1)), int(m.group(2))) if m else (400, 300)
    chunks = re.split(r'@@P (\d+)\n', txt)
    res = []
    for i in range(1, len(chunks), 2):
        idx = int(chunks[i]); body = chunks[i + 1]
        head, _, rest = body.partition('@@D\n')
        data, _, _ = rest.partition('@@E')
        res.append((panels[idx], head, data))
    errs = [l for l in txt.split('\n') if 'error' in l.lower() and 'WARNING' not in l]
    return W, H, res, errs

# ---------------- texte des étiquettes ----------------
SYMBOL = {'a': 'α', 'b': 'β', 'g': 'γ', 'd': 'δ', 'D': 'Δ', 'q': 'θ', 'p': 'π', 'f': 'φ', 'F': 'Φ',
          'l': 'λ', 'm': 'μ', 's': 'σ', 'S': 'Σ', 'w': 'ω', 'W': 'Ω', 'r': 'ρ', 'e': 'ε', 't': 'τ', 'h': 'η',
          '\\260': '°', '\\243': '≤', '\\263': '≥', '\\271': '≠', '\\326': '√', '\\245': '∞', '\\261': '±'}

def octal(t):
    def dec(m):
        b = bytes(int(o, 8) for o in re.findall(r'\\([0-7]{3})', m.group(0)))
        try: return b.decode('utf-8')
        except UnicodeDecodeError: return m.group(0)
    return re.sub(r'(?:\\[0-7]{3})+', dec, t)

def ltx_text(t):
    t = octal(t)
    t = t.replace('\\n', '\x00')
    t = re.sub(r'\{/Symbol\s+([^}]*)\}', lambda m: ''.join(SYMBOL.get(c, c) for c in
               re.findall(r'\\\d{3}|.', m.group(1))), t)
    t = re.sub(r'\{/[^ }]*\s*', '{', t)        # {/Times-Italic x} → {x}
    t = t.replace('\\{', '\x01').replace('\\}', '\x02')
    # échappements LaTeX
    t = (t.replace('\\', '\\textbackslash{}').replace('&', '\\&').replace('%', '\\%')
          .replace('#', '\\#').replace('$', '\\$').replace('~', '\\~{}'))
    t = t.replace('\x01', '\\{').replace('\x02', '\\}')
    # exposants / indices
    t = re.sub(r'\^\{([^{}]*)\}', r'\\textsuperscript{\1}', t)
    t = re.sub(r'\^(.)', r'\\textsuperscript{\1}', t)
    t = re.sub(r'_\{([^{}]*)\}', r'\\textsubscript{\1}', t)
    t = re.sub(r'_([^\\\s])', r'\\textsubscript{\1}', t)
    t = t.replace('_', '\\_')
    t = re.sub(r'(?<!\\textsuperscript)(?<!\\textsubscript)\{([^{}]*)\}', r'\1', t)
    return t.replace('\x00', '\\\\')

def fontsize(s):
    m = re.search(r'font\s+"[^",]*,(\d+)', s)
    if not m: return None
    n = int(m.group(1))
    return {6: '\\tiny', 7: '\\scriptsize', 8: '\\scriptsize'}.get(n, '\\footnotesize' if n <= 10 else '\\small')

# ---------------- éléments ----------------
def coord(sys, x, y):
    if sys == 'graph': return '(rel axis cs:%s,%s)' % (num(x), num(y))
    return '(axis cs:%s,%s)' % (num(x), num(y))

def lw(v, base=1.0):
    return '%.2fpt' % max(0.4, 0.7 * float(v) * base)

def dash(d):
    d = (d or 'solid').strip()
    if d in ('solid', '1', ''): return None
    if d in ('2',): return 'dashed'
    if d in ('3',): return 'dotted'
    if d in ('4',): return 'dash dot'
    if d in ('5',): return 'dash dot dot'
    if d.startswith('"') or d.startswith("'"):
        p = d.strip('"\'')
        if '.' in p and '-' in p: return 'dash dot'
        if '.' in p: return 'dotted'
        return 'dashed'
    return 'dashed'

PT = {1: '+', 2: 'x', 3: 'asterisk', 4: 'square', 5: 'square*', 6: 'o', 7: '*', 8: 'triangle',
      9: 'triangle*', 10: 'triangle', 11: 'triangle*', 12: 'diamond', 13: 'diamond*', 0: None}

def labels(head):
    res = []
    for m in re.finditer(r'^\s*label (\d+) "((?:[^"\\]|\\.)*)" at (graph |screen |first |character )?\(([-\d.e+]+), ([-\d.e+]+), [-\d.e+]+\)(.*)$', head, re.M):
        _, text, sys, x, y, rest = m.groups()
        sys = (sys or 'first').strip()
        if sys in ('screen', 'character'): sys = 'graph'
        text = text.replace('\\"', '"')
        anchor = 'west'
        if ' centre' in rest or ' center' in rest: anchor = 'center'
        elif ' right' in rest: anchor = 'east'
        opts = ['anchor=' + anchor, 'inner sep=1pt']
        mm = re.search(r'textcolor rgb "([^"]+)"', rest)
        c = color(mm.group(1)) if mm else None
        if c and c != 'black': opts.append('text=' + c)
        mm = re.search(r'rotate by (-?[\d.]+)', rest)
        if mm and float(mm.group(1)): opts.append('rotate=' + num(mm.group(1)))
        mm = re.search(r'offset character ([-\d.]+), ([-\d.]+)', rest)
        if mm and (float(mm.group(1)) or float(mm.group(2))):
            opts.append('xshift=%.2fem,yshift=%.2fem' % (float(mm.group(1)) * 0.55, float(mm.group(2)) * 1.0))
        fs = fontsize(rest) or '\\footnotesize'
        opts.append('font=' + fs)
        if '\\n' in text: opts.append('align=' + {'west': 'left', 'east': 'right'}.get(anchor, 'center'))
        line = ''
        if ' point ' in rest and 'nopoint' not in rest:
            pm = re.search(r'pointtype (\d+)', rest); pt = PT.get(int(pm.group(1)) if pm else 7, '*')
            lc = re.search(r'point linetype \S+ linecolor rgb "([^"]+)"', rest)
            pc = color(lc.group(1)) if lc else (c or 'black')
            line = '\\addplot[only marks,mark=%s,mark size=2pt,color=%s] coordinates {(%s,%s)};' % (pt, pc, num(x), num(y)) \
                if sys == 'first' else ''
            if line and anchor == 'west' and not re.search(r'offset', rest): opts.append('xshift=3pt')
        if text.strip() == '':
            if line: res.append(line)
            continue
        res.append((line + ' ' if line else '') + '\\node[%s] at %s {%s};' % (','.join(opts), coord(sys, x, y), ltx_text(text)))
    return res

def arrows(head):
    res = []
    for m in re.finditer(r'^\s*arrow (\d+), (.*?)\n\s*from (graph |screen |first )?\(([-\d.e+]+), ([-\d.e+]+), [^)]*\) (to|rto) (graph |screen |first )?\(([-\d.e+]+), ([-\d.e+]+), [^)]*\)', head, re.M):
        _, st, s1, x1, y1, how, s2, x2, y2 = m.groups()
        s1 = (s1 or 'first').strip(); s2 = (s2 or 'first').strip()
        if s1 == 'screen': s1 = 'graph'
        if s2 == 'screen': s2 = 'graph'
        if how == 'rto': x2, y2 = float(x1) + float(x2), float(y1) + float(y2)
        opts = []
        mm = re.search(r'linecolor rgb "([^"]+)"', st)
        c = color(mm.group(1)) if mm else 'black'
        opts.append('color=' + c)
        mm = re.search(r'linewidth ([\d.]+)', st)
        opts.append('line width=' + lw(mm.group(1) if mm else 1))
        mm = re.search(r'dashtype (\S+(?: \([^)]*\))?)', st)
        d = dash(mm.group(1) if mm else None)
        if d: opts.append(d)
        tip = 'Stealth[length=5pt]' if 'filled' in st and 'nofilled' not in st else 'Straight Barb[length=4pt]'
        if 'nohead' in st: pass
        elif 'heads' in st: opts.insert(0, '{%s}-{%s}' % (tip, tip))
        elif 'backhead' in st: opts.insert(0, '{%s}-' % tip)
        else: opts.insert(0, '-{%s}' % tip)
        res.append('\\draw[%s] %s -- %s;' % (','.join(opts), coord(s1, x1, y1), coord(s2, x2, y2)))
    return res

def fillspec(st, fc):
    if 'fillstyle  empty' in st or 'fillstyle empty' in st or 'fillstyle  default' in st and False:
        return None
    mm = re.search(r'fillstyle\s+(transparent\s+)?solid\s*([\d.]*)', st)
    if mm:
        dens = float(mm.group(2)) if mm.group(2) else 1.0
        return 'fill=%s' % fc + (',fill opacity=%s' % num(dens) if dens < 0.99 else '')
    if 'pattern' in st: return 'pattern=north east lines,pattern color=%s' % fc
    return None

def objects(head, front=None, cm=1.0):
    """front=False : objets derrière les courbes ; True : objets « front » ; cm : cm par unité en x."""
    res = []
    blocks = re.split(r'\n(?=\s*object\s+\d+ (?:rect|circle|ellipse|polygon))', head)
    for b in blocks:
        mm = re.match(r'\s*object\s+(\d+) (rect|circle|ellipse|polygon)(.*)', b, re.S)
        if not mm: continue
        _, kind, st = mm.groups()
        if front is not None and front != bool(re.search(r'object\s+\d+ front', st)): continue
        fcm = re.search(r'fc\s+rgb "([^"]+)"', st)
        fc = color(fcm.group(1)) if fcm else 'black'
        bm = re.search(r'border( lt \S+)? (?:linecolor )?rgb "([^"]+)"', st)
        noborder = 'noborder' in st
        bc = color(bm.group(2)) if bm else fc
        lwm = re.search(r' lw ([\d.]+)', st)
        fill = fillspec(st, fc)
        opts = []
        if fill: opts.append(fill)
        if not noborder: opts.append('draw=' + bc)
        opts.append('line width=' + lw(lwm.group(1) if lwm else 1))
        dm = re.search(r'dashtype (\S+)', st)
        d = dash(dm.group(1) if dm else None)
        if d and not noborder: opts.append(d)
        o = ','.join(opts)
        if kind == 'rect':
            r = re.search(r'from (graph |screen )?([-\d.e+]+), ([-\d.e+]+) to (graph |screen )?([-\d.e+]+), ([-\d.e+]+)', st)
            if r:
                sys = 'graph' if r.group(1) else 'first'
                res.append('\\path[%s] %s rectangle %s;' % (o, coord(sys, r.group(2), r.group(3)), coord(sys, r.group(5), r.group(6))))
                continue
            r = re.search(r'center (graph )?([-\d.e+]+), ([-\d.e+]+)\s+size (graph )?([-\d.e+]+), ([-\d.e+]+)', st)
            if r:
                cx, cy, sx, sy = map(float, (r.group(2), r.group(3), r.group(5), r.group(6)))
                sys = 'graph' if r.group(1) else 'first'
                res.append('\\path[%s] %s rectangle %s;' % (o, coord(sys, cx - sx / 2, cy - sy / 2), coord(sys, cx + sx / 2, cy + sy / 2)))
        elif kind in ('circle', 'ellipse'):
            r = re.search(r'center (graph )?([-\d.e+]+), ([-\d.e+]+)(?:, [-\d.e+]+)?\s+size (?:first |graph )?([-\d.e+]+)(?:, ([-\d.e+]+))?', st)
            a = re.search(r'arc \[\s*([-\d.]+)\s*:\s*([-\d.]+)\s*\]', st)
            if not r: continue
            cx, cy, rad = r.group(2), r.group(3), float(r.group(4))
            if kind == 'circle' and a and (float(a.group(2)) - float(a.group(1))) % 360 > 1e-6 and abs(float(a.group(2)) - float(a.group(1))) < 359.9:
                a1, a2 = float(a.group(1)), float(a.group(2))
                res.append('\\path[%s] (axis cs:%s,%s) ++(%s:%s) arc[start angle=%s,end angle=%s,radius=%s]%s;' % (
                    o, cx, cy, num(a1), num(rad), num(a1), num(a2), num(rad), ' -- (axis cs:%s,%s) -- cycle' % (cx, cy) if fill else ''))
            elif kind == 'circle':
                res.append('\\path[%s] (axis cs:%s,%s) circle[radius=%.3fcm];' % (o, num(cx), num(cy), max(rad * cm, 0.06)))
            else:
                ry = float(r.group(5) or rad)
                res.append('\\path[%s] (axis cs:%s,%s) ellipse[x radius=%s,y radius=%s];' % (o, num(cx), num(cy), num(rad / 2), num(ry / 2)))
        elif kind == 'polygon':
            pts = re.findall(r'(?:from|to) (?:first )?\(?([-\d.e+]+), ([-\d.e+]+)', st)
            if pts:
                res.append('\\path[%s] ' % o + ' -- '.join('(axis cs:%s,%s)' % (num(x), num(y)) for x, y in pts) + ' -- cycle;')
    return res

# ---------------- courbes ----------------
def plot_items(cmd, parametric):
    s = re.sub(r'^(re)?plot\s*', '', cmd)
    items = [i.strip() for i in split_top(s, ',') if i.strip()]
    kw = re.compile(r'\b(with|w|lw|lc|linecolor|linewidth|dt|dashtype|title|notitle|t|using|u|pt|ps|lt|axes)\b')
    if parametric:
        merged, i = [], 0
        while i < len(items):
            it = items[i]
            body = re.sub(r'^\[[^\]]*\]\s*', '', it)
            if not kw.search(body) and not body.startswith(('$', '"', "'")) and i + 1 < len(items):
                merged.append(it + ',' + items[i + 1]); i += 2
            else:
                merged.append(it); i += 1
        items = merged
    return items

def item_style(it, k):
    body = re.sub(r'^(\[[^\]]*\]\s*)+', '', it)
    isdata = body.startswith(('$', '"', "'", '-'))
    m = re.search(r'\b(?:with|w)\s+(\w+)', it)
    w = m.group(1) if m else ('points' if isdata else 'lines')
    w = {'l': 'lines', 'p': 'points', 'lp': 'linespoints', 'line': 'lines', 'point': 'points'}.get(w, w)
    m = re.search(r"\b(?:lc|linecolor)\s+rgb\s+(['\"][^'\"]+['\"])", it)
    if m: c = color(m.group(1))
    else:
        m = re.search(r'\b(?:lc|linecolor|lt)\s+(\d+)', it)
        c = DEFAULT_LC[(int(m.group(1)) - 1) % 3] if m else DEFAULT_LC[k % 3]
    m = re.search(r'\b(?:lw|linewidth)\s+([\d.]+)', it)
    width = float(m.group(1)) if m else 1.0
    m = re.search(r"\b(?:dt|dashtype)\s+(\d+|['\"][^'\"]*['\"]|\([^)]*\))", it)
    d = dash(m.group(1)) if m else None
    m = re.search(r'\b(?:pt|pointtype)\s+(\d+)', it)
    pt = PT.get(int(m.group(1)), '*') if m else ('*' if w in ('points', 'linespoints') else None)
    m = re.search(r'\b(?:ps|pointsize)\s+([\d.]+)', it)
    ps = float(m.group(1)) if m else 1.0
    return w, c, width, d, pt, ps

def curves(data):
    cs, cur = [], None
    for l in data.split('\n'):
        if re.match(r'# Curve \d+ of', l):
            cur = []; cs.append(cur); continue
        if l.startswith('#') or cur is None: continue
        p = l.split()
        if len(p) >= 3:
            try: cur.append((float(p[0]), float(p[1]), p[-1]))
            except ValueError: cur.append((0, 0, 'u'))
        elif not l.strip() and cur:
            cur.append(None)       # trou (ligne vide)
    return cs

def segments(pts, ylo, yhi):
    segs, seg, prev = [], [], None
    for p in pts:
        if p is None or p[2] == 'u':
            if seg: segs.append(seg)
            seg, prev = [], None; continue
        if prev is not None and prev[2] == 'o' and p[2] == 'o':
            if (prev[1] > yhi and p[1] < ylo) or (prev[1] < ylo and p[1] > yhi):
                segs.append(seg); seg = []
        seg.append(p); prev = p
    if seg: segs.append(seg)
    return [s for s in segs if s]

def clampy(y, ylo, yhi):
    span = yhi - ylo
    return max(ylo - 3 * span, min(yhi + 3 * span, y))

def ticks(spec, lo, hi):
    """retourne options pgfplots pour un axe ('x' ou 'y')"""
    if spec is None: return 'none', None
    if spec == 'auto': return 'auto', None
    s = re.sub(r'\b(font|format|offset)\s+("[^"]*"|\'[^\']*\'|\S+)', '', spec)
    s = re.sub(r'\b(nomirror|mirror|axis|border|out|in|scale\s+[\d.,]+|rotate by -?\d+|textcolor rgb \S+|add)\b', '', s).strip()
    env = {'pi': math.pi, 'sqrt': math.sqrt}
    if s.startswith('('):
        out = []
        for e in split_top(s.strip()[1:-1], ','):
            e = e.strip()
            m = re.match(r'(["\'])(.*?)\1\s*(.*)$', e)
            try:
                if m: out.append((float(eval(m.group(3).replace('**', '**'), env)), m.group(2)))
                else: out.append((float(eval(e, env)), None))
            except Exception: pass
        return 'list', out
    parts = [p for p in s.split(',') if p.strip()]
    try: vals = [float(eval(p, env)) for p in parts]
    except Exception: return 'auto', None
    if len(vals) == 1: return 'step', (vals[0], None, None)
    if len(vals) == 2: return 'step', (vals[1], vals[0], None)
    if len(vals) >= 3: return 'step', (vals[1], vals[0], vals[2])
    return 'auto', None

def axis_ticks(ax, spec, lo, hi, length_cm):
    kind, v = ticks(spec, lo, hi)
    if kind == 'none': return ['%stick=\\empty' % ax], False
    if kind == 'auto': return [], True
    if kind == 'list':
        pos = ','.join(num(p) for p, _ in v)
        o = ['%stick={%s}' % (ax, pos)]
        if any(l is not None for _, l in v):
            o.append('%sticklabels={%s}' % (ax, ','.join('{%s}' % ltx_text(l if l is not None else num(p)) for p, l in v)))
        return o, True
    st, start, end = v
    if st <= 0: return [], True
    a = start if start is not None else math.ceil((lo - 1e-9) / st) * st
    b = end if end is not None else hi
    a = max(a, lo - 1e-9) if start is None else a
    n = int(math.floor((b - a) / st + 1e-6)) + 1
    vals = [a + i * st for i in range(n) if lo - 1e-9 <= a + i * st <= hi + 1e-9]
    if not vals: return ['%stick=\\empty' % ax], False
    maxlab = max(3, int(length_cm / 0.75))
    k = 1
    while len(vals) / k > maxlab: k += 1
    labs = [v for i, v in enumerate(vals) if i % k == 0 or False]
    # garder 0 parmi les étiquettes si possible
    if k > 1 and any(abs(v) < 1e-9 for v in vals):
        i0 = [i for i, v in enumerate(vals) if abs(v) < 1e-9][0]
        labs = [v for i, v in enumerate(vals) if (i - i0) % k == 0]
    o = ['%stick={%s}' % (ax, ','.join(num(x) for x in labs))]
    if k > 1:
        o.append('minor %stick={%s}' % (ax, ','.join(num(x) for x in vals if x not in labs)))
    return o, True

def panel_tex(P, head, data, wcm, hcm):
    xr = re.search(r'set xrange \[ ?([-\d.e+*]+) : ([-\d.e+*]+) ?\]', head)
    yr = re.search(r'set yrange \[ ?([-\d.e+*]+) : ([-\d.e+*]+) ?\]', head)
    cs = curves(data)
    def rng(m, idx):
        if m and '*' not in m.group(1) + m.group(2):
            return float(m.group(1)), float(m.group(2))
        vals = [p[idx] for c in cs for p in c if p and p[2] != 'u']
        if not vals: return (-10.0, 10.0)
        lo, hi = min(vals), max(vals)
        if lo == hi: lo, hi = lo - 1, hi + 1
        return lo, hi
    xlo, xhi = rng(xr, 0); ylo, yhi = rng(yr, 1)
    if xlo > xhi: xlo, xhi = xhi, xlo
    if ylo > yhi: ylo, yhi = yhi, ylo
    opts = ['mmeb', 'scale only axis', 'xmin=%s,xmax=%s,ymin=%s,ymax=%s' % (num(xlo), num(xhi), num(ylo), num(yhi))]
    tx, hasx = axis_ticks('x', P['xtics'], xlo, xhi, wcm)
    ty, hasy = axis_ticks('y', P['ytics'], ylo, yhi, hcm)
    opts += tx + ty
    nothing = not hasx and not hasy and not P['xzero'] and not P['yzero']
    if nothing:
        opts.append('hide axis')
    else:
        xin = ylo <= 0 <= yhi; yin = xlo <= 0 <= xhi
        if not xin or (not P['xzero'] and not hasx): opts.append('axis x line*=%s' % ('bottom' if xin is False or True else 'middle'))
        if not yin or (not P['yzero'] and not hasy): opts.append('axis y line*=left')
        if not P['xzero'] and hasx and not xin: pass
        if P['grid'] and (hasx or hasy): opts.append('grid=both')
        else: opts.append('grid=none')
        if not P['xzero'] and not hasx: opts.append('axis x line=none')
        if not P['yzero'] and not hasy: opts.append('axis y line=none')
        xl = P.get('xlabel'); yl = P.get('ylabel')
        if xl:
            m = re.match(r'(["\'])(.*?)\1', xl); opts.append('xlabel={%s}' % ltx_text(m.group(2)) if m else 'xlabel={}')
        if yl:
            m = re.match(r'(["\'])(.*?)\1', yl); opts.append('ylabel={%s}' % ltx_text(m.group(2)) if m else 'ylabel={}')
        if not xl and not (xin or True): pass
    if P.get('title'):
        m = re.match(r'(["\'])(.*?)\1', P['title'])
        if m: opts.append('title={%s},title style={font=\\footnotesize}' % ltx_text(m.group(2)))
    opts.append('width=%.2fcm,height=%.2fcm' % (wcm, hcm))
    lines = []
    cm = wcm / (xhi - xlo)          # gnuplot : rayon des cercles en unités de l'axe x
    lines += objects(head, False, cm)
    items = plot_items(P['plot'], P['parametric'])
    for k, c in enumerate(cs):
        it = items[k] if k < len(items) else ''
        w, col, width, d, pt, ps = item_style(it, k)
        if w in ('lines', 'linespoints', 'impulses', 'steps', 'filledcurves', 'vectors', 'dots'):
            segs = segments(c, ylo, yhi)
            o = ['color=' + col, 'line width=' + lw(width), 'no marks' if w != 'linespoints' else 'mark=%s,mark size=%.1fpt' % (pt or '*', 1.6 * ps)]
            if d: o.append(d)
            for sg in segs:
                if len(sg) < 2 and w != 'linespoints': continue
                pts = ' '.join('(%s,%s)' % (num(p[0]), num(clampy(p[1], ylo, yhi))) for p in sg)
                lines.append('\\addplot[%s] coordinates {%s};' % (','.join(o), pts))
        elif w == 'points':
            ptsl = [p for p in c if p and p[2] != 'u']
            if not ptsl or pt is None: continue
            o = ['only marks', 'mark=%s' % pt, 'mark size=%.1fpt' % (1.6 * ps), 'color=' + col]
            if pt in ('o', 'square', 'triangle', 'diamond'): o.append('mark options={fill=white,line width=0.8pt}')
            lines.append('\\addplot[%s] coordinates {%s};' % (','.join(o), ' '.join('(%s,%s)' % (num(p[0]), num(p[1])) for p in ptsl)))
    lines += arrows(head)
    lines += objects(head, True, cm)
    lines += labels(head)
    return opts, lines

def render(path, wcm):
    W, H, res, errs = run(path)
    ratio = H / W
    panels = []
    layout = None
    for P, head, data in res:
        layout = P['layout']
        pw, ph = wcm, wcm * ratio
        if P['layout'] and P['layout'] != 'free':
            r, c = P['layout']; pw, ph = wcm / c, wcm * ratio / r
        elif P.get('psize'):
            pw, ph = wcm * P['psize'][0], wcm * ratio * P['psize'][1]
        aw, ah = pw * 0.86, ph * 0.86
        if P['size'] == 'square' or P['size'] == -1:
            s = min(aw, ah); aw = ah = s
        elif isinstance(P['size'], float) and P['size'] > 0:
            ah = aw * P['size']
        opts, lines = panel_tex(P, head, data, aw, ah)
        panels.append(dict(opts=opts, lines=lines, origin=P.get('origin'), pw=pw, ph=ph))
    return dict(panels=panels, layout=layout, wcm=wcm, hcm=wcm * ratio, errs=errs)

def assemble(R, teacher_only=None, student_only=None):
    """teacher_only/student_only : listes (par panneau) d'ensembles de lignes"""
    out = ['\\begin{tikzpicture}']
    lay = R['layout']
    for i, p in enumerate(R['panels']):
        o = list(p['opts'])
        if lay and lay != 'free':
            r, c = lay
            o.append('at={(%.2fcm,%.2fcm)}' % ((i % c) * p['pw'], -(i // c) * p['ph']))
        elif p['origin']:
            o.append('at={(%.2fcm,%.2fcm)}' % (p['origin'][0] * R['wcm'], p['origin'][1] * R['hcm']))
        out.append('\\begin{axis}[%s]' % ','.join(o))
        T = teacher_only[i] if teacher_only else set()
        S = student_only[i] if student_only else []
        buf = []
        def flush():
            if buf:
                out.append('\\ifenseignant'); out.extend(buf); out.append('\\fi'); buf.clear()
        for l in p['lines']:
            if l in T: buf.append(l)
            else:
                flush(); out.append(l)
        flush()
        if S:
            out.append('\\ifenseignant\\else'); out.extend(S); out.append('\\fi')
        out.append('\\end{axis}')
    out.append('\\end{tikzpicture}')
    return '\n'.join(out)

def tikz_shared(path, wcm):
    return assemble(render(path, wcm))

def tikz_solo(path, wcm):
    R = render(path, wcm)
    return assemble(R, teacher_only=[set(p['lines']) for p in R['panels']])

def tikz_pair(blank, sol, wcm):
    Rb, Rs = render(blank, wcm), render(sol, wcm)
    if len(Rb['panels']) != len(Rs['panels']):
        # structures différentes : version élève = vide, version enseignante = solution
        return tikz_solo(sol, wcm)
    T, S = [], []
    for pb, ps in zip(Rb['panels'], Rs['panels']):
        bl = set(pb['lines']); sl = set(ps['lines'])
        T.append(sl - bl)
        S.append([l for l in pb['lines'] if l not in sl])
    return assemble(Rs, T, S)

if __name__ == '__main__':
    import sys
    print(tikz_shared(sys.argv[1], float(sys.argv[2]) if len(sys.argv) > 2 else 7))
