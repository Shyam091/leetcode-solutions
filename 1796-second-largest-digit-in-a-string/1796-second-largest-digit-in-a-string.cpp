class Solution {
public:
    int secondHighest(string s) {
       vector<int>freq(10,0);
       for(char c:s)
       {
            if(c >= '0' && c <= '9')
            {
                freq[c-'0'] = 1;
            }
       }
        int cnt = 1 ;
        for(int i=9;i>=0;i--)
        {
            if(freq[i] == 1 && cnt == 0)
            {
                return i ;
            }
            if(freq[i] == 1)
            {
                 cnt-- ;
            }
        }

        return -1;
    }
};