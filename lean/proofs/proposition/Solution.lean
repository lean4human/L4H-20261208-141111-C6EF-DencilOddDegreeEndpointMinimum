-- trureturing-ref: c3ae0a23f40c23701aa24715c370ab49419de14b
import Target
import D5.S3.Analytic.Polynomial.DencilConjectureTwentyFourOne

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, dencilQ, dencilBeta, dencilCoeff,
    D5.S3.Analytic.Polynomial.DencilEndpointMinimum.Q,
    D5.S3.Analytic.Polynomial.DencilEndpointMinimum.beta,
    D5.S3.Analytic.Polynomial.DencilEndpointMinimum.coeff] using
    D5.S3.Analytic.Polynomial.DencilEndpointMinimum.dencil_conjecture_24_1
