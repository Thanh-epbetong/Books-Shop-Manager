function openCancelModal(btn) {
    document.getElementById('cancelOrderId').value = btn.dataset.id;
    document.getElementById('cancelOrderCode').textContent = btn.dataset.code;
    document.getElementById('cancelModal').classList.add('open');
}
function closeModal() {
    document.getElementById('cancelModal').classList.remove('open');
}
document.getElementById('cancelModal').addEventListener('click', function (e) {
    if (e.target === this) closeModal();
});
// Navigate to detail — ignore clicks on buttons/forms/inputs
function navigateToOrder(e, url) {
    var t = e.target;
    if (t.closest('button') || t.closest('form') || t.closest('a')) return;
    window.location.href = url;
}
