-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.Information.CCZMagicCapacityThreshold

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S3.Quantum.Information.CCZMagicCapacityThreshold.claim
  exact D5.S3.Quantum.Information.CCZMagicCapacityThreshold.result
