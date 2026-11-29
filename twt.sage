n = int(input("有多少个a "))
M = int(input("目标值M = "))
r = int(input("余数r = "))
m = (M%r)
pm = (M - m)//r
#b=[2904,2469,1709,1072,2557,2678,3831,1312,2131,1505,2642,3049,1555,3421,3948,2178,1801,2368,2980,3476,3967,2375,3424,3519]
#b = [0]*n
s = [0]*n
p = [0]*n
print("请输入a")
for i in range(n):
    b[i] = int(input())
    s[i] = (b[i]%r)
    p[i] = (b[i] - s[i])/r
#c = int(input(请输入c = ))
c = 1111

k = 0
while True:
    S = c*Matrix([s+[k*r+m]]).T
    P = c*Matrix([p+[pm-k]]).T

    I = (2*identity_matrix(n)).stack(Matrix([1]*n))
    II= Matrix([0]*n+[1]).T

    MM = I.augment(S).augment(P).augment(II)

#print(MM)
    print("---------------------------------------------------------------")
    MM = MM.LLL()
    for i in range(n+1):
        if MM[i][1] == -1 or MM[i][1] == 1:
            print(MM[i])
    k += 1
    w = input("当前k=" + str(k-1) + "是否继续(y/n,k会加1):")
    if w == "n":
        break;
