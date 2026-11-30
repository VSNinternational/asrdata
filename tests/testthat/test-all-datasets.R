lazydata <- getNamespaceInfo("ASRdata", "lazydata")
datasets <- ls(lazydata)
allowed_na_cols <- list(pheno.epelilla = "maleid")
test_that("All datasets load with the expected structure", {
  expect_gt(length(datasets), 0)
  for (nm in datasets) {
    x <- get(nm, envir = lazydata)
    expected_class <- if (grepl("^(geno|gmat)\\.", nm)) "matrix" else "data.frame"
    expect_true(inherits(x, expected_class), info = nm)
    expect_true(nrow(x) > 0 && ncol(x) > 0, info = nm)
    if (is.matrix(x)) {
      expect_true(is.numeric(x), info = nm)
      expect_false(is.null(rownames(x)), info = nm)
      expect_false(is.null(colnames(x)), info = nm)
    } else {
      all_na <- names(x)[vapply(x, function(col) all(is.na(col)), logical(1))]
      expect_equal(setdiff(all_na, allowed_na_cols[[nm]]), character(0), info = nm)
    }
  }
})
