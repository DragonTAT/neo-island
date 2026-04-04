'use strict';

// ── Language Toggle ──────────────────────────────────────────
function initLanguageToggle() {
  const toggle = document.getElementById('lang-toggle');
  if (!toggle) return;

  const saved = localStorage.getItem('ni-lang');
  if (saved === 'zh') applyLang('zh');

  toggle.addEventListener('click', () => {
    const next = document.body.classList.contains('zh') ? 'en' : 'zh';
    applyLang(next);
    localStorage.setItem('ni-lang', next);
  });

  function applyLang(lang) {
    document.body.classList.toggle('zh', lang === 'zh');
    document.documentElement.lang = lang === 'zh' ? 'zh-Hans' : 'en';

    // Swap data-zh text nodes
    document.querySelectorAll('[data-zh]').forEach(el => {
      if (lang === 'zh') {
        if (!el.dataset.en) el.dataset.en = el.textContent;
        el.textContent = el.dataset.zh;
      } else {
        if (el.dataset.en) el.textContent = el.dataset.en;
      }
    });
  }
}

// ── Scroll Animations ────────────────────────────────────────
function initScrollAnimations() {
  const targets = document.querySelectorAll('.animate-on-scroll');
  if (!targets.length) return;

  const observer = new IntersectionObserver(
    entries => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          entry.target.classList.add('is-visible');
          observer.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.12 }
  );

  targets.forEach(el => observer.observe(el));
}

// ── Download Button ──────────────────────────────────────────
function initDownload() {
  document.querySelectorAll('[data-download]').forEach(btn => {
    btn.addEventListener('click', () => {
      btn.textContent = btn.dataset.download === 'primary'
        ? '↓ Downloading…'
        : btn.textContent;
      setTimeout(() => {
        if (btn.dataset.download === 'primary') {
          btn.innerHTML = '↓ Download for macOS <span class="hero__cta-size">— 37.5 KB</span>';
        }
      }, 2000);
    });
  });
}

// ── Init ─────────────────────────────────────────────────────
document.addEventListener('DOMContentLoaded', () => {
  initLanguageToggle();
  initScrollAnimations();
  initDownload();
});
