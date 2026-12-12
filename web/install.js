// "Launch or download the app" on kutemoney.com (founder, 7 December 2026):
// the site cannot install this app (a browser lets only the app's own page
// do that, after a click on it), so its button opens the app with
// ?install=1 and the app itself offers to install: it is a PWA.
//
// Chrome, Edge and the browsers built on them announce that the app can be
// installed (beforeinstallprompt). With ?install=1, when the browser
// announces it, a small card over the app offers "Install": that click
// opens the browser's own install dialog. "Not now", the dialog's answer,
// or the app being installed removes the card. The ?install=1 leaves the
// address at once, so a reload or a bookmark does not ask again.
//
// An iPhone or iPad has no install dialog a page can open: there the card
// says how (the Share menu, then Add to Home Screen) and has one "OK"
// (founder, 7 December 2026: the phone gets the offer too).
//
// Without ?install=1 nothing changes (the browser keeps its own install
// icon). Nothing shows where the app is already installed, in a desktop
// browser that cannot install (Safari, Firefox), or inside a frame.
// English only: this runs before the app and its translations exist.
(function () {
  "use strict";
  try {
    if (window.top !== window.self) return;
    var asked = new URLSearchParams(location.search).get("install") === "1";
    if (!asked) return;
    var standalone =
      (window.matchMedia && window.matchMedia("(display-mode: standalone)").matches) ||
      navigator.standalone === true;

    var card = null;
    var clean = function () {
      try {
        var url = new URL(location.href);
        url.searchParams.delete("install");
        history.replaceState(history.state, "", url.pathname + url.search + url.hash);
      } catch (_) {}
    };
    var close = function () {
      if (card && card.parentNode) card.parentNode.removeChild(card);
      card = null;
    };
    clean();
    if (standalone) return;

    var dark = window.matchMedia && window.matchMedia("(prefers-color-scheme: dark)").matches;
    var ink = dark ? "#FFFFFF" : "#1D2024";
    var paper = dark ? "#1D2024" : "#FFFFFF";
    var soft = dark ? "#A8ADB5" : "#686E77";
    var line = dark ? "#34383E" : "#E3E6EA";
    var font = "system-ui,-apple-system,'Segoe UI',sans-serif";
    var button = function (label, primary) {
      var b = document.createElement("button");
      b.type = "button";
      b.appendChild(document.createTextNode(label));
      b.style.cssText =
        "appearance:none;cursor:pointer;flex:none;white-space:nowrap;border-radius:12px;padding:11px 18px;font:600 15px/1.2 " + font + ";" +
        (primary
          ? "border:1px solid " + ink + ";background:" + ink + ";color:" + paper + ";"
          : "border:1px solid " + line + ";background:transparent;color:" + ink + ";");
      return b;
    };

    // The card: icon, two lines, its buttons. On a narrow screen the
    // buttons go under the words, so neither is cut.
    var show = function (titleText, subText, buttons) {
      if (card) return;
      var narrow = window.innerWidth < 520;
      card = document.createElement("div");
      card.setAttribute("role", "dialog");
      card.setAttribute("aria-label", titleText);
      card.style.cssText =
        "position:fixed;left:50%;bottom:calc(24px + env(safe-area-inset-bottom, 0px));transform:translateX(-50%);z-index:2147483000;" +
        "display:flex;align-items:center;gap:14px;box-sizing:border-box;" +
        (narrow ? "flex-wrap:wrap;width:calc(100vw - 32px);" : "max-width:calc(100vw - 32px);") +
        "padding:14px 14px 14px 16px;border-radius:18px;border:1px solid " + line + ";background:" + paper + ";" +
        "color:" + ink + ";box-shadow:0 18px 48px -18px rgba(0,0,0,0.45);font:500 14px/1.35 " + font + ";";
      var icon = document.createElement("img");
      icon.src = "icons/Icon-192.png";
      icon.alt = "";
      icon.width = 40;
      icon.height = 40;
      icon.style.cssText = "border-radius:10px;flex:none;";
      var text = document.createElement("div");
      text.style.cssText = narrow
        ? "flex:1 1 0;min-width:0;"
        : "min-width:0;margin-right:6px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;";
      var title = document.createElement("div");
      title.style.cssText = "font-weight:650;font-size:15px;";
      title.appendChild(document.createTextNode(titleText));
      var sub = document.createElement("div");
      sub.style.cssText = "color:" + soft + ";";
      sub.appendChild(document.createTextNode(subText));
      text.appendChild(title);
      text.appendChild(sub);
      var row = document.createElement("div");
      row.style.cssText =
        "display:flex;gap:10px;flex:none;" + (narrow ? "width:100%;justify-content:flex-end;" : "");
      for (var i = 0; i < buttons.length; i++) row.appendChild(buttons[i]);
      card.appendChild(icon);
      card.appendChild(text);
      card.appendChild(row);
      (document.body || document.documentElement).appendChild(card);
    };
    var whenReady = function (run) {
      if (document.body) run();
      else document.addEventListener("DOMContentLoaded", run);
    };

    var ua = navigator.userAgent || "";
    var ios = /iPhone|iPad|iPod/.test(ua) || (/Macintosh/.test(ua) && navigator.maxTouchPoints > 1);
    if (ios) {
      // No dialog to open here: how to do it, and one button.
      whenReady(function () {
        var ok = button("OK", true);
        ok.addEventListener("click", close);
        show("Add Kute Money to your Home Screen", "Open the Share menu, then tap Add to Home Screen.", [ok]);
      });
      return;
    }

    var offer = function (event) {
      var later = button("Not now", false);
      var install = button("Install", true);
      later.addEventListener("click", close);
      install.addEventListener("click", function () {
        install.disabled = true;
        var done = function () {
          close();
        };
        try {
          event.prompt();
          if (event.userChoice && event.userChoice.then) event.userChoice.then(done, done);
          else done();
        } catch (_) {
          done();
        }
      });
      show("Install Kute Money", "Beta. Opens in its own window.", [later, install]);
    };

    window.addEventListener("beforeinstallprompt", function (event) {
      event.preventDefault();
      whenReady(function () { offer(event); });
    });
    window.addEventListener("appinstalled", close);
  } catch (_) {}
})();
