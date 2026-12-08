class Solution:
    def strStr(self, h: str, n: str) -> int:
        if n not in h:
            return -1
        
        k=len(n)
        for i in range(len(h)-k+1):
            c=h[i:i+k]
            if c==n:
                return i

