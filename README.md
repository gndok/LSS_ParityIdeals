# LSS ideals and (parity) binomial edge ideals

This was done for the Twoples mentorship program final project. How does the shape of a graph affect certain edge ideals? `LSSParity.m2` builds Lovász–Saks–Schrijver (LSS) ideals and parity binomial edge ideals for simple undirected graphs using Macaulay2’s using their generators. Doing this, I implemented and tested some results from papers I reviewed over the course of the semester.

## Some preliminaries!

We define the radical of an ideal and complete intersections as usual, where the ***radical*** of an ideal $`I`$ in a commutative ring $`R`$ is defined as

```math
\sqrt I = \{r \in R \mid r^n \in I \text{ for some } n\ge 1\in \mathbb{Z}\}
```

We can also say that an ideal $`I`$ is radical if its quotient ring $`R/I`$ is **reduced***, i.e., it contains no nonzero nilpotent elements. We say that an ideal is a **complete intersection*** when the height is equal to the minimal number of generators. In Macaulay2, `codim` gives us the height. 

Let $`G=(V,E)`$ be a simple undirected graph with vertices $`V=\{1,\ldots,n\}`$, and let $`\mathbb{K}`$ be a field. Here, as normal we define an edge $`\{i,j\}`$ as an unordered pair of distinct vertices in some edge set $`E`$. We define the ***degree*** of a vertex is the number of edges that meet it. Also, a graph is ***bipartite*** if its vertices/vertex set can be partitioned into two disjoint subsets such that no two vertices within the same set are adjacent.
### Lovász–Saks–Schrijver ideals

Choose an integer $`d\ge 1`$. Let $`X=(z_{ik})`$ be the $`n\times d`$ matrix of variables over $`K`$, with the row $`z_i=(z_{i1},\ldots,z_{id})`$ assigned to vertex $`i`$. For each edge, take the dot product of its two rows. The ideal in $`\mathbb{K}[z_{ik}\mid 1\le i\le n,\ 1\le k\le d]`$ is

```math
g_{ij}=\sum_{k=1}^{d}z_{ik}z_{jk}, \qquad L_G(d)=(g_{ij}\mid\{i,j\}\in E)
```

