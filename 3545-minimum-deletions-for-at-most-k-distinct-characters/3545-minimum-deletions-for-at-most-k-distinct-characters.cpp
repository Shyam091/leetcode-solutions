class Solution {
public:
    int minDeletion(string s, int k) {
                
        vector<int>freq(26,0);
        vector<int>f2;
        int n = s.size();
        for(int i=0;i<n;i++)
        {
            int x = s[i] - 'a';
            freq[x] +=1;
        }
        int count =0;
        for(int i=0;i<26;i++)
        {
            if(freq[i] > 0)
            {
                count++;
            }
        }
        sort(freq.begin(), freq.end());
        for(int i =0;i<26;i++)
        {
            f2.push_back(freq[i]);
        }


        if(count <= k)
        {
            return 0 ;
        }

    
        return accumulate(f2.begin(), f2.end()-k,0);
    }
};