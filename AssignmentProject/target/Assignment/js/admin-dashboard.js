/* admin-dashboard.js — sử dụng dữ liệu thực từ server qua window._monthlyRevenue, _catLabels, _catData */

var CHART_COLORS = ['#7b1f35', '#d97706', '#2563eb', '#16a34a', '#7c3aed', '#f59e0b', '#0891b2', '#dc2626'];

// ---- Bar chart: Doanh thu theo tháng ----
(function () {
    var canvas = document.getElementById('revenueChart');
    if (!canvas) return;
    var monthly = (typeof _monthlyRevenue !== 'undefined') ? _monthlyRevenue : new Array(12).fill(0);
    var labels = ['T1', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'T8', 'T9', 'T10', 'T11', 'T12'];

    new Chart(canvas.getContext('2d'), {
        type: 'bar',
        data: {
            labels: labels,
            datasets: [{
                label: 'Doanh thu (đ)',
                data: monthly,
                backgroundColor: '#7b1f35',
                borderRadius: 5,
                borderSkipped: false,
                barPercentage: 0.6,
                categoryPercentage: 0.7
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { display: false },
                tooltip: {
                    callbacks: {
                        label: function (ctx) {
                            return ' ' + ctx.parsed.y.toLocaleString('vi-VN') + ' đ';
                        }
                    }
                }
            },
            scales: {
                x: {
                    grid: { display: false },
                    ticks: {
                        color: '#6b7a99',
                        font: { family: 'Inter', size: 10 },
                        maxRotation: 0,
                        minRotation: 0,
                        autoSkip: false
                    }
                },
                y: {
                    grid: { color: '#f0f2f8' },
                    ticks: {
                        color: '#6b7a99',
                        font: { family: 'Inter', size: 11 },
                        callback: function (val) {
                            if (val === 0) return '0';
                            return val >= 1000000 ? (val / 1000000).toFixed(1) + 'M' : val;
                        },
                        maxTicksLimit: 5
                    },
                    beginAtZero: true
                }
            }
        }
    });
})();

// ---- Donut chart: Danh mục bán chạy (mockdata) ----
(function () {
    var canvas = document.getElementById('categoryChart');
    if (!canvas) return;

    new Chart(canvas.getContext('2d'), {
        type: 'doughnut',
        data: {
            labels: ['Văn học', 'Tâm lý', 'Khoa học', 'Kinh tế', 'Lịch sử', 'Khác'],
            datasets: [{
                data: [28, 22, 18, 14, 10, 8],
                backgroundColor: ['#7b1f35', '#d97706', '#2563eb', '#16a34a', '#7c3aed', '#f59e0b'],
                borderWidth: 0,
                hoverOffset: 6
            }]
        },
        options: {
            cutout: '62%',
            plugins: {
                legend: { display: false },
                tooltip: {
                    callbacks: {
                        label: function (ctx) {
                            return ' ' + ctx.label + ': ' + ctx.parsed + '%';
                        }
                    }
                }
            }
        }
    });
})();
