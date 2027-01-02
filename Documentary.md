# Documentary — Daily Feature Log

Is file mein Documentary Website and App (story-video-maker) ki rozana nayi features ka record hai.

## 2026-11-14 — Ek click mein poori video tayyar (Poori Video Tayyar Karo)

**Kya karti hai:** Project page ke progress card mein ek bara button "Poori Video Tayyar Karo" hai. Ek click par app pehle project ki target length tak baaqi saare scenes khud plan karta hai (narration + image prompts), phir har us scene ki tasveer auto-generate karta hai jis ki tasveer abhi nahi bani. Kaam ke dauraan live progress dikhta hai (misal: "Scene 4/4 tayyar ho raha hai — tasveer 3/3 ban rahi hai…") aur button disabled rehta hai. Sab mukammal hone par "Video tayyar hai!" ka message aata hai aur player Scene 1 se poori video chalane ke liye tayyar ho jata hai.

**Code summary:** Naya server action jo planMoreScenes aur generateSceneImage ko ek loop mein chalata hai — pehle target length tak scenes plan karta hai, phir har scene ki image banata hai. Pehle se tayyar scenes aur tasveerein dobara nahi banti; jin scenes ke liye user ne "Tasveer na banao" kaha hai, woh skip rehte hain; koi scene ya tasveer fail ho jaye to usay note karke baaqi kaam jaari rehta hai aur end mein summary mein bataya jata hai. UI mein progress card par button, live status text, disabled state aur completion message add hua.

## 2026-11-13 — YouTube Publish Kit

**Kya karti hai:** Har project ke liye YouTube publish kit banata hai — click-worthy title, description aur hashtags — jo project ke title, topic aur opening narration se likha jata hai. Kit ko edit karke save bhi kiya ja sakta hai.

**Code summary:** Naye server actions generatepublishkit aur updatepublishkit; project par publishTitle, publishDescription aur publishTags fields save hote hain.

## 2026-11-15 — Naye Video Styles — Kainaat (Space), Khel (Sports), Bachon ki Seekh / General Knowledge

**Date:** 15 November 2026

**Feature:** Documentary Website and App mein 3 naye video types/styles add hue — (1) Documentary — Kainaat (Space): khala, sitare, sayyaron ki documentary, hairat-angez narration, cinematic realistic space photography style tasveerein; (2) Documentary — Khel (Sports): khel aur khiladiyon ki documentary, joshili narration, dynamic sports photography style tasveerein; (3) Documentary — Bachon ki Seekh / General Knowledge: bachon ke liye simple asaan narration, bright friendly educational illustration style tasveerein.

**Kya karti hai:** video banane wale form ke style picker mein teenon naye options "Documentary" group ke neeche dikhte hain; har style ka apna planner tone aur apna imageStyle hai, is liye scenes ki kahani aur tasveerein usi style ke mutabiq banti hain; purane styles aur pehle se bane projects bilkul waise hi kaam karte hain.

**Code summary:** client ke style picker (STYLES list) mein 3 naye options — space, sports, kids_gk; server ke STYLES record mein har naye style ke liye apna tone aur imageStyle (space: cinematic realistic space photography; sports: dynamic sports photography; kids_gk: bright friendly educational illustration); createProject ke style enum mein teenon naye styles shamil; koi schema/migration change nahi, style text column hai.
## 2026-11-16 — Scene Reorder (Upar/Neeche)
- Feature: Har scene ke saath "Upar" (↑) aur "Neeche" (↓) buttons — scene list mein bhi aur editor timeline ke har clip ke neeche bhi. Scene pichle/aglay scene se jagah badalta hai aur nayi tartib server par save hoti hai, is liye player, timeline aur .webm/.srt export sab nayi tartib mein chalte hain.
- Pehle scene ka "Upar" aur aakhri scene ka "Neeche" button disabled hai; tasveer aur narration scene ke saath move hote hain; "Na karo" (skip) wali scene bhi reorder ho sakti hai.
- Code summary: Naya server action `moveScene` — scene ki position ko padosi scene se swap karta hai (position column update, scenes hamesha position ke hisaab se sort hoti hain). Client mein Studio ke scene-list action row aur editor timeline clip strip dono mein Upar/Neeche buttons; pehle/aakhri scene par disabled. Purani features (auto tasveerein, gapless voice, YouTube Publish Kit, ek-click poori video) untouched.
- Verify hua: sandbox test project (4 scenes) par move down/up karke tartib badli aur dobara kholne par wahi tartib mili; pehle scene par "up" safe no-op raha.

## 2026-11-17 — Project Duplicate (Copy Banao)

- Feature: Meri videos list mein har project card ke neeche "Duplicate (Copy banao)" button — ek click par us project ki poori copy ban jati hai: title wahi + " (Copy)", saari scenes (narration, image prompts aur bani hui tasveerein) aur YouTube Publish Kit bhi copy hota hai. Copy list mein sab se upar aati hai aur bilkul alag project ki tarah khulti hai — copy ko edit karne se original par koi farq nahi padta, dobara prompt likhne ki zaroorat nahi.
- Code summary: Naya server action `duplicateProject` — project ki copy banata hai (nayi id), uski saari scenes nayi ids ke saath copy karta hai (narration, image prompt, image URL aur "tasveer na banao" choice samet) aur publish kit fields bhi copy karta hai. Client mein "Meri videos" list ke har project card par Duplicate button; copy banne par list refresh hoti hai aur copy sab se upar dikhti hai. Purani features untouched.
- Verify hua: sandbox test project (4 scenes, 4 tasveerein) duplicate kiya — copy mein 4/4 scenes aur 4/4 tasveerein aayeen; copy ki narration edit karne par original unchanged raha; test copy delete kar di.

## 2026-11-18 — Thumbnail / Poster Image (Title-Card Poster)

- Feature: Har project ke liye "Poster banao" button — project ke title, topic aur style bible se asal cinematic 16:9 poster image generate hoti hai (tasveer mein koi text nahi — title app khud overlay karta hai). Poster project ke saath save hoti hai aur "Meri videos" list ke project card par thumbnail ban kar dikhti hai. Player mein video shuru hone se pehle poster + title wala title card aata hai, aur .webm export ke opening card mein bhi wahi poster lagti hai. "Dobara banao" se nayi poster banti hai aur "Download karo" se poster file download hoti hai — YouTube thumbnail ke tor par use kar sakte hain. Project duplicate karne par poster bhi copy ke saath copy hoti hai.
- Code summary: Naya server action generatePoster — project ke title/topic/style bible se poster image generate karke project par posterUrl (poster blob key) ke tor par save karta hai; migration 0004 poster_blob_key applied. Client mein Studio mein "Poster banao" button (progress ke saath), project card par poster thumbnail, player mein poster + title wala opening title card, .webm export mein poster wala opening card, "Dobara banao" aur "Download karo" buttons; duplicateProject poster ko bhi copy karta hai. Purani features untouched.
- Verify hua: sandbox test project par generatePoster call ki — asal generated image ka blob URL mila; dobara kholne par posterUrl wahi raha (persistence confirm); duplicate ki copy mein bhi wahi posterUrl aaya; test projects delete kar diye.

---
## 2026-11-19 — Subtitle Size aur Rang (Subtitle Style)

- Feature: Studio player mein "Subtitle style" setting — Size: Chhota / Darmiyana / Bara; Rang: Safed, Peela, Hara, Gulabi, Neela. Choice stage par foran live lagoo hoti hai — Play ke dauraan subtitle naye size/rang mein dikhta hai. Choice project ke saath server par save hoti hai, dobara kholne par wahi style milta hai; naye project ka default Safed + Darmiyana hai. Export mein bhi wahi style jata hai: .webm video mein subtitles usi size/rang mein banti hain, aur .srt file mein rang ka <font color> tag shamil hota hai. Project duplicate karne par subtitle style bhi copy hoti hai.
- Code summary: Projects par naye fields subtitleSize aur subtitleColor (nayi migration) + naya server action updateSubtitleStyle — choice server par save hoti hai aur getProject/listProjects wahi style return karte hain. Client mein Studio ke player controls mein Subtitle style row — 3 size pills (Chhota/Darmiyana/Bara) aur 5 rang pills (Safed/Peela/Hara/Gulabi/Neela); stage ka live subtitle aur .webm export canvas wahi size/rang use karte hain; .srt export mein <font color> tag aata hai; duplicateProject subtitle style bhi copy karta hai. Purani features untouched.
- Verify hua: sandbox test par updateSubtitleStyle(large, yellow) save hua aur getProject ne large/yellow return kiya (persistence confirm); Studio mein Bara + Peela click karne par stage subtitle foran bara aur peela dikha; duplicate ki copy mein style saath aayi; build/audit pass, no console errors.


---

## 2026-11-20 — Video Search (Meri Videos Dhoondhna)

- Feature: "Meri videos" list ke upar ek search box — title ya prompt/topic likhte hi list foran filter ho jati hai (case-insensitive); jo videos match nahi karti woh chhup jati hain. Search ke dauraan count dikhta hai ("N videos mili — kul M mein se"); koi match na mile to "Koi video nahi mili" ka saaf message aur "Search saaf karein" button. Input ke andar ✕ button se search foran saaf hoti hai. Har video card par us ka Topic (prompt) bhi dikhta hai taake prompt se mile hue matches list mein hi nazar aayein.
- Code summary: Client-side filter — App.tsx mein search state; listProjects se aaye title + prompt par case-insensitive match; list filteredProjects render karti hai; count line, no-results empty state aur dono clear buttons wired hain. Koi server/schema change nahi — listProjects pehle se title aur prompt return karta hai. Purani features untouched.
- Verify hua: build/audit pass; search state, filter, count, empty state aur clear buttons App.tsx mein wired; list filteredProjects render karti hai aur cards par Topic line dikhti hai.


