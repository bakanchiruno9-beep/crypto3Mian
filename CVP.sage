def babai(B, t):
    B = matrix(QQ, B)
    t = vector(QQ, t)
    m = B.nrows()
    bstar = []
    for i in range(m):
        v = vector(QQ, B.row(i))

        for j in range(i):
            mu = (v.dot_product(bstar[j]) /
                  bstar[j].dot_product(bstar[j]))
            v = v - mu * bstar[j]
        bstar.append(v)
    c = [0] * m
    residual = t

    for i in reversed(range(m)):
        q = (residual.dot_product(bstar[i]) /
             bstar[i].dot_product(bstar[i]))
        c[i] = ZZ(round(q))
        residual = residual - c[i] * B.row(i)
    c = vector(ZZ, c)
    v = c * B
    return residual

import time
n = int(input("有多少个a "))
M = int(input("目标值M = "))
c = [1,4,16]
A = [0]*n
print("请输入a")
for i in range(n):
    A[i] = int(input())
#A = [68,43,85,53,111]
#A=[2904,2469,1709,1072,2557,2678,3831,1312,2131,1505,2642,3049,1555,3421,3948,2178,1801,2368,2980,3476,3967,2375,3424,3519]
for C in c:
    start = time.time()
    B_ = (2*identity_matrix(ZZ, n)).augment(C*Matrix(ZZ, A).T)
    u = vector(QQ, [1]*n + [C*M])
    t0 = time.time()
    print("C = " + str(C))
    t_ll = time.time() - t0
    B = B_.LLL()
    print("LLL 耗时：", round((t_ll) * 1000, 3), "毫秒")
    c_ = babai(B, u)
    print(c_)
    print("总耗时：", time.time() - start, "秒")
