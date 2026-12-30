// leggi_qr.js — progetto WEB. Va nella cartella web/ (accanto a index.html).
// Legge il QR per i pulsanti di pulsanti_galleria_scansiona.dart: prima con il lettore QR del telefono,
// se il browser lo offre, poi con jsQR (web/jsQR.js, licenza Apache 2.0).
//
// leggiQrReservebot()      "Galleria": il partecipante sceglie una foto.
//                          Risponde con il testo del QR, '' se nella foto non c'è un QR,
//                          null se il partecipante chiude senza scegliere.
// scansionaQrReservebot()  "Scansiona": apre la fotocamera con il mirino e legge il QR da sola.
//                          Risponde con il testo del QR, null se il partecipante tocca "Annulla".
//                          Errore se il browser non dà la fotocamera (permesso negato, browser di un social).
//
// Prova sui telefoni: apri reservebot.org/?prova e tocca "Scansiona". In alto si leggono lettore, zoom e video.

const INGRANDIMENTI = [2, 4, 6]; // NUOVO: i pulsanti dello zoom
const INGRANDIMENTO_INIZIALE = 4; // NUOVO
const MISURE = [640, 400]; // NUOVO: jsQR legge molto di più se la misura dell'immagine cambia a ogni giro

const prova = location.search.includes('prova'); // si legge subito, prima che Flutter cambi l'indirizzo

// ─────────────────────────── Lettura (Galleria e Scansiona) ───────────────────────────

// 'sì' se il browser offre il lettore; 'no' o il nome dell'errore se legge solo jsQR.
let statoLettore = window.BarcodeDetector ? 'sì' : 'no';
let lettore;

// Disegna nella tela un ritaglio della foto o del video. misura = lato lungo dell'immagine disegnata.
function disegna(tela, sorgente, x, y, larghezza, altezza, misura) {
  const scala = misura / Math.max(larghezza, altezza);
  tela.width = Math.round(larghezza * scala);
  tela.height = Math.round(altezza * scala);
  tela.getContext('2d', { willReadFrequently: true })
    .drawImage(sorgente, x, y, larghezza, altezza, 0, 0, tela.width, tela.height);
}

// Cerca il QR nella tela. Risponde '' se non lo trova.
async function leggiTela(tela) {
  if (statoLettore === 'sì') {
    try {
      lettore = lettore || new BarcodeDetector({ formats: ['qr_code'] });
      const troppoLento = new Promise(function (_, rifiuta) {
        setTimeout(rifiuta, 5000, { name: 'non risponde' });
      });
      const [qr] = await Promise.race([lettore.detect(tela), troppoLento]);
      if (qr) return qr.rawValue;
    } catch (e) {
      statoLettore = e.name; // per esempio un telefono senza i servizi di Google: da qui in poi legge jsQR
    }
  }
  const pixel = tela.getContext('2d').getImageData(0, 0, tela.width, tela.height);
  const qr = jsQR(pixel.data, tela.width, tela.height, { inversionAttempts: 'dontInvert' }); // QR scuro su chiaro
  return qr ? qr.data : '';
}

// ─────────────────────────── Galleria ───────────────────────────

window.leggiQrReservebot = function () {
  return new Promise(function (risolvi) {
    const campo = document.createElement('input');
    campo.type = 'file';
    campo.accept = 'image/*';
    campo.addEventListener('cancel', function () {
      risolvi(null);
    });
    campo.addEventListener('change', async function () {
      const foto = campo.files && campo.files[0];
      if (!foto) return risolvi(null);
      try {
        risolvi(await leggiDallaFoto(foto));
      } catch (e) {
        console.log('leggiQrReservebot: ' + e);
        risolvi('');
      }
    });
    campo.click();
  });
};

// Prova la foto grande e poi più piccola: una foto un po' mossa a volte si legge meglio rimpicciolita.
async function leggiDallaFoto(foto) {
  const immagine = await caricaImmagine(foto);
  const { naturalWidth: larghezza, naturalHeight: altezza } = immagine;
  const tela = document.createElement('canvas');
  for (const misura of [1600, 800]) {
    disegna(tela, immagine, 0, 0, larghezza, altezza, Math.min(misura, Math.max(larghezza, altezza)));
    const testo = await leggiTela(tela);
    if (testo) return testo;
  }
  return '';
}

