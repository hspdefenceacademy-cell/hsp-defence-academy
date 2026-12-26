# HSP Defence Academy — Free Hosting Deployment Package

यह फोल्डर **100% फ्री होस्टिंग** (Netlify, Cloudflare Pages, या GitHub Pages) पर सीधे लाइव करने के लिए तैयार है। इसमें PWA सपोर्ट (`manifest.json` + `sw.js`) भी शामिल है ताकि स्टूडेंट्स इसे अपने फ़ोन पर **Add to Home Screen** करके ऐप की तरह चला सकें।

## क्या-क्या शामिल है?
- `index.html` — पूरी वेबसाइट (Free & Paid Courses, Test Series & Mock Test Runner, Daily Live Quiz, Sarkari Job Updates, PDF & e-Books, My Library, Student Login & Admin Panel)
- `assets/` — आपका असली लोगो, हीरो बैनर, फिजिकल ट्रेनिंग फ़ोटो और ऐप आइकन्स
- `manifest.json` & `sw.js` — मोबाइल ऐप इंस्टॉल (PWA) और ऑफ़लाइन कैशिंग
- `netlify.toml`, `_redirects`, `.nojekyll` — होस्टिंग कॉन्फ़िगरेशन फ़ाइलें

---

## लाइव करने के 3 बिल्कुल फ्री तरीके (₹0 खर्च)

### तरीका 1: Netlify Drop (सबसे आसान — 1 मिनट)
1. [app.netlify.com/drop](https://app.netlify.com/drop) खोलें (फ्री अकाउंट बनाएँ)।
2. पूरा **`hsp-defence-academy-site`** फोल्डर (या `hsp-defence-academy-site.zip`) खींचकर पेज पर छोड़ दें।
3. तुरंत आपको एक लाइव HTTPS लिंक मिल जाएगा! बाद में आप **Site configuration → Change site name** से अपना नाम (जैसे `hspdefence.netlify.app`) या अपना कस्टम डोमेन जोड़ सकते हैं।

### तरीका 2: Cloudflare Pages (असीमित बैंडविड्थ, बहुत तेज़)
1. [dash.cloudflare.com](https://dash.cloudflare.com) पर फ्री अकाउंट बनाएँ → **Workers & Pages → Create → Pages → Upload assets**।
2. प्रोजेक्ट का नाम रखें (जैसे `hsp-defence-academy`) और **`hsp-defence-academy-site`** फोल्डर या `.zip` अपलोड करें।
3. **Deploy** पर क्लिक करते ही `hsp-defence-academy.pages.dev` लाइव हो जाएगा!

### तरीका 3: GitHub Pages (हमेशा के लिए फ्री)
1. GitHub पर एक नया **Public** रिपॉजिटरी बनाएँ (जैसे `hsp-defence-academy`)।
2. इस फोल्डर के अंदर की सभी फ़ाइलें अपलोड/पुश करें।
3. रिपॉजिटरी की **Settings → Pages → Source: Deploy from a branch (`main` / root)** चुनें और Save करें।

---

## पहला Admin Login कैसे सेट करें?
1. लाइव वेबसाइट खोलें → ऊपर **Login** बटन दबाएँ → **Admin** टैब चुनें।
2. पहली बार में आपको खुद अपनी **Admin Login ID** और **Password** बनाने का फ़ॉर्म दिखेगा (कोई पासवर्ड पहले से फिक्स नहीं है)।
3. लॉगिन करने के बाद आप **Courses, Sarkari Jobs, PDFs/e-Books, Daily Quiz प्रश्न, YouTube सब्सक्राइबर काउंट** और **Social Links** जोड़/हटा सकते हैं और **JSON Backup** डाउनलोड कर सकते हैं।

## महत्वपूर्ण नोट (असली मल्टी-डिवाइस डेटाबेस के लिए)
अभी लॉगिन और डेटा ब्राउज़र के `localStorage` (salted `SHA-256`) में फ्री सेव होता है — डेमो, टेस्टिंग और एक डिवाइस पर मैनेज करने के लिए बढ़िया है। जब सभी स्टूडेंट्स के अलग-अलग फ़ोन पर **एक ही असली लाइव डेटाबेस** और सिक्योर सर्वर-साइड ऑथेंटिकेशन चाहिए, तब बिना Google Cloud के आप फ्री ओपन-सोर्स **PocketBase** या **Supabase** (फ्री टियर) जोड़ सकते हैं और आपका डाउनलोड किया हुआ JSON बैकअप उसमें सीधे इंपोर्ट हो जाएगा।

---
## कनेक्टेड सोशल लिंक्स
- YouTube: https://youtube.com/@hsp_defence_academy
- Instagram: https://www.instagram.com/victorymindset_official
- Facebook: https://www.facebook.com/share/1JvbW2ZmCe/
- Telegram: https://t.me/hspdefenceacademy
- WhatsApp Only: https://wa.me/918937913561 (8937913561 — no call number)
- Contact Email: hspdefenceacademy@gmail.com
