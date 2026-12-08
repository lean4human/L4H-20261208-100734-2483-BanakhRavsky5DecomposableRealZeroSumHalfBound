-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Combinatorics.ZeroSum.BanakhRavskyProblem5

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S3.Combinatorics.ZeroSum.BanakhRavskyProblem5.claim
  exact D5.S3.Combinatorics.ZeroSum.BanakhRavskyProblem5.result
