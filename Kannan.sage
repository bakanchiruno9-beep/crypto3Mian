import time
n = int(input("有多少个a "))
M = int(input("目标值M = "))
h = [1,2,4,8]
c = [1,4,16]
A = [0]*n
print("请输入a")
for i in range(n):
    A[i] = int(input())
#A = [68,43,85,53,111]
#A=[2904,2469,1709,1072,2557,2678,3831,1312,2131,1505,2642,3049,1555,3421,3948,2178,1801,2368,2980,3476,3967,2375,3424,3519]
for C in c:
    for H in h:
        start = time.time()
        h_ = Matrix([0]*n+[H])
        u = Matrix([1]*n + [C*M])
        B_ = (2*identity_matrix(ZZ, n)).augment(C*Matrix(ZZ, A).T).stack(u).augment(h_.T)
        t0 = time.time()
        print("C = " + str(C))
        print("H = " + str(H))
        t_ll = time.time() - t0
        B = B_.LLL()
        for i in range(n+1):
            if B[i][1] == -1 or B[i][1] == 1:
                print(B[i])
        print("LLL 耗时：", round((t_ll) * 1000, 3), "毫秒")
        print("总耗时：", time.time() - start, "秒")