---

## 2026-11-21 — Background Music (Pas-e-Manzar Music)

- Feature: Studio player mein "Background Music" section — mood chuno: Koi music nahi, Sukoon (calm), Josh (epic), Khushi (happy), Suspense — aur volume slider (default 25%, halki awaz jo narration ke neeche dabi rahe). Music koi file nahi: browser mein Web Audio API se procedurally banti hai (har mood ka apna chord progression + bass + halki melody loop), bilkul royalty-free — koi copyright masla nahi. Video Play karne par music saath loop mein bajti hai, Pause/Stop ya video khatam hone par ruk jati hai, aur mood/volume badalna chalti music par foran lagoo hota hai. Pasand har project ke saath server par save hoti hai — video dobara kholo to wahi mood/volume milta hai, aur Duplicate (Copy banao) par copy mein bhi wahi music setting jati hai. Download wali .webm video mein bhi wahi music usi volume par record hoti hai.

- Code summary: Naya server action updateMusicSetting + projects par naye fields musicMood aur musicVolume (migration 0006; purane projects ko default mood "none" / volume 25 mila). Client mein MusicEngine — Web Audio API se procedural ambient loops (har mood: apne chords, bass aur halki melody; gain node se volume, narration ke neeche halka); Studio player mein Background Music section (5 mood pills + volume slider, mood band par slider disabled); play/pause/stop aur unmount par engine start/stop; .webm export mein MusicEngine ka MediaStreamDestination canvas video track ke saath mila kar MediaRecorder se record hota hai (opus); mood band ho to purana sirf-video export chalta hai; duplicateProject music setting bhi copy karta hai. Purani features untouched.

- Verify hua: sandbox par migration 0006 apply hui; updateMusicSetting ne calm/40 save kiya aur dobara kholne par wahi mila; duplicate ki copy mein musicMood "calm" / musicVolume 40 aya; live probe mein Studio mein paanchon moods + slider render hue aur reload ke baad Sukoon selected mila; build/audit pass, no console errors. Note: .webm export ki music-mixing wiring source + build mein confirm hai; downloaded file ki awaz ka live test probe mein mumkin nahi tha (poora real-time export chalana parta) — player mein music live verify hui hai.


---

## 2026-11-22 — Apni Scene Add Karo (Add Your Own Scene)

- Feature: Studio/editor mein "Apni scene add karein" section — user apni khud ki narration line likh sakta hai aur jagah chun sakta hai: video ke aakhir mein ya kisi maujooda scene ke baad. Add karte hi app us line ke liye matching image prompt banata hai aur uski tasveer auto-generate karta hai; timeline aur scene list mein "Ban rahi hai…" dikhta hai, aur fail ho to "Tasveer banao" se dobara ban sakti hai. Nayi scene bilkul aam scene ki tarah kaam karti hai: gapless narration queue mein boli jati hai, stage par tasveer + subtitle dikhte hain, Upar/Neeche reorder aur delete chalte hain, aur .webm/.srt export mein shaamil hoti hai. Ek se zyada apni scenes add ho sakti hain, aur Project Duplicate par apni scenes bhi copy mein jati hain.

- Code summary: Naya server action addCustomScene — user ki narration line se project ki style bible aur picture-match rule ke mutabiq matching English image prompt banata hai, scene ko sahi position par insert karta hai (baad wali scenes ki positions shift karke). Client mein Studio mein "Apni scene add karein" section (Publish Kit ke baad): narration textarea, jagah ka select (end ya kisi scene ke baad), khaali line par error; add par stage nayi scene par jata hai aur makeImage se tasveer banti hai; auto-editor loop se race rokne ke liye nayi scene autoTried mein daal di jati hai. Koi schema/migration change nahi. Purani features untouched.

- Verify hua: sandbox test project (4 scenes) par addCustomScene se ek scene Scene 2 ke baad position 3 par insert hui, purani scenes 3→4, 4→5 shift huin, aur image prompt narration se match karta tha; dusri custom scene end par position 6 par judi; generateSceneImage custom scene par chala (image URL mila); moveScene down custom scene par chala; duplicateProject ne copy mein 6 scenes (custom scenes aur bani hui tasveer samet) copy kiye; build/audit pass.

---

## 2026-11-23: Tasveer Dobara Banao (Regenerate Scene Image)

- Studio/editor mein har us scene ke liye jiski tasveer pehle se bani hui hai, "Tasveer dobara banao" button — scene list aur editor timeline dono jagah.
- Dabane par server wahi narration aur project ki style bible se nayi variation banata hai: har dafa 8 mukhtalif camera angles mein se ek random angle/composition ke saath, taake nayi tasveer purani se waazeh tor par mukhtalif ho.
- Banate waqt "Nayi tasveer ban rahi hai…" dikhta hai aur purani tasveer tab tak dikhti rehti hai jab tak nayi na aa jaye; fail ho to purani tasveer wahi rehti hai aur dobara koshish ho sakti hai.
- Nayi tasveer server par purani ki jagah save hoti hai — reload ke baad bhi player, timeline, .webm export aur project duplicate mein nayi tasveer aati hai. Jinki tasveer abhi bani nahi, unke liye "Tasveer banao" button waisa hi hai.
- Code summary: `generatesceneimage` action mein `force` option — nayi variation ke liye 8 angles mein se random angle seed; client mein alag `regenBusy` state jo purani imageUrl ko refetch tak barqarar rakhti hai; scene list, timeline aur stage par regenerate button aur status.

## 24 November 2026 — Scene ki Narration Badlo (Edit Scene Narration)
- Studio/editor mein har scene ke saath "Narration badlo" button (scene list aur editor timeline dono jagah); timeline se dabane par editor usi scene par khul kar scroll ho jata hai.
- Dabane par us scene ki narration line editable textarea mein khulti hai — Save/Cancel; khaali line save nahi hoti.
- Save karne par nayi line server par save hoti hai (reload ke baad bhi rehti hai) aur player, stage, subtitles, .srt aur .webm export — sab mein nayi line aati hai; scene ki jagah/order aur baaki scenes bilkul waisi hi rehti hain.
- Jis scene ki tasveer pehle se bani hui hai, save ke baad poochha jata hai "Tasveer bhi nayi line ke mutabiq dobara banao?" — Haan par tasveer nayi line ke mutabiq dobara banti hai, Na par purani tasveer rehti hai; bina-tasveer scene par ye sawal nahi aata.
- Code: server par maujood updateSceneNarration action ko UI se jora gaya (scene list + editor timeline); scene list mein pehle se maujood basic "Line edit karein" editor ko poori feature mein badla gaya; regen prompt sirf tab aata hai jab line badli ho aur scene ki tasveer maujood ho, aur "Haan" maujooda generateSceneImage (force=true) se tasveer dobara banata hai.

## 25 November 2026 — Video ka Naam Badlo (Rename Project)
- "Meri videos" list ke har card mein "Naam badlo" button aur Studio mein title ke saath waisa hi editor — title inline edit hota hai (Save/Cancel; khaali naam save nahi hota).
- Naya naam server par save hota hai: reload ke baad bhi list, Studio, player/title card aur search mein naya naam dikhta hai; project duplicate karne par copy ko naya naam milta hai.
- Sirf title badalta hai — scenes, tasveerein, narration, poster, background music, subtitle style aur YouTube publish kit bilkul waisi hi rehti hain.
- Code summary: naya server action `renameProject` (title trim + min 1 validation, sirf title update karta hai); client mein list card aur Studio dono jagah inline rename editor; save par project detail refetch aur projects list invalidate hoti hai taake har jagah naya naam dikhe.




## 2026-11-26 — Video ki Script Download karein
- Studio mein YouTube Publish Kit ke neeche naya "Script" section: project ka title aur topic upar, phir har scene ki narration line "Scene 1, Scene 2, ..." number ke saath, scenes ke maujooda order mein.
- "Script download karein (.txt)" button: dabane par asal .txt file download hoti hai jisme title, topic aur saari numbered narration lines hoti hain.
- Script koi alag stored copy nahi — Studio ke live scenes data se banti hai, is liye narration badalne, scene add/delete ya reorder karne ke baad script aur download dono mein wahi nayi haalat dikhti hai.
- Code summary: client-side hi hai — App.tsx mein naya ScriptSection component (PublishKit ke baad render hota hai, getProject detail query ke live scenes istemal karta hai); download pehle se tested downloadText/downloadBlob helper (Blob + anchor click) se hoti hai, wahi jo Publish Kit ki .txt download istemal karti hai. Koi naya server action, schema ya migration nahi; baaki features untouched.




## 2026-11-27 — Narration Speed Control (0.75x / 1x / 1.25x)
- Player mein "Awaz ki speed" dropdown mein teen standard presets add hue: 0.75x (Aahista), 1x (Normal), 1.25x (Tez).
- Maujooda options (0.9 Slow, 0.98 Normal, 1.08 Tez) barkarar hain; dropdown mein ab 6 options ascending order mein hain.
- Chuni hui speed har narration utterance par lagu hoti hai (SpeechSynthesisUtterance.rate) aur localStorage "svm-voice-rate" mein save rehti hai; reload validation range 0.75–1.25 tak badha di gayi taake naye presets video dobara kholne par bane rahein.
- Code summary: client-side change in client/src/App.tsx only — voice-rate select options extended, chooseRate persistence unchanged, no server action, schema ya migration nahi; baaki features untouched.
  


## 2026-11-28 — Scene ki Copy Banao (Duplicate Scene)

