# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Garcia’s 64-cycle avoidance question for four AGL(1,31) bases

## Original statement

    Write $V=\operatorname{AGL}(1,31)=(\mathbb Z/31\mathbb Z)^\times\times\mathbb Z/31\mathbb Z$ with multiplication $(x,y)(z,w)=(xz,xw+y)$. For each $a\in\{11,17,22,24\}$ let $t=(-1,0)$, $g_a=(a,1)$ and $S_a=\{t,g_a,g_a^{-1}\}$. Let $B_a$ be the simple undirected Cayley graph on $V$ with edges joining $x$ to $xs$ for $s\in S_a$.
    
    At each $x\in V$ choose a distinguished label $\sigma(x)\in S_a$ and a bijection $\tau_x:S_a\to\{u,v,w\}$ with $\tau_x(\sigma(x))=u$. Replace $x$ by a disjoint copy of $H_{15}$. For each base edge from $x$ to $xs$, join attachment $\tau_x(s)$ in the copy at $x$ to attachment $\tau_{xs}(s^{-1})$ in the copy at $xs$.
    
    Is there an $a\in\{11,17,22,24\}$ and a choice of $\sigma$ and $(\tau_x)_{x\in V}$ for which the resulting graph contains no simple cycle of length exactly $64$?

## Source or original work

    Daniel Garcia, Small graphs without power-of-two cycles: a lower bound of 24, a correction to a construction of Exoo, and explicit bounds for f(k), arXiv:2609.04686v1 (4 September 2026), DOI 10.48550/arXiv.2609.04686. §5, p. 7, closing paragraph, the order-930 AGL(1,31) case in the passage beginning “The same search over AGL(1,p)” and ending “We leave them open.” The 64-cycle condition is on p. 6 and the H15 construction is in §3, p. 4. Garcia reports an undecided orientation search. The four normalized multipliers in this formulation are the explicit bases in the TrureTuring dossier.

## Definitions and assumptions

    All arithmetic in $V$ is modulo $31$. The attachment assignments at different vertices are independent, including the order of the two labels assigned to $v,w$.
    
    The gadget $H_7$ has vertices $u,v,w,a,b,c,d$ and edges $va,ab,bw,cv,wd,ac,cu,ud,db$, where a pair of letters denotes an undirected edge. Form $H_{15}$ from two copies $A,B$ of $H_7$ and a new vertex $z$ by adding the three edges $v_Av_B,w_Az,zw_B$. Its attachment vertices $(u,v,w)$ are $(z,u_B,u_A)$.

## Source attribution

Authors: Daniel Garcia

Location: §5, p. 7, closing paragraph, the order-930 AGL(1,31) case in the passage beginning “The same search over AGL(1,p)” and ending “We leave them open.” The 64-cycle condition is on p. 6 and the H15 construction is in §3, p. 4.

Garcia reports the order-930 orientation instance as open in arXiv:2609.04686v1, §5, p. 7, and derives the orientation constraints in §5. TrureTuring’s dossier specifies the four normalized bases. Its Lean declaration ErdosGyarfasGarciaOrientationThirtyOne.result refutes the existential claim for those bases.

Previous manuscript commit: `41db41264cd2d69698144210e32b22a65c07e393`

## 中文题面

设 $V=\operatorname{AGL}(1,31)=(\mathbb Z/31\mathbb Z)^\times\times\mathbb Z/31\mathbb Z$，乘法为 $(x,y)(z,w)=(xz,xw+y)$。对每个 $a\in\{11,17,22,24\}$，令 $t=(-1,0)$、$g_a=(a,1)$、$S_a=\{t,g_a,g_a^{-1}\}$。令 $B_a$ 为 $V$ 上的无向简单凯莱图，其中 $x$ 与 $xs$ 相连，$s\in S_a$。

在每个 $x\in V$ 处选择一个指定标签 $\sigma(x)\in S_a$ 和一个双射 $\tau_x:S_a\to\{u,v,w\}$，满足 $\tau_x(\sigma(x))=u$。用 $H_{15}$ 的一份独立副本替换每个 $x$。对底图中从 $x$ 到 $xs$ 的每条边，将 $x$ 处副本的接点 $\tau_x(s)$ 与 $xs$ 处副本的接点 $\tau_{xs}(s^{-1})$ 相连。

是否存在 $a\in\{11,17,22,24\}$ 以及上述 $\sigma$ 和 $(\tau_x)_{x\in V}$，使所得图中没有长度恰为 $64$ 的简单圈？
