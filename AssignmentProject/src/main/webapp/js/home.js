// Active category highlight
const catLinks = document.querySelectorAll('.cat-link');
const params = new URLSearchParams(location.search);
const currentCat = params.get('cat') || '';
catLinks.forEach(function (link) {
    const href = new URL(link.href);
    const hCat = new URLSearchParams(href.search).get('cat') || '';
    link.classList.toggle('active', hCat === currentCat);
});

// ---- Book Carousel ----
class BookCarousel {
    constructor(el) {
        this.el = el;
        this.viewport = el.querySelector('.book-carousel-viewport');
        this.track = el.querySelector('.book-carousel-track');
        this.cards = Array.from(this.track.querySelectorAll('.book-card'));
        this.current = 0;
        this.gap = 14;
        this._resize = this.resize.bind(this);
        window.addEventListener('resize', this._resize);
        this.resize();
    }

    visibleCount() {
        const w = this.viewport.offsetWidth;
        if (w < 540) return 1;
        if (w < 900) return 2;
        return 5;
    }

    resize() {
        const vis = this.visibleCount();
        const w = this.viewport.offsetWidth;
        this.cardWidth = Math.floor((w - (vis - 1) * this.gap) / vis);
        this.cards.forEach(c => c.style.width = this.cardWidth + 'px');
        // Clamp current index
        const max = Math.max(0, this.cards.length - vis);
        if (this.current > max) this.current = max;
        this._applyTransform();
    }

    _applyTransform() {
        const offset = this.current * (this.cardWidth + this.gap);
        this.track.style.transform = 'translateX(-' + offset + 'px)';
    }

    next() {
        const max = Math.max(0, this.cards.length - this.visibleCount());
        this.current = this.current >= max ? 0 : this.current + 1;
        this._applyTransform();
    }

    prev() {
        const max = Math.max(0, this.cards.length - this.visibleCount());
        this.current = this.current <= 0 ? max : this.current - 1;
        this._applyTransform();
    }
}

const _carousels = new Map();
document.addEventListener('DOMContentLoaded', function () {
    document.querySelectorAll('.book-carousel').forEach(function (el) {
        _carousels.set(el, new BookCarousel(el));
    });
});

function carouselNext(btn) {
    const c = _carousels.get(btn.closest('.book-carousel'));
    if (c) c.next();
}

function carouselPrev(btn) {
    const c = _carousels.get(btn.closest('.book-carousel'));
    if (c) c.prev();
}
