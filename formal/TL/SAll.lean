import TL.SChk.K00
import TL.SChk.K01
import TL.SChk.K02
import TL.SChk.K03
import TL.SChk.K04
import TL.SChk.K05
import TL.SChk.K06
import TL.SChk.K07
import TL.SChk.K08
import TL.SChk.K09
import TL.SChk.K10
import TL.SChk.K11
import TL.SChk.K12
import TL.SChk.K13
import TL.SChk.K14
import TL.SChk.K15
import TL.SChk.K16
import TL.SChk.K17
import TL.SChk.K18
import TL.SChk.K19
import TL.SChk.K20
import TL.SChk.K21
import TL.SChk.K22
import TL.SChk.K23
import TL.SChk.K24
import TL.SChk.K25
import TL.SChk.K26
import TL.SChk.K27
import TL.SChk.K28
import TL.SChk.K29
import TL.SChk.K30
import TL.SChk.K31
import TL.SChk.K32
import TL.SChk.K33
import TL.SChk.K34
import TL.SChk.K35
import TL.SChk.K36
import TL.SChk.K37
import TL.SChk.K38

namespace TL

theorem all_ok : ∀ j < NN, nodeOK census 267 NN stree j = true := by
  intro j hj
  have H : ∀ lo n, (List.range' lo n).all (nodeOK census 267 NN stree) = true → lo ≤ j →
      j < lo + n → nodeOK census 267 NN stree j = true := by
    intro lo n h h1 h2
    exact List.all_eq_true.1 h j (List.mem_range'_1.2 ⟨h1, h2⟩)
  simp only [NN] at hj
  by_cases h0 : j < 4
  · exact H 0 4 chk_0 (by omega) h0
  by_cases h4 : j < 8
  · exact H 4 4 chk_4 (by omega) h4
  by_cases h8 : j < 12
  · exact H 8 4 chk_8 (by omega) h8
  by_cases h12 : j < 16
  · exact H 12 4 chk_12 (by omega) h12
  by_cases h16 : j < 20
  · exact H 16 4 chk_16 (by omega) h16
  by_cases h20 : j < 24
  · exact H 20 4 chk_20 (by omega) h20
  by_cases h24 : j < 28
  · exact H 24 4 chk_24 (by omega) h24
  by_cases h28 : j < 32
  · exact H 28 4 chk_28 (by omega) h28
  by_cases h32 : j < 36
  · exact H 32 4 chk_32 (by omega) h32
  by_cases h36 : j < 40
  · exact H 36 4 chk_36 (by omega) h36
  by_cases h40 : j < 44
  · exact H 40 4 chk_40 (by omega) h40
  by_cases h44 : j < 46
  · exact H 44 2 chk_44 (by omega) h44
  by_cases h46 : j < 47
  · exact H 46 1 chk_46 (by omega) h46
  by_cases h47 : j < 53
  · exact H 47 6 chk_47 (by omega) h47
  by_cases h53 : j < 54
  · exact H 53 1 chk_53 (by omega) h53
  by_cases h54 : j < 55
  · exact H 54 1 chk_54 (by omega) h54
  by_cases h55 : j < 56
  · exact H 55 1 chk_55 (by omega) h55
  by_cases h56 : j < 57
  · exact H 56 1 chk_56 (by omega) h56
  by_cases h57 : j < 58
  · exact H 57 1 chk_57 (by omega) h57
  by_cases h58 : j < 59
  · exact H 58 1 chk_58 (by omega) h58
  by_cases h59 : j < 60
  · exact H 59 1 chk_59 (by omega) h59
  by_cases h60 : j < 61
  · exact H 60 1 chk_60 (by omega) h60
  by_cases h61 : j < 62
  · exact H 61 1 chk_61 (by omega) h61
  by_cases h62 : j < 66
  · exact H 62 4 chk_62 (by omega) h62
  by_cases h66 : j < 70
  · exact H 66 4 chk_66 (by omega) h66
  by_cases h70 : j < 74
  · exact H 70 4 chk_70 (by omega) h70
  by_cases h74 : j < 78
  · exact H 74 4 chk_74 (by omega) h74
  by_cases h78 : j < 82
  · exact H 78 4 chk_78 (by omega) h78
  by_cases h82 : j < 87
  · exact H 82 5 chk_82 (by omega) h82
  by_cases h87 : j < 92
  · exact H 87 5 chk_87 (by omega) h87
  by_cases h92 : j < 95
  · exact H 92 3 chk_92 (by omega) h92
  by_cases h95 : j < 96
  · exact H 95 1 chk_95 (by omega) h95
  by_cases h96 : j < 97
  · exact H 96 1 chk_96 (by omega) h96
  by_cases h97 : j < 98
  · exact H 97 1 chk_97 (by omega) h97
  by_cases h98 : j < 99
  · exact H 98 1 chk_98 (by omega) h98
  by_cases h99 : j < 100
  · exact H 99 1 chk_99 (by omega) h99
  by_cases h100 : j < 101
  · exact H 100 1 chk_100 (by omega) h100
  by_cases h101 : j < 102
  · exact H 101 1 chk_101 (by omega) h101
  by_cases h102 : j < 103
  · exact H 102 1 chk_102 (by omega) h102
  by_cases h103 : j < 104
  · exact H 103 1 chk_103 (by omega) h103
  by_cases h104 : j < 105
  · exact H 104 1 chk_104 (by omega) h104
  by_cases h105 : j < 106
  · exact H 105 1 chk_105 (by omega) h105
  by_cases h106 : j < 107
  · exact H 106 1 chk_106 (by omega) h106
  by_cases h107 : j < 108
  · exact H 107 1 chk_107 (by omega) h107
  by_cases h108 : j < 109
  · exact H 108 1 chk_108 (by omega) h108
  by_cases h109 : j < 110
  · exact H 109 1 chk_109 (by omega) h109
  by_cases h110 : j < 111
  · exact H 110 1 chk_110 (by omega) h110
  by_cases h111 : j < 112
  · exact H 111 1 chk_111 (by omega) h111
  by_cases h112 : j < 113
  · exact H 112 1 chk_112 (by omega) h112
  by_cases h113 : j < 114
  · exact H 113 1 chk_113 (by omega) h113
  by_cases h114 : j < 115
  · exact H 114 1 chk_114 (by omega) h114
  by_cases h115 : j < 116
  · exact H 115 1 chk_115 (by omega) h115
  by_cases h116 : j < 117
  · exact H 116 1 chk_116 (by omega) h116
  by_cases h117 : j < 118
  · exact H 117 1 chk_117 (by omega) h117
  by_cases h118 : j < 119
  · exact H 118 1 chk_118 (by omega) h118
  by_cases h119 : j < 120
  · exact H 119 1 chk_119 (by omega) h119
  by_cases h120 : j < 121
  · exact H 120 1 chk_120 (by omega) h120
  by_cases h121 : j < 122
  · exact H 121 1 chk_121 (by omega) h121
  by_cases h122 : j < 123
  · exact H 122 1 chk_122 (by omega) h122
  by_cases h123 : j < 124
  · exact H 123 1 chk_123 (by omega) h123
  by_cases h124 : j < 125
  · exact H 124 1 chk_124 (by omega) h124
  by_cases h125 : j < 126
  · exact H 125 1 chk_125 (by omega) h125
  by_cases h126 : j < 127
  · exact H 126 1 chk_126 (by omega) h126
  by_cases h127 : j < 128
  · exact H 127 1 chk_127 (by omega) h127
  by_cases h128 : j < 130
  · exact H 128 2 chk_128 (by omega) h128
  by_cases h130 : j < 135
  · exact H 130 5 chk_130 (by omega) h130
  by_cases h135 : j < 141
  · exact H 135 6 chk_135 (by omega) h135
  by_cases h141 : j < 147
  · exact H 141 6 chk_141 (by omega) h141
  by_cases h147 : j < 154
  · exact H 147 7 chk_147 (by omega) h147
  by_cases h154 : j < 160
  · exact H 154 6 chk_154 (by omega) h154
  by_cases h160 : j < 166
  · exact H 160 6 chk_160 (by omega) h160
  by_cases h166 : j < 172
  · exact H 166 6 chk_166 (by omega) h166
  by_cases h172 : j < 200
  · exact H 172 28 chk_172 (by omega) h172
  by_cases h200 : j < 261
  · exact H 200 61 chk_200 (by omega) h200
  by_cases h261 : j < 318
  · exact H 261 57 chk_261 (by omega) h261
  by_cases h318 : j < 377
  · exact H 318 59 chk_318 (by omega) h318
  by_cases h377 : j < 422
  · exact H 377 45 chk_377 (by omega) h377
  by_cases h422 : j < 467
  · exact H 422 45 chk_422 (by omega) h422
  by_cases h467 : j < 513
  · exact H 467 46 chk_467 (by omega) h467
  by_cases h513 : j < 567
  · exact H 513 54 chk_513 (by omega) h513
  by_cases h567 : j < 620
  · exact H 567 53 chk_567 (by omega) h567
  by_cases h620 : j < 676
  · exact H 620 56 chk_620 (by omega) h620
  by_cases h676 : j < 719
  · exact H 676 43 chk_676 (by omega) h676
  by_cases h719 : j < 761
  · exact H 719 42 chk_719 (by omega) h719
  by_cases h761 : j < 800
  · exact H 761 39 chk_761 (by omega) h761
  by_cases h800 : j < 840
  · exact H 800 40 chk_800 (by omega) h800
  by_cases h840 : j < 882
  · exact H 840 42 chk_840 (by omega) h840
  by_cases h882 : j < 922
  · exact H 882 40 chk_882 (by omega) h882
  by_cases h922 : j < 963
  · exact H 922 41 chk_922 (by omega) h922
  by_cases h963 : j < 1004
  · exact H 963 41 chk_963 (by omega) h963
  by_cases h1004 : j < 1045
  · exact H 1004 41 chk_1004 (by omega) h1004
  by_cases h1045 : j < 1084
  · exact H 1045 39 chk_1045 (by omega) h1045
  by_cases h1084 : j < 1125
  · exact H 1084 41 chk_1084 (by omega) h1084
  by_cases h1125 : j < 1164
  · exact H 1125 39 chk_1125 (by omega) h1125
  by_cases h1164 : j < 1202
  · exact H 1164 38 chk_1164 (by omega) h1164
  by_cases h1202 : j < 1346
  · exact H 1202 144 chk_1202 (by omega) h1202
  by_cases h1346 : j < 1467
  · exact H 1346 121 chk_1346 (by omega) h1346
  by_cases h1467 : j < 1541
  · exact H 1467 74 chk_1467 (by omega) h1467
  by_cases h1541 : j < 1619
  · exact H 1541 78 chk_1541 (by omega) h1541
  by_cases h1619 : j < 1710
  · exact H 1619 91 chk_1619 (by omega) h1619
  by_cases h1710 : j < 1789
  · exact H 1710 79 chk_1710 (by omega) h1710
  by_cases h1789 : j < 1928
  · exact H 1789 139 chk_1789 (by omega) h1789
  by_cases h1928 : j < 2071
  · exact H 1928 143 chk_1928 (by omega) h1928
  by_cases h2071 : j < 2169
  · exact H 2071 98 chk_2071 (by omega) h2071
  by_cases h2169 : j < 2255
  · exact H 2169 86 chk_2169 (by omega) h2169
  by_cases h2255 : j < 2345
  · exact H 2255 90 chk_2255 (by omega) h2255
  by_cases h2345 : j < 2434
  · exact H 2345 89 chk_2345 (by omega) h2345
  by_cases h2434 : j < 2516
  · exact H 2434 82 chk_2434 (by omega) h2434
  by_cases h2516 : j < 2593
  · exact H 2516 77 chk_2516 (by omega) h2516
  by_cases h2593 : j < 2682
  · exact H 2593 89 chk_2593 (by omega) h2593
  by_cases h2682 : j < 2762
  · exact H 2682 80 chk_2682 (by omega) h2682
  by_cases h2762 : j < 2900
  · exact H 2762 138 chk_2762 (by omega) h2762
  by_cases h2900 : j < 3022
  · exact H 2900 122 chk_2900 (by omega) h2900
  by_cases h3022 : j < 3149
  · exact H 3022 127 chk_3022 (by omega) h3022
  by_cases h3149 : j < 3312
  · exact H 3149 163 chk_3149 (by omega) h3149
  by_cases h3312 : j < 3480
  · exact H 3312 168 chk_3312 (by omega) h3312
  by_cases h3480 : j < 3617
  · exact H 3480 137 chk_3480 (by omega) h3480
  by_cases h3617 : j < 3742
  · exact H 3617 125 chk_3617 (by omega) h3617
  by_cases h3742 : j < 3874
  · exact H 3742 132 chk_3742 (by omega) h3742
  by_cases h3874 : j < 4038
  · exact H 3874 164 chk_3874 (by omega) h3874
  by_cases h4038 : j < 4185
  · exact H 4038 147 chk_4038 (by omega) h4038
  by_cases h4185 : j < 4333
  · exact H 4185 148 chk_4185 (by omega) h4185
  by_cases h4333 : j < 4484
  · exact H 4333 151 chk_4333 (by omega) h4333
  by_cases h4484 : j < 4625
  · exact H 4484 141 chk_4484 (by omega) h4484
  by_cases h4625 : j < 4764
  · exact H 4625 139 chk_4625 (by omega) h4625
  by_cases h4764 : j < 4910
  · exact H 4764 146 chk_4764 (by omega) h4764
  by_cases h4910 : j < 5055
  · exact H 4910 145 chk_4910 (by omega) h4910
  by_cases h5055 : j < 5190
  · exact H 5055 135 chk_5055 (by omega) h5055
  by_cases h5190 : j < 5334
  · exact H 5190 144 chk_5190 (by omega) h5190
  by_cases h5334 : j < 5499
  · exact H 5334 165 chk_5334 (by omega) h5334
  by_cases h5499 : j < 5649
  · exact H 5499 150 chk_5499 (by omega) h5499
  by_cases h5649 : j < 5807
  · exact H 5649 158 chk_5649 (by omega) h5649
  by_cases h5807 : j < 5990
  · exact H 5807 183 chk_5807 (by omega) h5807
  by_cases h5990 : j < 6190
  · exact H 5990 200 chk_5990 (by omega) h5990
  by_cases h6190 : j < 6390
  · exact H 6190 200 chk_6190 (by omega) h6190
  by_cases h6390 : j < 6582
  · exact H 6390 192 chk_6390 (by omega) h6390
  by_cases h6582 : j < 6774
  · exact H 6582 192 chk_6582 (by omega) h6582
  by_cases h6774 : j < 6916
  · exact H 6774 142 chk_6774 (by omega) h6774
  by_cases h6916 : j < 7073
  · exact H 6916 157 chk_6916 (by omega) h6916
  by_cases h7073 : j < 7236
  · exact H 7073 163 chk_7073 (by omega) h7073
  by_cases h7236 : j < 7403
  · exact H 7236 167 chk_7236 (by omega) h7236
  by_cases h7403 : j < 7570
  · exact H 7403 167 chk_7403 (by omega) h7403
  by_cases h7570 : j < 7802
  · exact H 7570 232 chk_7570 (by omega) h7570
  by_cases h7802 : j < 8040
  · exact H 7802 238 chk_7802 (by omega) h7802
  by_cases h8040 : j < 8298
  · exact H 8040 258 chk_8040 (by omega) h8040
  by_cases h8298 : j < 8490
  · exact H 8298 192 chk_8298 (by omega) h8298
  by_cases h8490 : j < 8679
  · exact H 8490 189 chk_8490 (by omega) h8490
  by_cases h8679 : j < 8904
  · exact H 8679 225 chk_8679 (by omega) h8679
  by_cases h8904 : j < 9113
  · exact H 8904 209 chk_8904 (by omega) h8904
  by_cases h9113 : j < 9341
  · exact H 9113 228 chk_9113 (by omega) h9113
  by_cases h9341 : j < 9549
  · exact H 9341 208 chk_9341 (by omega) h9341
  by_cases h9549 : j < 9756
  · exact H 9549 207 chk_9549 (by omega) h9549
  by_cases h9756 : j < 9912
  · exact H 9756 156 chk_9756 (by omega) h9756
  by_cases h9912 : j < 10201
  · exact H 9912 289 chk_9912 (by omega) h9912
  omega

end TL
