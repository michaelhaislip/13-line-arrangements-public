import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert3 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 4, 11), (0, 6, 10), (0, 9, 12), (1, 3, 12), (1, 5, 10), (1, 6, 11), (1, 8, 9), (2, 3, 10), (2, 5, 11), (2, 6, 12), (2, 7, 9), (3, 4, 9), (3, 6, 8), (3, 7, 11), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.param 8 0 2 true, .param 12 2 6 false, .meet 3 1 12 6 8, .meet 9 0 12 1 8, .meet 10 0 6 2 3, .meet 11 1 6 8 12, .meet 4 0 11 3 9, .meet 5 1 10 2 11, .meet 7 0 1 2 9]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-3) 0 1 0) (TTree.leaf (-1) 1 1 0))) (TTree.node (TTree.leaf (2) 0 2 0) (TTree.node (TTree.leaf (3) 1 2 0) (TTree.leaf (1) 2 2 0)))), (7, 8, 10), (TTree.leaf (-1) 0 0 0)⟩]
  border := [(3, 7, 11), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (7, 10, 12), (9, 10, 11)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.node (TTree.leaf (7) 0 0 0) (TTree.leaf (2) 1 0 0)) (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.node (TTree.leaf (22) 0 0 1) (TTree.leaf (6) 1 0 1)))) (TTree.node (TTree.node (TTree.leaf (15) 0 1 1) (TTree.leaf (4) 1 1 1)) (TTree.node (TTree.leaf (-2) 0 2 1) (TTree.node (TTree.leaf (9) 0 0 2) (TTree.leaf (30) 0 1 2))))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (-14) 0 0 0) (TTree.leaf (-4) 1 0 0)) (TTree.node (TTree.leaf (2) 0 1 0) (TTree.node (TTree.leaf (-44) 0 0 1) (TTree.leaf (-12) 1 0 1)))) (TTree.node (TTree.node (TTree.leaf (-30) 0 1 1) (TTree.leaf (-8) 1 1 1)) (TTree.node (TTree.leaf (4) 0 2 1) (TTree.node (TTree.leaf (-18) 0 0 2) (TTree.leaf (-60) 0 1 2))))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-14) 1 0 0) (TTree.node (TTree.leaf (-4) 2 0 0) (TTree.leaf (2) 1 1 0))) (TTree.node (TTree.leaf (-43) 1 0 1) (TTree.node (TTree.leaf (-12) 2 0 1) (TTree.leaf (-30) 1 1 1)))) (TTree.node (TTree.node (TTree.leaf (-8) 2 1 1) (TTree.node (TTree.leaf (4) 1 2 1) (TTree.leaf (-1) 0 0 2))) (TTree.node (TTree.leaf (-15) 1 0 2) (TTree.node (TTree.leaf (2) 0 1 2) (TTree.leaf (-58) 1 1 2))))), (TTree.node (TTree.node (TTree.node (TTree.leaf (7) 0 1 0) (TTree.node (TTree.leaf (2) 1 1 0) (TTree.leaf (-1) 0 2 0))) (TTree.node (TTree.node (TTree.leaf (-9) 0 0 1) (TTree.leaf (-2) 1 0 1)) (TTree.node (TTree.leaf (22) 0 1 1) (TTree.leaf (6) 1 1 1)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (15) 0 2 1) (TTree.leaf (4) 1 2 1)) (TTree.node (TTree.leaf (-2) 0 3 1) (TTree.leaf (-25) 0 0 2))) (TTree.node (TTree.node (TTree.leaf (-6) 1 0 2) (TTree.leaf (-5) 0 1 2)) (TTree.node (TTree.leaf (-4) 1 1 2) (TTree.leaf (30) 0 2 2))))), TTree.nil], (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-7) 1 0 0) (TTree.leaf (-2) 2 0 0))) (TTree.node (TTree.leaf (1) 1 1 0) (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (-19) 1 0 1)))) (TTree.node (TTree.node (TTree.leaf (-6) 2 0 1) (TTree.node (TTree.leaf (-3) 0 1 1) (TTree.leaf (-7) 1 1 1))) (TTree.node (TTree.leaf (-4) 2 1 1) (TTree.node (TTree.leaf (2) 0 2 1) (TTree.leaf (2) 1 2 1))))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert3_ok : checkCert cert3 = true := by decide +kernel

end TL
