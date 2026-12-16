class Solution {
public:
    int longestSubarray(vector<int>& a) {
        int n = a.size();
        if (n < 3) return n;
        vector<int> l(n, 1), r(n, 1);
        for (int i = 1; i < n; i++)
            if (a[i] >= a[i - 1]) l[i] = l[i - 1] + 1;
        for (int i = n - 2; i >= 0; i--)
            if (a[i] <= a[i + 1]) r[i] = r[i + 1] + 1;
        int res = 0;
        for (int i = 0; i < n; i++) {
            if (i > 0) res = max(res, l[i - 1] + 1);
            if (i < n - 1) res = max(res, r[i + 1] + 1);
            if (i > 0 && i < n - 1 && a[i - 1] <= a[i + 1])
                res = max(res, l[i - 1] + r[i + 1] + 1);
        }
        return res;
    }
};