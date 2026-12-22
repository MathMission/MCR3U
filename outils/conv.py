#!/usr/bin/env python3
"""Convertit les documents .rst (solutions, français) du cours g11-math en sources LaTeX
pour le système mmebernatchez (une seule source -> version élève + version enseignante).

Usage : python3 conv.py SRC_COURS DEST_REPO
  SRC_COURS : claudegrab2/g11-math
  DEST_REPO : dépôt MCR3U (uniteN/, graphiques/uniteN/)
"""
import sys, os, re, glob, difflib, shutil
from docutils.core import publish_doctree
from docutils import nodes
from docutils.parsers.rst import roles

# ---------- rôles personnalisés :sol: et :solmath: ----------
def sol_role(name, rawtext, text, lineno, inliner, options={}, content=[]):
    n = nodes.inline(text, text, classes=['solution'])
    return [n], []
def solmath_role(name, rawtext, text, lineno, inliner, options={}, content=[]):
    raw = re.match(r':\w+:`(.*)`$', rawtext, re.S)
    t = raw.group(1) if raw else text
    n = nodes.math(t, t, classes=['solution'])
    return [n], []
roles.register_local_role('sol', sol_role)
roles.register_local_role('solmath', solmath_role)

SRC, DEST = sys.argv[1], sys.argv[2]

UNI = {'√': r'$\surd$', '≤': r'$\le$', '≥': r'$\ge$', '≠': r'$\ne$', '×': r'$\times$', '÷': r'$\div$',
       '−': '-', 'π': r'$\pi$', 'θ': r'$\theta$', '∞': r'$\infty$', '→': r'$\rightarrow$', '±': r'$\pm$',
       '\u00a0': '~', '…': r'\dots{}', '²': r'\textsuperscript{2}', '³': r'\textsuperscript{3}',
       '∈': r'$\in$', 'ℝ': r'$\mathbb{R}$', '≈': r'$\approx$', 'α': r'$\alpha$', 'β': r'$\beta$',
       '∠': r'$\angle$', '△': r'$\triangle$', 'Δ': r'$\Delta$', '½': r'$\frac12$', '°': r'\textdegree{}'}

SUBS = [(r'trigonométriques\s+réciproques', 'trigonométriques inverses'), (r'Identités\s+réciproques', 'Identités inverses'),
        (r'sont\s+les\s+réciproques\s+des\s+rapports', 'sont les inverses des rapports'),
        (r'définition\s+des\s+fonctions\s+réciproques', 'définition des fonctions inverses')]
def esc(t):
    for a, b in SUBS: t = re.sub(a, b, t)
    out = []
    for ch in t:
        if ch in '\\': out.append(r'\textbackslash{}')
        elif ch in '#$%&_{}': out.append('\\' + ch)
        elif ch == '~': out.append(r'\textasciitilde{}')
        elif ch == '^': out.append(r'\textasciicircum{}')
        elif ch in UNI: out.append(UNI[ch])
        else: out.append(ch)
    return ''.join(out)

def fixmath(m):
    m = m.replace('\n', ' ').strip()
    m = m.replace('°', r'^{\circ}').replace('−', '-').replace('π', r'\pi').replace('θ', r'\theta')
    m = m.replace('√', r'\sqrt{}').replace('≤', r'\le ').replace('≥', r'\ge ').replace('×', r'\times ')
    m = re.sub(r'\\text\{([^}]*)\}', lambda x: r'\text{' + x.group(1).replace('°', r'\textdegree{}') + '}', m)
    m = m.replace(r'\$', r'\$')
    return m

def issol(n):
    return 'solution' in n.get('classes', [])

def has_sol(n):
    return any(issol(x) for x in n.findall() if isinstance(x, nodes.Element))

# ---------- images ----------
def img_list(doc):
    return [os.path.basename(n['uri']) for n in doc.findall(nodes.image)]

class Ctx:
    pass

def image_tex(ctx, n, force_teacher=False):
    name = os.path.basename(n['uri']); base = name[:-4]
    sc = n.get('scale', 85) / 100.0
    w = ctx.imgw.get(base, 300)
    wcm = min(16.5, max(3.5, w * sc * 0.0265 * 1.15))
    if getattr(ctx, 'maxw', None): wcm = min(wcm, ctx.maxw)
    width = '%.2fcm' % wcm
    ctx.used.add(base)
    kind = ctx.imgmap.get(name, ('shared', None))
    if kind[0] == 'shared' and not force_teacher:
        return r'\begin{center}\includegraphics[width=%s]{%s}\end{center}' % (width, base)
    if kind[0] == 'pair':
        b = kind[1][:-4]; ctx.used.add(b)
        return r'\begin{center}\imgpaire{%s}{%s}{%s}\end{center}' % (width, b, base)
    return r'\begin{center}\imgsol{%s}{%s}\end{center}' % (width, base)