- Feature: Studio/editor mein har scene ke saath "Copy banao" button (scene list aur editor timeline dono jagah). Dabate hi us scene ki poori copy usi ke foran baad lag jati hai — wohi narration, wohi image prompt aur wohi bani hui tasveer. Baaki scenes ki tartib waisi hi rehti hai, aur stage nayi copy par chala jata hai.
- Copy bilkul alag scene hai: uski narration ya tasveer badalne se original par koi farq nahi padta; copy par Upar/Neeche reorder, narration badlo, tasveer dobara banao aur delete bhi aam scene ki tarah chalte hain.
- Player, timeline aur .webm/.srt export sab copy ko uski jagah par dikhate/chalate hain, kyunke sab scenes ko position ke hisaab se padhte hain.
- Code summary: Naya server action `duplicateScene` — scene ki copy nayi id ke saath banata hai (narration, image prompt, image blob URL aur "tasveer na banao" choice samet), copy ko original ke foran baad insert karta hai aur baad wali scenes ki positions shift karta hai. Client mein scene list aur editor timeline dono mein "Copy banao" button; copy banne par stage nayi copy par jata hai. Koi schema/migration change nahi. Purani features untouched.
- Verify hua: sandbox test mein scene (position 2, tasveer samet) duplicate ki — copy position 3 par wohi narration/image prompt/image ke saath aayi, baad wali scenes 3→4, 4→5 shift huin; copy ki narration badalne par original unchanged raha; build/audit pass.


## 2026-11-29 — Video ki Lambai Badlo (Change Target Duration)

- Studio mein ab har video ki target lambai badli ja sakti hai: progress card mein "Video ki lambai badlo" buttons (1 minute, 5, 10, 30 minute, 1 ghanta). Click par nayi lambai server par save hoti hai aur reload ke baad bhi wahi rehti hai.
- Progress bar aur "tayyar" haalat nayi lambai ke hisaab se dikhte hain; "Poori Video Tayyar Karo" nayi lambai tak scenes aur tasveerein banata hai.
- Lambai chhoti karne par bani hui scenes/tasveerein delete nahi hotin — video bas "tayyar" dikhta hai; barhane par purani scenes waisi hi rehti hain, sirf baaqi lambai ke naye scenes bante hain.
- Code summary: Naya server action `updateTargetDuration` — project ki `target_seconds` update karta hai (sirf wahi field; scenes, tasveerein, narration untouched). Client mein progress card par lambai buttons; progress %, scriptComplete, planMoreScenes aur prepareFullVideo pehle se summary/row ki targetSeconds parhte hain, is liye nayi lambai har jagah khud lagoo hoti hai. Koi schema/migration change nahi — `target_seconds` column pehle se maujood tha. Purani features untouched.
- Verify hua: sandbox test mein project 2 ki lambai 60s se 600s ki gayi — sceneCount 4 aur readyScenes 4 bilkul waisay hi rahe; phir wapas 60s ki gayi — scenes phir bhi 4/4 mehfooz, estimatedSeconds 66 target 60 se zyada hai is liye video complete count hota hai (koi deletion nahi); build/audit pass.


## 2026-11-30 — Scene ki Narration Dobara Likho (AI se nayi line)

Har scene ke liye scene list aur editor timeline mein "Narration dobara likho" button. Dabane par naya server action `rewriteSceneNarration` AI se usi scene ki narration line dobara likhta hai — wahi mauzu, wahi andaaz, naye alfaaz, aur purani line ke word count ke ±6 alfaaz ke andar lambai. Sirf narration save hoti hai; scene ki tasveer aur image prompt bilkul nahi badalte. Nayi line player, subtitles, .srt export, .webm export aur script download mein khud aa jati hai. Jab tak nayi line na aaye purani line hi dikhti rehti hai; fail ho to purani line mehfooz rehti hai aur dobara koshish ka message dikhta hai. Yeh maujood "Narration badlo" (khud likh kar badlo) se alag hai — AI se nayi line likhwane ki feature hai.


## 2026-12-01 — Scene Hatao (Delete Scene)

- Studio/editor mein har scene ke saath "✕ Hatao" button (scene list aur editor timeline dono jagah).
- Dabane par pehle usi scene ke neeche confirmation khulta hai — "Kya aap ye scene hatana chahte hain?" — "Haan, hatao" par hi scene server par hamesha ke liye delete hota hai; "Cancel" par kuch nahi hota.
- Delete ke baad baaki scenes ki positions server dobara 1..N kar deta hai, is liye hataya hua scene player, timeline, subtitles, .srt export, .webm export aur script download mein kahin nahi rehta; list/timeline foran refetch hoti hai aur success notice aata hai.
- Aakhri bacha hua scene delete nahi ho sakta — video mein kam az kam ek scene lazmi hai; client aur server dono par saaf message "Aakhri scene nahi hataya ja sakta — video mein kam az kam ek scene lazmi hai." dikhta hai aur scene mehfooz rehta hai.
- Code summary: Naya server action `deleteScene` — scene delete karta hai, baaki scenes ki positions renumber karta hai, aur aakhri scene par error deta hai. Client mein scene list aur editor timeline dono mein "✕ Hatao" button + inline confirmation panel; confirm par deleteScene call, phir project refetch, projects list invalidate, skip list se scene saaf, aur success notice. Koi schema/migration change nahi. Purani features untouched.
- Verify hua: sandbox test project (4 scenes) par position 2 ki scene delete ki — baaki scenes 1/3/4 renumber hokar 1/2/3 ho gayeen; aakhri scene tak delete karke aakhri wali par delete mana hua aur woh scene position 1 par mehfooz rahi; build/audit pass.


## 2026-12-02 — Scene ki Tasveer ka Prompt Badlo (Edit Scene Image Prompt)

- Studio ki scene list aur editor timeline dono mein har scene ke saath "Tasveer ka prompt badlo" button — dabane par scene ka maujooda image prompt inline textarea mein khulta hai (Save/Cancel; khaali prompt save nahi hota).
- Save naya server action `updateSceneImagePrompt` se hota hai — naya prompt scene row par save hota hai, reload ke baad bhi wahi prompt dikhta hai, scene list mein prompt ki chhoti line dikhti hai, aur duplicate scene/project mein wahi prompt jata hai.
- Save ke baad usi scene ke neeche "Is prompt se nayi tasveer banao" ka panel aata hai — dabane par maujooda `generateSceneImage` flow naye prompt se nayi tasveer banata hai; banate waqt purani tasveer dikhti rehti hai, fail ho to purani mehfooz rehti hai aur dobara koshish ho sakti hai; nayi tasveer player, timeline, .webm export aur duplicate mein khud aa jati hai.
- 23 Nov ki "Tasveer Dobara Banao" (wahi prompt, nayi variation) aur 24 Nov ki "Narration Badlo" bilkul waisi hi hain.
- Code summary: naya server action `updateSceneImagePrompt` (prompt trim + min 1 validation, sirf image prompt update karta hai); client mein scene list aur editor timeline dono mein prompt editor (inline textarea + Save/Cancel) aur regen panel; generateSceneImage (force=true) naye prompt se tasveer banata hai; `regenBusy` state purani tasveer ko generation ke dauraan barqarar rakhta hai. Koi schema/migration change nahi. Purani features untouched.
- Verify hua: sandbox test mein scene 5 ka prompt save hua aur getProject ne wahi prompt return kiya (narration, imageUrl aur baaki scenes unchanged); khaali prompt schema se reject hua; generateSceneImage (force=true) se naye prompt par nayi tasveer ka blob URL mila; test prompt wapas original par restore kar diya gaya; build/audit pass.

## 2026-12-03 — Shorts Version (Vertical 9:16)

- **Date:** 3 December 2026
- **Feature:** Shorts Version (Vertical 9:16)
- **Kya karti hai:** Studio mein Video Download section ke neeche ek naya "Shorts Version (Vertical 9:16)" section hai, jis mein "Shorts Version Banao (9:16)" button hai. Ek click par project ki pehli scenes se 60-second ki vertical version banti hai (agar video 60 second se chhoti ho to poori video use hoti hai), 720x1280 full-frame vertical canvas par — har scene image cover-crop karke poora frame bharti hai (no black bars, no blur fill). Subtitles frame ke neeche wale hisse mein project ki apni subtitle size aur colour setting ke mutabiq dikhte hain. Record hote hue progress indicator dikhta hai ("Shorts ban raha hai… %"); tayyar hone par "Shorts tayyar hai — Download karein" dikhta hai aur alag "<title>-shorts.webm" file download hoti hai, saath mein 9:16 preview player bhi milta hai. Chuni hui background music Shorts export mein bhi record hoti hai, bilkul normal export ki tarah.
- **Code summary:** Client-side change only, no server or schema change: Studio mein naya Shorts export flow jo existing export recorder reuse karta hai, 720x1280 canvas with cover-crop draw helper (drawCoverV), 60-second cap logic, subtitle rendering via project's subtitle style helpers (subtitleHex / shortsSubtitleMetrics), recording ke dauraan progress percentage, aur existing wrapLines helper mein backward-compatible optional maxLines parameter. All other features (projects, scenes, poster, publish kit, subtitle style) untouched.

## 2026-12-04 — Scene ko Doosri Video mein Copy Karo (Copy Scene to Another Project)

