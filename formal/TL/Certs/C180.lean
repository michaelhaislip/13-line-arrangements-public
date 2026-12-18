import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert180 : Cert where
  bl := [(0, 1, 12), (0, 2, 10), (0, 5, 8), (0, 6, 11), (0, 7, 9), (1, 2, 11), (1, 3, 9), (1, 6, 10), (1, 7, 8), (2, 4, 7), (2, 6, 12), (2, 8, 9), (3, 4, 10), (3, 5, 11), (3, 6, 7), (3, 8, 12), (4, 5, 12), (4, 6, 8), (4, 9, 11), (5, 6, 9), (5, 7, 10), (7, 11, 12), (8, 10, 11), (9, 10, 12)]
  plan := ⟨0, 1, 2, 3, [.param 9 1 3 true, .param 8 2 9 false, .meet 7 0 9 1 8, .meet 12 0 1 3 8, .meet 6 2 12 3 7, .meet 10 0 2 1 6, .meet 11 0 6 1 2, .meet 4 2 7 3 10, .meet 5 0 8 3 11]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 4), (TTree.node (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (-1) 0 1 0)) (TTree.node (TTree.leaf (-2) 1 1 0) (TTree.node (TTree.leaf (-1) 0 2 0) (TTree.leaf (-1) 1 2 0))))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (-1) 1 1 0)) (TTree.node (TTree.leaf (2) 2 1 0) (TTree.node (TTree.leaf (1) 0 2 0) (TTree.leaf (1) 2 2 0)))), (9, 10, 11), (TTree.node (TTree.leaf (-1) 2 0 0) (TTree.node (TTree.leaf (-1) 1 1 0) (TTree.leaf (-1) 2 1 0)))⟩]
  border := [(4, 5, 12), (4, 6, 8), (4, 9, 11), (5, 6, 9), (5, 7, 10), (7, 11, 12), (8, 10, 11), (9, 10, 12)]
  ident0 := ⟨0, 2, [TTree.nil, TTree.nil, (TTree.node (TTree.leaf (-10) 2 0 2) (TTree.leaf (10) 1 1 2)), (TTree.node (TTree.leaf (16) 2 0 2) (TTree.leaf (-16) 1 1 2)), TTree.nil, (TTree.node (TTree.node (TTree.leaf (-4) 3 0 2) (TTree.node (TTree.leaf (23) 2 1 2) (TTree.leaf (-4) 3 1 2))) (TTree.node (TTree.leaf (-19) 1 2 2) (TTree.node (TTree.leaf (20) 2 2 2) (TTree.leaf (-16) 1 3 2)))), (TTree.node (TTree.node (TTree.leaf (19) 2 0 2) (TTree.leaf (-19) 1 1 2)) (TTree.node (TTree.leaf (7) 2 1 2) (TTree.leaf (-7) 1 2 2))), (TTree.node (TTree.node (TTree.node (TTree.leaf (2) 0 0 1) (TTree.leaf (15) 3 0 2)) (TTree.node (TTree.leaf (-9) 4 0 2) (TTree.node (TTree.leaf (-11) 2 1 2) (TTree.leaf (29) 3 1 2)))) (TTree.node (TTree.node (TTree.leaf (-9) 4 1 2) (TTree.node (TTree.leaf (-4) 1 2 2) (TTree.leaf (-21) 2 2 2))) (TTree.node (TTree.leaf (23) 3 2 2) (TTree.node (TTree.leaf (1) 1 3 2) (TTree.leaf (-14) 2 3 2)))))], (TTree.node (TTree.leaf (2) 0 0 0) (TTree.node (TTree.leaf (-4) 2 1 1) (TTree.leaf (4) 1 2 1))), TTree.nil⟩
  idents := [⟨2, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1)], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.leaf (1) 2 1 1) (TTree.leaf (-1) 1 2 1))⟩]
  allowed := []

theorem cert180_ok : checkCert cert180 = true := by decide +kernel

end TL
