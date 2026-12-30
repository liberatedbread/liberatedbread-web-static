/*
 * Liberated Bread — device catalogue filter.
 * DESIGN §9.4 (no-JS fallbacks).
 *
 * PROGRESSIVE ENHANCEMENT CONTRACT
 * --------------------------------
 * The page is complete before this file runs. Every device is already in the
 * DOM and visible; nothing is hidden at render time. All this script does is
 * un-inert the controls that _includes/device-filter.html parked inside a
 * <template> — which the parser does not render — and then hide the devices
 * that do not match the search box and the chosen support stage. If the file
 * 404s, is blocked, or throws on an old browser, /devices/ is still the full
 * catalogue, with every device's stage written next to it.
 *
 * NO CLASSES ARE ADDED OR REMOVED HERE, and that is deliberate. Tailwind only
 * compiles classes it finds in the paths it scans, and it never scans .js — a
 * class applied only at runtime silently fails to exist in assets/tailwind.css.
 * So visibility is driven by one attribute, `data-lb-hidden`, backed by a single
 * hand-written rule in src/input.css that cannot be tree-shaken away.
 *
 * URL HASH
 * --------
 * The chosen stage is kept in the hash: /devices/#hardware, /devices/#identify.
 * It is read on load and on back/forward, and written with
 * `history.replaceState`, so the back button leaves the page rather than
 * stepping through filters. Arriving with a stage in the hash also scrolls to
 * the filter: no element has that id, so the browser would stay at the top of
 * the page, a long way above the list. The page also has ordinary in-page links
 * (#category-lock), so a hash that is not a stage is left alone. The search
 * text is not kept.
 *
 * KEYBOARD ACCESSIBILITY
 * ----------------------
 * The stages are native radio buttons, so arrow-key roving and a single tab
 * stop come free from the platform. This script adds Enter/Space support for
 * toggling the currently focused radio, which is already the default behaviour
 * in every browser — the explicit handler guards against edge cases where a key
 * event is consumed before the platform processes it.
 *
 * ARIA LIVE REGION
 * ----------------
 * A `role="status"` region announces filter changes to screen readers. It is
 * seeded with &nbsp; so VoiceOver registers it (see device-filter.html for the
 * full explanation). The summary paragraph is updated synchronously; the live
 * region only on user-initiated changes, so page-load restoration is silent,
 * and only once typing pauses, so a search is not read out letter by letter.
 */
