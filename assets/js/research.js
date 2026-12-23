(() => {
  const dialogTriggers = new WeakMap();
  document.addEventListener("click", async (event) => {
    const trigger = event.target.closest("[data-open-dialog]");
    if (trigger) {
      const dialog = document.getElementById(trigger.dataset.openDialog);
      if (dialog && !event.metaKey && !event.ctrlKey && !event.shiftKey && !event.altKey) {
        event.preventDefault();
        dialogTriggers.set(dialog, trigger);
        dialog.showModal();
        dialog.scrollTop = 0;
      }
    }
    const close = event.target.closest("[data-close-dialog]");
    if (close) {
      const dialog = close.closest("dialog");
      // Let an in-page link move to its destination instead of restoring focus to the opener.
      if (close.matches('a[href^="#"]')) dialogTriggers.delete(dialog);
      dialog.close();
    }
    const play = event.target.closest("[data-play-video]");
    if (play) {
      const dialog = document.getElementById("music-player");
      const videoId = play.dataset.playVideo;
      if (dialog && /^[A-Za-z0-9_-]{11}$/.test(videoId)) {
        const frame = document.createElement("iframe");
        frame.src = `https://www.youtube-nocookie.com/embed/${videoId}?autoplay=1`;
        frame.title = play.dataset.videoTitle;
        frame.allow = "autoplay; encrypted-media; picture-in-picture; fullscreen";
        frame.allowFullscreen = true;
        frame.referrerPolicy = "strict-origin-when-cross-origin";
        dialog.querySelector("[data-video-container]").replaceChildren(frame);
        dialog.querySelector("h2").textContent = play.dataset.videoTitle;
        dialog.querySelector("[data-video-source]").href = `https://www.youtube.com/watch?v=${videoId}`;
        dialogTriggers.set(dialog, play);
        dialog.showModal();
      }
    }
    const choice = event.target.closest("[data-metric-index]");
    if (choice) {
      const widget = choice.closest("[data-metric-widget]");
      const metric = JSON.parse(widget.dataset.metrics)[Number(choice.dataset.metricIndex)];
      widget.querySelectorAll("[data-metric-index]").forEach((button) => button.setAttribute("aria-pressed", String(button === choice)));
      widget.querySelector(".metric-headline").textContent = metric.headline;
      widget.querySelector(".metric-axis").textContent = metric.unit;
      widget.querySelector(".baseline-bar").style.width = `${metric.baseline_width}%`;
      widget.querySelector(".model-bar").style.width = `${metric.model_width}%`;
      widget.querySelector("[data-baseline-value]").textContent = metric.baseline_label;
      widget.querySelector("[data-model-value]").textContent = metric.model_label;
      widget.querySelector(".metric-context").textContent = metric.context;
    }
    const step = event.target.closest("[data-step-index]");
    if (step) {
      const widget = step.closest("[data-step-widget]");
      widget.querySelectorAll("[data-step-index]").forEach((button) => button.setAttribute("aria-pressed", String(button === step)));
      widget.querySelectorAll("[data-step-panel]").forEach((panel) => {
        panel.hidden = panel.dataset.stepPanel !== step.dataset.stepIndex;
      });
    }
    const copy = event.target.closest("[data-copy-citation]");
    if (copy) {
      const body = copy.closest(".details-body");
      try {
        await navigator.clipboard.writeText(body.querySelector("code").textContent);
        body.querySelector(".copy-status").textContent = "Copied.";
      } catch {
        body.querySelector(".copy-status").textContent = "Select the citation above to copy it.";
      }
    }
    if (event.target.closest("[data-print]")) window.print();
  });
  document.querySelectorAll(".research-dialog").forEach((dialog) => {
    dialog.addEventListener("close", () => {
      dialog.querySelector("[data-video-container]")?.replaceChildren();
      dialogTriggers.get(dialog)?.focus();
    });
    dialog.addEventListener("click", (event) => {
      if (event.target !== dialog) return;
      const box = dialog.getBoundingClientRect();
      if (event.clientX < box.left || event.clientX > box.right || event.clientY < box.top || event.clientY > box.bottom) dialog.close();
    });
  });

  document.querySelectorAll(".paper-figures").forEach((gallery) => {
    const stage = gallery.querySelector(".figure-stage");
    const images = [...stage.querySelectorAll("img")];
    const links = [...gallery.querySelectorAll("figcaption a")];
    const dialog = gallery.querySelector("dialog");
    const slides = [...dialog.querySelectorAll(".figure-slides > div")];
    const tabs = [...dialog.querySelectorAll(".figure-choices button")];
    let current = 0;

    function preview(index) {
      if (current === index) return;
      current = index;
      stage.href = links[index].href;
      images.forEach((image, i) => {
        image.setAttribute("aria-hidden", String(i !== index));
        links[i].setAttribute("aria-current", String(i === index));
      });
    }

    function enlarge(index) {
      tabs.forEach((tab, i) => {
        tab.setAttribute("aria-pressed", String(i === index));
        slides[i].setAttribute("aria-hidden", String(i !== index));
      });
    }

    // A tap opens the default view. Moving the mouse over the image previews the method.
    const alternate = images.length > 1 ? 1 : 0;
    function bindPreview(target, index) {
      target.addEventListener("pointermove", (event) => {
        if (event.pointerType === "mouse") {
          preview(event.target.closest("svg") ? 0 : index);
        }
      });
      target.addEventListener("pointerleave", () => preview(0));
      target.addEventListener("focus", () => {
        if (target.matches(":focus-visible")) preview(index);
      });
      target.addEventListener("blur", () => preview(0));
    }
    bindPreview(stage, alternate);
    stage.addEventListener("click", () => enlarge(current));
    dialog.addEventListener("close", () => preview(0));
    links.forEach((link, i) => {
      bindPreview(link, i);
      link.addEventListener("click", () => enlarge(i));
      tabs[i].addEventListener("click", () => enlarge(i));
    });
  });

  document.querySelectorAll("[data-resource-browser]").forEach((browser) => {
    const controls = [...browser.querySelectorAll("[data-resource-select]")];
    const showResource = (control, announce = false) => {
      const selected = control.dataset.resourceSelect;
      browser.querySelectorAll("[data-resource-panel]").forEach((panel) => {
        panel.hidden = panel.dataset.resourcePanel !== selected;
      });
      controls
        .filter((item) => item.tagName === "BUTTON")
        .forEach((button) => {
          button.setAttribute("aria-pressed", String(button.dataset.resourceSelect === selected));
        });
      if (announce) {
        browser.querySelector("[data-resource-status]").textContent =
          `Previewing ${browser.querySelector(`[data-resource-panel="${selected}"] h4`).textContent}`;
      }
    };
    controls.forEach((control) => {
      control.addEventListener("pointermove", (event) => {
        if (event.pointerType === "mouse" && (event.movementX || event.movementY)) showResource(control);
      });
      control.addEventListener("focus", () => showResource(control));
      if (control.tagName === "BUTTON") control.addEventListener("click", () => showResource(control, true));
    });
  });
  document.querySelectorAll("[data-sop-picker]").forEach((picker) => {
    const select = picker.querySelector("[data-sop-select]");
    const currentOption = [...select.options].find((option) => option.defaultSelected);
    const resetSelection = () => {
      if (currentOption) select.value = currentOption.value;
    };
    select.addEventListener("change", () => {
      if (select.value !== window.location.pathname) window.location.assign(select.value);
    });
    window.addEventListener("pageshow", resetSelection);
    resetSelection();
    picker.querySelector(".sop-picker-controls").hidden = false;
  });
})();