is known as the ***Lovász–Saks–Schrijver ideal*** of the graph $`G`$ with respect to $`\mathbb{K}`$.  For each edge $`\{i,j\}`$ `lssIdeal(G, X)` takes the dot product of rows $`i`$ and $`j`$ of $`X`$ and uses it as a generator. [Casabella, Definition 2.2.1](https://thesis.unipd.it/retrieve/8475f1f1-11e0-493b-ad59-a2c8c97c02c3/Casabella_Laura.pdf#page=26)
### Parity binomial edge ideals

The ***parity binomial edge ideal*** of a graph $`G`$ is

```math
\mathcal{I}_G=(x_ix_j-y_iy_j\mid\{i,j\}\in E)\subset \mathbb{K}[x_1,\dots,x_n,y_1,\dots,y_n]
```

[Kahle, Sarmiento, and Windisch, Definition 1.1](https://arxiv.org/abs/1503.00584)

## Running the code

You’ll need Git and Macaulay2 installed. You can find an installation guide for Macaulay2 [here](https://github.com/Macaulay2/M2/wiki). On macOS, open Terminal. On Linux, open your usual terminal. On Windows, open your WSL distribution and use Git and Macaulay2 from within WSL. I'm running Debian 13.5 on WSL, but this should work for all distributions. 

From there, run these commands:
```sh
cd ~ &&
git clone https://github.com/gndok/LSS_ParityIdeals.git &&
cd LSS_ParityIdeals &&
M2 --script LSSParity.m2
```

The script runs six examples and prints a `PASS` message for each one.
If all checks pass, the last line reads `All examples passed! :)`.

*Verified with Macaulay2 1.24.11.*
## Example using $`C_3`$

Start `M2` in the same folder and enter the generators of $`C_3`$ in order:

```macaulay2
R = QQ[x_1,y_1,x_2,y_2,x_3,y_3];
L = ideal(
    x_1*x_2 + y_1*y_2,
    x_2*x_3 + y_2*y_3,
    x_3*x_1 + y_3*y_1
);
I = ideal(
    x_1*x_2 - y_1*y_2,
    x_2*x_3 - y_2*y_3,
    x_3*x_1 - y_3*y_1
);
(codim L, codim I)
```

Here, Macaulay2 returns `(3,3)`, so both ideals have height three alongside three generators, hence both are complete intersections. 
## Results checked

1. **Conca and Welker — the claw $`K_{1,3}`$ in dimensions two and three.** The claw has three edges and maximum vertex degree three. This builds its LSS ideal in both dimensions and computes the codimension. It gets two in dimension two and three in dimension three. In dimension three, the codimension equals the number of generators, so the ideal is a complete intersection. This shows that for a forest, the LSS ideal is a complete intersection exactly when $`d`$ is at least the maximum vertex degree. [Theorem 2.10](https://www.mathematik.uni-marburg.de/~welker/preprints/FinalLSS.pdf)

2. **Kumar — the triangle $`C_3`$ and the square $`C_4`$.** This builds both ideals for each graph, using $`d=2`$ for the LSS ideal. For the triangle, both ideals have codimension three and three generators, so both are complete intersections. For the square, both have codimension three and four generators. This illustrates that both ideals are complete intersections exactly when every connected component is a path or an odd cycle. [Corollary 3.6](https://arxiv.org/abs/1911.10388)

3. **Kahle, Sarmiento, and Windisch — radicality of parity binomial edge ideals in characteristic two.** This checks that $`S/\mathcal{I}_{C_{3}}`$ is radical over $`\mathbb{Q}`$. and that the $`S/\mathcal{I}_{C_4}`$ is radical over $`\mathbb{F}_2`$. For the $`C_3`$ over $`\mathbb{F}_2`$, the script sets $`f=(x_1-y_1)y_2y_3`$ and reduces $`f`$ and $`f^2`$ modulo the parity ideal. The remainder of $`f/\mathcal{I}_G`$ is nonzero and the remainder of $`f^2/\mathcal{I}_G`$ is zero, so the class of $`f`$ in $`S/\mathcal{I}_{C_3}`$ is a nonzero element whose square-zero, i.e. for some ideal $`I`$, $`I^2=0`$ [Remark 5.1 and Theorem 5.5](https://arxiv.org/abs/1503.00584)

4. ***Herzog, Macchia, Saeedi Madani, and Welker***; **Casabella***— **radicality of LSS ideals in dimension two.** This computes the radical of $`L_G(2)`$ and compares it with the original ideal. $`C_3`$'s LSS ideal is radical over $`\mathbb Q`$ and $`\mathbb F_3`$. Over $`\mathbb{F}_2`$, $`C_4`$'s LSS ideal is radical and $`C_3`$'s is not radical. This shows that $`L_G(2)`$ is radical for every graph in $`\mathrm{char}\,\mathbb{K}\ne 2`$, and in $`\mathrm{char}\,\mathbb{K}= 2`$ it is radical exactly when our graph $`G`$ is bipartite. [Herzog, Macchia, Saeedi Madani, and Welker, Theorems 1.1 and 1.2](https://arxiv.org/abs/1411.3674) [Casabella, Theorem 3.1.1](https://thesis.unipd.it/retrieve/8475f1f1-11e0-493b-ad59-a2c8c97c02c3/Casabella_Laura.pdf#page=1)

5. **Conca and Welker*** — For $`K_4`$ over $`\mathbb{Q}`$ its LSS ideal has height four in $`\dim = 2`$ and height six in $`\dim = 3`$, also in $`\dim = 3`$ it is a radical complete intersection that is not prime. [Example 3.9](https://www.mathematik.uni-marburg.de/~welker/preprints/FinalLSS.pdf)

6. **Kumar***; **Kahle, Sarmiento, and Windisch*** — For the path graph $`P_3`$ if we essentially swap $`x_2`$ and $`y_2`$ we have the ordinary binomial edge ideal of $`P_3`$ becomes its parity binomial edge ideal ideal. The signed substitution $`x_2\mapsto y_2; y_2\mapsto -x_2`$ also gives the LSS ideal. [Kumar, Remark 3.1](https://arxiv.org/abs/1911.10388) · [Kahle, Sarmiento, and Windisch, Remark 1.2](https://arxiv.org/abs/1503.00584) 
## References

- Lovász, Saks, and Schrijver, [Orthogonal Representations and Connectivity of Graphs](https://www.sciencedirect.com/science/article/pii/0024379589904758)
- Kumar, [Lovász–Saks–Schrijver Ideals and Parity Binomial Edge Ideals of Graphs](https://arxiv.org/abs/1911.10388)
- Casabella, [On Lovász–Saks–Schrijver Ideals](https://thesis.unipd.it/retrieve/8475f1f1-11e0-493b-ad59-a2c8c97c02c3/Casabella_Laura.pdf)
- Herzog, Macchia, Saeedi Madani, and Welker, [On the Ideal of Orthogonal Representations of a Graph in ℝ²](https://arxiv.org/abs/1411.3674)
- Conca and Welker, [Lovász–Saks–Schrijver Ideals and Coordinate Sections of Determinantal Varieties](https://www.mathematik.uni-marburg.de/~welker/preprints/FinalLSS.pdf)
- Kahle, Sarmiento, and Windisch, [Parity Binomial Edge Ideals](https://arxiv.org/abs/1503.00584)
