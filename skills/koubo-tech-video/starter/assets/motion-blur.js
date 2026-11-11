/*
 * Shutter motion blur (feOffset version) — window.attachMotionBlurFilter(selector, tl, opts).
 *
 * This file is NOT under this repository's MIT licence. It is copied from the shutter
 * blur script bundled with HyperFrames (https://github.com/heygen-com/hyperframes), as embedded in
 * examples/pnp-v1/template.tpl, and is used under the Apache License, Version 2.0:
 * https://www.apache.org/licenses/LICENSE-2.0 — see THIRD-PARTY-NOTICES.md.
 * Original: heygen-com/hyperframes, registry/components/extended-keyframe/extended-keyframe.html
 * (the shutter-blur script from line 223 on). Copyright the HyperFrames authors. Only change: the usage
 * comment below no longer contains a literal script tag, so the file can be inlined into an HTML page.
 *
 * Include it before the composition script, in its own script tag pointing at assets/motion-blur.js.
 * Use it only on things that slide; never on full-screen video or on elements that mostly scale.
 */
  // ===== bundled house shutter blur (feOffset filter; translation) → window.attachMotionBlurFilter =====

  (function () {
    var nextUid = 0;

    // The renderer injects its frame rate into the page before any composition
    // script runs. The HTML compiler treats inline scripts that spell out that
    // config's name as runtime bootstrap code and strips them, so the key is
    // assembled here instead of written literally.
    var RENDER_CONFIG_KEY = ["__HF_EXPORT", "RENDER_SEEK_CONFIG"].join("_");

    function resolveFps(optionFps) {
      var explicit = Number(optionFps);
      if (explicit > 0) return explicit;

      var cfg = window[RENDER_CONFIG_KEY];
      var renderFps = cfg ? Number(cfg.fps) : 0;
      if (renderFps > 0) return renderFps;

      var root = document.querySelector("[data-composition-id][data-fps]");
      var rootFps = root ? Number(root.getAttribute("data-fps")) : 0;
      if (rootFps > 0) return rootFps;

      return 30;
    }

    function numOption(value, fallback) {
      return value !== undefined ? Number(value) : fallback;
    }

    // objectBoundingBox percentage for a px offset plus padding.
    function regionPercent(offset, size, padPercent) {
      return ((offset / size) * 100 + padPercent).toFixed(2) + "%";
    }

    window.attachMotionBlurFilter = function (selector, tl, opts) {
      opts = opts || {};
      var shutterAngle = numOption(opts.shutterAngle, 180);
      var shutterPhase = numOption(opts.shutterPhase, -90);
      var requestedSamples = numOption(opts.samplesPerFrame, 16);
      // Rounded to a power of two (2..64): the averaging tree below pairs inputs level by level.
      var samples = Number.isFinite(requestedSamples)
        ? Math.pow(2, Math.round(Math.log2(Math.max(2, Math.min(64, requestedSamples)))))
        : 16;
      var axis = opts.axis || "both";
      var fps = resolveFps(opts.fps);
      var useX = axis !== "y";
      var useY = axis !== "x";

      // Untransformed box size; SVG elements have no offsetWidth, so use the
      // same bbox GSAP uses to resolve their percent transforms.
      function boxSize(el, horizontal) {
        var box = typeof el.offsetWidth === "number" ? el : el.getBBox ? el.getBBox() : null;
        var size = box
          ? horizontal
            ? box.offsetWidth || box.width
            : box.offsetHeight || box.height
          : 0;
        return size || el.getBoundingClientRect()[horizontal ? "width" : "height"] || 1;
      }

      // GSAP x/y may carry a % unit and xPercent/yPercent is a separate term;
      // resolve both against the element's own box so samples are in px.
      function readAxis(el, prop, percentProp, size) {
        var px = parseFloat(gsap.getProperty(el, prop, "px")) || 0;
        var percent = parseFloat(gsap.getProperty(el, percentProp)) || 0;
        return px + (percent * size) / 100;
      }

      function readPosition(el) {
        return {
          x: useX ? readAxis(el, "x", "xPercent", boxSize(el, true)) : 0,
          y: useY ? readAxis(el, "y", "yPercent", boxSize(el, false)) : 0,
        };
      }

      // CSS filters run in the element's pre-transform space while GSAP x/y are
      // post-transform, so a displacement is mapped through the inverse of the
      // element's own scale/rotation. Ancestor transforms are not compensated.
      function toFilterSpace(el, dx, dy) {
        var sx = parseFloat(gsap.getProperty(el, "scaleX")) || 1;
        var sy = parseFloat(gsap.getProperty(el, "scaleY")) || 1;
        var theta = ((parseFloat(gsap.getProperty(el, "rotation")) || 0) * Math.PI) / 180;
        var cos = Math.cos(theta);
        var sin = Math.sin(theta);
        return { dx: (dx * cos + dy * sin) / sx, dy: (-dx * sin + dy * cos) / sy };
      }

      var items = Array.isArray(selector) ? selector : [selector];
      var targets = items.reduce(function (acc, s) {
        if (typeof s === "string") {
          document.querySelectorAll(s).forEach(function (el) {
            acc.push(el);
          });
        } else if (s instanceof Element) {
          acc.push(s);
        }
        return acc;
      }, []);

      // Read motion from the source element so a fixed-size container owns the bounded filter region.
      var srcEl = opts.motionSource
        ? typeof opts.motionSource === "string"
          ? document.querySelector(opts.motionSource)
          : opts.motionSource
        : null;

      var ns = "http://www.w3.org/2000/svg";

      // One SVG filter per target: N offset copies of SourceGraphic averaged
      // with equal weight. Averaging in sRGB matches AE's default (non-linear)
      // 8-bpc working space.
      var state = targets.map(function (el) {
        var uid = "hf-mbf-" + ++nextUid;
        var svg = document.createElementNS(ns, "svg");
        svg.setAttribute("style", "position:absolute;width:0;height:0;overflow:hidden;");

        var filter = document.createElementNS(ns, "filter");
        filter.id = uid;
        filter.setAttribute("color-interpolation-filters", "sRGB");

        var offsets = [];
        for (var k = 0; k < samples; k++) {
          var feOff = document.createElementNS(ns, "feOffset");
          feOff.setAttribute("in", "SourceGraphic");
          feOff.setAttribute("dx", "0");
          feOff.setAttribute("dy", "0");
          feOff.setAttribute("result", "s" + k);
          filter.appendChild(feOff);
          offsets.push(feOff);
        }

        // Build a balanced averaging tree so each level rounds once before the final filter output.
        var level = offsets.map(function (_, i) {
          return "s" + i;
        });
        var depth = 0;
        while (level.length > 1) {
          var next = [];
          for (var pi = 0; pi < level.length; pi += 2) {
            var feComp = document.createElementNS(ns, "feComposite");
            feComp.setAttribute("operator", "arithmetic");
            feComp.setAttribute("in", level[pi]);
            feComp.setAttribute("in2", level[pi + 1]);
            feComp.setAttribute("k1", "0");
            feComp.setAttribute("k2", "0.5");
            feComp.setAttribute("k3", "0.5");
            feComp.setAttribute("k4", "0");
            if (level.length > 2) {
              var name = "l" + depth + "_" + pi / 2;
              feComp.setAttribute("result", name);
              next.push(name);
            }
            filter.appendChild(feComp);
          }
          level = next;
          depth++;
        }

        svg.appendChild(filter);
        document.body.appendChild(svg);

        return {
          el: el,
          src: srcEl || el,
          offsets: offsets,
          filter: filter,
          filterId: uid,
          svg: svg,
          xs: [],
          ys: [],
        };
      });

      // The element may carry its own inline filter (authored or tweened by
      // GSAP); the blur is appended to that chain and removed from it, never
      // written over it.
      var OWN_FILTER = /\s*url\(["\']?#hf-mbf-\d+["\']?\)/g;

      function baseFilter(el) {
        return el.style.filter.replace(OWN_FILTER, "").trim();
      }

      function clearBlur(s) {
        s.el.style.filter = baseFilter(s.el);
      }

      var scheduled = false;
      var disposed = false;

      function cleanup() {
        disposed = true;
        state.forEach(function (s) {
          clearBlur(s);
          s.svg.remove();
        });
      }

      function applyShutter() {
        if (disposed) return;
        var shutterTime = shutterAngle / 360 / fps;
        if (!(shutterTime > 0)) {
          state.forEach(clearBlur);
          return;
        }

        var t0 = tl.time();
        var duration = tl.duration();
        var windowStart = t0 + shutterPhase / 360 / fps;

        // Sample target tweens directly instead of seeking the full timeline, preserving video hooks.
        var toLocal = function (anim, tlTime) {
          var chain = [];
          for (var a = anim; a && a !== tl; a = a.parent) chain.unshift(a);
          var t = tlTime;
          for (var i = 0; i < chain.length; i++)
            t = (t - chain[i].startTime()) * chain[i].timeScale();
          return t;
        };
        // EVERY tween of the source element is replayed, not just the x/y ones: a multi-property tween
        // ({ y, scale }) re-rendered alone would leave `scale` at ITS value while a later scale-only tween
        // (never replayed) owned the real one — the c2v outro mark landed at 0.9 instead of 0.52 that way.
        var isReplayable = function (tw) {
          return !tw._mbTracker;
        };
        state.forEach(function (s) {
          if (!s.tweens || s.tweenStamp !== duration) {
            s.tweens = gsap.getTweensOf(s.src).filter(isReplayable);
            s.tweens.sort(function (p, q) {
              return p.globalTime(0) - q.globalTime(0);
            });
            s.tweenStamp = duration;
          }
        });
        // Render, in start order, every tween that has STARTED by tlTime (finished ones at their
        // end). A tween that has not started yet is skipped: rendering it at 0 would snap the
        // element to that tween's recorded start value and erase the active tween's motion.
        var renderAt = function (tlTime) {
          state.forEach(function (s) {
            for (var i = 0; i < s.tweens.length; i++) {
              var tw = s.tweens[i];
              var lt = toLocal(tw, tlTime);
              if (lt < 0) continue;
              tw.render(Math.min(tw.totalDuration(), lt), true, true);
            }
          });
        };
        var sampleAt = function (k, slot) {
          var tk = windowStart + ((k + 0.5) / samples) * shutterTime;
          renderAt(Math.min(duration, Math.max(0, tk)));
          state.forEach(function (s) {
            var pos = readPosition(s.src);
            s.xs[slot] = pos.x;
            s.ys[slot] = pos.y;
          });
        };
        var moving = false;
        try {
          sampleAt(0, 0);
          sampleAt(samples - 1, samples - 1);
          for (var m = 0; m < state.length && !moving; m++) {
            var sm = state[m];
            if (
              Math.abs(sm.xs[samples - 1] - sm.xs[0]) >= 0.5 ||
              Math.abs(sm.ys[samples - 1] - sm.ys[0]) >= 0.5
            )
              moving = true;
          }
          if (moving) {
            for (var k = 1; k < samples - 1; k++) sampleAt(k, k);
          }
        } finally {
          renderAt(t0); // put every sampled tween back exactly where the frame left it
        }
        if (!moving) {
          state.forEach(clearBlur);
          return;
        }
        state.forEach(function (s) {
          var current = readPosition(s.src);
          var minDx = Infinity;
          var maxDx = -Infinity;
          var minDy = Infinity;
          var maxDy = -Infinity;
          for (var i = 0; i < samples; i++) {
            var d = toFilterSpace(s.el, s.xs[i] - current.x, s.ys[i] - current.y);
            var dx = d.dx;
            var dy = d.dy;
            s.offsets[i].setAttribute("dx", dx.toFixed(3));
            s.offsets[i].setAttribute("dy", dy.toFixed(3));
            if (dx < minDx) minDx = dx;
            if (dx > maxDx) maxDx = dx;
            if (dy < minDy) minDy = dy;
            if (dy > maxDy) maxDy = dy;
          }

          // Below half a pixel of smear the average is indistinguishable from
          // the source — render sharp instead of paying for the filter.
          if (maxDx - minDx < 0.5 && maxDy - minDy < 0.5) {
            clearBlur(s);
            return;
          }

          // Grow the filter region to cover every copy (objectBoundingBox
          // units, 10% padding so anti-aliased edges are not clipped).
          var w = boxSize(s.el, true);
          var h = boxSize(s.el, false);
          s.filter.setAttribute("x", regionPercent(minDx, w, -10));
          s.filter.setAttribute("width", regionPercent(maxDx - minDx, w, 120));
          s.filter.setAttribute("y", regionPercent(minDy, h, -10));
          s.filter.setAttribute("height", regionPercent(maxDy - minDy, h, 120));
          var base = baseFilter(s.el);
          s.el.style.filter = (base ? base + " " : "") + "url(#" + s.filterId + ")";
        });
      }

      // tl.eventCallback("onUpdate") is unavailable under the HyperFrames runtime proxy, so a
      // tracker tween's onUpdate fires on every seek. Sampling is deferred to a microtask:
      // seeking GSAP from inside its own render reads stale tween state, while the microtask
      // runs after the seek returns and before the frame is captured or painted.
      var _proxy = { t: 0 };
      // gsap.to() returns the TWEEN (tl.to() would return the timeline), so the tracker can be tagged and added at 0.
      var _tracker = gsap.to(_proxy, {
        t: 1,
        duration: Math.max(tl.duration(), 0.1),
        ease: "none",
        onUpdate: function () {
          if (scheduled) return;
          scheduled = true;
          Promise.resolve().then(function () {
            scheduled = false;
            applyShutter();
          });
        },
        onInterrupt: cleanup,
      });
      _tracker._mbTracker = true;
      tl.add(_tracker, 0);
    };
  })();
