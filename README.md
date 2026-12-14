# Erdős 271: An explicit upper bound for two-seed Stanley sequences

For every positive seed n and every index k, including k = 0, the kth term of the greedy 3-AP-free sequence starting with 0,n is at most n + (k−1)(k+2)/2. The Lean theorem applies to any sequence satisfying the five-field greedy specification. It does not settle the Odlyzko–Stanley growth conjecture.

The proof counts values forbidden by earlier pairs, obtains an explicit natural-number bound, and converts it to the real-valued inequality. Mathematical sources: [Moy](https://arxiv.org/abs/1101.0022v3) and [the explicit refinement attributed to van Doorn and Sothanaphan](https://www.erdosproblems.com/forum/thread/271). The Lean source is extracted from [AItoBit's Formal Conjectures PR #6841](https://github.com/google-deepmind/formal-conjectures/pull/6841), pinned to b9e002b6c03be43d310bb5203358bdb178001f11, and preserves the Formal Conjectures Authors copyright and Apache-2.0 license.
