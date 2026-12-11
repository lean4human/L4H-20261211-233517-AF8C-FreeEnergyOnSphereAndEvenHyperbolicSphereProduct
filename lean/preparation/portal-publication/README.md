# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Free energy on a sphere and a product with even-dimensional hyperbolic space

## Original statement

    Prove or disprove the following conjecture. For all integers $d$ and $k$ satisfying $1\le k\le\lceil d/2\rceil-1$, the renormalized free energy of the conformally coupled free scalar satisfies
    
    $$
    F_{\mathrm{ren}}[H^{2k}\times S^{d-2k}]
    =F_{\mathrm{ren}}[S^d].
    $$
    
    Use Dirichlet boundary conditions on the hyperbolic factor. The equality compares the coefficient of the logarithmic term and the finite part separately, equivalently the free energies as functions of the common logarithmic scale.
    
    $$
    A[H^{2k}\times S^{d-2k}]=A[S^d],
    \qquad
    F_{\mathrm{fin}}[H^{2k}\times S^{d-2k}]=F_{\mathrm{fin}}[S^d].
    $$

## Source or original work

    Tatsuma Nishioka and Yoshiki Sato, Free energy and defect C-theorem in free scalar theory, Journal of High Energy Physics, May 2021, article seventy-four. See equation One point Thirteen and equations Four point Seventy-Three through Four point Seventy-Five.

## Definitions and assumptions

    Use the zeta regularization of Nishioka and Sato with a common radius $R>0$ and common scale $\Lambda>0$. For each space $X$ in the comparison,
    
    $$
    F_{\mathrm{ren}}[X]= -A[X]\log(\Lambda R)+F_{\mathrm{fin}}[X],
    \qquad A[X]=\tfrac12\zeta_X(0),\qquad F_{\mathrm{fin}}[X]=-\tfrac12\zeta_X'(0).
    $$
    
    Write $r=d-2k$. The angular mass and multiplicity are
    
    $$
    \nu_{\ell}^{(m)}=\ell+\frac{m-1}{2},
    \qquad
    g_m(\ell)=\frac{(2\ell+m-1)(\ell+m-2)!}{(m-1)!\,\ell!}
    \quad(m\ge 2,\ \ell\ge 0).
    $$
    
    For the circle use $\nu_\ell^{(1)}=\ell$, with $g_1(0)=1$ and $g_1(\ell)=2$ for $\ell\ge1$. The sphere zeta function is obtained from
    
    $$
    \zeta_{S^d}(s)=\sum_{\ell=0}^{\infty} g_d(\ell)
    \left[\bigl(\nu_\ell^{(d)}+\tfrac12\bigr)^{-s}
    +\bigl(\nu_\ell^{(d)}-\tfrac12\bigr)^{-s}\right].
    $$
    
    For the product the two terms in the split Plancherel density are
    
    $$
    P_k(\omega)=\frac{(-1)^k}{(2k-1)!}\,
    \omega\prod_{j=1}^{k-1}\left(\omega^2+(j-\tfrac12)^2\right),
    \qquad T_k(\omega)=\frac{-2P_k(\omega)}{e^{2\pi\omega}+1}.
    $$
    
    The empty product is one. Put $L=1$ for $r=1$ and $L=0$ for $r\ge2$. Use the following two spectral expressions with the indicated order of integration and summation.
    
    $$
    \begin{aligned}
    Z_1(s)&=\sum_{\ell\ge L}g_r(\ell)\int_0^\infty P_k(\omega)
    \left[(\omega+i\nu_\ell^{(r)})^{-s}+(\omega-i\nu_\ell^{(r)})^{-s}\right]\,d\omega,\\
    Z_2(s)&=\int_0^\infty T_k(\omega)\sum_{\ell\ge L}g_r(\ell)
    \left[(\nu_\ell^{(r)}+i\omega)^{-s}+(\nu_\ell^{(r)}-i\omega)^{-s}\right]\,d\omega.
    \end{aligned}
    $$
    
    Use principal complex powers and analytically continue the sphere series and both product expressions from $\operatorname{Re}s>d$ to zero, omitting their possible positive integer poles. When $r=1$, the prescribed mass regulator gives zero at zero and zero derivative for the polynomial contribution of the angular zero mode. The thermal contribution of that mode is convergent near zero and is
    
    $$
    Z_0(s)=\int_0^\infty T_k(\omega)\big[(i\omega)^{-s}+(-i\omega)^{-s}\big]\,d\omega.
    $$
    
    For $r\ge2$ put $Z_0=0$. The product zeta germ used for the free energy is $Z_1+Z_2+Z_0$.
