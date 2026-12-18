import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert166 : Cert where
  bl := [(0, 1, 12), (0, 2, 8), (0, 4, 10), (0, 6, 11), (0, 7, 9), (1, 2, 9), (1, 3, 11), (1, 6, 8), (1, 7, 10), (2, 5, 12), (2, 6, 10), (2, 7, 11), (3, 4, 5), (3, 6, 12), (3, 7, 8), (3, 9, 10), (4, 6, 9), (4, 7, 12), (4, 8, 11), (5, 6, 7), (5, 8, 10), (5, 9, 11), (8, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 5, [.meet 12 0 1 2 5, .param 8 0 2 true, .meet 9 1 2 8 12, .param 6 1 8 false, .meet 7 0 9 5 6, .meet 10 1 7 2 6, .meet 11 0 6 2 7, .meet 3 1 11 6 12, .meet 4 0 10 3 5]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (-1) 1 1 0)) (TTree.node (TTree.leaf (-1) 0 2 0) (TTree.node (TTree.leaf (2) 0 3 0) (TTree.leaf (-1) 1 3 0)))), (8, 10, 11), (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (1) 1 1 0))⟩]
  border := [(3, 7, 8), (3, 9, 10), (4, 6, 9), (4, 7, 12), (4, 8, 11), (5, 8, 10), (5, 9, 11), (10, 11, 12)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (2) 1 2 2) (TTree.leaf (-2) 2 2 2)) (TTree.node (TTree.leaf (-2) 0 3 2) (TTree.leaf (2) 1 3 2))), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (-2) 2 1 2)) (TTree.node (TTree.leaf (2) 1 2 2) (TTree.node (TTree.leaf (2) 2 2 2) (TTree.leaf (-2) 1 3 2)))), (TTree.node (TTree.leaf (-2) 1 1 2) (TTree.leaf (2) 0 2 2))], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-2) 2 1 1) (TTree.leaf (2) 0 3 1))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert166_ok : checkCert cert166 = true := by decide +kernel

end TL
