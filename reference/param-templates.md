# Parameter Documentation Templates

Standard parameter documentation for synergyMixR functions. Use
\`@inheritParams param-templates\` to inherit these definitions.

## Arguments

- list_of_data:

  A list of N matrices, each of dimension (T_i x M), where T_i is the
  number of time points for subject i and M is the number of
  muscles/variables.

- K:

  Integer. Number of clusters (mixture components). Must be \>= 1.

- r:

  Integer. Number of synergies (latent factors). Must be \>= 1.

- max_iter:

  Integer. Maximum number of EM iterations. Default: 100.

- iter_fa:

  Integer. Number of sub-iterations for factor analyzer update. Default:
  20.

- iter_pca:

  Integer. Number of sub-iterations for PCA/PPCA update. Default: 20.

- tol:

  Numeric. Convergence tolerance for EM algorithm. Default: 1e-3.

- n_init:

  Integer. Number of random initializations. Default: 1.

- use_kmeans_init:

  Logical. If TRUE, also run one initialization using k-means clustering
  on subject-level features. Default: TRUE.

- kmeans_rdim:

  Integer. PCA dimension for extracting subject-level features when
  use_kmeans_init is TRUE. Default: r.

- mc_cores:

  Integer. Number of CPU cores for parallel processing. Default: 1
  (sequential).

- n_threads:

  Integer. Number of OpenMP threads for C++ parallel computation. 0 =
  auto-detect. Default: 0.

- model_type:

  Character. Either "MFA" (Mixture Factor Analysis) or "MPCA" (Mixture
  PCA).

- verbose:

  Logical. If TRUE, print progress messages. Default: TRUE.

- seed:

  Integer. Random seed for R-level reproducibility. Default: NULL.

- cpp_seed:

  Integer. Random seed for C++ RNG. 0 = no seed. Default: 0.

- progress_callback:

  Function. Optional callback for progress reporting. Should accept two
  arguments: current iteration and total iterations.

- fit:

  A fitted model object from mfa_em_fit() or mixture_pca_em_fit().

- rvec:

  Integer vector. Candidate r values to evaluate in model selection.
  Default: 1:6.

- method:

  Character. Model selection method (varies by function).

- scope:

  Character. Scope of selection: "global", "clusterwise", or "hybrid".
