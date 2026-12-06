# Sync git — Quantolistico web

Repo: https://github.com/andreamele-me/quantolistico-web
Branch: `main`
Hosting: GitHub Pages + Cloudflare → quantolistico.it
Stato DNS/posta: andreamele-me/quantolistico-memoria, file DNS.md. Prima di parlarne, interrogare il DNS vivo.

## Ruoli

| Macchina | Ruolo | Path |
|---|---|---|
| Mint P645-M + Lexar interno | Casa. Qui si modifica il sito. | `/mnt/lexar/SITO WEB/quantolistico-web` |
| Nitro + PowerDirector | Solo video. Non si edita HTML/CSS. | rushes sul disco Nitro; mp4 finiti → cartella `assets/video/` sul Mint |

Clone doppio da ignorare o rimuovere sul Mint:
`/mnt/lexar/ILDISEGNOORIGINARIO/quantolistico-web`

Nota: dal 23 set 2026 il Lexar è montato via fstab su `/mnt/lexar` (non più `/media/andrea/LEXAR`), per evitare che il mount udisks facesse sparire la cartella dal file picker di Code.

## Sul Mint (ogni sessione)

```bash
cd "/mnt/lexar/SITO WEB/quantolistico-web"
git pull
# ... lavori ...
git add <file cambiati>   # mai git add -A su main
git status
git commit -m "messaggio chiaro"
```

Push solo quando Andrea lo chiede.

Oppure: `./sync.sh pull` all'inizio; `./sync.sh push "messaggio"` solo quando Andrea chiede il push.

sync.sh agisce sul ramo attuale; su main si rifiuta. Su astro-migration ./sync.sh push spinge astro-migration: usalo solo quando Andrea chiede il push.

## Checkout astro-migration

sync.sh agisce sul ramo attuale; su main si rifiuta. Su astro-migration ./sync.sh push spinge astro-migration: usalo solo quando Andrea chiede il push. Il sorgente non si unisce a main finché Andrea non lo chiede. A fine sessione, da quel ramo: git status, senza push.

## Come si pubblica (verificato il 2026-12-06)

`main` non è il sorgente: è l'export compilato di `astro-site/`. Una build di prova ha dato gli stessi file di `main` (22 pagine, sitemap, assets), salvo quattro file che esistono solo su `main`: `CNAME`, `.gitignore`, `SYNC.md`, `sync.sh`. Non esiste un workflow automatico: GitHub Pages serve ciò che c'è su `main`, quindi la copia si fa a mano.

Si pubblica solo quando Andrea lo chiede.

1. Da `astro-migration`, con il sorgente già committato: `(cd astro-site && npm run build) && rm -rf /tmp/ql-dist && cp -r astro-site/dist /tmp/ql-dist`. Genera `astro-site/dist/` (ignorata da git) e, prima di cambiare ramo, la copia fuori dal repo in `/tmp/ql-dist`.
2. Passa su `main` (`git switch main`, albero pulito).
3. Copia il contenuto di `/tmp/ql-dist` (non di `astro-site/dist`) nella radice, sopra i file esistenti. Non cancellare `CNAME`, `.gitignore`, `SYNC.md`, `sync.sh`. Rimuovi solo le pagine che non esistono più nella build.
4. `git status`, controlla che cambino solo le pagine attese. Aggiungi solo i file della radice, mai `astro-site/` o `node_modules`; niente `git add -A` su `main`. Poi commit e `git push origin main`.
5. Torna su `astro-migration`.

Controllo dopo la pubblicazione: `https://quantolistico.it/` risponde 200 e `http://` fa 301 verso `https://`.

## Sul Nitro (solo se serve un mp4 sul sito)

1. Esporta da PowerDirector un mp4 compresso.
2. Copialo sul Mint in `assets/video/`.
3. Dal Mint: `git add assets/video/NOME.mp4 && git commit && git push`.

Non committare progetti `.pds`, rushes, cache PowerDirector.