function caricaImmagine(foto) {
  return new Promise(function (risolvi, rifiuta) {
    const indirizzo = URL.createObjectURL(foto);
    const immagine = new Image();
    immagine.onload = function () {
      URL.revokeObjectURL(indirizzo);
      risolvi(immagine);
    };
    immagine.onerror = function () {
      URL.revokeObjectURL(indirizzo);
      rifiuta(new Error('foto non leggibile'));
    };
    immagine.src = indirizzo;
  });
}

// ─────────────────────────── Scansiona ───────────────────────────

window.scansionaQrReservebot = async function () {
  if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia) {
    throw new Error('fotocamera non disponibile');
  }
  // Il browser chiede il permesso la prima volta. Fotocamera posteriore se c'è.
  const flusso = await navigator.mediaDevices.getUserMedia({
    audio: false,
    video: { facingMode: { ideal: 'environment' }, width: { ideal: 1920 }, height: { ideal: 1080 } },
  });
  aggiungiStile();
  return apriSchermata(flusso);
};

// Schermata della fotocamera sopra la pagina Flutter: video, mirino, testi, zoom e "Annulla".
// Cerca il QR di continuo; appena lo trova vibra, chiude e risponde.
function apriSchermata(flusso) {
  return new Promise(function (risolvi) {
    const schermata = document.createElement('div');
    schermata.className = 'rb-scanner';
    schermata.innerHTML =
      '<video class="rb-video" autoplay muted playsinline></video>' +
      '<div class="rb-titolo">Inquadra il QR dell\'evento</div>' +
      '<div class="rb-testo">Tieni il QR dentro il quadrato.<br>Non legge? Cambia lo zoom o la distanza.</div>' +
      '<div class="rb-mirino"><i class="rb-angolo a1"></i><i class="rb-angolo a2"></i>' +
      '<i class="rb-angolo a3"></i><i class="rb-angolo a4"></i></div>' +
      '<div class="rb-zoom">' +
      INGRANDIMENTI.map(function (n) { return '<button type="button" value="' + n + '">' + n + '×</button>'; }).join('') +
      '</div>' +
      '<button class="rb-annulla" type="button">Annulla</button>';
    document.body.appendChild(schermata);

    const video = schermata.querySelector('.rb-video');
    const mirino = schermata.querySelector('.rb-mirino');
    const pulsantiZoom = schermata.querySelectorAll('.rb-zoom button');
    const traccia = flusso.getVideoTracks()[0];
    const tela = document.createElement('canvas');
    let chiusa = false;
    let giro = 0;
    let scelto = INGRANDIMENTO_INIZIALE;
    let zoomBase = 0; // lo zoom della fotocamera all'apertura; 0 = la fotocamera non lo offre (o non è ancora pronta)
    let zoomNegato = false;

    video.srcObject = flusso;
    video.play().catch(function () {});

    // NUOVO — Ingrandisce la fotocamera fin dove arriva; quello che manca lo ingrandisce la pagina.
    function ingrandisci() {
      const zoom = !zoomNegato && traccia.getCapabilities ? traccia.getCapabilities().zoom : null;
      if (zoom && !zoomBase) zoomBase = traccia.getSettings().zoom;
      const fotocamera = zoom ? Math.min(scelto, zoom.max / zoomBase) : 1;
      if (zoom) {
        traccia.applyConstraints({ advanced: [{ zoom: zoomBase * fotocamera }] }).catch(function () {
          zoomNegato = true;
          ingrandisci(); // ci pensa la pagina
        });
      }
      video.style.transformOrigin = (mirino.offsetLeft + mirino.offsetWidth / 2) + 'px ' +
        (mirino.offsetTop + mirino.offsetHeight / 2) + 'px';
      video.style.transform = 'scale(' + scelto / fotocamera + ')';
      pulsantiZoom.forEach(function (p) {
        p.setAttribute('aria-pressed', Number(p.value) === scelto);
      });
    }
    pulsantiZoom.forEach(function (p) {
      p.addEventListener('click', function () {
        scelto = Number(p.value);
        ingrandisci();
      });
    });

    // Cerca il QR, si riposa un attimo e ricomincia: così un telefono lento non si blocca.
    async function cerca() {
      if (chiusa) return;
      if (!zoomBase) ingrandisci(); // nei primi istanti la fotocamera non dice ancora se ha lo zoom
      const r = ritaglio(video, mirino);
      disegna(tela, video, r.x, r.y, r.lato, r.lato, MISURE[giro++ % MISURE.length]);
      const testo = await leggiTela(tela);
      if (testo) return chiudi(testo);

      if (prova) {
        schermata.querySelector('.rb-titolo').textContent = 'Lettore: ' + statoLettore + ' · Zoom fotocamera: ' +
          (traccia.getSettings().zoom || 'no') + ' · Video: ' + video.videoWidth + '×' + video.videoHeight;
      }
      setTimeout(cerca, 100);
    }
    video.addEventListener('playing', cerca, { once: true });

    function chiudi(testo) {
      if (chiusa) return;
      chiusa = true;
      traccia.stop(); // spegne la fotocamera
      if (testo && navigator.vibrate) navigator.vibrate(80); // Android: breve vibrazione di conferma
      schermata.remove();
      window.removeEventListener('popstate', indietro);
      risolvi(testo);
    }
    // Tasto "indietro" del telefono con la fotocamera aperta: come "Annulla".
    function indietro() {
      chiudi(null);
    }
    schermata.querySelector('.rb-annulla').addEventListener('click', indietro);
    window.addEventListener('popstate', indietro);
  });
}

