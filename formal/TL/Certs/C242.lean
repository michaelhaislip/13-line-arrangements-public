import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert242 : Cert where
  bl := [(0, 5, 9), (0, 6, 10), (0, 7, 11), (0, 8, 12), (1, 3, 9), (1, 4, 11), (1, 5, 7), (1, 6, 8), (1, 10, 12), (2, 3, 10), (2, 4, 12), (2, 5, 6), (2, 7, 8), (2, 9, 11), (3, 5, 12), (3, 6, 7), (3, 8, 11), (4, 5, 8), (4, 6, 9), (4, 7, 10), (5, 10, 11), (6, 11, 12), (7, 9, 12), (8, 9, 10)]
  plan := ⟨0, 1, 3, 5, [.meet 9 0 5 1 3, .param 12 3 5 true, .meet 7 1 5 9 12, .param 6 3 7 false, .meet 8 0 12 1 6, .meet 10 0 6 1 12, .meet 11 0 7 3 8, .meet 2 3 10 5 6, .meet 4 1 11 2 12]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (-1) 2 0 0) (TTree.leaf (-1) 2 1 0)) (TTree.node (TTree.leaf (1) 2 2 0) (TTree.node (TTree.leaf (-1) 0 3 0) (TTree.leaf (-2) 1 3 0)))), (7, 8, 10), (TTree.leaf (-1) 0 0 0)⟩]
  border := [(2, 7, 8), (2, 9, 11), (4, 5, 8), (4, 6, 9), (4, 7, 10), (5, 10, 11), (6, 11, 12), (8, 9, 10)]
  ident0 := ⟨0, 1, [(TTree.leaf (1) 0 0 1), (TTree.leaf (-1) 0 0 1), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.node (TTree.leaf (-1) 1 0 1) (TTree.leaf (5) 0 1 1))), (TTree.node (TTree.leaf (2) 0 0 1) (TTree.leaf (2) 1 0 1)), (TTree.node (TTree.node (TTree.leaf (-3) 1 0 1) (TTree.leaf (2) 0 1 1)) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (-4) 0 2 1)))], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert242_ok : checkCert cert242 = true := by decide +kernel

end TL
