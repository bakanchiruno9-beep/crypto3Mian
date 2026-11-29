import time
n = int(input("有多少个a "))
d = int(input("有多少行d "))
M = [0]*d
h = [1,2,4,8]
c = [1,4,16]
A = [0]*d
for i in range(d):
    a = list(map(int, input(f"第{i+1}行(空格分隔): ").split()))
    A[i] = a
#A = [[2,4,1,3,6],[3,1,5,2,4]]
for i in range(d):
    M[i] = int(input(f"第{i+1}行目标值m= "))
for C in c:
    for H in h:
        start = time.time()
        h_ = Matrix([[0]*n+[H]])
        ua = Matrix([[1]*n + [C*M[0]]])
        u = Matrix([1]*n).augment(C*Matrix(M))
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
