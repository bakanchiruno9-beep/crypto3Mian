# 三面任务

## 论文复现

### 独立数据列、商余拆分和进位猜测之间的区别

独立数据列就是让原本只使用了一列变成若干列携带数据，让维度变多，让每列携带较少的信息，从而改变问题的复杂性。商余拆分将原本数据拆分为商p乘除数r+余数s。

进位k猜测：因为要吧余数向量与商向量放入格中(不是基)，我们想要**x**所以要**p·x**与**s·x**由**s**·**x** + **p**·**x**·r = m + p_0·r，引入**s**·**x** = k·r + m后也有**p**·**x** = p_0 − k，就达到了我们的目的



### 两种方法的区别与推导商余分解中的进位关系

第 7–9 节：将一列a用不同的r转化为多列a->s = a mod r；M　　　-》M* = M mod r。若存在 **x**使得$\sum_{i=1}^{n} x_i a_i = M$也会有$\sum_{i=1}^{n} x_i s_i ≡ M^* (mod r_j)->M^* = M mod r_j + k_j r_j$问题要猜很多k，向量的大小没有大的差别不适合LLL

第 10–11 节：只用一个r，进行商余拆分然后只用猜一个k就能得到**s**·**x** = k·r + m，**p**·**x** = p_0 − k然后用LLL得到**z**然后用（16）解出**x**

推导：令$a_i=rq_i+s_i,\qquad M=rq_0+s_0,\qquad 0\le s_i,s_0<r$，由于 **a**·**x** = M，M = **s**·**x** + **p**·**x**·r，所以**s**·**x** + **p**·**x**·r = m + p_0·r，移项**s**·**x**-m=r*(p_0-**p**·**x**)->(**s**·**x**-m)\r=(p_0-**p**·**x**),p_0-**p**·**x** 属于整数，令k = p_0-**p**·**x**，得$
s^Tx=s_0+kr,\qquad q^Tx=q_0-k.$​​。

k 如何参与论文的格构造：我们想要**x**所以要**p·x**与**s·x**由**s**·**x** + **p**·**x**·r = m + p_0·r，引入**s**·**x** = k·r + m后也有**p**·**x** = p_0 − k，就是 \(k\) 参与格构造的原因

进位搜索成本主要体现在要猜k，时间成本增大

秩:表示有多少条线性无关向量

格秩:生成这个格所需要的线性无关基向量的数量

环境维数:格向量所在空间的坐标数量

 规约条件：满足尺寸规约条件：$[|\mu_{i,j}|\leq\frac12,\quad j<i]$

以及 Lovász 条件：$[\delta|b_{i-1}^*|^2\leq|b_i^*|^2+\mu_{i,i-1}^2|b_{i-1}^*|^2]$$

其中 $(1/4<\delta<1)$​。

保证边界对于秩为 (m) 的格，LLL 约化后的第一个基向量满足：

$[ |b_1|\leq \left(\delta-\frac14\right)^{-\frac{m-1}{2}} \lambda_1(L) ]$

其中 $(\lambda_1(L)) $表示格中最短非零向量的长度。该保证说明 LLL 能够在一定近似因子范围内找到短向量，但不保证找到真正的最短向量



#### twt.sage(代码)

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-28%20023716.png)

实例 A：a=(68,43,85,53,111)

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-28%20023944.png)

明显第一行满足条件，经验算是正确的解

实例 A：a = (2904,2469,1709,1072,2557,2678,3831,....)

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-28%20152413.png)

发现当k=1，3，4，5时有满足条件的，经验算k=3,4,5时是正解

### 解码与验算（LWJM.sage）

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-29%20014832.png)

## 三种构造的推导与维数

### 解码与验算（GZJM.sage）

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-29%20010623.png)



### 第一种:直接CVP CVP.sage

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-28%20020039.png)

共同的：LLL的参数$ \delta=0.99,\qquad \eta=0.501. $​。矩阵形状：n*(n+1)。格秩：n。环境维数n+1。算法接口：A，C，M。计时范s围：开始->LLL->结束

正确解对应的差向量应为$v=(2x-\mathbf1_n,0)$，解码$ x_i=\frac{v_i+1}{2} $,

实例 A

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-28%20020123.png)

易知当C=1，4，16时都成功了。



实例 B

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-28%20031516.png)

当C=1,4,16时都满足条件，经验算是正解，都成功了，C=1与C=4，16时各一解



### 第二种:增广短向量构造（ZGS.sage）

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-28%20030856.png)

共同的：LLL的参数$ \delta=0.99,\qquad \eta=0.501. $​。矩阵形状：(n+1)*(n+1)。格秩：n+1。环境维数n+1。算法接口：A，C，M。计时范s围：开始->LLL->结束

正确解对应的差向量应为$v=(2x-\mathbf1_n,0)$，解码$ x_i=\frac{v_i+1}{2} $,

实例 A

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-28%20032109.png)

当C=1,4,16时都有满足条件的，经验算是正解，都成功了

实例 B

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-28%20144033.png)

都有满足条件的，经验算，C=1时解出一解，C=4，16时前两排都为解



### 第三种:Kannan 构造（Kannan.sage）

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-28%20045746.png)

共同的：LLL的参数$ \delta=0.99,\qquad \eta=0.501. $​。矩阵形状：(n+1)*(n+2)。格秩：n+1。环境维数n+2。（格向量都位于七维空间中的一个六维子空间）算法接口：A，C，M。计时范s围：开始->LLL->结束

正确解对应的差向量应为$v=(2x-\mathbf1_n,0,-H)$或$-v$，解码 $x_i=\frac{v_i+1}{2}$,

实例A

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-28%2014213114.png)

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-28%2014112138.png)

全都有满足$v=(2x-\mathbf1_n,0,-H)$，经验算都是正解



实例 B

![image-20261128141015660](./report.assets/image-20261128141015660.png)

![image-20261128141127413](./report.assets/image-20261128141127413.png)

满足$v=(2x-\mathbf1_n,0,-H)$，验算当C=1，4，16时有正解，都有正解，C=1与C=4，16时解不同

关于实例 A：有且只有一个解(1,0,0,1,0)

关于实例 B：现发现8个解（M不为A和的一半导致的）

[1, 0, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 1, 0, 0]

[1, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]

[1, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0]

[0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0]

[1, 0, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 1, 0, 0]

[0, 1, 1, 1, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0]

[1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 0]

[1, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0}



## Basis 调整与多维推广（Baisis.sage）

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-29%20100633.png)

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-29%20101224.png)

![](https://cdn.jsdelivr.net/gh/bakanchiruno9-beep/PicGo-img@main/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202026-11-29%20101232.png)

都有符合条件的，经验算也都有是正解



 $z^TR_A-u_A=(2z-\mathbf1_n,C(Az-t)^T)$。对$C(Az-t)^T$,我们目标解x是Ax=t，及Ax-t=0，C对其长度没影响，但其他解Az-t != 0，其长度会因C变大，这样可以让目标解较小有利于用LLL找到





