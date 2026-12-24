#' synergyMixR: Mixture-Based Muscle Synergy Analysis
#'
#' synergyMixR fits \emph{mixtures} of factor-analysis and PCA models to
#' electromyography (EMG) so that a population can be split into subgroups with
#' distinct muscle-synergy patterns, instead of forcing every subject into a
#' single global model. The expectation-maximization fitters are backed by C++
#' (Rcpp/RcppArmadillo), and the package wraps a full workflow around them:
#' synthetic-data generation, EMG preprocessing, model selection for the number
#' of clusters (K) and synergies (r), stability and calibration diagnostics, and
#' ggplot2 visualization.
#'
#' @section Simulate data:
#' \code{\link{generate_synergy_data}} draws synthetic multi-subject EMG with a
#' known cluster and synergy structure, useful for exercising a workflow end to
#' end.
#'
#' @section Preprocess EMG:
#' \code{\link{preprocess_emg}} runs the standard chain; the individual steps are
#' \code{\link{bandpass_filter}}, \code{\link{notch_filter}},
#' \code{\link{rectify}}, \code{\link{extract_envelope}}, and
#' \code{\link{normalize_emg}}.
#'
#' @section Fit mixture models:
#' \code{\link{mfa_em_fit}} fits a Mixture Factor Analysis model and
#' \code{\link{mixture_pca_em_fit}} a Mixture PCA model. Single-model baselines
#' for comparison are \code{\link{fit_single_factor_analysis}},
#' \code{\link{fit_single_pca}}, and \code{\link{fit_two_step_baseline}}.
#'
#' @section Choose K and r:
#' \code{\link{select_K_r}} is the top-level selector; finer control comes from
#' \code{\link{select_optimal_K_r_mfa}} / \code{\link{select_optimal_K_r_mpca}},
#' \code{\link{select_K_crossvalidation}},
#' \code{\link{select_K_bootstrap_stability}}, and the r-only helpers
#' \code{\link{select_r}} / \code{\link{select_r_by_vaf_mfa}}. The scoring
#' criteria are \code{\link{compute_BIC}}, \code{\link{compute_ICL}}, and
#' \code{\link{compute_VAF}}.
#'
#' @section Diagnose and visualize:
#' \code{\link{bootstrap_loading_ci}} and \code{\link{compute_calibration}} /
#' \code{\link{calibrate_model}} quantify loading stability and calibration;
#' plotting entry points include
#' \code{\link{plot_cluster_synergy_loadings_mfa}},
#' \code{\link{plot_synergy_bases}}, \code{\link{plot_reconstructed_emg}}, and
#' \code{\link{plot_bic_comparison}}.
#'
#' @section Where to go next:
#' The README carries a runnable quick-start (generate -> fit -> plot), and the
#' full tutorials are published as articles on the package website,
#' \url{https://x-biosignal.github.io/synergyMixR}.
#'
#' @keywords internal
"_PACKAGE"
