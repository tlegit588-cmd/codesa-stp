// CODEYSA-STP front-end interactions only. No database or API calls.
document.querySelectorAll('[data-year]').forEach(el => { el.textContent = new Date().getFullYear(); });
document.querySelectorAll('form[data-whatsapp]').forEach(form => {
  form.addEventListener('submit', event => {
    event.preventDefault();
    if (!form.reportValidity()) return;
    const phone = (form.dataset.whatsapp || '2399860074').replace(/\D/g, '');
    const lines = ['Hello CODEYSA-STP, I would like to make an enquiry:'];
    for (const [key, value] of new FormData(form).entries()) { const clean=String(value).trim(); if(clean) lines.push(key+': '+clean); }
    window.location.href = 'https://wa.me/'+phone+'?text='+encodeURIComponent(lines.join('\n'));
  });
});
(() => {
 const root=document.querySelector('.home-slider'); if(!root)return;
 const slides=[...root.querySelectorAll('.slide')],dots=[...root.querySelectorAll('.slider-dot')],bar=root.querySelector('.slider-progress span');
 if(!slides.length)return;
 const reduced=window.matchMedia&&window.matchMedia('(prefers-reduced-motion: reduce)').matches;
 let active=0,timer=null,started=0,raf=null,paused=reduced;
 const duration=6500,toggle=root.querySelector('.slider-toggle');
 function progress(){if(paused)return;const pct=Math.min(100,(Date.now()-started)/duration*100);if(bar)bar.style.width=pct+'%';if(pct<100)raf=requestAnimationFrame(progress);}
 function show(index){active=(index+slides.length)%slides.length;slides.forEach((s,i)=>{s.classList.toggle('is-active',i===active);s.setAttribute('aria-hidden',i===active?'false':'true');});dots.forEach((d,i)=>{d.classList.toggle('active',i===active);d.setAttribute('aria-current',i===active?'true':'false');});if(raf)cancelAnimationFrame(raf);if(bar)bar.style.width='0%';started=Date.now();if(!paused)progress();}
 function stop(){if(timer)clearInterval(timer);timer=null;if(raf)cancelAnimationFrame(raf);}
 function start(){stop();if(paused||document.hidden)return;started=Date.now();progress();timer=setInterval(()=>show(active+1),duration);}
 function updateToggle(){if(toggle){toggle.textContent=paused?'Play slides':'Pause slides';toggle.setAttribute('aria-pressed',paused?'true':'false');}}
 toggle?.addEventListener('click',()=>{paused=!paused;updateToggle();if(paused)stop();else start();});
 root.querySelector('.prev')?.addEventListener('click',()=>{show(active-1);start();});
 root.querySelector('.next')?.addEventListener('click',()=>{show(active+1);start();});
 dots.forEach((d,i)=>d.addEventListener('click',()=>{show(i);start();}));
 root.addEventListener('mouseenter',stop);root.addEventListener('mouseleave',start);
 root.addEventListener('focusin',stop);root.addEventListener('focusout',()=>{if(!paused)start();});
 document.addEventListener('visibilitychange',()=>document.hidden?stop():start());
 updateToggle();show(0);start();
})();
if(!document.querySelector('.floating-whatsapp')){
 const link=document.createElement('a');link.className='floating-whatsapp';link.href='https://wa.me/2399860074?text='+encodeURIComponent('Hello CODEYSA-STP, I would like to make an enquiry.');link.target='_blank';link.rel='noopener noreferrer';link.setAttribute('aria-label','Chat with CODEYSA-STP on WhatsApp');
 link.innerHTML='<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M20.5 3.5A11.8 11.8 0 0 0 12.1 0C5.6 0 .2 5.3.2 11.9c0 2.1.6 4.1 1.6 6L.1 24l6.3-1.7a11.9 11.9 0 0 0 5.7 1.4c6.5 0 11.9-5.3 11.9-11.8 0-3.2-1.3-6.2-3.5-8.4ZM12.1 21.8a9.9 9.9 0 0 1-5-1.4l-.4-.2-3.7 1 1-3.7-.3-.4a9.8 9.8 0 1 1 8.4 4.7Zm5.4-7.4c-.3-.2-1.8-.9-2-.9-.3-.1-.5-.2-.7.1-.2.3-.8 1-1 1.2-.1.2-.3.2-.6.1-.3-.2-1.3-.5-2.4-1.5-.9-.8-1.5-1.8-1.7-2.1-.2-.3 0-.5.1-.6l.5-.5c.1-.2.2-.3.3-.5.1-.2 0-.4 0-.5-.1-.2-.7-1.7-.9-2.2-.2-.6-.5-.5-.7-.5h-.6c-.2 0-.5.1-.8.4-.3.3-1 1-1 2.5s1.1 2.9 1.2 3.1c.2.2 2.2 3.2 5.2 4.5.7.3 1.3.5 1.7.6.7.2 1.4.2 1.9.1.6-.1 1.8-.7 2-1.4.3-.7.3-1.3.2-1.4 0-.2-.2-.3-.6-.5Z"/></svg>';document.body.append(link);
}
// Add an accessible responsive menu to every page header.
(()=>{const header=document.querySelector("header .nav");if(!header||header.querySelector(".menu-toggle"))return;const links=[["Home","index.html"],["About","about.html"],["Travel & Immigration","travel.html"],["Tourism & Logistics","tourism-logistics.html"],["Destinations","destination.html"],["Business & Investment","investment.html"],["Contact","contact.html"]];const menu=document.createElement("nav");menu.className="nav-links";menu.id="primary-navigation";menu.setAttribute("aria-label","Main navigation");links.forEach(([label,url])=>{const a=document.createElement("a");a.href=url;a.textContent=label;menu.append(a);});const toggle=document.createElement("button");toggle.className="menu-toggle";toggle.type="button";toggle.setAttribute("aria-label","Open navigation menu");toggle.setAttribute("aria-controls",menu.id);toggle.setAttribute("aria-expanded","false");toggle.innerHTML="<span></span><span></span><span></span>";const cta=header.querySelector(".nav-cta");if(cta)header.insertBefore(menu,cta);else header.append(menu);header.append(toggle);const close=()=>{menu.classList.remove("open");toggle.setAttribute("aria-expanded","false");toggle.setAttribute("aria-label","Open navigation menu");};toggle.addEventListener("click",()=>{const open=toggle.getAttribute("aria-expanded")!=="true";menu.classList.toggle("open",open);toggle.setAttribute("aria-expanded",String(open));toggle.setAttribute("aria-label",open?"Close navigation menu":"Open navigation menu");});menu.querySelectorAll("a").forEach(a=>a.addEventListener("click",close));document.addEventListener("keydown",e=>{if(e.key==="Escape"){close();toggle.focus();}});document.addEventListener("click",e=>{if(!e.target.closest("header"))close();});window.addEventListener("resize",()=>{if(innerWidth>900)close();});})();


