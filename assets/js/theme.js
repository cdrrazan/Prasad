/**
 * Prasad theme behaviour (jQuery). Loaded at the end of every page by
 * _layouts/default.html, after jQuery and masonry.pkgd.min.js.
 *
 * Several handlers below target elements the current templates don't render
 * (.hideshare, .back-to-top, .alertbar, a.smoothscroll, a.sscroll); they are
 * kept from the upstream theme and do nothing until such elements are added.
 */
jQuery(document).ready(function ($) {


  // Hide the floating share bar once the reader scrolls past .hideshare.
  if ($(".hideshare")[0]) {
    var topOfOthDiv = $(".hideshare").offset().top;
    $(window).scroll(function () {
      if ($(window).scrollTop() > topOfOthDiv) { //scrolled past the other div?
        $(".share").hide(); //reached the desired point -- show div
      } else {
        $(".share").show();
      }
    });
  }

  // "Back to top" button: fade in after 1250px of scrolling.
  var offset = 1250;
  var duration = 800;
  jQuery(window).scroll(function () {
    if (jQuery(this).scrollTop() > offset) {
      jQuery('.back-to-top').fadeIn(duration);
    } else {
      jQuery('.back-to-top').fadeOut(duration);
    }
  });
  jQuery('.back-to-top').click(function (event) {
    event.preventDefault();
    jQuery('html, body').animate({scrollTop: 0}, duration);
    return false;
  })


  // alertbar later
  $(document).scroll(function () {
    var y = $(this).scrollTop();
    if (y > 280) {
      $('.alertbar').fadeIn();
    } else {
      $('.alertbar').fadeOut();
    }
  });

  // masonry
  // Lays out the post cards on the home page and category archives.
  // imagesLoaded is bundled in masonry.pkgd.min.js; re-running the layout as
  // each image loads stops cards overlapping while cover images arrive.
  if ($('.masonrygrid').length) {
    var $grid = $('.masonrygrid').masonry({
      itemSelector: '.grid-item'
    });
    $grid.imagesLoaded().progress(function () {
      $grid.masonry();
    });
  }


  // Smooth scroll to an anchor
  $('a.smoothscroll[href*="#"]')
    // Remove links that don't actually link to anything
    .not('[href="#"]')
    .not('[href="#0"]')
    .click(function (event) {
      // On-page links
      if (
        location.pathname.replace(/^\//, '') == this.pathname.replace(/^\//, '')
        &&
        location.hostname == this.hostname
      ) {
        // Figure out element to scroll to
        var target = $(this.hash);
        target = target.length ? target : $('[name=' + this.hash.slice(1) + ']');
        // Does a scroll target exist?
        if (target.length) {
          // Only prevent default if animation is actually gonna happen
          event.preventDefault();
          $('html, body').animate({
            scrollTop: target.offset().top
          }, 1000, function () {
            // Callback after animation
            // Must change focus!
            var $target = $(target);
            $target.focus();
            if ($target.is(":focus")) { // Checking if the target was focused
              return false;
            } else {
              $target.attr('tabindex', '-1'); // Adding tabindex for elements not focusable
              $target.focus(); // Set focus again
            }
            ;
          });
        }
      }
    });


  // Hide Header on on scroll down
  // The scroll handler only sets a flag; the check runs every 250ms so the
  // header logic isn't executed on every scroll event.
  var didScroll;
  var lastScrollTop = 0;
  var delta = 5;
  var navbarHeight = $('header').outerHeight();

  $(window).scroll(function (event) {
    didScroll = true;
  });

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
  function hasScrolled() {
    var st = $(this).scrollTop();
    var brandrow = $('.brandrow').css("height");

    // Make sure they scroll more than delta
    if (Math.abs(lastScrollTop - st) <= delta)
      return;

    // If they scrolled down and are past the navbar, add class .nav-up.
    // This is necessary so you never see what is "behind" the navbar.
    if (st > lastScrollTop && st > navbarHeight) {
      // Scroll Down
      $('header').removeClass('nav-down').addClass('nav-up');
      $('.nav-up').css('top', -$('header').outerHeight() + 'px');

    } else {
      // Scroll Up
      if (st + $(window).height() < $(document).height()) {
        $('header').removeClass('nav-up').addClass('nav-down');
        $('.nav-up, .nav-down').css('top', '0px');
      }
    }

    lastScrollTop = st;
  }


  // The header is position: fixed, so push the content down by its height.
  $('.site-content').css('margin-top', $('header').outerHeight() + 'px');


  // to top
  $("a.sscroll[href='#totop']").click(function () {
    $("html, body").animate({scrollTop: 0}, "slow");
    return false;
  });

  // just jump
  // index.html renders #jumptopageof on paginated pages after the first, so
  // page 2+ scroll straight past the hero to the post list.
  var jumptopageof = $('#jumptopageof');
  if (jumptopageof.length) {
    $('body,html').animate({scrollTop: $(jumptopageof).offset().top - 0}, 800);
  }

});
