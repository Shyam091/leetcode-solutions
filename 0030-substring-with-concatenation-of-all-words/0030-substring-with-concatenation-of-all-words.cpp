class Solution {
public:
    vector<int> findSubstring(string s, vector<string>& words) {
        vector<int> res;
        int n = s.size(), m = words.size(), len = words[0].size();
        if (n < m * len) return res;

        unordered_map<string, int> need;
        for (auto& w : words) need[w]++;

        for (int i = 0; i < len; i++) {
            int left = i, count = 0;
            unordered_map<string, int> seen;

            for (int j = i; j + len <= n; j += len) {
                string w = s.substr(j, len);

                if (need.count(w)) {
                    seen[w]++;
                    count++;

                    while (seen[w] > need[w]) {
                        string lw = s.substr(left, len);
                        seen[lw]--;
                        count--;
                        left += len;
                    }

                    if (count == m) {
                        res.push_back(left);
                        string lw = s.substr(left, len);
                        seen[lw]--;
                        count--;
                        left += len;
                    }
                } else {
                    seen.clear();
                    count = 0;
                    left = j + len;
                }
            }
        }
        return res;
    }
};