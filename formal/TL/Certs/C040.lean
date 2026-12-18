import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert40 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 4, 11), (0, 6, 10), (0, 9, 12), (1, 2, 10), (1, 3, 12), (1, 6, 11), (1, 8, 9), (2, 5, 11), (2, 6, 12), (2, 7, 9), (3, 4, 9), (3, 5, 10), (3, 6, 7), (3, 8, 11), (4, 5, 12), (4, 6, 8), (4, 7, 10), (5, 6, 9), (5, 7, 8), (7, 11, 12), (8, 10, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 3, [.param 10 1 2 true, .param 6 0 10 false, .meet 7 0 1 3 6, .meet 12 1 3 2 6, .meet 8 0 2 10 12, .meet 9 0 12 1 8, .meet 11 1 6 3 8, .meet 4 0 11 3 9, .meet 5 2 11 3 10]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 4), (TTree.node (TTree.node (TTree.leaf (-1) 1 1 0) (TTree.leaf (1) 2 1 0)) (TTree.node (TTree.leaf (1) 0 2 0) (TTree.leaf (-1) 1 2 0)))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (-3) 2 0 0)) (TTree.node (TTree.leaf (1) 3 0 0) (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.leaf (2) 1 1 0)))), (7, 10, 11), (TTree.leaf (-1) 0 1 0)⟩]
  border := [(2, 7, 9), (4, 5, 12), (4, 6, 8), (4, 7, 10), (5, 6, 9), (5, 7, 8), (7, 11, 12), (9, 10, 11)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (-148) 0 0 0) (TTree.node (TTree.leaf (-148) 1 0 0) (TTree.leaf (444) 2 0 0))) (TTree.node (TTree.leaf (-148) 3 0 0) (TTree.node (TTree.leaf (288) 0 1 0) (TTree.leaf (-4128) 1 1 0)))) (TTree.node (TTree.node (TTree.leaf (-358) 2 1 0) (TTree.node (TTree.leaf (1028) 3 1 0) (TTree.leaf (514) 0 2 0))) (TTree.node (TTree.node (TTree.leaf (3832) 1 2 0) (TTree.leaf (-1402) 2 2 0)) (TTree.node (TTree.leaf (-8) 1 0 1) (TTree.leaf (13) 2 0 1))))) (TTree.node (TTree.node (TTree.node (TTree.leaf (-4) 3 0 1) (TTree.node (TTree.leaf (10) 0 1 1) (TTree.leaf (108) 1 1 1))) (TTree.node (TTree.leaf (-164) 2 1 1) (TTree.node (TTree.leaf (48) 3 1 1) (TTree.leaf (-134) 0 2 1)))) (TTree.node (TTree.node (TTree.leaf (-224) 1 2 1) (TTree.node (TTree.leaf (226) 2 2 1) (TTree.leaf (-40) 3 2 1))) (TTree.node (TTree.node (TTree.leaf (268) 0 3 1) (TTree.leaf (120) 1 3 1)) (TTree.node (TTree.leaf (-80) 2 3 1) (TTree.leaf (-140) 0 4 1)))))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (-148) 1 0 0) (TTree.leaf (1028) 1 1 0)) (TTree.node (TTree.leaf (-654) 0 2 0) (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (-4) 1 0 1)))) (TTree.node (TTree.node (TTree.leaf (-10) 0 1 1) (TTree.leaf (48) 1 1 1)) (TTree.node (TTree.leaf (-14) 0 2 1) (TTree.node (TTree.leaf (-40) 1 2 1) (TTree.leaf (20) 0 3 1))))), (TTree.node (TTree.node (TTree.leaf (3022) 0 0 0) (TTree.leaf (-2804) 0 1 0)) (TTree.node (TTree.leaf (-2) 0 0 1) (TTree.node (TTree.leaf (24) 0 1 1) (TTree.leaf (-20) 0 2 1))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-148) 0 2 0)) (TTree.node (TTree.leaf (288) 0 3 0) (TTree.leaf (-140) 0 4 0))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert40_ok : checkCert cert40 = true := by decide +kernel

end TL
