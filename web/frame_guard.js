// Kute inside another page (founder, 7 December 2026: the home page of
// kutemoney.com runs the real wallet in its phone frame, in beta).
//
// A wallet that any page can put in a frame can be covered and clicked
// through by that page. So framed, the app starts only when every page
// around it is Kute's own site (ALLOWED); anywhere else nothing of the app
// loads and the frame shows one line with a link that opens Kute in its own
// tab. Not framed (a tab, the installed app): this file does nothing.
//
// Who is around: location.ancestorOrigins (Chrome, Safari, Edge: every
// ancestor, set by the browser, not by the page). Firefox has none, so
// there the address of the page that loaded the frame (document.referrer),
// or this origin after the app reloaded itself in the frame; an embedder
// that hides its address is refused.
//
// The host should still send `Content-Security-Policy: frame-ancestors`
// with the same two origins when it can (see index.html): this file is the
// same rule from inside the page. The first script of index.html, before
// anything of the app; flutter_bootstrap.js also checks
// window.kuteFrameRefused and does not start Flutter.
(function () {
  "use strict";
  if (window.top === window.self) return;

  var ALLOWED = ["https://kutemoney.com", "https://www.kutemoney.com"];
  var LOCAL = /^(localhost|127\.0\.0\.1|\[::1\])$/;
  // A local build may sit in a local page (the website's dev server).
  var localBuild = LOCAL.test(location.hostname);
  var allowed = function (origin) {
    if (ALLOWED.indexOf(origin) !== -1) return true;
    if (!localBuild) return false;
    try {
      return LOCAL.test(new URL(origin).hostname);
    } catch (_) {
      return false;
    }
  };

  var around = [];
  var fromBrowser = location.ancestorOrigins;
  if (fromBrowser && typeof fromBrowser.length === "number") {
    for (var i = 0; i < fromBrowser.length; i++) around.push(fromBrowser[i]);
  } else {
    try {
      var loader = new URL(document.referrer).origin;
      // This origin: the app reloaded itself inside a frame it had already
      // been let into.
      around.push(loader === location.origin ? ALLOWED[0] : loader);
    } catch (_) {}
  }
  if (around.length > 0 && around.every(allowed)) return;

  window.kuteFrameRefused = true;
  var show = function () {
    var body = document.body;
    if (!body) {
      // Stopped in <head>: the page never got a body.
      body = document.createElement("body");
      body.style.cssText = "margin:0;height:100%";
      document.documentElement.appendChild(body);
    }
    while (body.firstChild) body.removeChild(body.firstChild);
    var p = document.createElement("p");
    p.style.cssText =
      "margin:0;padding:24px;font:500 15px/1.5 system-ui,-apple-system,sans-serif;" +
      "color:#1D2024;background:#FFFFFF;height:100%;box-sizing:border-box;text-align:center";
    p.appendChild(document.createTextNode("Kute Money does not run inside other sites. "));
    var a = document.createElement("a");
    a.href = location.origin + "/";
    a.target = "_blank";
    a.rel = "noopener";
    a.style.color = "#1D2024";
    a.appendChild(document.createTextNode("Open Kute Money"));
    p.appendChild(a);
    body.appendChild(p);
  };
  // Nothing after this script loads or runs; then the one line.
  try {
    window.stop();
  } catch (_) {}
  setTimeout(show, 0);
})();