# ---------- inline ----------
def inl(ctx, n, sol=False):
    if isinstance(n, nodes.Text):
        return esc(n.astext())
    cl = n.__class__.__name__
    s = issol(n) and not sol
    if cl == 'math':
        t = '$' + fixmath(n.astext()) + '$'
        if s:
            return r'\blanc{%.1fem}{%s}' % (max(2.0, min(14, len(n.astext()) * 0.45)), t)
        return t
    if cl == 'inline':
        t = ''.join(inl(ctx, c, sol or s) for c in n.children)
        if s:
            return r'\blanc{%.1fem}{%s}' % (max(2.5, min(30, len(n.astext()) * 0.5)), t)
        return t
    if cl == 'strong':
        return r'\textbf{' + ''.join(inl(ctx, c, sol) for c in n.children) + '}'
    if cl == 'emphasis':
        return r'\emph{' + ''.join(inl(ctx, c, sol) for c in n.children) + '}'
    if cl == 'superscript':
        return r'\textsuperscript{' + ''.join(inl(ctx, c, sol) for c in n.children) + '}'
    if cl == 'reference':
        return r'\href{%s}{%s}' % (n.get('refuri', ''), esc(n.astext()))
    if cl == 'literal':
        return r'\texttt{' + esc(n.astext()) + '}'
    if cl in ('problematic', 'system_message', 'target'):
        return ''
    if cl == 'image':
        return image_tex(ctx, n)
    return ''.join(inl(ctx, c, sol) for c in n.children) if hasattr(n, 'children') else esc(n.astext())

LABEL = re.compile(r'^\s*(\*\*)?((Exemple|Question)\s*\d+\s*:?|\d+\))(\*\*)?')

def para(ctx, n, sol=False):
    t = ''.join(inl(ctx, c, sol) for c in n.children).strip()
    t = re.sub(r'^\\textbf\{((?:Exemple|Question|Défi|Remarque|Attention)[^}]*)\}', r'\\etiq{\1}', t)
    t = re.sub(r'^\\textbf\{(\d+\))\}', r'\\num{\1}', t)
    return t

