# Return Value Templates

Standard return value documentation for synergyMixR functions.

## MFA Fit Return Value

For MFA models (mfa_em_fit), returns a list with:

- z:

  Integer vector of length N. Hard cluster assignments (1 to K).

- pi:

  Numeric vector of length K. Cluster mixing proportions.

- mu:

  List of length K. Each element is an M-dimensional mean vector.

- Lambda:

  List of length K. Each element is an M x r factor loading matrix.

- Psi:

  List of length K. Each element is an M x M diagonal noise covariance.

- logLik:

  Numeric. Final log-likelihood value.

- resp:

  N x K matrix of cluster responsibilities (soft assignments).

## MPCA Fit Return Value

For MPCA models (mixture_pca_em_fit), returns a list with:

- z:

  Integer vector of length N. Hard cluster assignments (1 to K).

- pi:

  Numeric vector of length K. Cluster mixing proportions.

- mu:

  List of length K. Each element is an M-dimensional mean vector.

- W:

  List of length K. Each element is an M x r projection matrix.

- P:

  List of length K. Each element is an M x r principal directions
  matrix.

- D:

  List of length K. Each element is an r x r diagonal scaling matrix.

- Psi:

  List of length K. Each element is an M x M diagonal noise covariance.

- sigma2:

  Numeric vector of length K. Noise variances per cluster.

- logLik:

  Numeric. Final log-likelihood value.

- resp:

  N x K matrix of cluster responsibilities (soft assignments).
