STATUS: IDLE (owner paused the cloud schedule 2026-12-02 ~03:10 UTC)


## DONE SO FAR
- 2026-12-02 00:50 UTC cloud run: lock taken; Lean toolchain present (~/.elan, /root/formal-conjectures).
- Literature check: H1 (with 0 collisions) is exactly Cilleruelo's problem / Eberhard-Manners Conj. 5.3
  ("missing differences form a subgroup"). Eberhard-Manners (EJC 30(1) P33, 2023): "We have no idea how to approach
  these conjectures"; no partial results. arXiv 2111.08886 (Sidon polynomials over F_q x F_q) also lists it as open.
  No later solution found by web search (2026-12-02). Planar functions over F_p quadratic: Gluck / Ronyai-Szonyi / Hiramine.

- RUN 2 (2026-12-02 02:07 UTC): lock taken. Lane A: no new idea beyond run 1 (direction-count/Redei view: Sidon p-set
  that is a function graph in some coords <=> H1 with 0 collisions; Lovasz-Schrijver gives nothing here). Moved to Lane B.
- Lane B screening: oeis-a341658.R1.H1 is FALSE (13^2-1=168 has 16 divisors) - junk reduction, skipped.
  220951/222227/222424/213677/221211 '.Finite' prime-pair steps: not covered by any small modulus (open), skipped.
  Erdos1052 ...R1.H1.R1.H1/H2 (w%6=5, w | 17^512+1 / 17^1024+1): no divisor = -1 mod 2048 below 1e11; ECM running (B1=250k and 1e6, 8 procs, from 02:10 UTC).
  Other screened & skipped as open-in-disguise: Erdos470 R2.H2.R2.H2 (no n<1e6), OeisA67599 R1.H1 (no PRP t<=30),
  mo-297601.R1.H1, Erdos366 R1.H1.R1.H1, oeis-a356037.R1.H1 (Pollock), OeisA153330 R1.H3, a087707/a085068 Collatz sieves.

- 02:31 UTC: tools/check.sh pipeline verified (first compile of the Erdos1052 import chain takes ~17 min).
  PROOF TEMPLATE once ECM finds a divisor w of 17^E+1 with w % 6 = 5 (or prime p = -1 mod 5/7/11/31):
    set_option exponentiation.threshold 2048 in
    theorem OMA.solution : OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R3_H3_R2_H1_R1_H1_R1.H1 :=
      Or.inl ⟨w, by norm_num, Nat.dvd_of_mod_eq_zero (by norm_num)⟩
  (norm_num evaluates (17^1024+1) % m in ~1 s; tested.) ECM logs in session scratchpad only (not persistent).

- RUN 2 END 03:39 UTC: ECM found NO factor. Curves done on (17^E+1)/2: E=512: 166 @B1=250k + ~320 @B1=1e6;
  E=1024: 56 @B1=250k + ~105 @B1=1e6 (so no factor up to ~25-28 digits is likely). Nothing filed this run.
  Next run options: continue ECM at B1=3e6 (t35) on E=512 first (630 digits, ~15 s/curve); Lane A still has no new idea.

## CURRENT FILE STATE
- no Lean file yet (no proof). .cloud/sidg.c = Sidon-set search in any product of cyclic groups
  (usage: ./sidg K nodeLimit m1 m2 ...; reports whether missing set is a subgroup).

## NEXT
- RUN 1 RESULT (2026-12-02 00:47-01:10 UTC): NO PROOF. Problem is a recognised open problem (Cilleruelo; Eberhard-Manners
  'no idea how to approach'). Owner may want to set STATUS: IDLE to stop scheduled runs spending usage on it.
- Possible fileable REDUCTION (not written; owner decides): H1 <== Ha /\ Hb where
  Ha: forall q prime >= 5, S Sidon, |S|=q: forall i j, i+j <= (q-3)/2 -> sum_{x in S} x.1^i * x.2^j = 0   (OPEN, equiv. to conj.)
  Hb: forall q prime, T : Finset (ZMod q x ZMod q), |T| = q, (forall i j, i+j <= q-2 -> sum_{x in T} x.1^i*x.2^j = 0)
      -> T is an affine line (exists a b, (a,b) != 0, c with T = {x | a*x.1+b*x.2 = c})   (KNOWN: AG(2,q) line code min weight)
  glue: sum_{x,y in S} f(x-y) = -sum_{t in M} f(t) for deg f <= 2q-3 (FiniteField.sum_pow_lt_card_sub_one), so Ha gives
  vanishing moments of M up to degree q-2, Hb makes M (contains 0) a line through 0, then projection along it is injective.
