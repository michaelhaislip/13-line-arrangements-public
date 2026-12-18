import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert219 : Cert where
  bl := [(0, 3, 8), (0, 4, 11), (0, 5, 10), (0, 6, 12), (0, 7, 9), (1, 2, 12), (1, 3, 10), (1, 5, 7), (1, 6, 11), (1, 8, 9), (2, 4, 9), (2, 5, 11), (2, 6, 10), (2, 7, 8), (3, 4, 12), (3, 6, 9), (3, 7, 11), (4, 6, 7), (4, 8, 10), (5, 6, 8), (5, 9, 12), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.meet 12 0 6 1 2, .param 11 1 6 true, .param 8 11 12 false, .meet 5 2 11 6 8, .meet 7 1 5 2 8, .meet 9 0 7 1 8, .meet 10 0 5 2 6, .meet 3 0 8 1 10, .meet 4 0 11 2 9]⟩
  forced := none
  factors := []
  border := [(3, 4, 12), (3, 6, 9), (3, 7, 11), (4, 6, 7), (4, 8, 10), (5, 9, 12), (7, 10, 12), (9, 10, 11)]
  ident0 := ⟨0, 2, [TTree.nil, (TTree.leaf (3) 0 0 0), (TTree.node (TTree.node (TTree.leaf (-4) 0 0 0) (TTree.leaf (6) 1 0 0)) (TTree.node (TTree.leaf (-3) 0 1 0) (TTree.node (TTree.leaf (-3) 1 1 0) (TTree.leaf (-2) 1 2 0)))), (TTree.node (TTree.leaf (3) 0 1 0) (TTree.leaf (2) 0 2 0)), (TTree.leaf (-3) 0 0 0), (TTree.node (TTree.node (TTree.leaf (-1) 0 2 0) (TTree.leaf (3) 1 2 0)) (TTree.node (TTree.leaf (-3) 2 2 0) (TTree.node (TTree.leaf (-2) 0 3 0) (TTree.leaf (-2) 1 4 0)))), (TTree.node (TTree.leaf (2) 0 0 0) (TTree.node (TTree.leaf (4) 0 1 0) (TTree.leaf (2) 0 2 0))), (TTree.node (TTree.node (TTree.leaf (-5) 0 0 0) (TTree.leaf (6) 1 0 0)) (TTree.node (TTree.leaf (-3) 0 1 0) (TTree.node (TTree.leaf (-3) 1 1 0) (TTree.leaf (-2) 1 2 0))))], TTree.nil, TTree.nil⟩
  idents := [⟨2, 1, [TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 0), TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 1 2 0)), (TTree.leaf (1) 1 0 0), (TTree.leaf (1) 0 0 0)], TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 1 1 0)) (TTree.node (TTree.leaf (2) 2 1 0) (TTree.leaf (2) 2 2 0))) (TTree.node (TTree.node (TTree.leaf (1) 3 2 0) (TTree.leaf (1) 2 3 0)) (TTree.node (TTree.leaf (2) 3 3 0) (TTree.node (TTree.leaf (1) 3 4 0) (TTree.leaf (1) 4 4 0)))))⟩]
  allowed := []

theorem cert219_ok : checkCert cert219 = true := by decide +kernel

end TL
