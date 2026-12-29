# 1970-6 · Independent check of the finite frequency band

29 December 2026. I reviewed [20-band](../attempts/20-band.md) at 265829ec822c and [20-band-kernel](../attempts/20-band-kernel.md) at 1c7daf3ac9ce. The argument checks out, conditional on the period, lattice kernel, density and index inputs cited there. This audit concerns the proposed band, not an independent proof of those inputs or of the global transition.

## Signs and homogeneous terms

At a common vertex the two angular representatives with edge sign equal to time sign carry the phases \(\exp(ih(\epsilon x-\pi/6))\), since \(ih\exp(-2ih\pi/3)=\exp(-ih\pi/6)\). The antipodal weights reverse. The corresponding radial sum is \(4ib\cos(\epsilon x-T)\) apart from the vertex phase. Hence the min kernel contributes only in the radial square, with factor \(3\cdot16B_0b^2\) times the integrated squared tail. The remaining mixed homogeneous terms cancel by simultaneous central inversion. For the radial even modes I checked the concern raised by reviewer 14. The envelope
\[
 12B_0 b^2 (8M\pi^2/24+8\sum_{m\ \mathrm{even}>0} m^{-3})
\]
is below .01522. The revised .016 allowance covers it.

For the odd terms the two endpoint denominators follow by first integrating the second ray at fixed \(x\). In particular the upper endpoint has a squared factor for the difference phase and a real denominator for the sum phase. Writing the rounded point as \(z_s=e^{s+i\alpha}+e^{-s-i\alpha}\), the antipodal distance ratio factors as
\[
 \left|\coth((s-t)/2)\,\frac{1+e^{-s-t-2i\alpha}}{1-e^{-s-t-2i\alpha}}\right|.
\]
The first factor is already included on equal sides and the second on opposite sides. Integrating the two missing parts on half-lines gives exactly the negative of the straight upper endpoint contribution for the first orbit square, since \(\epsilon L=T_0\). No lower endpoint is lost. For one rounded argument the transform has the stated factor four, and the two angular derivatives have opposite signs. The sharper estimate follows since \(20s\le20+4\pi s^2\) and the resulting integral of \(4(20+4\pi s^2)e^{-2s}\) is \(40+4\pi\). Even using 60 gives below .00205 after restoring factors.

The extension, matched radius and relative displacement estimates have slack. The distinct-circle distance lower bounds and same-edge ratio after reflection avoid zeros of the continued logarithms. The order-31 Chebyshev bound for the averaged two-variable quadrature after summation is below .000030, and the quartic contour remainder below .000211. Together with the interpolation norm and tail budget they fit inside .001. I checked the reconstructed single-edge phases, the two Fourier starting values and the signed derivative recurrence. The radial endpoint difference appears with the same negative sign for both frequency directions. In the three-row solve a coarse bound \(1.21\cdot10^{-6}\) on the last unknown from the block norm suffices to get the first two bounds. Reinsert .588 and .231 to get \((.012(.588+.231)+10^{-8})/9900<10^{-6}\).

## Higher orders

The intercept with the first angular orbit is outside the inner modification. Both signs of the sector angle give minimum radius at least the target scale at the next group, so replacing the potential by its cutoff below half that scale does not affect the first turn comparison. The ray triangular interpolation has time integral at least .99 in scaled time, with amplitude bound 4 in units of the frequency squared. The signed steps cancel at later orders by the ratio of ending and starting vertex characters. At these orders comparison down to the constant region has the squared scale ratio and the half-power modulus gives a summable linear ratio.

In the logarithm comparison the near region costs at most \(e(2+\log(1+e^{-1}))\) per denominator. Including tails, the bound 16 yields less than 42.1 before the allowance up to 45. I checked the bump mixed term by integration in the scale variable, with the cosine contributions cancelling after the two squares are added. Twelve turns give below 2121 in units of frequency to the fourth power. The triangle inequality with the constant cutoff is still inside 5000. Disjointness is by sector at equal scale and by product coordinate at distinct orders. Averaging into the prescribed character preserves the sum on each orbit. The vanishing of all three constraint rows removes the distributional cross term.

I obtain upper fourth norms 2.102 and 1.059 from the two logarithmic thresholds, and below 3.28 for the primitive. The large-period estimate works on both sides of each collar, with the one-sided Cauchy averages bounded separately on disjoint halves. The derivative coefficient bounds follow from the stated speed and period derivative estimates. The final positive error bracket using the quoted norm bounds is below 144.02, so the sign is strict.

## Arithmetic replay

I inspected [20-band-green.cpp](../experiments/20-band-green.cpp) c889f17a10e2 and [20-band.py](../experiments/20-band.py) a96f5dd6972a and ran the indicated C++20 UBSan build and five-node table, then the integer consumer. Both returned success. The logarithm uses wide shifts before narrowing. I checked the reflected and interchanged weights, diagonal limiting derivative, contact terms, fixed series tails, signed powers and radial envelope in the consumer. I reproduced leading interval upper endpoint −.4308194, low gradient energy upper 42.19514, full norm uppers 1.824033 and 11.390852. Thus the cited low-plus-high energy estimate of 1300 has ample slack.