(function () {
  "use strict";

  var tpl = document.getElementById("lb-device-filter-template");
  var grid = document.querySelector("[data-lb-device-grid]");

  // `content` guards browsers that parse <template> as an ordinary element:
  // there, its children would already be on the page and cloning would double
  // them. Bailing leaves the unfiltered catalogue, which is the correct page.
  if (!tpl || !grid || !("content" in tpl)) return;

  function all(root, selector) {
    return Array.prototype.slice.call(root.querySelectorAll(selector));
  }

  // Case, accents and line breaks should not matter: "hormann" finds "Hörmann".
  function fold(text) {
    return text.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/\s+/g, " ").trim();
  }

  var devices = all(grid, "[data-device-stage]").map(function (el) {
    return { el: el, stage: el.getAttribute("data-device-stage"), text: fold(el.textContent) };
  });
  if (!devices.length) return;

  // A category with nothing left to show loses its heading and its jump link.
  var groups = all(grid, "[data-lb-device-group]").map(function (el) {
    var link = document.querySelector('[data-lb-group-link][href="#' + el.id + '"]');
    return { parts: link ? [el, link] : [el], el: el };
  });

  var fragment = tpl.content.cloneNode(true);
  var filter = fragment.querySelector(".lb-filter");
  // Query the fragment before inserting it: insertion empties the fragment,
  // though the element references taken from it stay valid.
  var inputs = all(fragment, ".lb-filter__input");
  var search = fragment.querySelector(".lb-filter__search");
  var summary = fragment.querySelector("[data-lb-filter-summary]");
  var announce = fragment.querySelector("[data-lb-filter-announce]");
  var empty = fragment.querySelector("[data-lb-filter-empty]");
  if (!inputs.length || !search || !summary) return;

  var total = devices.length;
  var announceTimer;

  // Build a lookup from value -> input element for hash-based activation.
  var inputByValue = {};
  inputs.forEach(function (inp) {
    inputByValue[inp.value] = inp;
  });

  function setHidden(el, hidden) {
    if (hidden) el.setAttribute("data-lb-hidden", "");
    else el.removeAttribute("data-lb-hidden");
  }

  function describe(input, query, shown) {
    var what = [];
    if (input.value !== "all") what.push(input.getAttribute("data-label").toLowerCase());
    if (query) what.push("\u201c" + query + "\u201d");
    if (!what.length) return "Showing all " + total + " devices.";
    if (!shown) return "No devices match " + what.join(", ") + ".";
    return "Showing " + shown + " of " + total + " devices: " + what.join(", ") + ".";
  }

  function apply(isUserChange) {
    var input = inputs.filter(function (i) { return i.checked; })[0] || inputs[0];
    var words = fold(search.value).split(" ");
    var shown = 0;

    devices.forEach(function (d) {
      var match = (input.value === "all" || d.stage === input.value) &&
        words.every(function (w) { return d.text.indexOf(w) !== -1; });
      setHidden(d.el, !match);
      if (match) shown++;
    });

    groups.forEach(function (g) {
      var none = !g.el.querySelector("[data-device-stage]:not([data-lb-hidden])");
      g.parts.forEach(function (el) { setHidden(el, none); });
    });

    var text = describe(input, search.value.trim(), shown);
    summary.textContent = text;

    if (empty) setHidden(empty, shown > 0);

    // Only ever written for a change the user made. The region ships seeded
    // with a &nbsp; so VoiceOver registers it (see _includes/device-filter.html)
    // — that is not content, it is registration. Putting the summary in here at
    // insertion time gets announced by some screen readers as if something had
    // happened, and on page load nothing has.
    if (announce && isUserChange) {
      clearTimeout(announceTimer);
      announceTimer = setTimeout(function () { announce.textContent = text; }, 400);
    }
  }

  // ---- URL HASH ----
  // The stage named by the hash, "all" for no hash, or null for a hash that
  // belongs to something else on the page.
  function readHash() {
    var value = window.location.hash.replace(/^#/, "").toLowerCase() || "all";
    return inputByValue.hasOwnProperty(value) ? value : null;
  }

  function writeHash(value) {
    var newHash = value === "all" ? "" : "#" + value;
    var currentHash = window.location.hash;
    if (("#" + value) !== currentHash && newHash !== currentHash) {
      try {
        history.replaceState(null, "", newHash || window.location.pathname);
      } catch (_) {
        // replaceState can throw in some sandboxed environments — the
        // filter still works, the hash just won't update.
      }
    }
  }

  function activateFilter(value) {
    inputByValue[value].checked = true;
    apply(false);
  }

  function showFilter() {
    if (filter) filter.scrollIntoView();
  }

  // Reloading or coming back to the page keeps the reader's own scroll position.
  function isNewVisit() {
    var nav = window.performance && performance.getEntriesByType &&
      performance.getEntriesByType("navigation")[0];
    return !nav || nav.type === "navigate";
  }

  // ---- KEYBOARD HANDLING ----
  // Radio groups already handle arrow keys and tab natively. We add explicit
  // Enter/Space handlers to toggle the focused radio, which is the default
  // behaviour in every browser — the explicit handler guards against edge
  // cases where a key event is consumed before platform processing.
  function onFilterKeydown(event) {
    var target = event.target;
    if (!target || !target.classList.contains("lb-filter__input")) return;

    if (event.key === "Enter" || event.key === " ") {
      // Space can scroll the page — prevent that.
      if (event.key === " ") event.preventDefault();

      // Only act if this radio isn't already checked (prevents double-fire).
      if (!target.checked) {
        target.checked = true;
        apply(true);
        writeHash(target.value);
      }
    }
  }

  // ---- EVENT BINDING ----
  inputs.forEach(function (input) {
    input.addEventListener("change", function () {
      if (input.checked) {
        apply(true);
        writeHash(input.value);
      }
    });

    input.addEventListener("keydown", onFilterKeydown);
  });

  search.addEventListener("input", function () { apply(true); });

  // Handle back/forward navigation (hashchange).
  window.addEventListener("hashchange", function () {
    var value = readHash();
    if (!value) return;
    activateFilter(value);
    if (value !== "all") showFilter();
  });

  tpl.parentNode.insertBefore(fragment, tpl);

  // ---- INITIAL STATE ----
  // A stage in the hash wins. Otherwise keep whatever the browser restored on
  // back/forward, which `apply` reads from the controls.
  var initial = readHash();
  if (initial && initial !== "all") {
    activateFilter(initial);
    if (isNewVisit()) showFilter();
  } else {
    apply(false);
  }
})();
