const slides = [
      {
        image: "static/Stills/DSCF2997.jpg",
        title: "Hidden blue paradise", eyebrow: "Discover the islands",
        alt: "Turquoise ocean and tropical coastline"
      },
      {
        image: "static/Stills/DSCF3143.jpg",
        title: "A world beneath the waves", eyebrow: "Explore the ocean",
        alt: "Clear tropical water beside a beach"
      },
      {
        image: "static/Stills/DSCF3276.jpg",
        title: "The perfect getaway", eyebrow: "Make memories",
        alt: "Beautiful tropical beach"
      },
      {
        image: "static/Stills/DSCF3409.jpg",
        title: "The perfect getaway", eyebrow: "Make memories",
        alt: "Beautiful tropical beach"
      },
      {
        image: "static/Stills/DSCF3508.jpg",
        title: "The perfect getaway", eyebrow: "Make memories",
        alt: "Beautiful tropical beach"
      },
      {
        image: "static/Stills/DSCF3541.jpg",
        title: "The perfect getaway", eyebrow: "Make memories",
        alt: "Beautiful tropical beach"
      },
      {
        image: "static/Stills/DSCF3704.jpg",
        title: "The perfect getaway", eyebrow: "Make memories",
        alt: "Beautiful tropical beach"
      },
      {
        image: "static/Stills/DSCF3768.jpg",
        title: "The perfect getaway", eyebrow: "Make memories",
        alt: "Beautiful tropical beach"
      },
      {
        image: "static/Stills/DSCF3790.jpg",
        title: "The perfect getaway", eyebrow: "Make memories",
        alt: "Beautiful tropical beach"
      }
    ];

    let current = 0;
    let timer;
    const hero = document.getElementById("heroImage");
    const main = document.getElementById("mainSlide");
    const title = document.getElementById("slideTitle");
    const eyebrow = document.getElementById("eyebrow");
    const dots = document.getElementById("dots");
    const prevPreview = document.querySelector("#prevPreview img");
    const nextPreview = document.querySelector("#nextPreview img");

    function render() {
      const slide = slides[current];
      main.classList.add("changing");
      window.setTimeout(() => {
        hero.src = slide.image;
        hero.alt = slide.alt;
        title.textContent = slide.title;
        eyebrow.textContent = slide.eyebrow;
        prevPreview.src = slides[(current - 1 + slides.length) % slides.length].image;
        nextPreview.src = slides[(current + 1) % slides.length].image;
        [...dots.children].forEach((dot, index) => {
          dot.classList.toggle("active", index === current);
          dot.setAttribute("aria-current", index === current ? "true" : "false");
        });
        main.classList.remove("changing");
      }, 60);
    }
    function goTo(index) {
      current = (index + slides.length) % slides.length;
      render();
      restartAutoplay();
    }
    function next() { goTo(current + 1); }
    function previous() { goTo(current - 1); }
    function restartAutoplay() {
      clearInterval(timer);
      timer = setInterval(() => { current = (current + 1) % slides.length; render(); }, 5000);
    }

    slides.forEach((slide, index) => {
      const dot = document.createElement("button");
      dot.className = "dot";
      dot.type = "button";
      dot.setAttribute("aria-label", `Go to slide ${index + 1}`);
      dot.addEventListener("click", () => goTo(index));
      dots.appendChild(dot);
    });

    document.getElementById("prevBtn").addEventListener("click", previous);
    document.getElementById("nextBtn").addEventListener("click", next);
    document.getElementById("prevPreview").addEventListener("click", previous);
    document.getElementById("nextPreview").addEventListener("click", next);
    document.addEventListener("keydown", event => {
      if (event.key === "ArrowLeft") previous();
      if (event.key === "ArrowRight") next();
    });
    const slideshow = document.querySelector(".slideshow");
    slideshow.addEventListener("mouseenter", () => clearInterval(timer));
    slideshow.addEventListener("mouseleave", restartAutoplay);

    // Preload the photos so transitions feel smooth.
    slides.forEach(slide => { const img = new Image(); img.src = slide.image; });
    render();
    restartAutoplay();