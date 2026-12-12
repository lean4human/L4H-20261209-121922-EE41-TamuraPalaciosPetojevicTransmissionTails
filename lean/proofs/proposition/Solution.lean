-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.Distances.PathTransmission

theorem wishpool_solution : wishpool_target_prop := by
  intro V inst T k hT hk hkHalf
  exact D5.S3.Combinatorics.Graph.Distances.Transmission.tamura_path_maximum hT k hk hkHalf
