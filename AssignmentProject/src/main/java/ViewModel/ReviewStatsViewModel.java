package ViewModel;

public class ReviewStatsViewModel {

    private double avgRating;
    private int totalCount;
    /** dist[0] = count of 5-star, dist[1] = 4-star, ... dist[4] = 1-star */
    private int[] dist;

    public ReviewStatsViewModel() {
        this.dist = new int[5];
    }

    public ReviewStatsViewModel(double avgRating, int totalCount, int[] dist) {
        this.avgRating = avgRating;
        this.totalCount = totalCount;
        this.dist = dist != null ? dist : new int[5];
    }

    /** Returns "4.9" format (1 decimal, always dot separator) */
    public String getAvgDisplay() {
        if (totalCount == 0)
            return "—";
        return String.format(java.util.Locale.US, "%.1f", avgRating);
    }

    /** Percentage of a given star (1–5) out of total reviews */
    public int getPct(int star) {
        if (totalCount == 0)
            return 0;
        int idx = 5 - star; // 5-star -> index 0
        if (idx < 0 || idx >= dist.length)
            return 0;
        return (int) Math.round(dist[idx] * 100.0 / totalCount);
    }

    /** Count for star level (1–5) */
    public int getCount(int star) {
        int idx = 5 - star;
        if (idx < 0 || idx >= dist.length)
            return 0;
        return dist[idx];
    }

    /** Filled stars string (★) for avgRating */
    public String getFilledStars() {
        int full = (int) Math.round(avgRating);
        full = Math.max(0, Math.min(5, full));
        return "★".repeat(full) + "☆".repeat(5 - full);
    }

    /** Formatted total with commas e.g. "2,341" */
    public String getTotalDisplay() {
        return String.format("%,d", totalCount);
    }

    // --- Getters / Setters ---

    public double getAvgRating() {
        return avgRating;
    }

    public void setAvgRating(double avgRating) {
        this.avgRating = avgRating;
    }

    public int getTotalCount() {
        return totalCount;
    }

    public void setTotalCount(int totalCount) {
        this.totalCount = totalCount;
    }

    public int[] getDist() {
        return dist;
    }

    public void setDist(int[] dist) {
        this.dist = dist;
    }
}
