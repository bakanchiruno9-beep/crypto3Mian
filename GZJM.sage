n = int(input("a的个数n= "))
M = int(input("目标M="))
a = list(map(int, input("原a=").split()))
#a=[68,43,85,53,111]
#a=[2904,2469,1709,1072,2557,2678,3831,1312,2131,1505,2642,3049,1555,3421,3948,2178,1801,2368,2980,3476,3967,2375,3424,3519]
m = 0
for j in range(n):
    m = m + a[j]
z = list(map(int, input("LLL解得的z=").split()))

x1 = [0]*n
x2 = [0]*n
for i in range(n):
    x1[i] = (z[i]+1)/2
for f in range(n):
    if x1[f] != 1:
        x2[f] = 1

s1=0
for l in range(n):
    s1 = s1 + a[l]*x1[l]
s2=0
for v in range(n):
    s2 = s2 + a[v]*x2[v]

if s1 == M:
    print(x1)
    print("正解")
elif s2 == M:
    print(x2)
    print("正解")
else:
    print("错误解")










