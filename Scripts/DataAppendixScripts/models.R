# =============================================================================
# WHOQOL-Bref Confirmatory Factor Analysis Specification
# =============================================================================
# This file defines the classical four-factor measurement model for the
# WHOQOL-Bref instrument used in Demonstration 1.
#
# Item allocation:
# - Psychological (psycho):     Q5, Q6, Q7, Q11, Q19, Q26
# - Physical (physical):        Q3, Q4, Q10, Q15, Q16, Q17, Q18
# - Social (social):            Q20, Q21, Q22
# - Environment (environment):  Q8, Q9, Q12, Q13, Q14, Q23, Q24, Q25

cfa_model <- '
  # Freely estimated primary factor loadings
  psycho =~ Q5 + Q6 + Q7 + Q11 + Q19 + Q26
  physical =~ Q3 + Q4 + Q10 + Q15 + Q16 + Q17 + Q18
  social =~ Q20 + Q21 + Q22
  environment =~ Q8 + Q9 + Q12 + Q13 + Q14 + Q23 + Q24 + Q25

  # Freely estimated factor covariances; unit latent variances (std.lv = TRUE)
  psycho ~~ physical + social + environment
  physical ~~ social + environment
  social ~~ environment

  # Residual covariance between pain (Q3) and treatment dependence (Q4)
  Q4 ~~ Q3
'
