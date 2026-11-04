# =============================================================================
# Helper Functions for Confirmatory Factor Analysis (Demo 1)
# =============================================================================
# This script contains reusable functional helpers for diagram plotting and
# parameter table formatting, adapted from the Smart CFA compendium.

# Standardized factor acronyms for path diagrams
LABELS <- c(
  psycho = "PSI",
  physical = "FIS",
  social = "SOC",
  environment = "AMB"
)

# =============================================================================
# Path diagram plotting function
# =============================================================================
plot_cfa <- function(
  model,
  what_labels = "est",
  node_labels = NULL,
  layout = "circle",
  color = "color",
  filename = NULL,
  width = 10,
  height = 8,
  res = 300
) {
  color <- match.arg(color, c("color", "BW"))

  plot_model <- semPlot::semPlotModel(model)
  original_names <- plot_model@Vars[["name"]]
  display_labels <- original_names

  if (!is.null(node_labels)) {
    if (
      !is.character(node_labels) ||
        is.null(names(node_labels)) ||
        anyNA(node_labels) ||
        anyNA(names(node_labels)) ||
        any(names(node_labels) == "") ||
        anyDuplicated(names(node_labels))
    ) {
      stop("node_labels must be a named character vector with unique names.")
    }
    unknown_names <- setdiff(names(node_labels), original_names)
    if (length(unknown_names) > 0) {
      stop("Unknown node names: ", paste(unknown_names, collapse = ", "))
    }
    replacements <- match(original_names, names(node_labels))
    matched <- !is.na(replacements)
    display_labels[matched] <- unname(node_labels[replacements[matched]])
  }

  arguments <- list(
    object = plot_model,
    whatLabels = what_labels,
    style = "lisrel",
    layout = layout,
    intercepts = FALSE,
    thresholds = FALSE,
    residuals = FALSE,
    nodeLabels = display_labels,
    nCharNodes = 0,
    reorder = FALSE,
    sizeLat = 9,
    sizeMan = 5,
    sizeMan2 = 5,
    label.cex = 1.2,
    edge.label.cex = 1.2,
    edge.label.bg = TRUE,
    weighted = FALSE,
    mar = c(2, 1.5, 2, 1.5)
  )

  if (color == "color") {
    arguments$groups <- "latents"
  } else {
    arguments$color <- "white"
    arguments$edge.color <- "black"
    arguments$border.color <- "black"
    arguments$label.color <- "black"
    arguments$edge.label.color <- "black"
  }

  if (!is.null(filename)) {
    dir.create(dirname(filename), recursive = TRUE, showWarnings = FALSE)
    grDevices::png(
      filename = filename,
      width = width,
      height = height,
      units = "in",
      res = res
    )
    do.call(semPlot::semPaths, arguments)
    invisible(grDevices::dev.off())
  }

  do.call(semPlot::semPaths, arguments)
}

# =============================================================================
# Parameter extraction and tidying helper
# =============================================================================
tidy_par <- function(object) {
  if (!inherits(object, "lavaan")) {
    stop("object must be one fitted lavaan model.")
  }
  if (!isTRUE(lavaan::lavInspect(object, "converged"))) {
    stop("Parameter summaries require a converged model.")
  }
  result <- lavaan::parameterEstimates(
    object,
    standardized = TRUE,
    cov.std = TRUE,
    remove.nonfree = FALSE,
    output = "data.frame"
  )
  parameters <- lavaan::parTable(object)
  latent_names <- unique(parameters$lhs[parameters$op == "=~"])

  keys <- intersect(
    c("lhs", "op", "rhs", "group", "level", "block"),
    intersect(names(result), names(parameters))
  )
  row_key <- function(data) {
    do.call(paste, c(lapply(data[keys], as.character), sep = "\034"))
  }
  parameter_row <- match(row_key(result), row_key(parameters))
  result$fixed <- parameters$free[parameter_row] == 0L

  result$parameter_type <- "other"
  result$parameter_type[result$op == "=~"] <- "loadings"
  result$parameter_type[result$op == "~~" & result$lhs != result$rhs] <- "cov"
  result$parameter_type[result$op == "~~" & result$lhs == result$rhs] <- "var"
  result$parameter_type[
    result$op == "~1" & !result$lhs %in% latent_names
  ] <- "intercepts"
  result$parameter_type[
    result$op == "~1" & result$lhs %in% latent_names
  ] <- "means"
  result$parameter_type[result$op == "|"] <- "thresholds"
  result$parameter_type[result$op == "~"] <- "regressions"

  context_keys <- intersect(c("group", "level", "block"), names(result))
  result$construct <- vapply(
    seq_len(nrow(result)),
    function(i) {
      if (result$parameter_type[i] == "loadings") {
        return(result$lhs[i])
      }
      same_context <- rep(TRUE, nrow(result))
      for (key in context_keys) {
        same_context <- same_context & result[[key]] == result[[key]][i]
      }
      nodes <- unique(c(result$lhs[i], result$rhs[i]))
      factors <- unique(c(
        nodes[nodes %in% latent_names],
        result$lhs[same_context & result$op == "=~" & result$rhs %in% nodes]
      ))
      if (length(factors) == 0L) {
        NA_character_
      } else {
        paste(factors, collapse = " / ")
      }
    },
    character(1)
  )
  result
}

