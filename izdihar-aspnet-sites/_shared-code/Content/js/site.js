/* Izdihar Wedding Hall: small, dependency-free behaviours shared by every design.
   - header state on scroll        [data-header]
   - mobile navigation             [data-nav-toggle] / [data-nav]
   - reveal on scroll              .reveal
   - gallery filters               [data-filter] buttons + [data-category] items
   - lightbox                      a[data-lightbox="group"]
   - hall photo switcher           [data-hall-main] + [data-hall-thumb]
   - horizontal strip arrows       [data-strip] + [data-strip-prev]/[data-strip-next]
*/
(function () {
  "use strict";
  var doc = document, body = doc.body;
  var rtl = doc.documentElement.dir === "rtl";
  var reduceMotion = window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches;

  /* Header */
  var header = doc.querySelector("[data-header]");
  function onScroll() {
    if (header) header.classList.toggle("is-scrolled", window.scrollY > 40);
  }
  window.addEventListener("scroll", onScroll, { passive: true });
  onScroll();

  /* Mobile navigation */
  var toggle = doc.querySelector("[data-nav-toggle]");
  var nav = doc.querySelector("[data-nav]");
  if (toggle && nav) {
    toggle.addEventListener("click", function () {
      var open = body.classList.toggle("nav-open");
      toggle.setAttribute("aria-expanded", open ? "true" : "false");
    });
    nav.addEventListener("click", function (e) {
      if (e.target.closest("a")) { body.classList.remove("nav-open"); toggle.setAttribute("aria-expanded", "false"); }
    });
    doc.addEventListener("keydown", function (e) {
      if (e.key === "Escape" && body.classList.contains("nav-open")) { body.classList.remove("nav-open"); toggle.setAttribute("aria-expanded", "false"); toggle.focus(); }
    });
  }

  /* Reveal on scroll */
  var reveals = doc.querySelectorAll(".reveal");
  if ("IntersectionObserver" in window && !reduceMotion) {
    var io = new IntersectionObserver(function (entries) {
      entries.forEach(function (en) {
        if (en.isIntersecting) { en.target.classList.add("is-visible"); io.unobserve(en.target); }
      });
    }, { rootMargin: "0px 0px -8% 0px", threshold: 0.08 });
    reveals.forEach(function (el) { io.observe(el); });
  } else {
    reveals.forEach(function (el) { el.classList.add("is-visible"); });
  }

  /* Gallery filters */
  var filterButtons = doc.querySelectorAll("[data-filter]");
  filterButtons.forEach(function (btn) {
    btn.addEventListener("click", function () {
      var f = btn.getAttribute("data-filter");
      filterButtons.forEach(function (b) { b.setAttribute("aria-pressed", b === btn ? "true" : "false"); });
      doc.querySelectorAll("[data-category]").forEach(function (item) {
        item.hidden = !(f === "all" || item.getAttribute("data-category") === f);
      });
    });
  });

  /* Lightbox */
  var box, boxImg, boxCap, boxCount, group = [], index = 0, lastFocus = null;
  function label(name, fallback) { return body.getAttribute("data-l-" + name) || fallback; }
  function buildBox() {
    box = doc.createElement("div");
    box.className = "lightbox";
    box.setAttribute("role", "dialog");
    box.setAttribute("aria-modal", "true");
    box.innerHTML =
      '<button type="button" class="lightbox__close" aria-label="' + label("close", "Close") + '">&times;</button>' +
      '<button type="button" class="lightbox__nav lightbox__prev" aria-label="' + label("prev", "Previous") + '">&#8249;</button>' +
      '<figure class="lightbox__figure"><img alt="" /><figcaption><span class="lightbox__cap"></span><span class="lightbox__count"></span></figcaption></figure>' +
      '<button type="button" class="lightbox__nav lightbox__next" aria-label="' + label("next", "Next") + '">&#8250;</button>';
    body.appendChild(box);
    boxImg = box.querySelector("img");
    boxCap = box.querySelector(".lightbox__cap");
    boxCount = box.querySelector(".lightbox__count");
    box.querySelector(".lightbox__close").addEventListener("click", closeBox);
    box.querySelector(".lightbox__prev").addEventListener("click", function () { step(rtl ? 1 : -1); });
    box.querySelector(".lightbox__next").addEventListener("click", function () { step(rtl ? -1 : 1); });
    box.addEventListener("click", function (e) { if (e.target === box) closeBox(); });
    doc.addEventListener("keydown", function (e) {
      if (!box.classList.contains("is-open")) return;
      if (e.key === "Escape") closeBox();
      if (e.key === "ArrowLeft") step(rtl ? 1 : -1);
      if (e.key === "ArrowRight") step(rtl ? -1 : 1);
    });
    var startX = null;
    box.addEventListener("touchstart", function (e) { startX = e.touches[0].clientX; }, { passive: true });
    box.addEventListener("touchend", function (e) {
      if (startX === null) return;
      var dx = e.changedTouches[0].clientX - startX;
      if (Math.abs(dx) > 50) step((dx < 0) !== rtl ? 1 : -1);
      startX = null;
    });
  }
  function show() {
    var a = group[index];
    boxImg.src = a.getAttribute("href");
    boxImg.alt = a.getAttribute("data-alt") || "";
    boxCap.textContent = a.getAttribute("data-caption") || "";
    boxCount.textContent = (index + 1) + " / " + group.length;
  }
  function step(d) { index = (index + d + group.length) % group.length; show(); }
  function closeBox() { box.classList.remove("is-open"); body.classList.remove("lightbox-open"); if (lastFocus) lastFocus.focus(); }
  doc.addEventListener("click", function (e) {
    var a = e.target.closest("a[data-lightbox]");
    if (!a) return;
    e.preventDefault();
    if (!box) buildBox();
    var name = a.getAttribute("data-lightbox");
    group = Array.prototype.filter.call(doc.querySelectorAll('a[data-lightbox="' + name + '"]'), function (x) {
      return !x.closest("[hidden]");
    });
    index = Math.max(0, group.indexOf(a));
    lastFocus = a;
    show();
    box.classList.add("is-open");
    body.classList.add("lightbox-open");
    box.querySelector(".lightbox__close").focus();
  });

  /* Hall photo switcher */
  doc.querySelectorAll("[data-hall]").forEach(function (hall) {
    var main = hall.querySelector("[data-hall-main]");
    if (!main) return;
    hall.querySelectorAll("[data-hall-thumb]").forEach(function (t) {
      t.addEventListener("click", function () {
        main.src = t.getAttribute("data-src");
        main.alt = t.getAttribute("data-alt") || "";
        hall.querySelectorAll("[data-hall-thumb]").forEach(function (x) { x.setAttribute("aria-pressed", x === t ? "true" : "false"); });
      });
    });
  });

  /* Horizontal strips */
  doc.querySelectorAll("[data-strip-wrap]").forEach(function (wrap) {
    var strip = wrap.querySelector("[data-strip]");
    if (!strip) return;
    function move(dir) {
      var amount = strip.clientWidth * 0.8 * dir * (rtl ? -1 : 1);
      strip.scrollBy({ left: amount, behavior: reduceMotion ? "auto" : "smooth" });
    }
    var prev = wrap.querySelector("[data-strip-prev]"), next = wrap.querySelector("[data-strip-next]");
    if (prev) prev.addEventListener("click", function () { move(-1); });
    if (next) next.addEventListener("click", function () { move(1); });
  });

  /* Year */
  doc.querySelectorAll("[data-year]").forEach(function (el) { el.textContent = new Date().getFullYear(); });
})();