// La parte del video che si vede nel mirino, con un po' di margine, in pixel del video.
// Il video riempie lo schermo (object-fit: cover) e può essere ingrandito dalla pagina.
function ritaglio(video, mirino) {
  const schermo = video.getBoundingClientRect();
  const r = mirino.getBoundingClientRect();
  const scala = Math.max(schermo.width / video.videoWidth, schermo.height / video.videoHeight);
  const margine = r.width * 0.15;
  const x = Math.max(0, (r.left - schermo.left - margine - (schermo.width - video.videoWidth * scala) / 2) / scala);
  const y = Math.max(0, (r.top - schermo.top - margine - (schermo.height - video.videoHeight * scala) / 2) / scala);
  return { x, y, lato: Math.min((r.width + 2 * margine) / scala, video.videoWidth - x, video.videoHeight - y) };
}

function aggiungiStile() {
  if (document.getElementById('rb-stile-scanner')) return;
  const stile = document.createElement('style');
  stile.id = 'rb-stile-scanner';
  // Gli elementi sono in colonna e si dividono lo spazio da soli: non si sovrappongono su nessuno schermo.
  stile.textContent = `
    .rb-scanner { position: fixed; inset: 0; z-index: 2147483647; background: #000; overflow: hidden;
      display: flex; flex-direction: column; align-items: center; justify-content: space-evenly;
      box-sizing: border-box; padding: 8px 20px; color: #fff; text-align: center; text-shadow: 0 1px 6px #000;
      font-family: Roboto, -apple-system, 'Segoe UI', sans-serif; }
    .rb-scanner > * { position: relative; z-index: 2; flex: none; }
    .rb-scanner > .rb-video { position: absolute; z-index: 0; inset: 0; width: 100%; height: 100%; object-fit: cover; }
    .rb-scanner > .rb-mirino { z-index: 1; width: min(70vw, 42vh); aspect-ratio: 1; border-radius: 18px;
      box-shadow: 0 0 0 200vmax rgba(0, 0, 0, .72); }
    .rb-angolo { position: absolute; width: 34px; height: 34px; border: 5px solid #fff; }
    .rb-angolo.a1 { left: -3px; top: -3px; border-right: 0; border-bottom: 0; border-top-left-radius: 18px; }
    .rb-angolo.a2 { right: -3px; top: -3px; border-left: 0; border-bottom: 0; border-top-right-radius: 18px; }
    .rb-angolo.a3 { left: -3px; bottom: -3px; border-right: 0; border-top: 0; border-bottom-left-radius: 18px; }
    .rb-angolo.a4 { right: -3px; bottom: -3px; border-left: 0; border-top: 0; border-bottom-right-radius: 18px; }
    .rb-titolo { font-size: 18px; font-weight: 700; }
    .rb-testo { font-size: 15px; line-height: 1.4; }
    .rb-zoom { display: flex; gap: 14px; }
    .rb-scanner button { min-width: 56px; height: 44px; border-radius: 22px; border: 2px solid #fff; padding: 0 14px;
      background: rgba(0, 0, 0, .35); color: #fff; font: inherit; font-size: 16px; font-weight: 700; cursor: pointer; }
    .rb-scanner button[aria-pressed="true"] { background: #fff; color: #000; }
    .rb-scanner .rb-annulla { padding: 0 44px; }
    @media (max-height: 340px) { .rb-titolo, .rb-testo { display: none; } }
  `;
  document.head.appendChild(stile);
}