// Language and visitor-country controls
(()=>{
 const header=document.querySelector('header .nav');if(!header||header.querySelector('.site-locale-tools'))return;
 const tools=document.createElement('div');tools.className='site-locale-tools';
 tools.innerHTML='<label class="country-picker-label" for="visitor-country">Country</label><select id="visitor-country" class="country-picker" aria-label="Select your country"><option value="ST">🇸🇹 São Tomé &amp; Príncipe</option><option value="NG">🇳🇬 Nigeria</option><option value="PT">🇵🇹 Portugal</option><option value="BR">🇧🇷 Brazil</option><option value="AO">🇦🇴 Angola</option><option value="MZ">🇲🇿 Mozambique</option><option value="CV">🇨🇻 Cabo Verde</option><option value="SE">🇸🇪 Sweden</option><option value="GB">🇬🇧 United Kingdom</option><option value="US">🇺🇸 United States</option><option value="CA">🇨🇦 Canada</option><option value="FR">🇫🇷 France</option><option value="ES">🇪🇸 Spain</option><option value="DE">🇩🇪 Germany</option><option value="IT">🇮🇹 Italy</option><option value="NL">🇳🇱 Netherlands</option><option value="BE">🇧🇪 Belgium</option><option value="CH">🇨🇭 Switzerland</option><option value="GH">🇬🇭 Ghana</option><option value="CM">🇨🇲 Cameroon</option><option value="GQ">🇬🇶 Equatorial Guinea</option><option value="GA">🇬🇦 Gabon</option><option value="ZA">🇿🇦 South Africa</option><option value="CN">🇨🇳 China</option><option value="IN">🇮🇳 India</option><option value="JP">🇯🇵 Japan</option><option value="AE">🇦🇪 United Arab Emirates</option><option value="AU">🇦🇺 Australia</option></select><button class="translate-toggle" type="button" aria-expanded="false" aria-controls="google-translate-panel">Translate</button><div class="google-translate-panel" id="google-translate-panel" hidden><div id="google_translate_element"></div><p>Português is the default language. Choose another language from the Google Translate menu.</p></div>';
 const menu=header.querySelector('.nav-links');if(menu)menu.append(tools);else header.append(tools);
 const country=tools.querySelector('#visitor-country');const saved=localStorage.getItem('codesya-country');if(saved&&country.querySelector('option[value="'+saved+'"]'))country.value=saved;country.addEventListener('change',()=>localStorage.setItem('codesya-country',country.value));
 const button=tools.querySelector('.translate-toggle'),panel=tools.querySelector('.google-translate-panel');
 button.addEventListener('click',()=>{const show=panel.hidden;panel.hidden=!show;button.setAttribute('aria-expanded',String(show));if(show&&!window.googleTranslateElementInit){window.googleTranslateElementInit=()=>new google.translate.TranslateElement({pageLanguage:'en',includedLanguages:'pt,en,fr,es,de,it,nl,sv,ar,zh-CN,ru',autoDisplay:false, layout:google.translate.TranslateElement.InlineLayout.SIMPLE},'google_translate_element');if(!document.querySelector('script[data-google-translate]')){const script=document.createElement('script');script.src='https://translate.google.com/translate_a/element.js?cb=googleTranslateElementInit';script.async=true;script.dataset.googleTranslate='true';document.head.append(script);}}});
 // Request Portuguese on first visit; Google Translate reads this cookie when its widget loads.
 if(!document.cookie.split('; ').some(x=>x.startsWith('googtrans='))){document.cookie='googtrans=/en/pt;path=/;max-age=31536000;SameSite=Lax';}
})();
