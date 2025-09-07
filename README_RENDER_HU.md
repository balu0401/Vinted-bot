# Render – Egykattintásos telepítő a Vinted Discord Bothoz

Ez a csomag úgy van elkészítve, hogy **ne kelljen forkolnod** az eredeti repót.
A Render a benne lévő Dockerfile alapján épít, ami **build közben** klónozza a
nyílt forrású projektet: `teddy-vltn/vinted-discord-bot`.

## 3 lépésben

1) **Új GitHub repó** → töltsd fel **ennek a ZIP-nek** a tartalmát (4 fájl):
   - `render.yaml`
   - `Dockerfile`
   - `entrypoint.sh`
   - `README_RENDER_HU.md` (ez a fájl)
2) Render → **New** → **Blueprint Deploy** → válaszd ki az imént feltöltött repót.
3) A varázslóban add meg az alábbi **Environment Variables**-t:
   - `DISCORD_CLIENT_ID` → Discord Developer Portal → *Application ID*
   - `DISCORD_TOKEN` → Bot Token
   - `MONGO_URI` → MongoDB Atlas `mongodb+srv://...` URI
   - `PROXIES` → proxyk listája (pl. `http://user:pass@host1:port,http://user:pass@host2:port`)
   (Ha nincs proxy, hagyhatod üresen, de erősen ajánlott a Vinted rate-limit miatt.)

A `render.yaml` egy **Background Worker**-t hoz létre (plan: `starter`). Az első build
pár perc, utána a bot futni fog. A slash parancsok a Discordon rövid időn belül megjelennek.

## Tippek
- Ha a parancsok nem látszanak elsőre: **Restart** a Renderen.
- Logok: Render szolgáltatás → **Logs**.
- Ha a bot más .env kulcsokat is igényelne, a log megnevezi – add hozzá az Env Vars-hoz.

## Fontos
Ez a csomag **nem módosítja** a nyílt forrású projektet, csak egy „telepítő burkot” ad Renderhez.
A projekt licencét (Unlicense) és a Vinted felhasználási feltételeit tartsd szem előtt.
