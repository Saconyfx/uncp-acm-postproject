"use strict";
const menu=document.querySelector(".menu-toggle"),nav=document.getElementById("nav");
menu?.addEventListener("click",()=>{const open=menu.getAttribute("aria-expanded")==="true";menu.setAttribute("aria-expanded",String(!open));nav.classList.toggle("open",!open);});
document.querySelectorAll(".show-password").forEach(button=>button.addEventListener("click",()=>{const input=document.getElementById(button.getAttribute("aria-controls"));const show=input.type==="password";input.type=show?"text":"password";button.textContent=show?"Hide":"Show";button.setAttribute("aria-pressed",String(show));}));
document.querySelectorAll("[data-filter]").forEach(button=>button.addEventListener("click",()=>{document.querySelectorAll("[data-filter]").forEach(b=>{b.classList.toggle("active",b===button);b.setAttribute("aria-pressed",String(b===button));});document.querySelectorAll("[data-category]").forEach(card=>card.hidden=button.dataset.filter!=="all"&&card.dataset.category!==button.dataset.filter);}));

