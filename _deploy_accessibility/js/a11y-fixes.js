/*
 * a11y-fixes.js  -  FY 26-27 accessibility audit fixes (WCAG 2.2 / GIGW 3.0)
 * Plain ES5, no dependencies. Load on every page with:
 *   <script type="text/javascript" src="<%=websitePath%>js/a11y-fixes.js" defer></script>
 *
 *  1. Enter / Space activate role="button" links          (SEB-88363, 88329, 88322)
 *  2. aria-expanded kept in sync with the panel it opens   (SEB-88321, 87437, 85704, 91299)
 *  3. Result count announced after search / paging         (SEB-91488, 84753, 91515)
 *  4. Focus kept on the page link after paging             (SEB-91522)
 *  5. Pagination: landmark, "Page N", current page         (SEB-87645, 87712, 88397) - fallback for any list not patched server side
 *  6. Breadcrumb "»" separators hidden from screen readers (SEB-91441)
 *  7. Pause / Play button for the scrolling notices        (SEB-88346)
 *  8. Calendar: "Hearing" / "Holiday" text + symbol        (SEB-91415, 91275)
 */
(function () {
    'use strict';

    function ready(fn) {
        if (document.readyState !== 'loading') { fn(); } else { document.addEventListener('DOMContentLoaded', fn); }
    }
    function closest(el, sel) {
        while (el && el.nodeType === 1) {
            if ((el.matches || el.msMatchesSelector).call(el, sel)) { return el; }
            el = el.parentNode;
        }
        return null;
    }
    function isVisible(el) {
        if (!el) { return false; }
        var cs = window.getComputedStyle(el);
        return cs.display !== 'none' && cs.visibility !== 'hidden' && !!(el.offsetWidth || el.offsetHeight || el.getClientRects().length);
    }
    function each(list, fn) { for (var i = 0; i < list.length; i++) { fn(list[i], i); } }
    var isHindi = (document.documentElement.getAttribute('lang') || '').indexOf('hi') === 0 ||
                  /_hindi|hindi/i.test(window.location.pathname);
    var T = isHindi ? {
        page: 'पृष्ठ ', first: 'पहला पृष्ठ', prev: 'पिछला पृष्ठ', next: 'अगला पृष्ठ', last: 'अंतिम पृष्ठ',
        pagination: 'पृष्ठ संख्या', pause: 'रोकें', play: 'चलाएँ', notices: 'चलती सूचनाएँ',
        hearing: ' सुनवाई', holiday: ' अवकाश'
    } : {
        page: 'Page ', first: 'First page', prev: 'Previous page', next: 'Next page', last: 'Last page',
        pagination: 'Pagination', pause: 'Pause', play: 'Play', notices: 'scrolling notices',
        hearing: ' Hearing', holiday: ' Holiday'
    };

    /* 1. Keyboard support for link-buttons */
    document.addEventListener('keydown', function (e) {
        var t = e.target;
        if (!t || t.tagName !== 'A' || t.getAttribute('role') !== 'button') { return; }
        var key = e.key || e.keyCode;
        var isSpace = key === ' ' || key === 'Spacebar' || key === 32;
        var isEnter = key === 'Enter' || key === 13;
        if (isSpace || (isEnter && !t.getAttribute('href'))) {
            e.preventDefault();
            t.click();
        }
    });

    /* 2. aria-expanded sync */
    function syncExpanded(btn) {
        var id = btn.getAttribute('aria-controls');
        var panel = id ? document.getElementById(id) : null;
        if (panel) { btn.setAttribute('aria-expanded', isVisible(panel) ? 'true' : 'false'); }
    }
    function syncAll() { each(document.querySelectorAll('[aria-expanded][aria-controls]'), syncExpanded); }
    document.addEventListener('click', function (e) {
        var btn = closest(e.target, '[aria-expanded][aria-controls]');
        if (btn) {
            setTimeout(function () { syncExpanded(btn); }, 60);
            setTimeout(function () { syncExpanded(btn); }, 650);
        }
    }, true);

    /* 5. Pagination labels (fallback) */
    function labelPagination(root) {
        each((root || document).querySelectorAll('.pagination_outer'), function (box) {
            if (!box.getAttribute('role') && box.tagName !== 'NAV') { box.setAttribute('role', 'navigation'); }
            if (!box.getAttribute('aria-label')) { box.setAttribute('aria-label', T.pagination); }
            each(box.querySelectorAll('a'), function (a) {
                var txt = (a.textContent || '').replace(/\s+/g, ' ').trim();
                var title = (a.getAttribute('title') || '').toLowerCase();
                if (a.classList.contains('active')) {
                    a.setAttribute('aria-current', 'page');
                    if (a.getAttribute('href') === '#' || !a.getAttribute('href')) { a.setAttribute('tabindex', '-1'); }
                }
                if (a.getAttribute('aria-label')) { return; }
                if (/^\d+$/.test(txt)) { a.setAttribute('aria-label', T.page + txt); }
                else if (title === 'first') { a.setAttribute('aria-label', T.first); }
                else if (title === 'prev') { a.setAttribute('aria-label', T.prev); }
                else if (title === 'next') { a.setAttribute('aria-label', T.next); }
                else if (title === 'last') { a.setAttribute('aria-label', T.last); }
            });
        });
    }

    /* 6. Breadcrumb separators */
    function fixBreadcrumbs(root) {
        each((root || document).querySelectorAll('.cfc-breadcrumb > li'), function (li) {
            if (/^[\s»>]*$/.test(li.textContent) && li.textContent.indexOf('»') !== -1) {
                li.setAttribute('role', 'none');
                li.setAttribute('aria-hidden', 'true');
            }
        });
    }

    /* 3 + 4. Live region and focus after AJAX list updates */
    var statusBox, lastCount = null, pendingFocus = false;
    function announce(msg) {
        if (!statusBox || !msg) { return; }
        statusBox.textContent = '';
        setTimeout(function () { statusBox.textContent = msg; }, 120);
    }
    function currentCount() {
        var p = document.querySelector('.pagination_inner p');
        return p ? (p.textContent || '').replace(/ /g, ' ').replace(/\s+/g, ' ').trim() : '';
    }
    document.addEventListener('click', function (e) {
        if (closest(e.target, '.pagination_outer a, .go_search, .go-search, .search-btn')) { pendingFocus = !!closest(e.target, '.pagination_outer a'); }
    }, true);

    /* 7. Scrolling notices */
    function setupMarquee() {
        var box = document.querySelector('.header-marquee');
        if (!box || box.querySelector('.a11y-marquee-toggle')) { return; }
        var btn = document.createElement('button');
        btn.type = 'button';
        btn.className = 'a11y-marquee-toggle';
        btn.setAttribute('aria-pressed', 'false');
        btn.setAttribute('aria-label', T.pause + ' ' + T.notices);
        btn.textContent = T.pause;
        box.insertBefore(btn, box.firstChild);
        function setPaused(paused) {
            box.classList.toggle('a11y-paused', paused);
            each(box.querySelectorAll('marquee'), function (m) { try { if (paused) { m.stop(); } else { m.start(); } } catch (ignore) {} });
            if (window.jQuery) {
                try { window.jQuery(box).find('.marquee, .js-marquee-wrapper').parent().marquee(paused ? 'pause' : 'resume'); } catch (ignore2) {}
            }
            btn.setAttribute('aria-pressed', paused ? 'true' : 'false');
            btn.textContent = paused ? T.play : T.pause;
            btn.setAttribute('aria-label', (paused ? T.play : T.pause) + ' ' + T.notices);
        }
        btn.addEventListener('click', function () { setPaused(btn.getAttribute('aria-pressed') !== 'true'); });
        box.addEventListener('mouseenter', function () { if (btn.getAttribute('aria-pressed') !== 'true') { box.classList.add('a11y-paused'); } });
        box.addEventListener('mouseleave', function () { if (btn.getAttribute('aria-pressed') !== 'true') { box.classList.remove('a11y-paused'); } });
        if (window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches) { setPaused(true); }
    }

    /* 8. Calendar: hearing / holiday not by colour alone */
    function rgb(el) { return (window.getComputedStyle(el).backgroundColor || '').replace(/\s/g, ''); }
    function fixCalendar() {
        var cal = document.getElementById('caldiv');
        if (!cal) { return; }
        each(cal.querySelectorAll('td, a'), function (cell) {
            if (cell.getAttribute('data-a11y')) { return; }
            var bg = rgb(cell), kind = null;
            if (bg === 'rgb(0,204,0)') { kind = 'hearing'; }
            else if (bg === 'rgb(237,129,129)') { kind = 'holiday'; }
            if (!kind) { return; }
            cell.setAttribute('data-a11y', kind);
            cell.classList.add('a11y-' + kind);
            var mark = document.createElement('span');
            mark.setAttribute('aria-hidden', 'true');
            mark.className = 'a11y-cal-mark';
            mark.textContent = kind === 'hearing' ? '●' : '✕';
            var sr = document.createElement('span');
            sr.className = 'a11y-sr-only';
            sr.textContent = kind === 'hearing' ? T.hearing : T.holiday;
            cell.appendChild(mark);
            cell.appendChild(sr);
        });
    }

    var timer = null;
    function afterChange() {
        labelPagination();
        fixBreadcrumbs();
        fixCalendar();
        syncAll();
        var c = currentCount();
        if (c && c !== lastCount) {
            if (lastCount !== null) { announce(c); }
            lastCount = c;
        }
        if (pendingFocus) {
            pendingFocus = false;
            var cur = document.querySelector('.pagination_outer a[aria-current="page"], .pagination_outer a.active');
            if (cur) { if (!cur.getAttribute('href') || cur.getAttribute('href') === '#') { cur.setAttribute('tabindex', '-1'); } cur.focus(); }
        }
    }

    ready(function () {
        statusBox = document.createElement('div');
        statusBox.id = 'a11y-status';
        statusBox.className = 'a11y-sr-only';
        statusBox.setAttribute('role', 'status');
        statusBox.setAttribute('aria-live', 'polite');
        statusBox.setAttribute('aria-atomic', 'true');
        document.body.appendChild(statusBox);

        setupMarquee();
        afterChange();
        lastCount = currentCount();
        if (window.MutationObserver) {
            new MutationObserver(function (records) {
                for (var i = 0; i < records.length; i++) { if (records[i].target === statusBox) { return; } }
                clearTimeout(timer);
                timer = setTimeout(afterChange, 250);
            }).observe(document.body, { childList: true, subtree: true });
        }
        setTimeout(setupMarquee, 1500);
    });
})();