# =============================================================================
# Formatted model parameter table generator
# =============================================================================
table_par <- function(
  object,
  type = "loadings",
  lang = "en",
  include_fixed = FALSE
) {
  lang <- match.arg(lang, c("en", "pt"))
  allowed <- c(
    "loadings",
    "cov",
    "var",
    "intercepts",
    "means",
    "thresholds",
    "regressions"
  )
  if (
    !is.character(type) ||
      length(type) == 0L ||
      anyNA(type) ||
      any(!type %in% c(allowed, "all"))
  ) {
    stop("type must contain loadings, cov, var, intercepts, means, thresholds, regressions, or all.")
  }
  if (!is.logical(include_fixed) || length(include_fixed) != 1L || is.na(include_fixed)) {
    stop("include_fixed must be TRUE or FALSE.")
  }
  if ("all" %in% type) {
    type <- allowed
  }
  type <- unique(type)
  par_data <- tidy_par(object)
  selected <- par_data[par_data$parameter_type %in% type, , drop = FALSE]
  if (!include_fixed) {
    selected <- selected[!is.na(selected$fixed) & !selected$fixed, , drop = FALSE]
  }
  selected <- selected[order(match(selected$parameter_type, type)), , drop = FALSE]
  if (nrow(selected) == 0L) {
    stop("No parameters match the requested types and fixed/free selection.")
  }

  output <- data.frame(row.names = seq_len(nrow(selected)))
  for (key in intersect(c("group", "level", "block"), names(selected))) {
    if (length(unique(par_data[[key]])) > 1L) {
      title <- switch(
        key,
        group = if (lang == "pt") "Grupo" else "Group",
        level = if (lang == "pt") "Nível" else "Level",
        block = if (lang == "pt") "Bloco" else "Block"
      )
      output[[title]] <- selected[[key]]
    }
  }

  relation <- paste(selected$lhs, selected$op, selected$rhs)
  relation[selected$op == "~1"] <- paste(selected$lhs[selected$op == "~1"], "~ 1")
  main <- data.frame(relation = relation, stringsAsFactors = FALSE)
  names(main) <- if (lang == "pt") "Relação" else "Relation"

  for (key in c("est", "se", "z", "std.all")) {
    value <- selected[[key]]
    formatted <- rep("NA", length(value))
    formatted[is.finite(value)] <- formatC(
      value[is.finite(value)],
      format = "f",
      digits = 3
    )
    title <- switch(
      key,
      est = if (lang == "pt") "Estimativa" else "Estimate",
      se = if (lang == "pt") "EP" else "SE",
      z = "z",
      std.all = if (lang == "pt") "Padronizada" else "Std."
    )
    main[[title]] <- formatted
  }
  output <- cbind(output, main)

  if (include_fixed) {
    title <- if (lang == "pt") "Fixado" else "Fixed"
    output[[title]] <- if (lang == "pt") {
      ifelse(selected$fixed, "Sim", "Não")
    } else {
      ifelse(selected$fixed, "Yes", "No")
    }
  }

  alignment <- rep("l", ncol(output))
  alignment[match(names(main)[2:5], names(output))] <- "r"
  result <- knitr::kable(output, align = alignment, row.names = FALSE)
  attr(result, "table_data") <- output
  attr(result, "par_data") <- par_data
  result
}
