# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Beaton–Cameron Conjecture 5.5 on the independence-polynomial order of connected triangle-free graphs

## Original statement

    For every positive integer $n$ and every connected triangle-free finite simple graph $G$ on $n$ vertices, does
    $$P_n \preceq G \preceq B_n$$
    hold, where $P_n$ is the path on $n$ vertices and $B_n=K_{\lceil n/2\rceil,\lfloor n/2\rfloor}$ is the balanced complete bipartite graph on $n$ vertices?

## Source or original work

    Iain Beaton and Ben Cameron, On the largest real root of the independence polynomial of a unicyclic graph, arXiv:2006.05511v2 (28 June 2022). §5, Conjecture 5.5, printed p. 23 (PDF p. 23), immediately following Theorem 5.4 and its proof.

## Definitions and assumptions

    All graphs are finite, simple and undirected. Triangle-free means that no three vertices form a clique. For a nonempty graph $H$, let
    $$I(H,x)=\sum_{S\subseteq V(H)\,:\,S\text{ independent}} x^{|S|},$$
    including the empty set, and write $\xi(H)$ for its greatest real zero. For nonempty graphs $H$ and $J$, the paper defines $H\preceq J$ by requiring $I(H,x)\ge I(J,x)$ for every real $x\in[\xi(J),0]$.
    
    Thus the two conjectured comparisons require $I(P_n,x)\ge I(G,x)$ for every $x\in[\xi(G),0]$ and $I(G,x)\ge I(B_n,x)$ for every $x\in[\xi(B_n),0]$. Both intervals include their endpoints.

## Source attribution

Authors: Iain Beaton, Ben Cameron

Location: §5, Conjecture 5.5, printed p. 23 (PDF p. 23), immediately following Theorem 5.4 and its proof.

Beaton and Cameron prove both comparisons for connected bipartite graphs in Theorem 5.4 (p. 23). The final paragraph of that proof obtains the lower comparison from connectedness and the subgraph and tree comparisons. Conjecture 5.5 asks for both comparisons throughout the connected triangle-free class.

Previous manuscript commit: `f3d699e5979a8553a31bff02477c1f5de1c22e57`

## 中文题面

对每个正整数 $n$ 和每个有 $n$ 个顶点的连通无三角形有限简单图 $G$，是否恒有
$$P_n \preceq G \preceq B_n$$
其中 $P_n$ 是有 $n$ 个顶点的路径图，$B_n=K_{\lceil n/2\rceil,\lfloor n/2\rfloor}$ 是有 $n$ 个顶点的平衡完全二部图？

## Mathematical value

The conjecture extends the paper’s two weak-order comparisons from connected bipartite graphs to connected triangle-free graphs, which can contain odd cycles. The comparisons also order the corresponding greatest real independence roots from the path to the input graph and then to the balanced complete bipartite graph.

## 中文价值说明

猜想将论文关于连通二部图的两个弱序比较推广到连通无三角形图，其中允许出现奇圈。这些比较也将三个独立多项式的最大实根从小到大排列为路径图、给定图和平衡完全二部图的最大实根，允许相等。