- Studio ki scene list aur editor timeline dono mein har scene ke saath "Doosri video mein copy karo" button — dabane par usi scene ke neeche user ki baaki videos ki list khulti hai (maujooda video list mein nahi hoti); koi doosri video na ho to saaf message dikhta hai.
- Jis video ko chunein, scene usi mein aakhir mein copy ho jata hai — narration, image prompt aur bani hui tasveer sameet. Copy bilkul alag scene row hai: uski narration badalne ya tasveer dobara banane se asal scene par koi farq nahi padta.
- Target video ki baaki scenes aur unki tartib bilkul waisi hi rehti hai; copy hone par confirmation notice dikhta hai ke scene kis video mein kis number par gaya. Usi video mein copy karna mana hai — server saaf error deta hai.
- Code summary: Naya server action `copySceneToProject` — scene ki narration, image prompt aur image URL copy karke target project mein nayi scene row banata hai (position = target ki aakhri position + 1); same-project copy par error. Client mein scene list aur editor timeline dono mein per-scene copy button + target project picker (maujooda project excluded) + confirmation notice; copy ke baad target project refetch hota hai. Koi schema/migration change nahi. Purani features untouched.
- Verify hua: sandbox test mein project 1 ki scene 2 project 2 mein copy hui — nayi scene id 9, position 5 (aakhir mein), narration + image prompt bilkul same; target ki asal 4 scenes positions 1–4 par unchanged raheen; same-video copy server ne error se reject ki; copy ki narration badalne par asal scene unchanged raha; build/audit pass.




## 2026-12-05 — Scene ki Duration Badlo (Per-Scene Display Duration)
- Har scene ki display duration ab 2–30 seconds ke darmiyan set ki ja sakti hai, ya "Auto" par rakhi ja sakti hai (narration ke word-count se ~130 wpm estimate, jaisi pehle thi).
- Scene list aur editor timeline dono mein har scene ke saath − / + buttons aur Auto button; Auto par maujooda effective duration (~Xs) dikhta hai.
- Player mein scene tab badalta hai jab narration khatam ho AUR chosen duration poori ho — jo bhi baad mein ho; narration kabhi nahi kat-ti.
- .webm export aur .srt download ki segment timing bhi isi effective duration ke hisaab se hoti hai.
- Purani scenes default Auto hain, is liye bani hui videos ki lambai aur exports nahi badle. Scene duplicate, doosri video mein copy, aur poori video duplicate par duration setting saath copy hoti hai. Nayi add ki hui scene default Auto hoti hai.
- Code summary: scenes table mein naya nullable column duration_seconds (migration 0007); naya server action updateSceneDuration (validation 2–30s, null = Auto); client mein scene list aur timeline mein duration controls; player mein hold logic aur timer chain effective duration se wired; .srt aur .webm export timing ke liye sceneSeconds/exportSegSeconds helpers. Shorts export jaan-boojh kar purani timing par rakha gaya. Build typecheck pass; sandbox mein verify: purani scenes durationSeconds null, 12s set hua, 1s/31s reject, null se Auto, duplicate/copy ne duration copy ki.


## 2026-12-06 — Scene ko Video se Chhupao (Skip Scene)

- Har scene ke saath Studio ki scene list aur editor timeline dono mein "Chhupao" / "Wapas dikhao" toggle — chhupane par scene DELETE nahi hota, us ki narration aur tasveer server par mehfooz rehti hai.
- Chhupi hui scene player ki narration queue, stage, subtitles, .webm export, .srt download, Shorts (9:16) aur script download mein bilkul nahi aati; scene list aur timeline mein woh dimmed dikhti hai "Chhupi hui" badge ke saath.
- Ek click se wapas dikhai ja sakti hai — tasveer dobara banane ki zaroorat nahi.
- Aakhri dikhai dene wali scene nahi chhupai ja sakti — video mein kam se kam ek scene lazmi hai (client par saaf message, server par bhi wahi rule).
- Auto image generation chhupi hui scenes ki tasveer nahi banati; "Tasveer banao" se manually phir bhi ban sakti hai.
- Scene duplicate, doosri video mein copy, aur poori video duplicate par chhupi/dikhi setting saath copy hoti hai; progress/target ka hisaab sirf dikhai dene wali scenes se hota hai.
- Code summary: scenes table mein naya boolean column skipped (migration 0008); naya server action updateSceneSkipped (aakhri visible scene ko skip karne par error); client mein scene list aur timeline mein toggle + badge; player queue/timer chain, stage index, .srt, .webm/Shorts export aur ScriptSection sab ek hi visibleScenes list se chalte hain. Build/audit pass.
- Verify hua: sandbox test project (4 scenes) par scene chhupane se skipped:true aaya, imageUrl waisi hi rahi, estimatedSeconds 66 se 49 ho gaya (17 sec kam), visibleScenes 4→3; duplicate ne skipped:true copy kiya; aakhri visible scene chhupane ki koshish server ne reject ki; teeno scenes wapas dikhane par project asal haalat mein wapas aa gaya.


## 2026-12-07 — Video List se Delete Karo (Delete from "Meri videos" List)

- "Meri videos" list mein har project card par ab "Naam badlo" aur "Duplicate (Copy banao)" ke barabar "Delete karein" button bhi hai — video delete karne ke liye ab project khol kar Studio ke neeche scroll karne ki zaroorat nahi.
- Button dabane par usi card par Studio wala hi do-step confirm khulta hai: "Ye video aur is ke tamam scenes delete ho jayenge?" — "Haan, delete karein" / "Cancel". Confirm par hi delete hota hai; Cancel par kuch nahi hota, is liye ghalti se delete nahi hota.
- Confirm par maujooda deleteProject action video aur uske tamam scenes delete kar deta hai aur list turant refetch hokar update ho jati hai.
- Studio ke andar wala delete button bhi barkarar hai; rename, duplicate, duration, skip, copy-to-project aur Shorts (720x1280 full-frame) ka behaviour bilkul waisa hi hai.
- Code summary: Client mein list card ke action row mein "Delete karein" button — click sirf deleteAskId set karta hai (koi API call nahi), jo card ki action row ko Studio wale do-step confirm se badal deta hai; "Haan, delete karein" par maujooda api.deleteProject mutation chalti hai, jiski onSuccess listProjects query invalidate karke list refetch karti hai; onError par notice dikhta hai. Koi server action, schema ya migration change nahi — deleteProject pehle se scenes phir project delete karta hai. Build/audit pass.
- Verify hua: build/audit pass; list card mein teeno buttons (Naam badlo, Duplicate, Delete karein) wired; confirm ke baghair koi delete call nahi; maujooda 2 projects aur 8 scenes ko haath nahi lagaya gaya.


## 2026-12-08 — Poster ke liye scene ki tasveer chunna (Use a scene's image as poster)
- **Kya karti hai:** Studio ki scene list aur editor timeline mein har tasveer-wali scene ke paas ab "Poster banao" button hai. Click karne par us scene ki bani hui tasveer project ka poster/thumbnail ban jati hai. Wahi poster project card par, player ke opening title card mein aur .webm export mein dikhta hai, reload ke baad bhi rehta hai, aur duplicate project mein copy hota hai. Poster ko AI "Poster banao" se ya kisi aur scene ki tasveer chun kar kabhi bhi badla ja sakta hai. Bina-tasveer wali scene poster nahi ban sakti (button nahi dikhta, server saaf error deta hai).
- **Code summary:** Naya server action setPosterFromScene — scene ki imageUrl ko project ke poster par save karta hai, koi nayi tasveer generate nahi hoti; client mein scene row aur timeline mein "Poster banao" button, detail refetch + projects invalidation + poster notice; koi schema change nahi.

## 2026-12-09 — Video ki Zubaan Badlo (Translate Video Language)

- **Kya karti hai:** Studio mein naya section "Video ki zubaan badlo" — target zubaan chunein (Roman Urdu, Urdu, Hindi, English) aur "Translate karein" dabayein; ek click par AI har scene ki narration line ko chuni hui zubaan mein translate karta hai — wahi matlab, wahi facts, wahi lamha, taqreeban wahi lambai. Sirf narration badalti hai: image prompt, bani hui tasveerein, poster, background music aur subtitle style bilkul waisi hi rehte hain.
- Translate hote waqt live progress dikhta hai ("Scene i/N translate ho rahi hai…") aur purani narration tab tak har jagah dikhti rehti hai; koi scene fail ho jaye to us ki purani line mehfooz rehti hai aur aakhir mein notice un scenes ke number batata hai.
- Saari scenes kamyab hon to project ki zubaan bhi server par nayi ho jati hai — "Video aage badhao" ke naye scenes usi zubaan mein likhe jate hain aur voice picker usi zubaan ki awazein dikhata hai. Player, stage subtitles, .srt download, .webm export aur Script download sab mein nayi zubaan ki narration foran nazar aati hai.
- Video pehle se chuni hui zubaan mein ho to button ki jagah saaf likha aata hai ke video pehle se is zubaan mein hai — dobara translate nahi hota.

- **Code summary:** Naye server actions translateSceneNarration (har scene ki narration ko tested inference channel se target zubaan mein likhwata hai; imagePrompt aur imageBlobKey bilkul untouched) aur setProjectLanguage (project ki language update karta hai; baaki fields untouched); client mein Studio mein "Video ki zubaan badlo" section — zubaan select + Translate button, per-scene progress, fail hone par purani line barqarar + notice, sab kamyab hon to language update + refetch. Koi schema/migration change nahi.

- **Verify hua:** sandbox test mein translateSceneNarration ne Roman Urdu scene ko English mein translate kiya — matlab aur lambai barqarar, us scene ka imagePrompt byte-for-byte waisa hi raha aur baaki scenes bilkul untouched rahein; same-language guard test mein maujooda zubaan target rakhne par saaf error aaya aur kuch save nahi hua; setProjectLanguage ne project ki language English kar di aur poster/music/subtitle style/publish kit waisi hi rahein. Build/audit pass.
## 2026-12-10 — Video Export Quality (720p / 1080p)

