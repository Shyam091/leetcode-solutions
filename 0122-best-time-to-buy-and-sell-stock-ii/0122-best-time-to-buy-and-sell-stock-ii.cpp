class Solution {
public:
    int maxProfit(vector<int>& prices) {
        int prof = 0;
        int n = prices.size();
        int prev = prices[0];
        for(int i=1;i<n;i++)
        {
            if(prices[i] < prev)
            {
                prev = prices[i];
                continue ;
            }
            if(prev < prices[i])
            {
                prof += prices[i]-prices[i-1];
                prev = prices[i];
            }
        }

        return prof ;
    }
};