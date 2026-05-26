<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>EasySoft MacroLearn — Plateforme Interactive de Macroéconomie</title>
    <style>
        :root{--bg1:#111827;--bg2:#312e81;--glass:rgba(255,255,255,.09);--glass2:rgba(255,255,255,.14);--txt:#fff;--muted:rgba(255,255,255,.78);--violet:#8b5cf6;--cyan:#22d3ee;--green:#22c55e;--red:#fb7185;--amber:#f59e0b;--line:rgba(255,255,255,.16)}
        *{box-sizing:border-box}body{margin:0;font-family:Inter,Segoe UI,Arial,sans-serif;background:radial-gradient(circle at top left,#4f46e5 0,#111827 35%,#0f172a 100%);color:var(--txt);line-height:1.55}.wrap{width:min(1220px,94vw);margin:auto}header{padding:34px 0 18px;text-align:center}h1{margin:0;font-size:clamp(1.8rem,4vw,3.1rem)}.lead{max-width:960px;margin:10px auto;color:var(--muted)}.tabs{display:flex;gap:10px;flex-wrap:wrap;justify-content:center;margin:18px 0}.tab,.btn{border:1px solid var(--line);background:rgba(255,255,255,.1);color:#fff;border-radius:999px;padding:10px 15px;font-weight:800;cursor:pointer}.tab.active,.btn.primary{background:linear-gradient(135deg,var(--violet),#6366f1);box-shadow:0 10px 28px rgba(99,102,241,.35)}.panel{display:none}.panel.active{display:block}.card{background:var(--glass);border:1px solid var(--line);border-radius:24px;padding:22px;box-shadow:0 20px 55px rgba(0,0,0,.28);backdrop-filter:blur(12px);margin:18px 0}.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(250px,1fr));gap:16px}.chapter{cursor:pointer;border-left:5px solid var(--cyan);transition:.2s}.chapter:hover{transform:translateY(-3px);background:var(--glass2)}h2,h3{margin-top:0}.muted{color:var(--muted)}label{font-weight:800;display:block;margin-bottom:8px}select,input,textarea{width:100%;padding:12px;border-radius:13px;border:1px solid var(--line);background:rgba(255,255,255,.12);color:#fff;font-size:1rem}option{color:#111}.row{display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:12px;align-items:end}.question{background:rgba(255,255,255,.065);border:1px solid var(--line);border-left:5px solid var(--violet);border-radius:18px;padding:18px;margin:16px 0}.qtop{display:flex;gap:10px;align-items:flex-start}.badge{font-size:.78rem;white-space:nowrap;background:rgba(34,211,238,.16);border:1px solid rgba(34,211,238,.35);padding:4px 8px;border-radius:999px}.result{display:none;background:rgba(0,0,0,.28);border-radius:18px;padding:18px;margin-top:16px}.good{color:var(--green);font-weight:900}.bad{color:var(--red);font-weight:900}.warn{color:var(--amber);font-weight:900}.custom-table{width:100%;border-collapse:separate;border-spacing:0;margin:14px 0;border-radius:16px;overflow:hidden;border:1px solid var(--line);background:rgba(15,23,42,.5)}.custom-table th{background:linear-gradient(135deg,rgba(139,92,246,.75),rgba(34,211,238,.55));padding:11px}.custom-table td{padding:10px;text-align:center;border-top:1px solid var(--line);border-right:1px solid var(--line)}.custom-table td:last-child{border-right:0}.custom-table tr:nth-child(even) td{background:rgba(255,255,255,.045)}.cell-in{width:95px;min-width:80px;text-align:center;padding:8px!important}.schema{background:rgba(0,0,0,.18);border:1px solid var(--line);border-radius:18px;padding:14px;margin:14px 0;text-align:center}svg{max-width:100%;height:auto}.actions{display:flex;gap:10px;flex-wrap:wrap;margin-top:14px}.progress{height:12px;background:rgba(255,255,255,.12);border-radius:99px;overflow:hidden}.bar{height:100%;width:0;background:linear-gradient(90deg,var(--red),var(--amber),var(--green));transition:.3s}.scenario{background:rgba(255,255,255,.07);border-left:5px solid var(--cyan);border-radius:18px;padding:18px;min-height:110px}.pill{display:inline-block;padding:5px 9px;border-radius:999px;border:1px solid var(--line);background:rgba(255,255,255,.08);margin:3px}.printOnly{display:none}@media print{body{background:#fff;color:#111}.tabs,.actions,.noPrint{display:none!important}.panel{display:block}.card,.question{box-shadow:none;background:#fff;color:#111;border:1px solid #ccc}.custom-table{color:#111;background:#fff}.custom-table th{background:#ddd;color:#111}input,select,textarea{background:#fff;color:#111;border:1px solid #999}.printOnly{display:block}}
    </style>
</head>
<body>
<header class="wrap">
    <h1>📘 EasySoft MacroLearn</h1>

    <p class="subtitle">
        Plateforme interactive de macroéconomie développée pour l’apprentissage,
        l’évaluation et la simulation des mécanismes économiques modernes.
    </p>
</header>
<main class="wrap">
    <nav class="tabs noPrint">
        <button class="tab active" onclick="show('home',this)">Accueil</button><button class="tab" onclick="show('quiz',this)">Exercices par chapitre</button><button class="tab" onclick="show('tables',this)">Tableaux customisés</button><button class="tab" onclick="show('multi',this)">Multiplicateur</button><button class="tab" onclick="show('game',this)">Jeu sérieux</button><button class="tab" onclick="show('export',this)">Export</button>
    </nav>

    <section id="home" class="panel active">
        <div class="card"><h2>Structure</h2><p class="muted">Les questions reprennent les exercices du fascicule : chap. 11 à 16, avec les tableaux transformés en activités interactives.</p><div class="grid" id="homeChapters"></div></div>
    </section>

    <section id="quiz" class="panel">
        <div class="card"><h2>Exercices par chapitre</h2><div class="row noPrint"><div><label>Chapitre</label><select id="chapterSelect" onchange="renderQuiz()"></select></div><div><label>Mode</label><select id="modeSelect" onchange="renderQuiz()"><option value="all">Tout</option><option value="qcm">QCM</option><option value="num">Calculs</option><option value="open">Questions ouvertes</option></select></div><button class="btn primary" onclick="correctQuiz()">Corriger</button><button class="btn" onclick="renderQuiz()">Réinitialiser</button></div><div id="quizArea"></div><div id="quizResult" class="result"></div></div>
    </section>

    <section id="tables" class="panel">
        <div class="card"><h2>Tableaux interactifs customisés</h2><p class="muted">Tableaux inspirés directement des exercices : consommation/épargne, PIB prix courants/constants, investissement/COR et monnaie.</p><div class="tabs noPrint"><button class="tab active" onclick="showTable('t12',this)">Chap.12 C/E</button><button class="tab" onclick="showTable('t11',this)">Chap.11 PIB</button><button class="tab" onclick="showTable('t13',this)">Chap.13 COR</button><button class="tab" onclick="showTable('t16',this)">Chap.16 Monnaie</button></div><div id="tableArea"></div><div id="tableResult" class="result"></div></div>
    </section>

    <section id="multi" class="panel">
        <div class="card"><h2>Simulateur du multiplicateur keynésien</h2><p class="muted">Modèles du chap. 14 et 15 : Y = C + I, puis Y = C + I + G avec fiscalité. Teste les effets de ΔI, ΔG et ΔT.</p><div class="row"><div><label>C0</label><input id="mC0" type="number" value="40"></div><div><label>PmC c</label><input id="mc" type="number" value="0.8" step="0.01"></div><div><label>I0</label><input id="mI" type="number" value="200"></div><div><label>G0</label><input id="mG" type="number" value="0"></div><div><label>T0</label><input id="mT" type="number" value="0"></div><div><label>t proportionnel</label><input id="mt" type="number" value="0" step="0.01"></div><div><label>Δ dépense autonome</label><input id="mdA" type="number" value="100"></div><button class="btn primary" onclick="simulateMultiplier()">Simuler</button></div><div id="multiResult" class="result"></div><div class="schema"><svg id="multiSvg" width="760" height="430" viewBox="0 0 760 430"></svg></div></div>
    </section>

    <section id="game" class="panel">
        <div class="card"><h2>Jeu sérieux : arbitrer inflation, chômage et budget</h2><div class="grid"><div class="card"><h3>Tableau de bord</h3><p>Y* : <strong id="gY"></strong> / YPE : <strong>3000</strong></p><p>Inflation : <strong id="gInf"></strong></p><p>Chômage : <strong id="gU"></strong></p><p>Solde budgétaire : <strong id="gSB"></strong></p><div class="progress"><div id="gBar" class="bar"></div></div></div><div class="card"><h3>Décisions</h3><div class="actions"><button class="btn primary" onclick="policy('Gup')">↑ G</button><button class="btn" onclick="policy('Gdown')">↓ G</button><button class="btn primary" onclick="policy('Tdown')">↓ T</button><button class="btn" onclick="policy('Tup')">↑ T</button><button class="btn primary" onclick="policy('train')">Former / reconvertir</button><button class="btn" onclick="resetGame()">Reset</button></div></div></div><div id="gameText" class="scenario"></div></div>
    </section>

    <section id="export" class="panel">
        <div class="card"><h2>Export Moodle / Canvas / PDF</h2><p>Export limité aux questions QCM et numériques autocorrigées. Les questions ouvertes sont conservées dans le JSON et la version PDF.</p><div class="actions noPrint"><button class="btn primary" onclick="downloadMoodleXML()">Moodle XML</button><button class="btn primary" onclick="downloadCanvasCSV()">Canvas CSV</button><button class="btn" onclick="downloadJSON()">Banque JSON</button><button class="btn" onclick="window.print()">PDF / Imprimer</button></div><div id="exportInfo" class="result"></div></div>
    </section>
</main>
<script>
    const chapters={
        11:{title:'Chapitre 11 – Comptabilité nationale : PIB',desc:'Flux/stocks, VA, amortissement, optiques, prix courants/constants.',questions:[
                {type:'open',src:'Ex.1.1',q:'Définissez les concepts de variables de flux et de variables de stocks. Citez des exemples.',e:'Flux : mesuré sur une période, ex. revenu annuel, investissement annuel. Stock : mesuré à un moment donné, ex. patrimoine, stock de capital.'},
                {type:'open',src:'Ex.1.2',q:'Définissez les consommations intermédiaires et la formation intérieure brute de capital.',e:'CI : biens/services détruits ou transformés dans la production. FIBK/I brut : actifs produits utilisés plus d’un an.'},
                {type:'open',src:'Ex.1.3',q:'Expliquez investissement brut, investissement net et investissement de remplacement et leur effet sur K.',e:'I brut = I net + amortissement. I net augmente K. I de remplacement maintient K en compensant l’usure.'},
                {type:'qcm',src:'Ex.1.4',q:'Si le stock de capital reste constant durant la période, que vaut l’investissement net ?',a:['0','Égal au PIB','Égal au stock de capital'],c:0,e:'Stock de capital constant → ΔK = I net = 0.'},
                {type:'num',src:'Ex.1.6a',q:'Stock de capital = 250, durée de vie = 10 ans. Calcule l’amortissement annuel.',c:'25',e:'Amortissement linéaire = 250/10 = 25.'},
                {type:'num',src:'Ex.1.6b',q:'PIB=100, I brut=30, amortissement=25. Calcule l’investissement net.',c:'5',e:'I net = I brut − amortissement = 30 − 25 = 5.'},
                {type:'num',src:'Ex.1.6c',q:'PIB=100 et amortissement=25. Calcule le produit intérieur net.',c:'75',e:'PIN = PIB − consommation de capital fixe = 75.'},
                {type:'num',src:'Ex.1.7',q:'Une firme investit 150 et l’amortissement vaut 100. Calcule l’investissement net.',c:'50',e:'I net = 150 − 100 = 50 ; le stock de capital augmente de 50.'},
                {type:'open',src:'Ex.1.8',q:'Définissez la valeur ajoutée brute puis la valeur ajoutée nette.',e:'VAB = production − consommations intermédiaires. VAN = VAB − consommation de capital fixe.'},
                {type:'qcm',src:'Ex.1.9',q:'Le PIB défini comme somme des valeurs ajoutées relève de quelle optique ?',a:['Optique production','Optique revenu','Optique dépense'],c:0,e:'La somme des valeurs ajoutées correspond à l’optique production.'},
                {type:'open',src:'Ex.1.10',q:'Définissez le revenu disponible et l’épargne des ménages.',e:'Revenu disponible : revenu après redistribution disponible pour consommer/épargner. Épargne = Yd − C.'},
                {type:'qcm',src:'Ex.1.11',q:'L’épargne d’un ménage est une variable de :',a:['Flux','Stock','Prix'],c:0,e:'Elle est mesurée sur une période.'},
                {type:'num',src:'Ex.1.12a',q:'PIB=6820, C=3950, G=1870, X−M=-220. Calcule I brut.',c:'1220',e:'I = 6820 − 3950 − 1870 − (−220) = 1220.'},
                {type:'num',src:'Ex.1.12b',q:'I brut=1220 et amortissement=1030. Calcule I net.',c:'190',e:'I net = 1220 − 1030 = 190.'},
                {type:'num',src:'Ex.1.13a',q:'Épargne=1510 et revenu disponible=7930. Calcule la consommation privée.',c:'6420',e:'C = Yd − E = 7930 − 1510 = 6420.'},
                {type:'num',src:'Ex.1.13b',q:'PIB=9420, C=6420, I=1850, X−M=280. Calcule G.',c:'870',e:'G = 9420 − 6420 − 1850 − 280 = 870.'},
                {type:'num',src:'Ex.1.14a',q:'PIB=10130, G=2940, I=2240, X−M=-410. Calcule C.',c:'5360',e:'C = 10130 − 2940 − 2240 − (−410)=5360.'},
                {type:'num',src:'Ex.1.14b',q:'Yd=7290 et C=5360. Calcule l’épargne des ménages.',c:'1930',e:'E=Yd−C=1930.'},
                {type:'num',src:'Ex.1.15a',q:'PIB=10000, rémunérations=6000. Sans impôts nets indiqués, calcule l’EBE simplifié.',c:'4000',e:'EBE simplifié = PIB − rémunérations = 4000.'},
                {type:'num',src:'Ex.1.15b',q:'EBE=4000 et consommation de capital fixe=500. Calcule ENE.',c:'3500',e:'ENE=EBE−amortissement=3500.'},
                {type:'num',src:'Ex.2.1',q:'PIB constant passe de 300 à 400. Calcule la croissance réelle en %.',c:'33.33',e:'(400−300)/300×100 = 33,33%.'},
                {type:'num',src:'Ex.2.1',q:'PIB courant passe de 300 à 450. Calcule la croissance nominale en %.',c:'50',e:'(450−300)/300×100 = 50%.'},
                {type:'num',src:'Ex.2.2a',q:'PIB courant t1=240, PIB constant t1=150. Calcule l’indice des prix t1.',c:'160',e:'240/150×100=160.'},
                {type:'num',src:'Ex.2.2b',q:'PIB courant t2=300, PIB constant t2=200. Calcule l’indice des prix t2.',c:'150',e:'300/200×100=150.'},
                {type:'open',src:'Ex.3.1',q:'Comment le PIB traite-t-il les activités ménagères non rémunérées, les dégradations environnementales, la production non marchande et l’autoconsommation agricole ?',e:'Activités ménagères non rémunérées généralement exclues ; dégradations environnementales mal intégrées ; production non marchande évaluée par les coûts ; autoconsommation agricole peut être estimée.'}
            ]},
        12:{title:'Chapitre 12 – Consommation et épargne',desc:'C=50+0,75Yd, PmC/PmE, PMC/PME, désépargne.',questions:[
                {type:'num',src:'Ex.1.1',q:'Avec C=50+0,75Yd et Yd=1000, calcule C.',c:'800',e:'C=50+0,75×1000=800.'},
                {type:'num',src:'Ex.1.1',q:'Avec Yd=1000 et C=800, calcule E.',c:'200',e:'E=Yd−C=200.'},
                {type:'num',src:'Ex.1.1',q:'Avec C=50+0,75Yd, quelle est la PmC ?',c:'0.75',e:'La PmC est la pente de la fonction de consommation.'},
                {type:'num',src:'Ex.1.1',q:'Avec PmC=0,75, calcule la PmE.',c:'0.25',e:'PmE=1−PmC=0,25.'},
                {type:'qcm',src:'Ex.1.2',q:'Si la fonction de consommation se confond avec la droite à 45°, alors :',a:['L’épargne est nulle','L’épargne est toujours positive','La consommation est nulle'],c:0,e:'Sur la droite à 45°, C=Yd donc E=0.'},
                {type:'qcm',src:'Ex.1.3',q:'La pente de C=C0+cYd représente :',a:['La consommation autonome','La propension marginale à consommer','La propension moyenne à consommer'],c:1,e:'c = ΔC/ΔYd.'},
                {type:'qcm',src:'Ex.1.4',q:'Une PmC décroissante signifie que :',a:['Plus le revenu est élevé, moins la part d’un euro supplémentaire consommée est importante','La consommation totale diminue','PmC+PmE<1'],c:0,e:'La part marginale consommée diminue quand le revenu augmente.'},
                {type:'qcm',src:'Ex.1.5',q:'Si C=50+0,80Yd, la bonne proposition est :',a:['PmC=50','PmC=0,2','PmE=0,2'],c:2,e:'PmC=0,8 donc PmE=0,2.'},
                {type:'qcm',src:'Ex.1.6',q:'Si C est linéaire avec C0 positif, alors :',a:['PmC constante et PMC diminue avec Yd','PmC et PMC augmentent','PmC et PMC diminuent'],c:0,e:'C/Yd = C0/Yd + c diminue lorsque Yd augmente.'},
                {type:'open',src:'Ex.1.7',q:'Quand dira-t-on qu’un ménage désépargne ?',e:'Lorsqu’il consomme plus que son revenu disponible : C>Yd, donc E<0.'},
                {type:'open',src:'Ex.1.8',q:'Pour quelle fonction PMC et PmC sont-elles toujours égales ?',e:'Pour une fonction linéaire passant par l’origine : C=cYd, car C/Yd=c et ΔC/ΔYd=c.'},
                {type:'num',src:'Ex.1.9a',q:'Yd passe de 7500 à 8000 et C augmente de 400. Calcule ΔE.',c:'100',e:'ΔYd=500 ; ΔE=ΔYd−ΔC=500−400=100.'},
                {type:'num',src:'Ex.1.9b',q:'Au départ Yd=7500 et C=8500. Après hausse, Yd=8000 et C=8900. Calcule E finale.',c:'-900',e:'E finale=8000−8900=-900.'},
                {type:'num',src:'Ex.1.9c',q:'Yd augmente de 500 et C augmente de 400. Calcule PmC.',c:'0.8',e:'PmC=400/500=0,8.'},
                {type:'num',src:'Ex.1.9c',q:'Yd augmente de 500 et E augmente de 100. Calcule PmE.',c:'0.2',e:'PmE=100/500=0,2.'},
                {type:'num',src:'Ex.1.10',q:'C passe de 800 à 1000 quand Yd passe de 1000 à 1500. Calcule PmE.',c:'0.6',e:'PmC=200/500=0,4 donc PmE=0,6.'}
            ]},
        13:{title:'Chapitre 13 – Dépenses d’investissement',desc:'Valeur actualisée, décision d’investir, COR, accélérateur.',questions:[
                {type:'num',src:'Ex.1.1 Projet A',q:'Projet A : R1=1650, R2=2420, R3=2662, r=10%. Calcule la valeur actualisée arrondie.',c:'5500',e:'1650/1,1 + 2420/1,1² + 2662/1,1³ = 1500+2000+2000=5500.'},
                {type:'qcm',src:'Ex.1.1 Projet A',q:'Projet A coûte 5000 et sa VA est 5500. Décision ?',a:['Investir','Ne pas investir','Impossible à dire'],c:0,e:'VA ≥ coût, donc investissement réalisé.'},
                {type:'num',src:'Ex.1.1 Projet B',q:'Projet B : R1=2200, R2=1815, R3=1331, r=10%. Calcule la valeur actualisée.',c:'4500',e:'2200/1,1 + 1815/1,1² + 1331/1,1³ = 2000+1500+1000=4500.'},
                {type:'qcm',src:'Ex.1.1 Projet B',q:'Projet B coûte 5000 et sa VA est 4500. Décision ?',a:['Investir','Ne pas investir','Investir seulement si le COR baisse'],c:1,e:'VA < coût, donc placement bancaire préféré.'},
                {type:'num',src:'Ex.1.2a',q:'Valeur actualisée de 1000€ dans 5 ans avec r=8%. Arrondis à l’unité.',c:'681',e:'1000/(1,08)^5 ≈ 681.'},
                {type:'qcm',src:'Ex.1.2b',q:'Pour 1000€ dans 5 ans à 8%, on préférera aujourd’hui :',a:['600€','691€','710€'],c:1,e:'La VA ≈681 ; 691 est supérieur à la VA, donc préférable.'},
                {type:'qcm',src:'Ex.1.2c',q:'Si le taux d’intérêt passe de 8% à 4%, la valeur actualisée :',a:['Augmente','Diminue','Reste identique'],c:0,e:'Un taux plus faible actualise moins fortement.'},
                {type:'qcm',src:'Ex.1.2d',q:'Si 1000€ sont perçus dans 3 ans plutôt que 5 ans, la VA :',a:['Augmente','Diminue','Devient nulle'],c:0,e:'Plus l’échéance est proche, plus la VA est élevée.'},
                {type:'num',src:'Ex.2.1a',q:'COR=4 et K=1000. Calcule Y.',c:'250',e:'k=K/Y donc Y=K/k=250.'},
                {type:'num',src:'Ex.2.1b',q:'COR=4, K initial=1000, I net=100. Calcule le nouveau Y.',c:'275',e:'K nouveau=1100 ; Y=1100/4=275.'},
                {type:'num',src:'Ex.2.2',q:'Y=1200, COR=5. Si Y augmente de 4%, calcule ΔY.',c:'48',e:'4% de 1200 = 48.'},
                {type:'num',src:'Ex.2.2',q:'ΔY=48 et COR=5. Calcule l’investissement net nécessaire.',c:'240',e:'ΔK=k×ΔY=5×48=240.'},
                {type:'num',src:'Ex.2.2',q:'Y=1200, COR=5, durée de vie K=20 ans. Calcule amortissement.',c:'300',e:'K=5×1200=6000 ; amortissement=6000/20=300.'},
                {type:'num',src:'Ex.2.2',q:'I net=240 et amortissement=300. Calcule I brut.',c:'540',e:'I brut=I net+amortissement=540.'},
                {type:'num',src:'Ex.2.3a',q:'Y passe de 800 à 820, COR=4. Calcule I net.',c:'80',e:'ΔY=20 ; I net=ΔK=4×20=80.'},
                {type:'num',src:'Ex.2.3b',q:'Y=800, COR=4, durée de vie=10. Calcule I brut si I net=80.',c:'400',e:'K=3200 ; amortissement=320 ; I brut=80+320=400.'},
                {type:'num',src:'Ex.2.4a',q:'COR=5, Y passe de 100 à 102. Calcule I net.',c:'10',e:'ΔY=2 ; I net=5×2=10.'},
                {type:'num',src:'Ex.2.4b',q:'COR=5, Y=100, durée de vie=10. Calcule I brut avec I net=10.',c:'60',e:'K=500 ; amortissement=50 ; I brut=60.'}
            ]},
        14:{title:'Chapitre 14 – Y* et multiplicateur',desc:'Y=C+I, E=I, expansion/contraction, écarts.',questions:[
                {type:'qcm',src:'Ex.1.1',q:'Une économie fermée sans État est en équilibre quand :',a:['La consommation dépasse l’épargne','La demande globale de biens et services est égale à la production','La demande globale est égale à E+I'],c:1,e:'Équilibre : Y = C + I.'},
                {type:'qcm',src:'Ex.1.2a',q:'Si les ménages épargnent plus que ce que les entreprises veulent investir, le revenu national :',a:['Diminue / contraction','Augmente / expansion','Reste inchangé'],c:0,e:'E>I implique OG>DG, les firmes réduisent la production.'},
                {type:'qcm',src:'Ex.1.2b',q:'Si DG > OG, le revenu national :',a:['Augmente / expansion','Diminue / contraction','Devient nul'],c:0,e:'Les entreprises produisent plus pour satisfaire la demande.'},
                {type:'num',src:'Ex.1.3',q:'C=40+0,90Yd, I0=50, T=0. Calcule Y*.',c:'900',e:'Y=40+0,9Y+50 → 0,1Y=90 → 900.'},
                {type:'num',src:'Ex.1.4',q:'E=-40+0,2Yd et I=60. Calcule Y*.',c:'500',e:'Équilibre E=I : -40+0,2Y=60 → Y=500.'},
                {type:'num',src:'Ex.1.5a',q:'C0=100, PmC=1/3, I=60. Calcule Y*.',c:'240',e:'Y=100+(1/3)Y+60 → (2/3)Y=160 → Y=240.'},
                {type:'num',src:'Ex.1.5b',q:'Pour Y*=240, C=100+(1/3)Y. Calcule C.',c:'180',e:'C=100+80=180.'},
                {type:'num',src:'Ex.1.5b',q:'Pour Y*=240 et C=180. Calcule la PMC.',c:'0.75',e:'PMC=C/Y=180/240=0,75.'},
                {type:'num',src:'Ex.1.5c',q:'À l’équilibre, I=60. Que vaut E ?',c:'60',e:'À l’équilibre E=I.'},
                {type:'num',src:'Ex.1.5d',q:'Si PmC=1/3, calcule PmE.',c:'0.6667',e:'PmE=1−1/3=2/3≈0,6667.'},
                {type:'qcm',src:'Ex.2.1',q:'Si PmC=0,75, le multiplicateur vaut :',a:['4/3','3','4','15/2'],c:2,e:'1/(1−0,75)=4.'},
                {type:'num',src:'Ex.2.2',q:'ΔY=400 suite à ΔI=100. Calcule la PmE.',c:'0.25',e:'Multiplicateur=4, donc s=1/4=0,25.'},
                {type:'qcm',src:'Ex.2.3a',q:'Le multiplicateur dépend principalement de :',a:['La propension marginale à consommer','Le niveau absolu de C uniquement','Le stock de capital uniquement'],c:0,e:'k=1/(1−c)=1/s.'},
                {type:'qcm',src:'Ex.2.3b',q:'Le multiplicateur keynésien peut-il être inférieur à 1 dans ce modèle simple ?',a:['Oui','Non','Seulement si I=0'],c:1,e:'Avec 0≤c≤1, 1/(1−c)≥1.'},
                {type:'num',src:'Ex.2.4a',q:'Fonction C passe par l’origine, I=100 et multiplicateur=4. Calcule Y* initial.',c:'400',e:'Y*=k×I=4×100=400.'},
                {type:'num',src:'Ex.2.4b',q:'I augmente de 10 et multiplicateur=4. Calcule le nouveau Y*.',c:'440',e:'ΔY=4×10=40, donc Y*=440.'},
                {type:'num',src:'Ex.2.5',q:'ΔI=200 et PmE=1/3. Calcule ΔY.',c:'600',e:'Multiplicateur=1/s=3 ; ΔY=600.'},
                {type:'num',src:'Ex.2.5',q:'ΔY=600 et PmE=1/3. Calcule ΔE.',c:'200',e:'ΔE=s×ΔY=(1/3)×600=200.'},
                {type:'num',src:'Ex.2.5',q:'ΔY=600 et ΔE=200. Calcule ΔC.',c:'400',e:'ΔC=ΔY−ΔE=400.'},
                {type:'num',src:'Ex.3.1a',q:'YPE=200, C(YPE)=170, I=20, PmC=0,75. Calcule C0.',c:'20',e:'170=C0+0,75×200 → C0=20.'},
                {type:'num',src:'Ex.3.1a',q:'C=20+0,75Y, I=20. Calcule Y*.',c:'160',e:'Y=20+0,75Y+20 → 0,25Y=40 → 160.'},
                {type:'num',src:'Ex.3.1b',q:'À YPE=200, OG=200 et DG=C+I=170+20=190. Calcule l’écart déflationniste.',c:'10',e:'ED=OG−DG au plein emploi = 10.'},
                {type:'num',src:'Ex.3.2a',q:'YPE=1400, I=50, C=200+0,8Y. Calcule Y*.',c:'1250',e:'Y=200+0,8Y+50 → 0,2Y=250 → 1250.'},
                {type:'num',src:'Ex.3.2b',q:'À YPE=1400, C=200+0,8×1400 et I=50. Calcule l’écart.',c:'30',e:'DG=200+1120+50=1370 ; ED=1400−1370=30.'},
                {type:'qcm',src:'Ex.3.3',q:'Écart déflationniste=40 et multiplicateur=5. Pour atteindre le plein emploi, il faut :',a:['Augmenter I de 40','Augmenter I de 8','Augmenter Y de 40 seulement'],c:1,e:'La variation autonome nécessaire est ED=40 ; en revenu, ΔY=5×8=40 selon la logique proposée.'}
            ]},
        15:{title:'Chapitre 15 – Politique budgétaire et économie ouverte',desc:'Taxes, dépenses publiques, budget équilibré, économie ouverte.',questions:[
                {type:'num',src:'Ex.1.1a',q:'Multiplicateur des dépenses=5. Déduis c.',c:'0.8',e:'5=1/(1−c), donc c=0,8.'},
                {type:'num',src:'Ex.1.1a',q:'c=0,8. Si les taxes diminuent de 10, calcule ΔY.',c:'40',e:'ΔY=−c/(1−c)ΔT=−0,8/0,2×(−10)=40.'},
                {type:'num',src:'Ex.1.1b',q:'Multiplicateur=5. Si G augmente de 10, calcule ΔY.',c:'50',e:'ΔY=5×10=50.'},
                {type:'qcm',src:'Ex.1.1d',q:'Pour augmenter Y, à impact budgétaire identique, la mesure la plus efficace est :',a:['Augmenter G','Diminuer T','Les deux ont exactement le même effet'],c:0,e:'ΔG agit directement sur la DG ; ΔT agit via c, donc moins fortement.'},
                {type:'num',src:'Ex.1.1e',q:'Budget équilibré : ΔG=ΔT=10. Calcule ΔY.',c:'10',e:'Multiplicateur de budget équilibré = 1 ; ΔY=10.'},
                {type:'qcm',src:'Ex.1.2',q:'G et T diminuent tous deux de 20, c=0,75. Y* :',a:['Diminue de 80','Diminue de 20','Augmente de 15','Reste inchangé'],c:1,e:'ΔY = kΔG + fiscal ΔT =4(−20)+[−3×(−20)] = −80+60=−20.'},
                {type:'num',src:'Ex.1.3a',q:'Y*=440, YPE=400, c=0,5. Pour agir uniquement sur T, quelle variation de T faut-il ?',c:'40',e:'Il faut ΔY=−40. Le multiplicateur fiscal vaut −c/(1−c)=−1. Donc −1×ΔT=−40 → ΔT=+40.'},
                {type:'num',src:'Ex.1.3b',q:'Y*=440, YPE=400, multiplicateur G=2. Pour agir uniquement sur G, quelle variation de G faut-il ?',c:'-20',e:'ΔY=−40 et k=2 → ΔG=−20.'},
                {type:'num',src:'Ex.1.4',q:'Y initial=500, multiplicateur=3, ΔI=-10, ΔG=+20, ΔT=+15. Calcule Y final.',c:'500',e:'Avec k=3, c=2/3 et le multiplicateur fiscal vaut −2. Effet I=-30 ; effet G=+60 ; effet T=-30. Variation totale=0, donc Y final=500.'},
                {type:'num',src:'Ex.2.1a',q:'Y*=800, I=200, C passe par origine, pas de taxe ni G. Calcule le multiplicateur.',c:'4',e:'Y=C+I et C=cY. I=(1−c)Y=200, Y=800, donc 1−c=0,25 et k=4.'},
                {type:'num',src:'Ex.2.1b',q:'Y*=800, YPE=700, c=0,75, I=200. Calcule l’écart inflationniste au plein emploi.',c:'25',e:'À YPE=700, DG=0,75×700+200=725 ; EI=725−700=25.'},
                {type:'num',src:'Ex.2.1c',q:'EI=25, c=0,75. Taxes supplémentaires nécessaires pour réduire C de 25 ?',c:'33.33',e:'Il faut c×ΔT=25, donc ΔT=25/0,75≈33,33.'},
                {type:'num',src:'Ex.2.2a',q:'E=-50+0,2Yd, I=100, G=100, T=0. Calcule Y* via E=I+G.',c:'1250',e:'-50+0,2Y=200 → Y=1250.'},
                {type:'num',src:'Ex.2.2c',q:'Écart déflationniste=50. De combien augmenter G pour le résorber ?',c:'50',e:'Dans le graphique du cours, ΔG égal à l’écart de demande au PE : 50.'},
                {type:'num',src:'Ex.2.3a',q:'s=0,25 donc c=0,75. Si T augmente de 20, impact sur Y ?',c:'-60',e:'Multiplicateur fiscal=−c/s=−3 ; ΔY=−60.'},
                {type:'num',src:'Ex.2.3b',q:'s=0,25, ΔT=+30 et ΔG=+20. Calcule ΔY.',c:'-10',e:'Effet T=−3×30=−90 ; effet G=4×20=80 ; total=−10.'},
                {type:'num',src:'Ex.2.3d',q:'s=0,25, c=0,75, t=0,4. Calcule le multiplicateur des G.',c:'1.818',e:'1/[1−c(1−t)] = 1/[1−0,75×0,6] = 1/0,55 ≈ 1,818.'},
                {type:'num',src:'Ex.2.3d',q:'Avec multiplicateur 1,818, ΔG=-55. Calcule ΔY.',c:'-100',e:'ΔY≈1,818×(−55)=−100.'},
                {type:'num',src:'Ex.3.1a',q:'Économie ouverte : s=1/4, t=0, m=0, ΔI=10. Si m=0, calcule ΔY.',c:'40',e:'Multiplicateur=1/(s+m)=1/0,25=4 ; ΔY=40.'},
                {type:'num',src:'Ex.3.1b',q:'s=1/4, m=1/4, ΔI=10. Calcule ΔY.',c:'20',e:'Multiplicateur=1/(0,25+0,25)=2 ; ΔY=20.'},
                {type:'num',src:'Ex.3.1c',q:'s=1/4, m=3/4, ΔI=10. Calcule ΔY.',c:'10',e:'Multiplicateur=1/(0,25+0,75)=1 ; ΔY=10.'},
                {type:'qcm',src:'Ex.3.2',q:'En économie ouverte, le multiplicateur augmente quand :',a:['La propension marginale à importer augmente','La propension marginale à importer diminue','Les importations sont une fuite plus forte'],c:1,e:'Moins d’importations = moins de fuite = multiplicateur plus élevé.'},
                {type:'num',src:'Ex.3.3a',q:'c=0,6, m=0,1, T autonome. Si G augmente de 10, calcule ΔY.',c:'20',e:'Multiplicateur=1/(1−c+m)=1/(0,5)=2 ; ΔY=20.'},
                {type:'num',src:'Ex.3.3b',q:'c=0,6, m=0,1. Si X augmente de 20, calcule ΔY.',c:'40',e:'Même multiplicateur autonome : 2×20=40.'},
                {type:'num',src:'Ex.3.3c',q:'c=0,6, m=0,1. Si I diminue de 10, calcule ΔY.',c:'-20',e:'2×(−10)=−20.'},
                {type:'num',src:'Ex.3.4a',q:'C=100+0,8Yd, I=200, G=T=500, M=0,3Y, X=300. Calcule Y*.',c:'1400',e:'Y=100+0,8(Y−500)+200+500+300−0,3Y. Donc Y=700+0,5Y → 0,5Y=700 → Y*=1400.'},
                {type:'num',src:'Ex.3.4b',q:'Dans Ex.3.4, multiplicateur des exportations avec c=0,8 et m=0,3 vaut ?',c:'2',e:'1/(1−0,8+0,3)=1/0,5=2.'}
            ]},
        16:{title:'Chapitre 16 – Monnaie : demande et offre',desc:'Motifs de détention, multiplicateurs monétaires, bilan bancaire.',questions:[
                {type:'open',src:'Ex.1.1a',q:'Expliquez concrètement le motif de transaction de détention de monnaie pour les ménages.',e:'Les ménages gardent de la monnaie pour régler les achats quotidiens, car revenus et dépenses ne se produisent pas au même moment.'},
                {type:'open',src:'Ex.1.1b',q:'Quelles variables déterminent les encaisses monétaires de transaction ?',e:'Principalement le revenu Y positivement et le taux d’intérêt r négativement.'},
                {type:'num',src:'Ex.1.2b',q:'M0=300, c=0,25, t=0,5. Calcule le multiplicateur des dépôts à vue.',c:'1.3333',e:'M’=M0/(c+t), multiplicateur dépôts=1/(0,25+0,5)=1,3333.'},
                {type:'num',src:'Ex.1.2a',q:'M0=300, c=0,25, t=0,5. Calcule les dépôts à vue finaux M’.',c:'400',e:'M’=300/(0,75)=400.'},
                {type:'num',src:'Ex.1.2a',q:'Avec M’=400 et c=0,25. Calcule les réserves bancaires M0b.',c:'100',e:'M0b=cM’=0,25×400=100.'},
                {type:'num',src:'Ex.1.2a',q:'Avec M’=400 et t=0,5. Calcule la monnaie fiduciaire détenue par les ménages M0n.',c:'200',e:'M0n=tM’=0,5×400=200.'},
                {type:'num',src:'Ex.1.2c',q:'M’=400 et M0n=200. Calcule la quantité de monnaie en circulation M1.',c:'600',e:'M1=M’+M0n=600.'},
                {type:'num',src:'Ex.1.2c',q:'M1=600 et M0=300. Calcule le multiplicateur de quantité de monnaie.',c:'2',e:'Multiplicateur monétaire = M1/M0 = 600/300 = 2.'},
                {type:'num',src:'Ex.1.3',q:'Avoirs extérieurs -50, refinancement +40, open-market +70. Calcule ΔM0.',c:'60',e:'ΔM0=-50+40+70=+60.'},
                {type:'num',src:'Ex.1.3',q:'ΔM0=60, c=0,2, t=0,4. Calcule Δ dépôts à vue.',c:'100',e:'ΔM’=ΔM0/(c+t)=60/0,6=100.'},
                {type:'num',src:'Ex.1.3',q:'ΔM’=100 et t=0,4. Calcule Δ monnaie fiduciaire détenue par le public.',c:'40',e:'ΔM0n=t×ΔM’=40.'},
                {type:'num',src:'Ex.1.3',q:'ΔM’=100 et ΔM0n=40. Calcule Δ quantité globale de monnaie.',c:'140',e:'ΔM1=ΔM’+ΔM0n=140.'}
            ]}
    };
    function show(id,btn){document.querySelectorAll('.panel').forEach(p=>p.classList.remove('active'));document.getElementById(id).classList.add('active');document.querySelectorAll('nav .tab').forEach(t=>t.classList.remove('active'));if(btn&&btn.parentElement.tagName==='NAV')btn.classList.add('active')}
    function init(){const h=document.getElementById('homeChapters'),s=document.getElementById('chapterSelect');Object.entries(chapters).forEach(([k,v])=>{h.innerHTML+=`<div class="card chapter" onclick="openCh('${k}')"><h3>${v.title}</h3><p>${v.desc}</p><span class="pill">${v.questions.length} questions</span></div>`;s.innerHTML+=`<option value="${k}">${v.title}</option>`});renderQuiz();showTable('t12');simulateMultiplier();resetGame()}
    function openCh(k){show('quiz',document.querySelector('nav .tab:nth-child(2)'));document.getElementById('chapterSelect').value=k;renderQuiz()}
    function norm(v){return String(v).trim().replace(',','.').replace(/\s/g,'')}
    function renderQuiz(){const k=chapterSelect.value,mode=modeSelect.value;let qs=chapters[k].questions.filter(q=>mode==='all'||q.type===mode);let html=`<h3>${chapters[k].title}</h3><p class="muted">${qs.length} question(s) affichée(s).</p>`;qs.forEach((q,i)=>{html+=`<div class="question"><div class="qtop"><span class="badge">${q.src}</span><label>${i+1}. ${q.q}</label></div>`;if(q.type==='qcm'){html+=`<select id="q${i}"><option value="">-- Choisir --</option>${q.a.map((a,j)=>`<option value="${j}">${a}</option>`).join('')}</select>`}else if(q.type==='num'){html+=`<input id="q${i}" type="text" placeholder="Réponse numérique">`}else{html+=`<textarea id="q${i}" rows="3" placeholder="Réponse rédigée"></textarea>`}html+=`<div id="fb${i}" class="muted"></div></div>`});quizArea.innerHTML=html;quizResult.style.display='none';window.currentQs=qs}
    function correctQuiz(){let score=0,auto=0;currentQs.forEach((q,i)=>{let v=document.getElementById('q'+i).value,ok=false;if(q.type==='qcm'){auto++;ok=String(q.c)===v}else if(q.type==='num'){auto++;ok=Math.abs(parseFloat(norm(v))-parseFloat(norm(q.c)))<0.05}else{ok=norm(v).length>25}if(ok&&q.type!=='open')score++;document.getElementById('fb'+i).innerHTML=(q.type==='open'?`<p class="warn">Question ouverte : compare ta réponse avec la correction-type.</p>`:ok?`<p class="good">✓ Correct</p>`:`<p class="bad">✗ À revoir</p>`)+`<p>${q.e}</p>`});quizResult.style.display='block';quizResult.innerHTML=`<h3>Score auto-corrigé : ${score}/${auto}</h3><p>Les questions ouvertes servent à vérifier la compréhension et doivent être corrigées par l’enseignant ou en autocorrection.</p>`}
    function showTable(id,btn){document.querySelectorAll('#tables .tab').forEach(t=>t.classList.remove('active'));if(btn)btn.classList.add('active');tableResult.style.display='none';if(id==='t12')renderT12();if(id==='t11')renderT11();if(id==='t13')renderT13();if(id==='t16')renderT16()}
    function inp(id){return `<input class="cell-in" id="${id}" type="text">`}
    function renderT12(){const y=[0,200,400,600,800,1000,1200,1400,1600,1800,2000];let html='<h3>Chapitre 12 – Tableau C = 50 + 0,75Yd</h3><table class="custom-table"><tr><th>Yd</th><th>C</th><th>E</th><th>PmC</th><th>PmE</th><th>PMC</th><th>PME</th></tr>';y.forEach((v,i)=>html+=`<tr><td>${v}</td><td>${inp('c'+i)}</td><td>${inp('e'+i)}</td><td>${i?inp('pmc'+i):'-'}</td><td>${i?inp('pme'+i):'-'}</td><td>${v?inp('PMC'+i):'-'}</td><td>${v?inp('PME'+i):'-'}</td></tr>`);html+='</table><div class="actions"><button class="btn primary" onclick="checkT12()">Corriger le tableau</button><button class="btn" onclick="fillT12()">Afficher les réponses</button></div>';tableArea.innerHTML=html}
    function val(id,x,t=.02){const el=document.getElementById(id);return el&&Math.abs(parseFloat(norm(el.value))-x)<t}
    function checkT12(){const y=[0,200,400,600,800,1000,1200,1400,1600,1800,2000];let ok=0,total=0;y.forEach((v,i)=>{let C=50+.75*v,E=v-C;[['c'+i,C],['e'+i,E]].forEach(a=>{total++;if(val(a[0],a[1]))ok++});if(i){[['pmc'+i,.75],['pme'+i,.25]].forEach(a=>{total++;if(val(a[0],a[1]))ok++})}if(v){[['PMC'+i,C/v],['PME'+i,E/v]].forEach(a=>{total++;if(val(a[0],a[1],.03))ok++})}});tableResult.style.display='block';tableResult.innerHTML=`Score tableau : <strong>${ok}/${total}</strong>`}
    function fillT12(){const y=[0,200,400,600,800,1000,1200,1400,1600,1800,2000];y.forEach((v,i)=>{let C=50+.75*v,E=v-C;document.getElementById('c'+i).value=C.toFixed(0);document.getElementById('e'+i).value=E.toFixed(0);if(i){document.getElementById('pmc'+i).value='0,75';document.getElementById('pme'+i).value='0,25'}if(v){document.getElementById('PMC'+i).value=(C/v).toFixed(3);document.getElementById('PME'+i).value=(E/v).toFixed(3)}})}
    function renderT11(){let data=[[2012,387500,398600],[2013,392300,399400],[2014,400000,404500],[2015,410300,410300],[2016,422700,416100],[2017,437200,423300]];let html='<h3>Chapitre 11 – PIB courant / constant : indice des prix</h3><table class="custom-table"><tr><th>Année</th><th>PIB courant</th><th>PIB constant</th><th>Indice des prix</th></tr>';data.forEach((r,i)=>html+=`<tr><td>${r[0]}</td><td>${r[1]}</td><td>${r[2]}</td><td>${inp('ip'+i)}</td></tr>`);html+='</table><div class="actions"><button class="btn primary" onclick="checkT11()">Corriger</button><button class="btn" onclick="fillT11()">Afficher</button></div>';tableArea.innerHTML=html}
    function checkT11(){let d=[[387500,398600],[392300,399400],[400000,404500],[410300,410300],[422700,416100],[437200,423300]],ok=0;d.forEach((r,i)=>{if(val('ip'+i,r[0]/r[1]*100,.08))ok++});tableResult.style.display='block';tableResult.innerHTML=`Indices corrects : <strong>${ok}/6</strong>`}
    function fillT11(){[[387500,398600],[392300,399400],[400000,404500],[410300,410300],[422700,416100],[437200,423300]].forEach((r,i)=>document.getElementById('ip'+i).value=(r[0]/r[1]*100).toFixed(2))}
    function renderT13(){let html='<h3>Chapitre 13 – COR et investissement</h3><table class="custom-table"><tr><th>Cas</th><th>Données</th><th>Réponse attendue</th><th>Ta réponse</th></tr><tr><td>2.1a</td><td>COR=4, K=1000</td><td>Y</td><td>'+inp('cor1')+'</td></tr><tr><td>2.1b</td><td>K nouveau=1100, COR=4</td><td>Y nouveau</td><td>'+inp('cor2')+'</td></tr><tr><td>2.2</td><td>Y=1200, COR=5, croissance=4%</td><td>I net</td><td>'+inp('cor3')+'</td></tr><tr><td>2.2</td><td>K=6000, durée=20, I net=240</td><td>I brut</td><td>'+inp('cor4')+'</td></tr></table><div class="actions"><button class="btn primary" onclick="checkT13()">Corriger</button><button class="btn" onclick="fillT13()">Afficher</button></div>';tableArea.innerHTML=html}
    function checkT13(){let ans=[250,275,240,540],ids=['cor1','cor2','cor3','cor4'],ok=0;ids.forEach((id,i)=>{if(val(id,ans[i]))ok++});tableResult.style.display='block';tableResult.innerHTML=`Réponses correctes : <strong>${ok}/4</strong>`}
    function fillT13(){['cor1','cor2','cor3','cor4'].forEach((id,i)=>document.getElementById(id).value=[250,275,240,540][i])}
    function renderT16(){let html='<h3>Chapitre 16 – Bilan bancaire final</h3><p class="muted">M0=300, c=0,25, t=0,5.</p><table class="custom-table"><tr><th colspan="2">Actif</th><th colspan="2">Passif</th></tr><tr><td>Réserves M0b</td><td>'+inp('b1')+'</td><td>Dépôts à vue M’</td><td>'+inp('b2')+'</td></tr><tr><td>Prêts</td><td>'+inp('b3')+'</td><td></td><td></td></tr><tr><th>Monnaie public M0n</th><td>'+inp('b4')+'</td><th>M1 circulation</th><td>'+inp('b5')+'</td></tr></table><div class="actions"><button class="btn primary" onclick="checkT16()">Corriger</button><button class="btn" onclick="fillT16()">Afficher</button></div>';tableArea.innerHTML=html}
    function checkT16(){let ans=[100,400,300,200,600],ids=['b1','b2','b3','b4','b5'],ok=0;ids.forEach((id,i)=>{if(val(id,ans[i]))ok++});tableResult.style.display='block';tableResult.innerHTML=`Bilan : <strong>${ok}/5</strong>`}
    function fillT16(){['b1','b2','b3','b4','b5'].forEach((id,i)=>document.getElementById(id).value=[100,400,300,200,600][i])}
    function simulateMultiplier(){const C0=+mC0.value,c=+mc.value,I=+mI.value,G=+mG.value,T=+mT.value,t=+mt.value,dA=+mdA.value;const den=1-c*(1-t),k=1/den,Y=(C0+I+G-c*T)/den,Y2=Y+k*dA;multiResult.style.display='block';multiResult.innerHTML=`<h3>Résultat</h3><p>Multiplicateur = <strong>${k.toFixed(3)}</strong></p><p>Y* initial = <strong>${Y.toFixed(2)}</strong> ; Y* après choc = <strong>${Y2.toFixed(2)}</strong>.</p><p>Variation finale du revenu : <strong>${(Y2-Y).toFixed(2)}</strong>.</p>`;draw(Y,Y2,C0+I+G-c*T,c*(1-t))}
    function draw(Y,Y2,A,slope){const svg=multiSvg,W=760,H=430,m=55,max=Math.max(Y2*1.25,1000);svg.innerHTML='';const X=v=>m+v/max*(W-2*m),YP=v=>H-m-v/max*(H-2*m);const line=(a,b,c,d,col,w=2,ds='')=>svg.innerHTML+=`<line x1="${a}" y1="${b}" x2="${c}" y2="${d}" stroke="${col}" stroke-width="${w}" stroke-dasharray="${ds}"/>`;const txt=(x,y,s,col='white')=>svg.innerHTML+=`<text x="${x}" y="${y}" fill="${col}" font-size="14">${s}</text>`;line(m,H-m,W-m,H-m,'white');line(m,H-m,m,m,'white');line(m,H-m,W-m,m,'white',2);line(X(0),YP(A),X(max),YP(A+slope*max),'#22d3ee',3);const A2=A+(Y2-Y)*(1-slope);line(X(0),YP(A2),X(max),YP(A2+slope*max),'#f59e0b',3);line(X(Y),H-m,X(Y),YP(Y),'#22d3ee',1,'6');line(X(Y2),H-m,X(Y2),YP(Y2),'#f59e0b',1,'6');txt(X(Y)-15,H-m+22,'Y*');txt(X(Y2)-15,H-m+22,"Y*'");txt(W-m-60,m+12,'45° OG');txt(W-m-120,YP(A+slope*max)+20,'DG initiale','#22d3ee');txt(W-m-120,YP(A2+slope*max)-10,'DG après choc','#f59e0b')}
    let game={};function resetGame(){game={Y:2400,inf:1.5,u:9,sb:100};upd('Situation initiale : Y* est inférieur au plein emploi. Il y a chômage keynésien et écart déflationniste.')}function upd(txt){gY.textContent=Math.round(game.Y);gInf.textContent=game.inf.toFixed(1)+'%';gU.textContent=game.u.toFixed(1)+'%';gSB.textContent=Math.round(game.sb);let score=Math.max(0,100-Math.abs(game.Y-3000)/10-Math.max(0,game.inf-3)*12-Math.max(0,-game.sb)/8);gBar.style.width=Math.min(100,score)+'%';gameText.innerHTML=txt+`<br><br><strong>Diagnostic :</strong> ${score>75?'bonne stabilisation.':score>45?'équilibre encore fragile.':'mauvaise combinaison de politiques.'}`}function policy(a){let txt='';if(a==='Gup'){game.Y+=500;game.sb-=100;game.inf+=game.Y>3000?1.1:.3;game.u-=1.4;txt='Hausse de G : relance forte via le multiplicateur, mais déficit possible.'}if(a==='Gdown'){game.Y-=500;game.sb+=100;game.inf-=.6;game.u+=1.2;txt='Baisse de G : utile contre la surchauffe, mais aggrave le chômage en sous-emploi.'}if(a==='Tdown'){game.Y+=400;game.sb-=100;game.inf+=game.Y>3000?.9:.2;game.u-=1;txt='Baisse de T : relance via le revenu disponible, effet inférieur à une hausse de G.'}if(a==='Tup'){game.Y-=400;game.sb+=100;game.inf-=.5;game.u+=1;txt='Hausse de T : politique restrictive.'}if(a==='train'){game.u-=.8;game.sb-=60;txt='Formation : agit surtout sur le chômage structurel, effet budgétaire mais peu inflationniste.'}game.u=Math.max(2,game.u);game.inf=Math.max(-1,game.inf);upd(txt)}
    function allAuto(){let arr=[];Object.entries(chapters).forEach(([k,ch])=>ch.questions.forEach((q,i)=>{if(q.type!=='open')arr.push({chapter:k,title:ch.title,num:i+1,...q})}));return arr}
    function esc(s){return String(s).replace(/[&<>]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;'}[c]))}function download(name,content,type){const b=new Blob([content],{type}),a=document.createElement('a');a.href=URL.createObjectURL(b);a.download=name;a.click();URL.revokeObjectURL(a.href);exportInfo.style.display='block';exportInfo.innerHTML=`Fichier généré : <strong>${name}</strong>`}
    function downloadMoodleXML(){let xml='<?xml version="1.0" encoding="UTF-8"?>\n<quiz>\n';allAuto().forEach(q=>{let type=q.type==='num'?'shortanswer':'multichoice';xml+=`<question type="${type}"><name><text>${esc(q.title+' '+q.src)}</text></name><questiontext format="html"><text>${esc(q.q)}</text></questiontext>`;if(q.type==='qcm'){q.a.forEach((a,i)=>xml+=`<answer fraction="${i===q.c?100:0}"><text>${esc(a)}</text><feedback><text>${esc(q.e)}</text></feedback></answer>`)}else{xml+=`<answer fraction="100"><text>${esc(q.c)}</text><feedback><text>${esc(q.e)}</text></feedback></answer>`}xml+='</question>\n'});xml+='</quiz>';download('macro_questions_moodle.xml',xml,'application/xml')}
    function downloadCanvasCSV(){let csv='chapter,source,type,question,A,B,C,correct,feedback\n';allAuto().forEach(q=>csv+=`"${q.title}","${q.src}","${q.type}","${q.q}","${(q.a||[])[0]||''}","${(q.a||[])[1]||''}","${(q.a||[])[2]||''}","${q.type==='num'?q.c:q.a[q.c]}","${q.e}"\n`);download('macro_questions_canvas.csv',csv,'text/csv')}
    function downloadJSON(){download('macro_banque_complete.json',JSON.stringify(chapters,null,2),'application/json')}
    init();
</script>
<footer style="
text-align:center;
padding:30px;
margin-top:50px;
background:rgba(0,0,0,0.25);
border-top:1px solid rgba(255,255,255,0.12);
backdrop-filter:blur(8px);
">

    <h3 style="
    margin:0;
    color:#7c5cff;
    letter-spacing:1px;
    font-size:1.4rem;">
        EasySoft Enterprise Solution
    </h3>

    <p style="
    margin-top:10px;
    color:#d1d5db;
    font-size:0.95rem;">
        Interactive Economics Learning Platform
    </p>

    <p style="
    margin-top:18px;
    color:#9ca3af;
    font-size:0.9rem;">
        Designed & Developed by
        <strong style="color:white;">Easysoft Enterprise Solution</strong>
    </p>

    <p style="
    margin-top:8px;
    color:#feca57;
    font-style:italic;
    font-size:0.95rem;">
        Conceived with love and dedication for
        <strong>Lovelye </strong> ❤️
    </p>

</footer>
</body>
</html>
