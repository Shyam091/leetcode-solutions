/**
 * Definition for a binary tree node.
 * struct TreeNode {
 *     int val;
 *     TreeNode *left;
 *     TreeNode *right;
 *     TreeNode() : val(0), left(nullptr), right(nullptr) {}
 *     TreeNode(int x) : val(x), left(nullptr), right(nullptr) {}
 *     TreeNode(int x, TreeNode *left, TreeNode *right) : val(x), left(left), right(right) {}
 * };
 */
class Solution {
public:
    vector<int>v;
    void inorder(TreeNode* root)
    {
        if(!root)
        {
            return ;
        }
        inorder(root->left);
        v.push_back(root->val);
        inorder(root->right);
    }
    vector<vector<int>> closestNodes(TreeNode* root, vector<int>& queries) {
        
        vector<vector<int>>ans;
        inorder(root);
     
    

        for(int x:queries)
        {
                int maX = -1;
                   int minn =-1;
        auto l = lower_bound(v.begin(), v.end(), x);
        
        if(l != v.end())
        {
            maX = *(l);
        }

        if(l != v.end() && *(l) == x)
        {
            minn = *(l);
        }
        else if( l != v.begin())
        {
            minn = *(l-1);
        }
        ans.push_back({minn, maX});
        }
        
        return ans;

        
    }
};