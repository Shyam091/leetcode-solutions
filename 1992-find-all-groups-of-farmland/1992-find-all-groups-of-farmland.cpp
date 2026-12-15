class Solution {
public:
    vector<vector<int>> findFarmland(vector<vector<int>>& g) {
        int m = g.size(), n = g[0].size();
        vector<vector<int>> r;
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                if (g[i][j] == 1) {
                    if ((i > 0 && g[i-1][j] == 1) || (j > 0 && g[i][j-1] == 1)) continue;
                    int a = i, b = j;
                    while (a + 1 < m && g[a+1][j] == 1) a++;
                    while (b + 1 < n && g[i][b+1] == 1) b++;
                    r.push_back({i, j, a, b});
                }
            }
        }
        return r;
    }
};