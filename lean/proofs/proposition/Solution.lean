-- trureturing-ref: 1b2df8ede683ef5a44dbc766a717479335fa23b8
import Target
import D5.S3.Analytic.Polynomial.DencilConjectureTwentyFourOne

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, dencilQ, dencilBeta, dencilCoeff,
    D5.S3.Analytic.Polynomial.DencilEndpointMinimum.Q,
    D5.S3.Analytic.Polynomial.DencilEndpointMinimum.beta,
    D5.S3.Analytic.Polynomial.DencilEndpointMinimum.coeff] using
    D5.S3.Analytic.Polynomial.DencilEndpointMinimum.dencil_conjecture_24_1
