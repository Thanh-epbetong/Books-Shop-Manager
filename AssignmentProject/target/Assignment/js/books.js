// Active cat nav highlight
const catLinks = document.querySelectorAll('.cat-link');
const params = new URLSearchParams(location.search);
const currentCat = params.get('cat') || '';
catLinks.forEach(function (link) {
    const href = new URL(link.href);
    const hCat = new URLSearchParams(href.search).get('cat') || '';
    link.classList.toggle('active', hCat === currentCat);
});
