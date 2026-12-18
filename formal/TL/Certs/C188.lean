import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert188 : Cert where
  bl := [(0, 1, 12), (0, 2, 11), (0, 5, 6), (0, 7, 10), (0, 8, 9), (1, 3, 9), (1, 4, 11), (1, 6, 7), (1, 8, 10), (2, 3, 12), (2, 5, 7), (2, 6, 8), (2, 9, 10), (3, 4, 8), (3, 6, 10), (3, 7, 11), (4, 5, 10), (4, 6, 12), (4, 7, 9), (5, 8, 11), (5, 9, 12), (6, 9, 11), (7, 8, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 5, [.param 11 0 2 true, .param 8 5 11 false, .meet 6 0 5 2 8, .meet 7 1 6 2 5, .meet 9 0 8 6 11, .meet 10 0 7 1 8, .meet 12 0 1 5 9, .meet 3 1 9 2 12, .meet 4 1 11 3 8]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 3), (TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 2 0 0)) (TTree.node (TTree.leaf (-2) 1 1 0) (TTree.leaf (-2) 2 1 0)))⟩]
  border := [(2, 9, 10), (3, 6, 10), (3, 7, 11), (4, 5, 10), (4, 6, 12), (4, 7, 9), (7, 8, 12), (10, 11, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.leaf (-2) 0 1 1) (TTree.node (TTree.leaf (4) 0 2 1) (TTree.leaf (2) 0 0 2))) (TTree.node (TTree.node (TTree.leaf (-4) 0 1 2) (TTree.leaf (4) 0 2 2)) (TTree.node (TTree.leaf (1) 0 0 3) (TTree.leaf (-2) 0 1 3)))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (2) 0 0 1) (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (-4) 0 2 1))) (TTree.node (TTree.node (TTree.leaf (4) 0 1 2) (TTree.leaf (-4) 0 2 2)) (TTree.node (TTree.leaf (-1) 0 0 3) (TTree.leaf (2) 0 1 3)))), (TTree.node (TTree.node (TTree.leaf (-2) 0 0 1) (TTree.leaf (8) 0 2 1)) (TTree.node (TTree.leaf (-4) 0 1 2) (TTree.node (TTree.leaf (8) 0 2 2) (TTree.leaf (-4) 0 1 3))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 1 0 1)) (TTree.node (TTree.leaf (2) 2 0 1) (TTree.node (TTree.leaf (2) 1 1 1) (TTree.leaf (1) 2 0 2)))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert188_ok : checkCert cert188 = true := by decide +kernel

end TL
