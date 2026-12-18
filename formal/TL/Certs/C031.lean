import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert31 : Cert where
  bl := [(0, 3, 11), (0, 4, 7), (0, 5, 10), (0, 6, 12), (0, 8, 9), (1, 3, 10), (1, 4, 12), (1, 5, 8), (1, 6, 11), (1, 7, 9), (2, 3, 9), (2, 4, 11), (2, 5, 12), (2, 6, 10), (2, 7, 8), (3, 6, 7), (3, 8, 12), (4, 6, 8), (4, 9, 10), (5, 6, 9), (5, 7, 11), (7, 10, 12), (8, 10, 11), (9, 11, 12)]
  plan := ⟨0, 1, 3, 6, [.meet 11 0 3 1 6, .param 7 3 6 true, .param 5 7 11 false, .meet 9 1 7 5 6, .meet 10 0 5 1 3, .meet 12 0 6 7 10, .meet 2 3 9 5 12, .meet 4 0 7 1 12, .meet 8 0 9 1 5]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 2), (TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (2) 1 1 0)) (TTree.node (TTree.leaf (-1) 3 1 0) (TTree.node (TTree.leaf (1) 2 2 0) (TTree.leaf (-1) 3 2 0))))⟩]
  border := [(2, 4, 11), (2, 6, 10), (2, 7, 8), (3, 8, 12), (4, 6, 8), (4, 9, 10), (8, 10, 11), (9, 11, 12)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (-2) 0 0 1) (TTree.leaf (2) 1 0 1)), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (-1) 1 0 1)) (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (-2) 1 1 1))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 1 0 1) (TTree.leaf (1) 2 0 1)) (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.leaf (-1) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (2) 2 1 1) (TTree.leaf (1) 2 0 2)) (TTree.node (TTree.leaf (-2) 0 1 2) (TTree.leaf (2) 2 1 2))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 4 1 1)) (TTree.node (TTree.leaf (-2) 2 2 1) (TTree.leaf (2) 4 2 1))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert31_ok : checkCert cert31 = true := by decide +kernel

end TL