- **Kya karti hai:** Studio ke "Video Download" section mein naya "Export Quality" setting hai — 720p (HD) aur 1080p (Full HD) do options. Chuni hui quality project ke saath server par save hoti hai (dobara kholne par wahi milti hai; naye project ka default 720p hai), aur Duplicate (Copy banao) par copy mein bhi wahi quality jati hai.
- Export dabane par .webm video chuni hui resolution mein banti hai: 720p par 1280x720 canvas, 1080p par 1920x1080 canvas — tasveerein, title card/poster segment aur subtitles usi resolution par scale hote hain (subtitle size/rang setting waisi hi rehti hai, sirf pixels 1.5 guna barhte hain). Chuna hua background music export mein pehle ki tarah shamil rehta hai.
- UI mein quality ke neeche saaf likha hai ke 1080p ki file bari hogi aur export mein thoda zyada waqt lagega. Shorts Version (9:16) bilkul waisa hi hai — ye setting sirf aam landscape .webm export par lagoo hoti hai. Purani videos ka default 720p hai, is liye un ka export bilkul nahi badla.
- **Code summary:** Projects par naya field exportQuality (migration 0009, default '720p'); naya server action updateExportQuality (enum '720p' | '1080p'); duplicateProject quality bhi copy karta hai; client mein Video Download section mein quality pills + note; exportVideo canvas resolution quality se leta hai (1080p par 1920x1080, 8 Mbps bitrate), drawCover/drawSegment aur subtitle metrics scale hote hain; Shorts code untouched.
- **Verify hua:** sandbox mein migration 0009 apply hui — purane projects ko exportQuality "720p" mila; updateExportQuality se 1080p save hua aur getProject ne "1080p" return kiya (persistence confirm); duplicate ki copy mein "1080p" aaya; Studio mein dono pills render hue, 1080p highlight hua, click par 720p select hua aur full reload + reopen ke baad bhi wahi raha. Build/audit pass, no findings. Note: poora 1080p MediaRecorder export probe mein real-time record ki wajah se nahi chalaya gaya — resolution wiring source review se confirm hai.

## 2026-12-11 — Video ka Style Badlo (Change Video Style)

- **Kya karti hai:** Studio mein naya section "Video ka style badlo" — wohi 14 styles jo video banate waqt milte hain (Documentary: Tareekh, Qudrat, Science, Maqamat, Shakhsiyat, Kainaat, Khel, Bachon ki Seekh; Kahani: Bachon ki Kahani, Sabaq Amoz, Adventure, Pur-asrar, Mazahiya, Islami), do groups mein pills. Maujooda style "· Maujooda" nishan ke saath highlight hota hai; doosra style chun kar Save dabane par style server par save ho jata hai aur reload ke baad bhi wahi rehta hai; duplicate copy mein bhi naya style jata hai.

- Asar sirf aage ke kaam par hota hai: "Video aage badhao" ya "Poori Video Tayyar Karo" se banne wale naye scenes naye style ke tone mein likhe jate hain, nayi ya dobara bani tasveerein naye imageStyle mein banti hain, aur publish kit / narration rewrite / translate bhi naya style parhte hain. Maujooda scenes, narration, bani hui tasveerein, poster, background music, subtitle style, video ki lambai aur zubaan bilkul waisi hi rehti hain — kuch delete ya dobara nahi banta. Save par notice dono baatein saaf batata hai. Video pehle se usi style mein ho to Save ki jagah saaf likha aata hai ke video pehle se is style mein hai.

- **Code summary:** Naya server action updateProjectStyle (style enum — wohi 14 keys jo createProject mein hain); sirf project ki style aur imageStyle (server ke STYLES map se) update karta hai, styleBible jaan-boojh kar untouched taake video ke characters/duniya wahi rahein; planMoreScenes, generateSceneImage/generatePoster, generatePublishKit, rewriteSceneNarration, translateSceneNarration aur addCustomScene sab pehle se project row se style padhte hain, is liye koi aur wiring nahi chahiye thi; duplicateProject style + imageStyle copy karta hai. Koi schema/migration change nahi.

- **Verify hua:** sandbox test mein updateProjectStyle ne project ka style nature se mystery badla, baaki fields (language, target, scenes, subtitle style, music) bilkul waisi hi rahein; invalid key "bogus_style" schema ne reject kar di; Studio probe mein 14 pills render hue, maujooda style highlight tha, Adventure chun kar Save par notice aaya aur refetch ke baad highlight Adventure par shift ho gaya (persistence confirm). Build/audit pass.

## 2026-12-12 — Pasandeeda Videos (Favorite Videos)

- "Meri videos" list mein har video card par star button hai: "☆ Pasandeeda karein" / "★ Pasandeeda hai".
- Favorite state database mein per project save hoti hai, is liye reload ke baad bhi pasandeeda videos yaad rehti hain; purani videos default non-favorite hain.
- Search ke saath "Sab videos" / "★ Sirf pasandeeda" filter hai, jo title/prompt search ke saath mil kar kaam karta hai; counts aur Roman Urdu empty-state message bhi sahi dikhte hain.
- Code summary: projects table mein `is_favorite` column (migration 0010, default 0), `updateProjectFavorite` server action favorite state save karti hai, aur client list star toggle + favorite filter + combined search filtering handle karta hai. Existing projects, scenes, images aur settings preserve hain.

## 2026-12-13 — Videos ko Sort Karo

- **Feature:** "Meri videos" list mein "Tartib (Sort)" control — videos ko "Nayi pehle" (default), "Purani pehle", "Naam A–Z" ya "Naam Z–A" tartib mein dikhana.
- **Kya karti hai:** Tartib foran bina page reload ke badal jati hai, maujooda Search (title/prompt) aur Pasandeeda filter (Sab videos / Sirf pasandeeda) ke saath mil kar bhi sahi kaam karti hai, sahi video count aur Roman Urdu empty-state ke saath. Naam wali tartib case-insensitive hai aur Urdu/Roman Urdu/English titles sab par chalti hai. Chuni hui tartib save ho jati hai, is liye page dobara khulne/reload par bhi wahi tartib milti hai.
- **Code summary:** Sort choice server par app_settings mein save hoti hai (migration 0011); getVideoSort / updateVideoSort actions sort choice ko parhte/likhte hain (default "newest"). Client par "Meri videos" list search + favorite filter ke baad chuni hui tartib apply karti hai. Build/audit pass; chaaron sort options, search+favorite combination aur reload par persistence verify hue. Existing projects/scenes/settings preserve hain.

## 2026-12-14 — YouTube Chapters (Timestamps)

- **Date:** 2026-12-14
- **Feature:** YouTube Chapters (Timestamps)
- **Kya karti hai:** Studio mein naya "YouTube Chapters (Timestamps)" section. Download wali video ki asal timing (title card + har scene ki export duration, saved scene tartib mein) se tayyar timestamps bante hain jo seedha YouTube description mein paste ho sakte hain. "Chapters copy karein" button aur .txt download dono hain. Har chapter YouTube rule ke mutabiq kam az kam 10 second ka hota hai, pehla chapter 00:00 se shuru hota hai, aur 3 se kam chapters hon to saaf note dikhta hai ke YouTube ko kam az kam 3 chapters chahiyein. Saath mein scene reorder par move ke baad confirmation toast bhi add hua (scene ab kis number par hai aur nayi tartib save ho gayi) — reorder pehle se maujood tha.
- **Code summary:** Client-side chapter builder jo export timing model (title card duration + per-scene export durations, skipped scenes excluded, saved order) reuse karta hai; 10-second minimum ke liye chhote scenes agle chapter mein merge hote hain; timestamps MM:SS / HH:MM:SS format mein; clipboard copy with fallback feedback aur Blob se .txt download; koi server/schema change nahi.
- **Kaise istemal karein:** Video kholo → Studio → "YouTube Chapters (Timestamps)" → "Chapters copy karein" → YouTube description mein paste kar do.

## 2026-12-15 — Channel Naam Watermark
- Kya karti hai: Studio mein naya section jahan channel ka naam (40 characters tak) likh kar watermark ON/OFF kiya ja sakta hai, jagah chuni ja sakti hai (neeche dayein / neeche bayein / upar dayein) aur size chuna ja sakta hai (chhota / darmiyana / bara).
- Istemal: Video kholo, Studio mein "Channel Naam Watermark" section mein apne channel ka naam likho — watermark foran player stage ke corner mein aur Shorts (9:16) preview par dikhega, aur download hone wali .webm video mein bhi shamil hoga.
- Code summary: Watermark setting (naam, on/off, jagah, size) har project ke saath server par save hoti hai; player aur Shorts preview mein semi-transparent background ke saath overlay dikhta hai; .webm export mein landscape aur Shorts dono ke canvas drawing mein har scene par watermark draw hota hai. Naam khaali ho ya toggle OFF ho to watermark kahin nahi dikhta, aur neeche wali jagah par woh subtitle bar ke upar rehta hai.
- Verification: Build/audit pass; naam, jagah aur size badal kar page reload karne par setting wapas aayi (server persistence), Shorts preview mein watermark dikha, OFF karne par band ho gaya.


## 2026-12-16 — Scene Transition Effect

Studio mein naya "Scene Transition" section: poori video ke liye ek transition style choose karein — Fade (naram ghulna, default), Zoom (ahista zoom-in), Slide (side se aana) ya None (koi effect nahi). Choice badalte hi player stage aur Shorts (9:16) preview par effect foran dikhta hai, "Save ho gaya ✓" confirmation ke sath server par project ke sath save ho jata hai, video dobara kholne par wahi style wapas aata hai aur duplicate project mein bhi copy hota hai. Download wali .webm video aur Shorts export mein bhi wahi transition canvas par record hota hai; subtitles, watermark aur narration timing par koi asar nahi, aur purani videos default Fade par pehle jaisi chalti hain.