# ---------- hauteur estimée d'un bloc réponse ----------
def est_height(ctx, items):
    h = 0
    for it in items:
        if isinstance(it, nodes.image):
            w = ctx.imgw.get(os.path.basename(it['uri'])[:-4], 300); hh = ctx.imgh.get(os.path.basename(it['uri'])[:-4], 300)
            sc = it.get('scale', 85) / 100.0
            width = min(16.5, max(3.5, w * sc * 0.0265 * 1.15))
            h += width * hh / w * 28.45 + 10
        elif isinstance(it, nodes.table):
            h += 18 * len(list(it.findall(nodes.row))) + 6
        else:
            txt = it.astext()
            lines = max(1, len(txt) // 85 + 1)
            tall = 1.5 if re.search(r'\\d?frac|\\sqrt|\^\{|\\left', txt) else 1.0
            h += 17 * lines * tall + 4
    return int(h + 6)

# ---------- tableaux ----------
def table(ctx, n, sol=False, scale=0.94):
    s = sol or issol(n)
    tg = next(n.findall(nodes.tgroup))
    cols = [c['colwidth'] for c in tg.children if isinstance(c, nodes.colspec)]
    tot = sum(cols) or 1
    fr = [scale * c / tot for c in cols]
    spec = '|' + '|'.join('>{\\raggedright\\arraybackslash}p{%.3f\\linewidth}' % f for f in fr) + '|'
    rows = []
    for part in tg.children:
        if not isinstance(part, (nodes.thead, nodes.tbody)): continue
        for r in [x for x in part.children if isinstance(x, nodes.row)]:
            cells = []
            for k, e in enumerate(r.children):
                f = fr[min(k, len(fr) - 1)]
                ctx.maxw = f * 17.0 - 0.3
                ps = []
                for c in e.children:
                    if isinstance(c, nodes.paragraph):
                        t = para(ctx, c, True)
                        if s or issol(c): t = r'\rouge{' + t + '}' if t else t
                        ps.append(t)
                    elif isinstance(c, nodes.image):
                        ps.append(image_tex(ctx, c).replace(r'\begin{center}', '').replace(r'\end{center}', ''))
                    elif isinstance(c, nodes.math_block):
                        t = '$\\displaystyle ' + fixmath(c.astext()) + '$'
                        ps.append(r'\rouge{' + t + '}' if (s or issol(c)) else t)
                    elif isinstance(c, nodes.table):
                        ps.append(table(ctx, c, s, 0.85).replace(r'\begin{center}', '').replace(r'\end{center}', ''))
                    else:
                        ps.append(blocks(ctx, [c], s))
                ctx.maxw = None
                cell = r'\par '.join(p for p in ps if p)
                if isinstance(part, nodes.thead): cell = r'\textbf{' + cell + '}' if cell else cell
                cells.append(cell if cell else r'\rule{0pt}{14pt}')
            row = ' & '.join(cells) + r' \\\hline'
            if isinstance(part, nodes.thead): row = r'\rowcolor{papier}' + row
            rows.append(row)
    return '\\begin{center}\\renewcommand{\\arraystretch}{1.35}\\begin{tabular}{%s}\\hline\n%s\n\\end{tabular}\\end{center}' % (spec, '\n'.join(rows))

# ---------- blocs ----------
def blocks(ctx, children, sol=False):
    out = []
    group = []
    def flush():
        if group:
            body = '\\par\n'.join(block(ctx, g, True) for g in group)
            out.append(r'\rep{%dpt}{%s}' % (est_height(ctx, group), body))
            group.clear()
    for c in children:
        if isinstance(c, nodes.image):
            solblock = (not sol) and ctx.imgmap.get(os.path.basename(c['uri']), ('shared',))[0] == 'solo'
        else:
            solblock = (not sol) and isinstance(c, (nodes.paragraph, nodes.math_block, nodes.bullet_list)) and issol(c)
        if solblock:
            group.append(c); continue
        flush()
        t = block(ctx, c, sol)
        if t: out.append(t)
    flush()
    return '\n\n'.join(out)

def block(ctx, n, sol=False):
    cl = n.__class__.__name__
    if cl in ('substitution_definition', 'footer', 'docinfo', 'decoration', 'target', 'comment', 'system_message', 'field_list', 'title', 'transition'):
        return ''
    if cl == 'paragraph':
        t = para(ctx, n, sol)
        if t.startswith('Ce document a été composé') or 'jensenmath' in t:
            return ''
        if 'keepwithnext' in n.get('classes', []):
            t = r'\Needspace{5\baselineskip}' + t
        return t
    if cl == 'math_block':
        return r'\[' + fixmath(n.astext()) + r'\]'
    if cl == 'image':
        return image_tex(ctx, n, force_teacher=sol and False)
    if cl == 'table':
        return table(ctx, n, sol)
    if cl == 'container':
        inner = blocks(ctx, n.children, sol)
        return r'\Needspace{12\baselineskip}' + '\n' + inner
    if cl == 'section':
        title = ''.join(inl(ctx, c) for c in n[0].children) if isinstance(n[0], nodes.title) else ''
        m = re.match(r'Partie\s+(\w+)\s*[:–-]\s*(.*)', title, re.S) if title else None
        head = (r'\partie{%s}{%s}' % (m.group(1), m.group(2)[:1].upper() + m.group(2)[1:])) if m else (r'\soustitre{%s}' % title)
        return head + '\n\n' + blocks(ctx, n.children[1:], sol)
    if cl in ('bullet_list', 'enumerated_list'):
        env = 'itemize' if cl == 'bullet_list' else 'enumerate'
        items = []
        for li in n.children:
            items.append(r'\item ' + blocks(ctx, li.children, sol or issol(n)))
        t = '\\begin{%s}[leftmargin=18pt,itemsep=2pt]\n%s\n\\end{%s}' % (env, '\n'.join(items), env)
        return t
    if cl == 'block_quote':
        return r'\begin{quote}' + blocks(ctx, n.children, sol) + r'\end{quote}'
    if cl == 'line_block':
        return r'\par '.join(esc(x.astext()) for x in n.children)
    if hasattr(n, 'children'):
        return blocks(ctx, n.children, sol)
    return esc(n.astext())

# ---------- titres ----------
UNITES = {'1': 'Les fonctions', '2': 'Les expressions rationnelles', '3': 'Les transformations de fonctions',
          '4': 'Les fonctions exponentielles', '5': 'La trigonométrie', '6': 'Les fonctions sinusoïdales', '7': 'Les fonctions discrètes'}
TITRES = {
 '1.1': "Les fonctions, le domaine et l'image", '1.2': 'La notation fonctionnelle',
 '1.3': "Le maximum ou le minimum d'une fonction du second degré", '1.4': 'Les radicaux',
 '1.5': 'Résoudre des équations du second degré par factorisation',
 '1.6': 'Résoudre des équations du second degré à l’aide de la formule quadratique',
 '1.7': 'Les systèmes linéaires-quadratiques',
 '2.1': 'Révision des fractions et des exposants', '2.2': 'Les exposants rationnels',
 '2.3': 'Simplifier, multiplier et diviser des expressions rationnelles', '2.4': 'Additionner et soustraire des expressions rationnelles',
 '3.1': 'Introduction aux transformations', '3.2': 'Les transformations des fonctions du second degré',
 '3.3': 'Les transformations de la fonction racine carrée', '3.4': 'Les transformations de la fonction inverse',
 '3.5': "La réciproque d'une fonction",
 '4.1': 'La croissance exponentielle', '4.2': 'La décroissance exponentielle', '4.3': "L'intérêt composé et la valeur initiale",
 '4.4': 'Les propriétés des fonctions exponentielles', '4.5': 'Les transformations des fonctions exponentielles',
 '5.1': 'Révision de la trigonométrie et angles particuliers', '5.2': 'Les rapports trigonométriques des angles de 0° à 360°',
 '5.3': 'Résoudre des équations trigonométriques', '5.4': 'Les rapports trigonométriques inverses',
 '5.5': 'Problèmes en deux et en trois dimensions', '5.6': 'Le cas ambigu de la loi des sinus', '5.7': 'Les identités trigonométriques',
 '6.1': 'Modéliser un phénomène périodique', '6.2': 'Les graphiques des fonctions sinus et cosinus',
 '6.3': 'Les transformations des fonctions sinus et cosinus (partie 1)', '6.4': 'Les transformations des fonctions sinus et cosinus (partie 2)',
 '6.5': 'Les applications des fonctions sinusoïdales (partie 1)', '6.6': 'Les applications des fonctions sinusoïdales (partie 2)',
 '7.1': 'Les suites arithmétiques et géométriques', '7.2': 'Les séries arithmétiques et géométriques',
 '7.3': 'Les suites arithmétiques et géométriques (partie 2)', '7.4': 'Les séries arithmétiques et géométriques (partie 2)',
 '7.5': 'Les définitions par récurrence', '7.6': 'Le triangle de Pascal'}
def clean_title(t):
    t = re.sub(r'\s*avec solutions\s*$', '', t).strip()
    t = re.sub(r'^\d+\.\d+\s*', '', t)
    t = re.sub(r'^Leçon (sur (les |la |le |l\'|l’)?|d\'introduction aux )', lambda m: 'Introduction aux ' if 'introduction' in m.group(0) else '', t)
    t = re.sub(r'^Fiche d\'exercices (sur (les |la |le |l\'|l’)?)?', '', t)
    t = re.sub(r'\s*Leçon\s*$', '', t)
    t = re.sub(r'\s*Fiche d\'exercices\s*$', '', t)
    return t[:1].upper() + t[1:]

def gp_size(path):
    s = open(path).read()
    m = re.search(r'size\s+(\d+)\s*,\s*(\d+)', s)
    return (int(m.group(1)), int(m.group(2))) if m else (400, 300)

def convert(solf, outf, num, typedoc, titre, unitdir):
    blankf = solf.replace('-solutions-fr.rst', '-fr.rst')
    ctx = Ctx(); ctx.used = set()
    opts = {'report_level': 5, 'halt_level': 5}
    dsol = publish_doctree(open(solf).read(), settings_overrides=opts)
    dbl = publish_doctree(open(blankf).read(), settings_overrides=opts) if os.path.exists(blankf) else dsol
    si, bi = img_list(dsol), img_list(dbl)
    ctx.imgmap = {}
    key = lambda x: re.sub(r'-(blank|solution|fr)', '', x[:-4])
    bk = {}
    for x in bi: bk.setdefault(key(x), x)
    for x in si:
        if x in bi: ctx.imgmap[x] = ('shared', None)
        elif key(x) in bk: ctx.imgmap[x] = ('pair', bk[key(x)])
        else: ctx.imgmap[x] = ('solo', None)
    ctx.imgw, ctx.imgh = {}, {}
    for name in set(si) | set(bi):
        b = name[:-4]
        gp = glob.glob(os.path.join(SRC, '*-gp', b + '.gp'))
        if gp:
            ctx.imgw[b], ctx.imgh[b] = gp_size(gp[0])
    body = blocks(ctx, dsol.children)
    tex = [r'\documentclass{mmebernatchez}',
           r'\lecon{%s}\titrelecon{%s}\typedoc{%s}\credit{Kyle Jensen (jensenmath.ca)}' % (num, esc(titre), typedoc),
           r'\graphicspath{{./}{graphiques/%s/}}' % unitdir,
           r'\begin{document}', '', body, '', r'\end{document}', '']
    s = '\n'.join(tex)
    s = re.sub(r'\n{3,}', '\n\n', s)
    open(outf, 'w').write(s)
    return ctx.used

if __name__ == '__main__':
    allused = {}
    for d in sorted(glob.glob(os.path.join(SRC, '*-rst'))):
        tag = os.path.basename(d)[2:-4]      # u1 .. u7, fc
        unit = 'examen' if tag == 'fc' else 'unite' + tag[1:]
        os.makedirs(os.path.join(DEST, unit), exist_ok=True)
        for f in sorted(glob.glob(os.path.join(d, '*-solutions-fr.rst'))):
            b = os.path.basename(f)[:-len('-solutions-fr.rst')]
            title = open(f).readline().strip()
            m = re.match(r'ma(u\d|fc)(lesson|worksheet|review|examreview|practice)(\d\d)(-\d)?', b)
            kind, nn, sub = m.group(2), int(m.group(3)), m.group(4)
            if tag == 'fc':
                if kind == 'review': num, kd, td, tt = 'R%d' % nn, 'revision', 'Révision d\'examen', 'Unité %d — %s' % (nn, UNITES[str(nn)].replace('Les ', 'les ').replace('La ', 'la '))
                elif kind == 'examreview': num, kd, td, tt = 'RX', 'revision', 'Révision d\'examen', 'Unités 1 à 7'
                else: num, kd, td, tt = 'EB', 'examenblanc', 'Examen blanc', 'Cours complet'
            else:
                u = tag[1:]
                if kind == 'lesson': num, kd, td = '%s.%d' % (u, nn), 'notes', 'Notes de cours'
                elif kind == 'worksheet':
                    num, kd, td = '%s.%d' % (u, nn) + ({'-1': 'A', '-2': 'B'}.get(sub, '')), 'devoir', 'Devoir'
                else: num, kd, td = '%s.R' % u, 'revision', 'Révision'
                tt = TITRES.get(num.rstrip('AB'), UNITES.get(u, '')) if kind != 'review' else UNITES[u]
            out = os.path.join(DEST, unit, '%s_%s.tex' % (num, kd))
            used = convert(f, out, num if tag != 'fc' else ('Révision' if kd == 'revision' else 'Examen blanc'), td, tt, unit)
            allused.setdefault(unit, set()).update(used)
            print(out, '|', tt)
    # copie des scripts gnuplot utilisés
    for unit, used in allused.items():
        gdir = os.path.join(DEST, 'graphiques', unit); os.makedirs(gdir, exist_ok=True)
        for b in used:
            gp = glob.glob(os.path.join(SRC, '*-gp', b + '.gp'))
            if not gp: print('GP MANQUANT', b); continue
            s = open(gp[0]).read()
            s = re.sub(r"set output .*", "set output '%s.pdf'" % b, s)
            s = re.sub(r'set terminal pngcairo size (\d+)\s*,\s*(\d+)\s*font\s*",(\d+)"',
                       lambda m: 'set terminal pdfcairo size %.2fin,%.2fin font "Atkinson Hyperlegible,%s" fontscale 1.25 linewidth 1.5' % (int(m.group(1))/96, int(m.group(2))/96, m.group(3)), s)
            s = s.replace("rgb 'red'", "rgb '#C62828'").replace('rgb "red"', "rgb '#C62828'")
            open(os.path.join(gdir, b + '.gp'), 'w').write(s)
