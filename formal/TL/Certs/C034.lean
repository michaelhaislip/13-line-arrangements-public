import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert34 : Cert where
  bl := [(0, 1, 3), (0, 5, 11), (0, 6, 12), (0, 7, 8), (0, 9, 10), (1, 2, 10), (1, 6, 7), (1, 8, 12), (1, 9, 11), (2, 4, 5), (2, 6, 9), (2, 7, 12), (2, 8, 11), (3, 4, 12), (3, 6, 11), (3, 7, 9), (3, 8, 10), (4, 6, 10), (4, 7, 11), (4, 8, 9), (5, 6, 8), (5, 7, 10), (5, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 3 0 1 true, .param 7 1 6 false, .meet 9 2 6 3 7, .meet 10 0 9 1 2, .meet 11 1 9 3 6, .meet 12 0 6 2 7, .meet 4 3 12 6 10, .meet 5 0 11 2 4, .meet 8 0 7 1 12]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (-2) 0 0 0) (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (3) 0 1 0))) (TTree.node (TTree.leaf (2) 1 1 0) (TTree.node (TTree.leaf (1) 2 1 0) (TTree.leaf (-1) 0 2 0)))), (8, 10, 11), (TTree.leaf (-1) 1 1 0)⟩]
  border := [(2, 8, 11), (3, 8, 10), (4, 7, 11), (4, 8, 9), (5, 6, 8), (5, 7, 10), (5, 9, 12), (10, 11, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.leaf (-1) 1 0 1) (TTree.leaf (4) 0 1 1)) (TTree.node (TTree.leaf (11) 1 1 1) (TTree.node (TTree.leaf (-6) 0 2 1) (TTree.leaf (-12) 1 2 1)))), (TTree.node (TTree.node (TTree.node (TTree.leaf (2) 0 0 1) (TTree.leaf (1) 1 0 1)) (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.leaf (-13) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (-1) 2 1 1) (TTree.leaf (24) 1 2 1)) (TTree.node (TTree.leaf (11) 2 2 1) (TTree.node (TTree.leaf (-18) 1 3 1) (TTree.leaf (-12) 2 3 1))))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (-14) 0 0 1) (TTree.leaf (12) 0 1 1))], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert34_ok : checkCert cert34 = true := by decide +kernel

end TL