Code summary:
- Server: projects table par naya transitionStyle column (default "fade"); nayi action updateTransitionSetting style validate karke (fade/zoom/slide/none) project row par save karti hai; duplicateProject setting copy karta hai; getProject/listProjects transitionStyle wapas bhejte hain.
- Client: Studio mein watermark section ke neeche "Scene Transition" section (4 option buttons, selected highlighted, save confirmation); player stage aur Shorts preview mein CSS keyframes (fade opacity, slide x-offset, zoom scale/Ken Burns) scene+style key remount se chalte hain.
- Export: .webm canvas drawSegment/drawSegmentV mein fade alpha blend, slide x-offset, zoom ahista scale, none foran cut record hota hai.


---
## 2026-12-17 — Scene Finder (Video ke andar scene dhoondhein)

**Feature kya karti hai:** Documentary Website and App ke editor mein scene list ke upar ek sticky "Scene dhoondhein… narration mein lafz likhein" search box add hua hai. Lambi video (khaas taur par 1 ghante wali, darjanon scenes) mein user koi lafz likhta hai to matching scenes ki tadaad foran dikhti hai (masalan "3 scenes mile"). "Agla" / "Pichla" buttons matches ke darmiyan jump karte hain — woh scene scroll hokar screen par aata hai aur ring/background, "Match 2/3" badge aur narration mein lafz ke mark ke saath wazeh highlight hota hai. Search case-insensitive hai aur Urdu/Hindi/English/Roman Urdu narration sab par kaam karti hai. Match na mile to "Koi scene nahi mila" message aata hai, ✕ button se search clear aur highlight khatam ho jata hai. Chhupi hui (skipped) scenes bhi matches mein aati hain lekin un ka "Chhupi hui" badge saaf rehta hai. Enter = Agla, Shift+Enter = Pichla, Escape = clear. Search sirf dhoondhne ke liye hai — player, export, reorder aur baaki features par koi asar nahi.

**Code summary:** Editor (client) mein scene-finder state (query, match scene ids, current match index) add hua; narration text par case-insensitive substring match se matching scenes compute hote hain; Agla/Pichla current match ko cycle karke scene card par scrollIntoView + highlight class/badge lagata hai aur narration mein matched lafz ko mark element se highlight karta hai; clear par query aur highlight reset ho jate hain. Koi server/database change nahi — search maujooda loaded scenes par client-side chalti hai, is liye purani videos par bhi foran kaam karti hai.

**Saath mein mazbooti (pehle se maujood features):** Scene Upar/Neeche reorder (⬆ Upar / ⬇ Neeche buttons, 40px mobile tap targets, pehle/aakhri scene par disabled, move ke dauran buttons lock, server par positions 1..N atomically save) aur teen video types (Documentary Kainaat/Space, Documentary Khel/Sports, Documentary Bachon ki Seekh) ko verify aur mazboot kiya gaya — ab type ka visual style scene likhne wale model ko bhi milta hai taake tasveer-prompts type ke mutabiq hon (Kainaat = cinematic NASA-style space, Khel = stadium/action, Bachon ki Seekh = bright friendly illustration).

## 2026-12-18 — Video Tayyari Report (Readiness Checklist)

**Kya karti hai:** Studio/project page par ek panel jo asal project data se live hisaab dikhata hai — kul/dikhai dene wale (visible)/chhupaye hue (skipped) scenes ki tadaad; kitne visible scenes ki tasveer tayyar hai (masalan 4/4) progress bar aur percentage ke saath; narration ke kul alfaaz; takhmina (estimated) video lambai target duration ke muqable mein; poster/thumbnail aur YouTube Publish Kit ke saamne ✓/✗ status. Jin visible scenes ki tasveer reh gayi ho unke scene-number buttons par click karne se editor usi scene par scroll karke use highlight kar deta hai ("Tasveer reh gayi" badge ke saath). Sab tayyar ho to "✓ Video publish ke liye tayyar hai", warna kya reh gaya hai woh ek line mein dikhta hai. Tasveer banne ya scene skip/unskip hone par report khud live update ho jati hai.

**Code summary:** Client-side panel maujooda project data (scenes, image status, skipped flag, poster, publish kit, target duration) se saare numbers calculate karta hai — koi naya database column/action nahi; missing-image scene chips editor ke maujooda scroll + highlight pattern ko reuse karte hain; Roman Urdu labels, mobile-responsive, koi text overflow nahi. Audit pass; asal projects par verify kiya gaya (4/4 tasveeron wali video mein 100% aur poster/kit ✗ status, 0/4 wali mein Scene 1–4 chips aur Scene 3 par click-jump + highlight, pehli tasveer bante hi live update).

## 2026-12-19 — Video Tags (Labels)

Har video project par apne tags lagayein (maslan: history, kids, youtube, ready, draft). Studio ke "Video Tags" section mein tag likh kar add karein aur chip par × se hatayein — tags server par save hote hain, zyada se zyada 8 tags per video, har tag 24 characters tak, khaali ya duplicate tag (History/history jaisa) Roman Urdu message ke saath ruk jata hai. "Meri videos" list mein har card par tag chips dikhte hain, upar "Tag filter" (select + chips, "Sab tags" se clear) hai, aur search box mein tag ka naam likhne se bhi video mil jati hai — filter search, sort aur "Sirf pasandeeda" ke saath mil kar kaam karta hai. Video duplicate karne par tags bhi copy ho jate hain, aur purani videos bina tags ke bilkul theek chalti hain.

Code summary: project row par tags save hote hain; naye server actions `addProjectTag` aur `removeProjectTag` tag add/remove kar ke validation (max 8 tags, max 24 characters, khaali/duplicate case-insensitive rok) ke saath save karte hain. Studio mein "Video Tags" section (add input + chips with ×), "Meri videos" cards par tag chips, list ke upar tag filter (select + chips + "Sab tags"), aur search tags ko bhi match karta hai. `duplicateProject` tags copy karta hai; purane projects ke tags khaali ([]) rehte hain.


## 2026-12-20 — Video Status Tracker

- **Feature:** Video Status Tracker (Draft / Tayyar / Upload Ho Gayi)
- **Kya karti hai:** Studio ke "Video Status" section se har video ka status Draft, Tayyar ya Upload Ho Gayi chuna ja sakta hai; status server par save hota hai aur reload/reopen par wahi milta hai. "Meri videos" list mein har card par rang-daar status badge dikhta hai, aur Sab / Draft / Tayyar / Upload Ho Gayi status filter (har status ki tadaad ke saath) search, pasandeeda filter, tag filter aur sort ke saath mil kar kaam karta hai. Purani/nayi videos aur duplicate copy Draft se shuru hoti hain; galat status value server reject kar deta hai, aur status badalne se scenes/images/settings nahi badalte.
- **Code summary:** projects table mein status column (default 'draft'), updateProjectStatus server action enum validation ke saath, duplicateProject status ko 'draft' reset karta hai, Studio Video Status section, card badge aur combined status filter UI.

## 2026-12-21 — Video Notes (Apne Notes)

Aaj ki nayi feature: har video/project ke liye apne personal notes.

- Studio screen mein "Video Notes / Apne Notes" section hai: bara textarea (mobile par asaan), character count, zyada se zyada 2000 characters.
- "Notes save karo" button notes ko server par usi project ke saath save karta hai, is liye page reload / app dobara kholne par notes wapas aa jate hain. Save par "Notes save ho gaye ✓" confirmation dikhta hai, aur unsaved changes hon to "Unsaved changes hain" warning nazar aati hai.
- Notes khaali karke save karne se notes clear ho jate hain ("Notes clear ho gaye ✓").
- "Meri videos" list mein notes wali video ke card par "📝 Notes" badge dikhta hai, aur search notes ke text ko bhi match karta hai (favorite/tag/status/sort filters ke saath kaam karta hai).
- Project duplicate karne par notes bhi copy mein aa jate hain.

Code summary:
- Server: projects table mein notes field; naya action `updateProjectNotes` sirf usi project row par notes save karta hai (scenes, tasveerein, narration, poster, publish kit aur baqi settings untouched), 2000 characters ki limit ke saath.
- Client: Studio mein notes section (textarea + character count + save button + saved/unsaved state), "Meri videos" card par 📝 Notes badge, aur search filter mein notes text match.
- Duplicate project notes ko bhi copy karta hai.
- Verify: build/audit pass (mobile overflow 0, console error nahi); notes save karke reload par wapas mile, duplicate mein copy hue, search se notes wala lafz match hua aur card badge dikha, unsaved warning aur clear flow bhi test hue. Test copies delete kar di gayin, asal videos untouched hain.

Istimal: video kholo → Studio mein "Video Notes / Apne Notes" section mein apne notes likho (upload plan, title ideas, kya change karna hai) → "Notes save karo" dabao.


## 2026-12-22 — Upload Plan (Upload ki Tareekh)

Har video ke liye planned YouTube upload date set kar sakte hain. Studio ke "Upload Plan (Upload ki Tareekh)" section mein date picker se tareekh chun kar "Tareekh save karo" se save aur "Tareekh hatao" se clear hoti hai, saved/unsaved state saaf nazar aata hai. "Meri videos" list mein card par 📅 badge tareekh ke saath relative label dikhata hai ("Aaj upload", "Kal upload", "X din baaki", tareekh guzar jaye to overdue rang mein "X din guzar gaye"), aur Upload Plan filter (Sab / Aaj upload / Aanay walay 7 din / Tareekh guzar gayi / Bina tareekh) search, favorites, tag aur status filters aur sort ke saath mil kar kaam karta hai. Duplicate copy par upload tareekh copy nahi hoti — copy bina tareekh ke start hoti hai.

