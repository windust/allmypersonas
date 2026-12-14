// Reading settings: text size, page width and theme. Stored in localStorage under "amp-reading".
// The page reads fine without this script: the controls stay hidden, and the defaults in site.css apply.
(function () {
  "use strict";

  var KEY = "amp-reading";
  var DEFAULTS = { size: "m", width: "standard", theme: "light" };
  var ALLOWED = {
    size: ["s", "m", "l", "xl"],
    width: ["narrow", "standard", "wide"],
    theme: ["light", "dark"]
  };
  var root = document.documentElement;
  var tools = document.querySelector("[data-reading-tools]");
  if (!tools) return;

  function load() {
    var saved = {};
    try {
      saved = JSON.parse(localStorage.getItem(KEY)) || {};
    } catch (e) {
      saved = {};
    }
    var settings = {};
    Object.keys(DEFAULTS).forEach(function (name) {
      settings[name] = ALLOWED[name].indexOf(saved[name]) >= 0 ? saved[name] : DEFAULTS[name];
    });
    return settings;
  }

  function save(settings) {
    try {
      localStorage.setItem(KEY, JSON.stringify(settings));
    } catch (e) {
      // Private mode or storage disabled: the choice lasts for this page only.
    }
  }

  function apply(settings) {
    Object.keys(DEFAULTS).forEach(function (name) {
      root.setAttribute("data-" + name, settings[name]);
    });
  }

  var settings = load();
  var toggle = tools.querySelector(".reading-toggle");
  var panel = tools.querySelector(".reading-panel");
  var inputs = tools.querySelectorAll("input[type=radio]");

  function syncControls() {
    for (var i = 0; i < inputs.length; i++) {
      inputs[i].checked = settings[inputs[i].name] === inputs[i].value;
    }
  }

  function setOpen(open) {
    panel.hidden = !open;
    toggle.setAttribute("aria-expanded", String(open));
  }

  apply(settings);
  syncControls();
  tools.hidden = false;

  toggle.addEventListener("click", function () {
    setOpen(panel.hidden);
    if (!panel.hidden) panel.querySelector("input:checked").focus();
  });

  panel.addEventListener("keydown", function (event) {
    if (event.key === "Escape") {
      setOpen(false);
      toggle.focus();
    }
  });

  for (var i = 0; i < inputs.length; i++) {
    inputs[i].addEventListener("change", function (event) {
      settings[event.target.name] = event.target.value;
      save(settings);
      apply(settings);
    });
  }

  tools.querySelector("[data-reading-reset]").addEventListener("click", function () {
    settings = { size: DEFAULTS.size, width: DEFAULTS.width, theme: DEFAULTS.theme };
    try {
      localStorage.removeItem(KEY);
    } catch (e) {
      // Nothing stored, nothing to remove.
    }
    apply(settings);
    syncControls();
  });
})();