- No proof found in run 1 (00:50-~02:00 UTC). Untried directions worth a future run:
  (a) adapt the Galois/cyclotomic proof of Redei's factorization theorem (G = A+B, |A| prime) to the
      dichotomy below; (b) Segre route: prove Sidon => arc (no 3 collinear), then p-arc in conic (Segre/Voloch);
  (c) char-p group ring R=F_p[X,Y]/(X^p,Y^p): show order v(s) >= (p-1)/2 (moments of S of degree <= (p-3)/2 vanish).

## NOTES
EXPERIMENTS (sidg.c, all exhaustive, sets normalised to contain 0):
- Z_5 x Z_5: 120 sets, all with subgroup M. Z_3^4 (q=9, size 9): 1,516,320 sets, ALL subgroup M (so conjecture
  also holds for F_9^2). Z_9 x Z_9: NO Sidon set of size 9 at all. Z_25 (300 sets) and Z_49 (686 sets): EVERY
  Sidon set of size p has NON-subgroup M. => any proof must use exponent p (F_p-linear / char-p / Q(zeta_p)
  structure); pure counting/second-moment arguments cannot work (they hold verbatim in Z_{p^2}).
EQUIVALENT FORMS (all proved, all circular w.r.t. the goal):
- M := {0} u missing diffs (|M|=p, M=-M). K := #{(z,w) in M^2 : z-w notin M}. f(P) := |S n (P+M)|.
  Sum_P f = p^2, f=1 on S, Sum_P f^2 = p^2 + K. Goal <=> K=0 <=> f == 1 <=> S (+) M = G is a TILING
  (then Redei's factorization theorem gives M subgroup immediately; S cannot be a subgroup).
- Fourier: goal <=> for every xi != 0, Mhat(xi) in {0,p} <=> for every direction L, M either lies in L or meets
  every line parallel to L exactly once. K = p^-2 Sum_{xi!=0} (p-Mhat)Mhat^2 (each term >= 0).
- Additive energy of order 3: E_3(S) = #{x1+x2+x3=y1+y2+y3} = p^4+p^3-p^2+K, so goal <=> E_3(S) <= p^4+p^3-p^2
  <=> Sum_g (r_3(g)-p)^2 = p^3-p^2 (r_3 = 1_S*1_S*1_S).
- Incidence structure (points G, blocks S+z): partial linear space, v=b=p^2, k=r=p; goal <=> 'semiplane' axiom
  (through P not on a block B at most one block disjoint from B); average number of such blocks is exactly 1.
- Char p: in R=F_p[G]=F_p[X,Y]/(X^p,Y^p), s*sbar = (XY)^{p-1} - m. A p-subset T has order v(t) <= p-1 with
  equality iff T is a line (min-weight codewords of the AG(2,p) line code / GRM, Delsarte-Goethals-MacWilliams).
  If v(s)=k<(p-1)/2 then v(m)=2k and lead(m) = +-lead(s)^2. Goal <=> v(m)=p-1; suffices v(s)>=(p-1)/2.
  Parabola: v(s) = (p-1)/2 exactly (lead form ~ Y^{(p-1)/2}).
- Norm bound (Q(zeta_p), pi=1-zeta): k_L := v_pi(Shat(xi)) for xi on dual line of L. If Shat != 0 there:
  p^{2k_L} <= N(|Shat|^2) <= (p N_L/(p-1))^{p-1}, so k_L <= (p-1)/2, equality only if N_L=p-1 and M meets every
  L-parallel line once. Product over all xi: if no Shat vanishes then Sum_L k_L < (p^2-1)/2.
  Hence ANY argument giving k_L >= (p-1)/2 for all L (i.e. projected power sums P_1..P_{(p-3)/2} vanish in every
  direction <=> bivariate moments of S of degree <= (p-3)/2 vanish) finishes the proof.
- NEW VERIFICATION p=13 (.cloud/sidon_three.c, WLOG S contains (0,0),(0,1),(1,0) by affine transitivity on
  non-collinear triples): exhaustive, 11 sets through those 3 points, ALL have missing set = a line (321M nodes, 2 min).
  p=11 same (9 sets, 1.3 s). p=17 estimated ~1e12 nodes: not run.
- Sidon sets of size p-1 with 3 COLLINEAR points exist (p=7: size 6, p=11: size 10), so 'Sidon => arc' needs |S|=p.
DEAD ENDS: all second-order identities (Parseval, energy, f-moments, mod-p power-sum identities
  Sum_{x,y}(u.(x-y))^k = -Sum_M (u.t)^k, sum identity with B = complement of S+S) are consistent with every
  configuration and give nothing (verified algebraically); per-direction 1-D constraints c*c~ = p+p.delta-m
  are satisfiable by many non-uniform c. Literature: Eberhard-Manners say they have no approach.