Code summary:
- Project row par naya nullable `publishDate` field (YYYY-MM-DD); purani videos bina tareekh (null) rehti hain.
- Naya server action `updateProjectPublishDate`: date validate karta hai (galat format ya na-mumkin tareekh Roman Urdu error se reject), null par clear karta hai, aur sirf yehi field badalta hai — scenes, images, narration, poster, publish kit, tags, status aur notes untouched rehte hain.
- Studio mein Video Notes ke baad "Upload Plan (Upload ki Tareekh)" section: date picker, save/clear buttons, saved/unsaved state aur relative label preview.
- "Meri videos" cards par 📅 badge + relative label (user ki local date se calculate, overdue highlight) aur Upload Plan filter jo baaki filters/sort ke saath combine hota hai.
- `duplicateProject` copy ka `publishDate` null rakhta hai.


---

## 2026-12-23 — Video Series (Series ka Naam + Part Number)

**Kya karti hai:** Studio mein naya section "Video Series (Part 1, Part 2…)" hai jahan user apni video ke liye series ka naam (max 60 characters) aur part number (1–999) likh kar "Series save karo" se save kar sakta hai, aur "Series hatao" se clear kar sakta hai. Khaali naam ya galat part number par saaf Roman Urdu error milta hai. "Meri videos" list mein video ke card par "📺 <series> — Part <N>" badge dikhta hai, search series ke naam se bhi match karta hai (baaki filters ke saath mil kar), aur project duplicate karne par copy wahi series naam rakhti hai lekin part number ek barh jata hai (Part 3 ka copy Part 4; 999 ho to 999 hi rehta hai). Jiski series set nahi, uske copy ki bhi set nahi hoti.

**Code summary:** Migration 0018 se projects table mein seriesName aur seriesPart columns add hue. Naya server action `updateProjectSeries` naam (trim, max 60) aur part (1–999 poora number) validate karke save karta hai, ya dono null karke clear karta hai. `listProjects`/`getProject` ab series fields bhi return karte hain. Client mein Studio ka naya Video Series section, "Meri videos" card badge aur search match add hua; `duplicateProject` series naam copy karke part number min(999, part+1) set karta hai. Build + audit pass, mobile overflow 0, save/reload/badge/search/duplicate sab verify hue.


---

## 2026-12-24 — Hook & Retention Check

**What it does:** A new English-labelled section in the Studio, placed after the Video Readiness Report, that checks whether the video will hold viewers. It live-analyzes the visible (non-skipped) scenes' narration and shows a score out of 100 with a grade (Weak / Fair / Good / Strong). Opening-hook checks cover the first ~30 seconds of narration: opening length, greeting or slow intro detection, a question or curiosity cue, and a concrete detail such as a number. Pacing checks show total narration words, estimated spoken length, average words per scene, and flag the longest scene. A re-hook check counts scenes with a question or curiosity cue and flags the longest stretch without one. An ending check looks for a call to action or next-step cue in the last scene. Improvement tips appear only for checks that need work, with jump buttons to the opening, longest, and last scenes. A clear empty state shows when there is no visible narration yet. It recomputes live when narration is edited or scenes are skipped, shown, reordered, added, or deleted.

**Why:** Web research on documentary and AI video-maker tools and YouTube documentary scripting shows creators are advised to open with a strong hook in the first 30 seconds instead of a greeting or intro, re-hook viewers between beats, keep pacing tight, and end with a next-step call to action. The existing Video Readiness Report only checks production completeness, so this fills that gap.

**Code summary:** Client-side analysis of the visible scenes' narration in the Studio (no paid API, no API key, no payment service, no database change). The score is computed transparently from the opening, pacing, re-hook, and ending checks. Skipped scenes are excluded. The whole website UI remains English only; user content (titles, topics, narration, notes, tags, series names) was not changed. Verified in testing: a weak greeting opening scored 30/100 (Weak) with matching tips, a strong question-plus-number opening with a call-to-action ending scored 100/100 (Strong), and hiding a scene excluded it and recomputed the score live. Build and audit passed with no mobile overflow and no console errors.


---

## 2026-12-25 — Pinned Comment & End Screen Plan

**Research finding:** Current AI documentary tools ship a ready-to-post pack (titles, description, chapters, tags), and creator guidance shows pinned comments, cards, and end screens are free YouTube tools that many creators forget to set up. This feature adds that missing ready-to-post step for free, with no paid API or API key.

**What it does:** In the Studio for the open video, directly after YouTube Chapters, the new "Pinned Comment & End Screen Plan" panel generates a ready-to-paste pinned comment from the real video title, series name/part, and tags; an end screen plan with the start time for the last 20 seconds, the two recommended elements (next video/playlist + Subscribe), and a spoken line suggestion; and card suggestions near 25%, 50%, and 75% of the video, snapped to scene starts and never in the first 15 seconds. Short videos show a clear note when end screens need a longer video, and fewer cards are suggested when they would crowd the end screen.

**How to use it:** Open a video, go to Studio, and find "Pinned Comment & End Screen Plan" after YouTube Chapters. Fill in "Next video title", "Playlist name or link (optional)", and "Question for viewers" — the preview updates live as you type. Click "Save plan fields" to save them for that video, or "Clear plan fields" to reset. Use "Copy pinned comment" to paste into YouTube, "Copy full plan" for everything, or "Download plan (.txt)" to save the plan as a text file.

**Code summary:** Added three per-project saved fields (nextVideoTitle, playlistNameOrLink, viewerQuestion) with empty-string defaults via migration 0019 so existing videos open normally, a new updatePinnedCommentPlan server action to save/clear them, and copying of the fields in duplicateProject. The client panel computes timestamps from the same scene timing basis as YouTube Chapters/export (labelled as narration estimates before scene pictures exist, with a clear message and no fake timestamps when there are no scenes), builds the pinned comment/end screen/card text from real project data, and provides clipboard copy plus a .txt download. All UI text is English only and no paid API, key, or service was added.


---

## 2026-12-26 — Caption Check & VTT Download

**What it does:** A new "Caption Check & VTT Download" panel in the Studio live-checks the visible (non-skipped) scenes' captions using the same scene timing as the player and the .srt export. It shows a readability score out of 100 with a grade, average characters per second, how many scenes were checked, how many are hard to read, and the longest caption. Scenes that are too fast to read (over 20 characters per second), empty/very short, or very long (over 120 characters) are listed with their scene number, characters per second, character count, a plain-English reason, fix tips, and a "Go to scene" button that jumps to that scene in the editor. A "Download .vtt captions" button generates a valid WebVTT subtitle file in the browser from the same scenes and timings, named from the sanitised project title — in addition to the existing .srt download. The panel updates live when narration, scene order, skipped state, or scene duration changes. English only, free, no paid API or key.

**How to use it:** Open a video in the Studio, scroll to "Caption Check & VTT Download", fix any flagged scenes using the tips and "Go to scene" buttons, then click "Download .vtt captions" to save the .vtt subtitle file for YouTube or a web player.

**Code summary:** Client-side only, no database migration and no stored state. The panel derives everything from the current project data, reusing the existing sceneSeconds() timing helper shared with the player and .srt export so caption timings always match. Readability is scored from characters per second, caption length, and empty/short narration across visible scenes. The .vtt file is built in the browser as a Blob (WEBVTT header, numbered cues timed HH:MM:SS.mmm --> HH:MM:SS.mmm with each scene's narration) and downloaded with a sanitised title-based filename. Build/audit passed; verified on real project data at phone width (score, averages, flagged scenes, scene jump, live update on duration change, and valid VTT output).

---

## 2026-12-27 — Square 1:1 Version

**Research finding:** Current AI documentary and explainer video tools export in 16:9, 9:16 and 1:1 formats for every platform. This website already had the 16:9 main video and the 9:16 Shorts version, but no 1:1 square version for Facebook and Instagram feed posts, so today's feature adds the missing square format. (A WebVTT button was also placed beside the .srt download today, but WebVTT already existed from 2026-12-26, so it is not counted as today's new feature.)

**What it does:** Adds a Square 1:1 Version section in the Studio, right after the Shorts Version, with a live square preview: the scene picture cover-cropped to fill the square frame with no distortion or black bars, readable subtitles in the project's subtitle style, and the channel watermark shown when it is ON for the project. The Create Square Version (1:1) button records the full video in the browser on a 1080x1080 canvas — every ready, visible (non-skipped) scene in order with the same per-scene durations as the main export, plus transition, watermark and background music — and downloads it as a title-based -square-1x1.webm file, with progress and English error messages. When no scene pictures are ready, the button is disabled with a clear English message instead of producing a broken download.

**How to use it:** Open a video in the Studio, scroll to the Square 1:1 Version section after the Shorts Version, check the square preview, then press Create Square Version (1:1) and download the finished .webm file for Facebook or Instagram feed posts.

**Code summary:** Client-side only, free browser APIs, no paid API, key or payment service, English-only UI, and no schema or saved-data changes. It reuses the existing export recording approach (canvas captureStream, same as the Shorts and main exports) at exactly 1080x1080, the existing scene duration, transition, watermark and background-music logic, and the existing filename sanitizer. Build and audit passed with no mobile overflow and no console errors; verified on a real project at phone width — square preview rendered with subtitle, export completed and produced the download link and square in-page preview, and the empty state correctly disabled the button on a project with no pictures. The exported file bytes could not be extracted in the test session to measure dimensions directly; the 1080x1080 size is set by the recording canvas.


## 2026-12-28 — Best Moments Clip Finder

