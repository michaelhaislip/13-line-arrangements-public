import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert106 : Cert where
  bl := [(0, 1, 8), (0, 2, 9), (0, 3, 11), (0, 6, 12), (0, 7, 10), (1, 2, 10), (1, 4, 12), (1, 6, 7), (1, 9, 11), (2, 5, 12), (2, 6, 11), (2, 7, 8), (3, 4, 5), (3, 6, 8), (3, 7, 12), (3, 9, 10), (4, 6, 10), (4, 7, 9), (4, 8, 11), (5, 6, 9), (5, 7, 11), (5, 8, 10), (8, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 4, [.param 8 0 1 true, .param 11 4 8 false, .meet 9 0 2 1 11, .meet 12 1 4 8 9, .meet 6 0 12 2 11, .meet 7 1 6 2 8, .meet 10 0 7 1 2, .meet 3 0 11 6 8, .meet 5 2 12 3 4]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 3), (TTree.node (TTree.leaf (-1) 2 0 0) (TTree.leaf (-1) 3 0 0))⟩, ⟨(TTree.node (TTree.leaf (3) 1 0 0) (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (2) 0 1 0))), (7, 11, 12), (TTree.node (TTree.leaf (1) 1 3 0) (TTree.leaf (1) 2 3 0))⟩]
  border := [(3, 7, 12), (3, 9, 10), (4, 6, 10), (4, 7, 9), (5, 6, 9), (5, 7, 11), (5, 8, 10), (10, 11, 12)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (2) 2 0 1)) (TTree.node (TTree.leaf (1) 3 0 1) (TTree.leaf (1) 0 0 2))) (TTree.node (TTree.node (TTree.leaf (-6) 1 0 2) (TTree.leaf (-3) 2 0 2)) (TTree.node (TTree.leaf (7) 1 1 2) (TTree.leaf (4) 2 1 2)))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-2) 2 0 1) (TTree.node (TTree.leaf (-1) 3 0 1) (TTree.leaf (-1) 1 1 1))) (TTree.node (TTree.leaf (-2) 2 1 1) (TTree.node (TTree.leaf (-1) 3 1 1) (TTree.leaf (7) 1 0 2)))) (TTree.node (TTree.node (TTree.leaf (3) 2 0 2) (TTree.node (TTree.leaf (3) 0 1 2) (TTree.leaf (-1) 1 1 2))) (TTree.node (TTree.leaf (-1) 2 1 2) (TTree.node (TTree.leaf (-7) 1 2 2) (TTree.leaf (-4) 2 2 2))))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (2) 1 0 1) (TTree.leaf (1) 2 0 1))) (TTree.node (TTree.node (TTree.leaf (-6) 0 0 2) (TTree.leaf (-3) 1 0 2)) (TTree.node (TTree.leaf (7) 0 1 2) (TTree.leaf (4) 1 1 2))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (3) 1 1 1)) (TTree.node (TTree.leaf (1) 2 1 1) (TTree.leaf (2) 0 2 1))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert106_ok : checkCert cert106 = true := by decide +kernel

end TL
