n = int(input("a的个数n= "))
M = int(input("目标M="))
a = list(map(int, input("原a=").split()))
#a=[68,43,85,53,111]
#a=[2904,2469,1709,1072,2557,2678,3831,1312,2131,1505,2642,3049,1555,3421,3948,2178,1801,2368,2980,3476,3967,2375,3424,3519]
m = 0
for j in range(n):
    m = m + a[j]
z = list(map(int, input("LLL解得的z=").split()))

#x_i = (1 - z_1*z_n+2)/2
x = [0]*n
for i in range(n):
    x[i] = (1 - z[i]*z[n-2])/2   
s=0
for l in range(n):
    s = s + a[l]*x[l]
if s == M:
    print(x)
    print("正解")
else:
    print("错误解")