- What it does: A new Studio panel, placed after the Square 1:1 Version next to Shorts Version, that finds the strongest moments anywhere in the video for making Shorts and clips. Unlike Shorts Version, which takes the first 60 seconds, it ranks the top 5 clip-worthy moments (fewer if there are fewer scenes) from the visible scenes' real narration.
- How it works: Each moment is scored out of 100 from transparent signals — question hook, number or date, curiosity words, emotional or surprising words, short punchy line, story turn, and an opening/closing bonus — with short English reason labels, start-end timestamps, a narration preview, and a suggested clip range of about 60 seconds with its length. Timestamps match the downloaded video and YouTube Chapters clock when every visible scene has a picture, and fall back to caption/player timing with a clear note while pictures are missing.
- Actions: Each moment has a "Go to scene" button that jumps to that scene in the editor, plus "Copy clip plan" and "Download clip plan (.txt)" exports with timestamps, scene numbers, scores, reasons, suggested clip ranges and narration text.
- Code summary: Client-side analysis of existing project/scene data in the story-video-maker web artifact; no database migration, no paid API, no API key and no payment service. All existing projects, scenes, saved settings and features are preserved, and the whole website remains English only. Build and audit passed (mobile overflow 0, no console errors); the panel was verified on a real project with ranked moments, matching chapter timestamps, working copy and go-to-scene behaviour.


## 2026-12-29 — Storyboard Shot List Export

**What it does:** A new "Storyboard Shot List" panel in the Studio, after the Best Moments Clip Finder, lists every visible (non-skipped) scene as a shot with shot number, start–end timestamp, duration, narration, image prompt, and image status (Ready/Missing), plus a summary of total shots, total runtime, and images ready. "Copy shot list" copies the Markdown version with a confirmation, and "Download CSV" and "Download Markdown (.md)" export the full shot list for planning and review before rendering.

**Code summary:** Client-side only in the Studio UI. Shot timestamps reuse the same timing clock as YouTube Chapters and video export (including the title-card offset and per-scene durations), so shot ranges match the exported video. CSV export uses proper quoting/escaping for commas, quotes, and newlines with columns Shot, Start, End, Duration (seconds), Narration, Image prompt, Image status; Markdown export includes the project title, totals, and the same fields per shot. No database migration, no paid API or API key, and saved project data is unchanged. All UI text is in English.

## 2026-12-30 — Sources & Fact-Check Ledger

**What it does:** A new Studio panel (placed after the Storyboard Shot List Export) where each video keeps a structured fact-check ledger. For every factual claim used in the video you can add a source entry: the claim, the source title, a valid http/https source link, the date checked (defaults to today), and a status of Verified, Needs check, or Rejected. The panel shows live total/verified/needs-check/rejected counts with a fact-check progress bar and percentage, an "All claims verified — ready to publish with sources." message when every entry is verified, a "Copy sources for description" button that copies the verified sources as a clean "Sources:" block ready to paste into a YouTube description, and a "Download ledger (.txt)" button that exports the full ledger with summary counts.

**How to use it:** Open a video, go to the Studio section, scroll to "Sources & Fact-Check Ledger", fill in the claim, source title and source link, pick the date checked and status, then click Add. Change an entry's status or delete it directly in the list. Copy the verified sources into your video description before publishing.

**Code summary:** New server-persisted `source_entries` table (migration) storing per-project claim, source title, source URL, date checked and status, with server actions to list, add (validated: required fields, http/https URL only, max 30 entries per video), update status, and delete entries; entries are copied when a project is duplicated. The Studio panel computes summary counts and progress from the saved entries and generates the description copy block and .txt ledger download entirely in the browser. English-only UI, no paid API, API key, or payment service — free browser/server capabilities only. Build and audit passed; add/validation/status-change/delete/copy/download/persistence were verified end to end.

## 2026-12-31 — Voiceover Teleprompter

Research finding: creator and AI video tools commonly include a teleprompter for recording voiceover, with smooth auto-scroll, adjustable reading speed in words per minute, large readable text, a countdown, and mirror mode for teleprompter glass. This feature brings that free, browser-based workflow into the Documentary Website and App.

What it does: A new Voiceover Teleprompter panel in the Studio, directly after the Sources & Fact-Check Ledger panel, shows the visible (non-skipped) scenes' narration in large high-contrast text on a dark scrolling stage with a guide line and current-scene highlight. Each scene is labelled with its number and start timestamp using the same timing basis as Chapters, Best Moments, and Storyboard. Controls include Play/Pause smooth auto-scroll, Restart, Previous Scene, Next Scene, reading speed from 80 to 220 words per minute (default 140, changeable while playing), font size from 20 to 56px (default 32), Mirror mode that flips only the reading text for teleprompter glass while controls stay readable, and an Off/3-second countdown shown on the stage that can be cancelled. Progress shows the current scene, total word count, estimated reading time at the chosen speed, and a progress bar; scrolling stops cleanly at the end with Play again. Settings for speed, font size, mirror mode, and countdown persist in browser local storage on the device. The feature is fully client-side and free, with no paid API, no API key, no server migration, and no change to saved project data. All UI text is in English.

How to use it: Open a video project, go to the Studio, and find Voiceover Teleprompter below Sources & Fact-Check Ledger. Set the reading speed and font size, turn on Mirror mode only if using teleprompter glass, choose the countdown if wanted, then press Play and read the highlighted narration as it scrolls past the guide line. Use Pause to freeze the text, Previous/Next Scene to jump between scenes, and Restart to return to the first scene.

Code summary: Only client/src/App.tsx changed in the web artifact. A new VoiceoverTeleprompterSection component (plus a settings loader) is mounted after SourcesLedgerSection, keyed by project id and given the visible scenes. Scrolling uses requestAnimationFrame with speed calculated from words per minute and the laid-out text height divided by total words; the current scene is derived from which scene block crosses the guide line. Timers and animation frames are cleaned up on unmount or project change. Settings are stored under the localStorage key svm-teleprompter-settings. Build and audit passed, and the panel was live-tested on an existing project without modifying user data: scene jump, mirror flip, speed and font changes, countdown, play auto-scroll, pause freeze, restart, and clean end-of-scroll behaviour were verified.


## 2027-01-01 — Title & Thumbnail A/B Test Planner

**What it does:** A new Studio panel below the Voiceover Teleprompter that helps plan a YouTube title and thumbnail A/B test before publishing, instead of guessing. It holds three variants (Variant A, B and C), each with a video title, short thumbnail text and a test angle (Curiosity, Search keyword, Story / emotion, or Number / list). Variant A prefills from the current video title when no plan is saved yet. Each variant gets a live score out of 100 with practical tips, plus a phone-style 16:9 preview using the poster or first scene picture with the thumbnail text overlaid and the title below, like a YouTube feed item. A summary shows "Ready to test" when at least two variants are complete, warns about identical or near-duplicate variants, and recommends the highest-scoring variant as the winner. The full plan can be copied or downloaded as a .txt file, including short steps for running the test in YouTube Studio and judging it by click-through rate together with watch time.

**How to use:** Open a video in Studio, scroll to "Title & Thumbnail A/B Test Planner" below the Voiceover Teleprompter, fill in two or three title + thumbnail text variants, check the live scores, tips and phone previews, press Save, then use "Copy A/B test plan" or "Download .txt" and set up the test in YouTube Studio when publishing.

**Code summary:** New English-only Studio panel below the Voiceover Teleprompter. The plan is saved per project on the server with a new migration and a validated save action (following the existing Pinned Comment pattern), with Save, saved/unsaved indication and Clear; project duplication copies the saved plan. Scoring (0–100 per variant) and the phone previews run client-side from the entered text and existing poster/scene images. Copy and .txt download share one plan-text generator. No paid API, API key or payment service is used — the feature is fully free. Build and audit passed, and the feature was tested end to end (live scoring/preview, save and reload persistence, copy feedback, duplicate warning, clear, and duplication copying the plan) without leaving test data in real projects.


---
## 2027-01-02 — Lower-Third Text Cards

**What it does:** A new Studio panel below the Title & Thumbnail A/B Test Planner that puts names, places, dates, numbers and quotes on screen as documentary lower-third text cards. "Scan narration for suggestions" scans the visible scenes' narration and proposes cards with scene number, start timestamp (same timing clock as YouTube Chapters/export) and a type label (Date, Number, Quote, Name / Place), without duplicating cards already saved. The user can edit and save a suggestion, add a manual card for any scene, turn each card On/Off, and delete cards. A live preview shows the selected card as a lower-third overlay on that scene's image, with Bottom left / Bottom centre position and Small / Medium / Large size. Enabled cards appear as a lower-third overlay in the main video player while their scene plays (skipped scenes never show). "Copy lower-third plan" and "Download .txt" export the timed plan in scene order. English only and free: no paid API, key or service.

**Code summary:** Migration 0022 adds the `lower_third_cards` table plus `lower_third_position` / `lower_third_size` on projects (defaults bottom_left / medium). `server/src/schema.ts` and `server/src/actions.ts` add `listLowerThirdCards`, `addLowerThirdCard` (70-character text, max 60 cards per project, same scene+text duplicates rejected), `updateLowerThirdCard`, `deleteLowerThirdCard` and `updateLowerThirdSettings`; duplicating a project copies its cards (re-pointed at the copy's scenes) and settings, deleting a scene removes that scene's cards, and deleting a project removes all its cards. `client/src/App.tsx` adds the browser narration scanner, the Studio panel, the shared lower-third overlay, settings state, and the player overlay above the subtitle bar. Build and audit passed; the feature was tested end to end on a disposable copy (scan, save, edit, toggle, manual add, preview, player overlay, copy/download, persistence after reload, duplicate/delete behaviour) and all test data was cleaned up, leaving saved user videos untouched.
