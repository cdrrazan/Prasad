/**
 * Prasad theme behaviour (plain JavaScript, no dependencies). Loaded at the
 * end of every page by _layouts/default.html.
 *
 * Several handlers below target elements the current templates don't render
 * (.hideshare, .back-to-top, .alertbar, a.smoothscroll, a.sscroll); they are
 * kept from the upstream theme and do nothing until such elements are added.
 */
(function () {
  'use strict';

  var header = document.querySelector('header');
  var siteContent = document.querySelector('.site-content');

  function scrollTop() {
    return window.scrollY || document.documentElement.scrollTop;
  }

  function show(elements, visible) {
    elements.forEach(function (el) {
      el.style.display = visible ? '' : 'none';
    });
  }

  function smoothScrollTo(top) {
    window.scrollTo({top: top, behavior: 'smooth'});
  }

  function offsetTop(el) {
    return el.getBoundingClientRect().top + scrollTop();
  }

  // Hide the floating share bar once the reader scrolls past .hideshare.
  var hideshare = document.querySelector('.hideshare');
  if (hideshare) {
    var shareBars = document.querySelectorAll('.share');
    var topOfOthDiv = offsetTop(hideshare);
    window.addEventListener('scroll', function () {
      show(shareBars, scrollTop() <= topOfOthDiv);
    }, {passive: true});
  }

  // "Back to top" button: shown after 1250px of scrolling.
  var backToTop = document.querySelectorAll('.back-to-top');
  if (backToTop.length) {
    window.addEventListener('scroll', function () {
      show(backToTop, scrollTop() > 1250);
    }, {passive: true});
    backToTop.forEach(function (el) {
      el.addEventListener('click', function (event) {
        event.preventDefault();
        smoothScrollTo(0);
      });
    });
  }

  // Alert bar: shown after 280px of scrolling.
  var alertbars = document.querySelectorAll('.alertbar');
  if (alertbars.length) {
    window.addEventListener('scroll', function () {
      show(alertbars, scrollTop() > 280);
    }, {passive: true});
  }

  // Smooth scroll to an anchor on the same page, then move focus to it.
  document.querySelectorAll('a.smoothscroll[href*="#"]:not([href="#"]):not([href="#0"])')
    .forEach(function (link) {
      link.addEventListener('click', function (event) {
        var samePage =
          location.pathname.replace(/^\//, '') === link.pathname.replace(/^\//, '') &&
          location.hostname === link.hostname;
        if (!samePage) return;

        var id = decodeURIComponent(link.hash.slice(1));
        var target = document.getElementById(id) || document.getElementsByName(id)[0];
        if (!target) return;

        event.preventDefault();
        smoothScrollTo(offsetTop(target));
        if (!target.matches('a, button, input, select, textarea, [tabindex]')) {
          target.setAttribute('tabindex', '-1');
        }
        target.focus({preventScroll: true});
      });
    });

  // To top.
  document.querySelectorAll('a.sscroll[href="#totop"]').forEach(function (link) {
    link.addEventListener('click', function (event) {
      event.preventDefault();
      smoothScrollTo(0);
    });
  });

  if (header) {
    // Hide Header on scroll down.
    // The scroll handler only sets a flag; the check runs every 250ms so the
    // header logic isn't executed on every scroll event.
    var didScroll = false;
    var lastScrollTop = 0;
    var delta = 5;

    window.addEventListener('scroll', function () {
      didScroll = true;
    }, {passive: true});

    setInterval(function () {
      if (didScroll) {
        hasScrolled();
        didScroll = false;
      }
    }, 250);

    /**
     * Slide the fixed header out of view while scrolling down and back in when
     * scrolling up (ignoring movements of `delta` px or less).
     */
    var hasScrolled = function () {
      var st = scrollTop();
      var navbarHeight = header.offsetHeight;

      // Make sure they scroll more than delta
      if (Math.abs(lastScrollTop - st) <= delta) return;

      // If they scrolled down and are past the navbar, add class .nav-up.
      // This is necessary so you never see what is "behind" the navbar.
      if (st > lastScrollTop && st > navbarHeight) {
        // Scroll Down
        header.classList.remove('nav-down');
        header.classList.add('nav-up');
        header.style.top = -navbarHeight + 'px';
      } else if (st + window.innerHeight < document.documentElement.scrollHeight) {
        // Scroll Up
        header.classList.remove('nav-up');
        header.classList.add('nav-down');
        header.style.top = '0px';
      }

      lastScrollTop = st;
    };

    // The header is position: fixed, so push the content down by its height.
    if (siteContent) {
      siteContent.style.marginTop = header.offsetHeight + 'px';
    }
  }

  // Just jump.
  // index.html renders #jumptopageof on paginated pages after the first, so
  // page 2+ scroll straight past the hero to the post list.
  var jumptopageof = document.getElementById('jumptopageof');
  if (jumptopageof) {
    smoothScrollTo(offsetTop(jumptopageof));
  }
})();
