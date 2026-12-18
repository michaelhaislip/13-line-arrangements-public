import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert86 : Cert where
  bl := [(0, 1, 8), (0, 2, 7), (0, 4, 10), (0, 6, 12), (0, 9, 11), (1, 3, 9), (1, 5, 11), (1, 6, 10), (1, 7, 12), (2, 4, 12), (2, 5, 10), (2, 6, 11), (2, 8, 9), (3, 4, 11), (3, 5, 12), (3, 6, 7), (3, 8, 10), (4, 6, 8), (4, 7, 9), (5, 6, 9), (5, 7, 8), (7, 10, 11), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 5, [.param 8 0 1 true, .meet 7 0 2 5 8, .param 12 1 7 false, .meet 11 1 5 8 12, .meet 6 0 12 2 11, .meet 9 0 11 2 8, .meet 10 1 6 2 5, .meet 3 1 9 5 12, .meet 4 0 10 2 12]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 3), (TTree.leaf (-1) 0 1 0)⟩, ⟨(TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (1) 0 1 0)) (TTree.node (TTree.leaf (-1) 1 1 0) (TTree.leaf (1) 2 1 0))), (8, 10, 11), (TTree.leaf (-1) 0 2 0)⟩]
  border := [(3, 4, 11), (3, 6, 7), (3, 8, 10), (4, 6, 8), (4, 7, 9), (5, 6, 9), (7, 10, 11), (9, 10, 12)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (2) 1 1 1) (TTree.leaf (-4) 0 1 2)), (TTree.node (TTree.node (TTree.leaf (2) 1 0 1) (TTree.node (TTree.leaf (-1) 2 0 1) (TTree.leaf (-2) 1 1 1))) (TTree.node (TTree.leaf (-3) 0 0 2) (TTree.node (TTree.leaf (2) 1 0 2) (TTree.leaf (4) 0 1 2)))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-5) 1 0 1) (TTree.leaf (1) 2 0 1)) (TTree.node (TTree.leaf (-1) 3 0 1) (TTree.leaf (4) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (8) 0 0 2) (TTree.leaf (-1) 1 0 2)) (TTree.node (TTree.leaf (2) 2 0 2) (TTree.node (TTree.leaf (-9) 0 1 2) (TTree.leaf (1) 1 1 2))))), (TTree.node (TTree.node (TTree.leaf (3) 1 0 1) (TTree.node (TTree.leaf (-2) 2 0 1) (TTree.leaf (-2) 1 1 1))) (TTree.node (TTree.leaf (-4) 0 0 2) (TTree.node (TTree.leaf (4) 1 0 2) (TTree.leaf (4) 0 1 2))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-1) 0 1 1)) (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (-1) 1 2 1))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert86_ok : checkCert cert86 = true := by decide +kernel

end TL
