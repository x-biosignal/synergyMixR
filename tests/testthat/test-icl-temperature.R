test_that("ICL powers preserve zeros, ties, and unit temperature", {
  p <- rbind(c(0.5, 0.5, 0), c(0.2, 0.3, 0.5), c(0, 0, 1))
  expect_identical(.icl_responsibilities(p, 1), p)
  for (temperature in c(0.5, 2)) {
    powered <- p^temperature
    expect_equal(.icl_responsibilities(p, temperature), powered / rowSums(powered))
  }
  # Direct powers would all underflow in the first two rows.
  sharp <- .icl_responsibilities(p, 1e6)
  expect_equal(sharp, rbind(c(0.5, 0.5, 0), c(0, 0, 1), c(0, 0, 1)))
  expect_equal(rowSums(sharp), rep(1, 3))
})

test_that("both ICL selectors validate the temperature before fitting", {
  for (select in list(select_optimal_K_r_mfa_twostage, select_optimal_K_r_mpca_twostage)) {
    for (invalid in list(0, -1, NA_real_, NaN, Inf, 1:2, "2", NULL)) {
      expect_error(select(list(), icl_temperature = invalid), "icl_temperature")
    }
  }
})

test_that("MFA and MPCA stage 1 ICL agree with independent power and entropy calculations", {
  set.seed(133L)
  x <- lapply(seq_len(10), function(i) matrix(rnorm(24), 8, 3))

  for (mfa in c(TRUE, FALSE)) {
    fit <- if (mfa) mfa_em_fit else mixture_pca_em_fit
    select <- if (mfa) select_optimal_K_r_mfa_twostage else select_optimal_K_r_mpca_twostage
    args <- list(list_of_data = x, K = 2L, r = 1L, max_iter = 2L, tol = 1e-3,
                 n_init = 1L, use_kmeans_init = FALSE, kmeans_rdim = 1L,
                 mc_cores = 1L, n_threads = 1L)
    args[[if (mfa) "iter_fa" else "iter_pca"]] <- 2L
    if (!mfa) args$method <- "EM"

    # Replay both fits with the selector's random starts. ICL uses the
    # shorter fit's likelihood, whereas the reported BIC uses the full fit.
    set.seed(313L)
    invisible(capture.output({
      full <- do.call(fit, args)
      args$max_iter <- 1L
      args$tol <- 1e-10
      args$n_init <- 3L
      short <- do.call(fit, args)
    }))
    # Each cluster has three loadings, three means, and either three
    # uniquenesses or a shared noise variance. One mixing weight is free.
    n_params <- 2 * (3 + 3 + if (mfa) 3 else 1) + 1
    penalty <- n_params * log(10 * 8)
    settings <- list(list_of_data = x, Kvec = 2L, rvec = 1L, r_fixed = 1L,
                     max_iter = 2L, icl_max_iter = 1L, use_kmeans_init = FALSE,
                     subject_rdim_for_kmeans = 1L)
    settings[[if (mfa) "nIterFA" else "nIterPCA"]] <- 2L
    for (temperature in c(2, 1, 0.5)) {
      # The first call also checks the public default.
      if (temperature != 2) settings$icl_temperature <- temperature
      set.seed(313L)
      invisible(capture.output(out <- suppressMessages(do.call(select, settings))))
      stage <- out$stage1_summary
      q <- short$resp^temperature
      q <- q / rowSums(q)
      entropy <- -sum(q[q > 0] * log(q[q > 0]))
      expect_equal(stage$entropy, entropy, tolerance = 1e-10)
      expect_equal(stage$ICL, -2 * short$logLik + penalty + 2 * entropy, tolerance = 1e-10)
      expect_equal(stage$BIC, -2 * full$logLik + penalty, tolerance = 1e-10)
      if (temperature != 2) expect_gt(stage$entropy, previous)
      previous <- stage$entropy
    }
  }
})
