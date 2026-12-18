import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert80 : Cert where
  bl := [(0, 1, 8), (0, 2, 7), (0, 3, 10), (0, 6, 11), (0, 9, 12), (1, 3, 12), (1, 5, 11), (1, 6, 10), (1, 7, 9), (2, 4, 11), (2, 5, 10), (2, 6, 12), (2, 8, 9), (3, 4, 9), (3, 6, 8), (3, 7, 11), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.param 8 0 1 true, .param 11 0 6 false, .meet 12 2 6 8 11, .meet 3 1 12 6 8, .meet 7 0 2 3 11, .meet 9 0 12 1 7, .meet 10 0 3 1 6, .meet 4 2 11 3 9, .meet 5 1 11 2 10]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 4), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 2 0 0)) (TTree.node (TTree.leaf (-2) 1 1 0) (TTree.leaf (-2) 2 1 0))) (TTree.node (TTree.node (TTree.leaf (1) 2 2 0) (TTree.leaf (-1) 0 3 0)) (TTree.node (TTree.leaf (1) 1 3 0) (TTree.node (TTree.leaf (2) 0 4 0) (TTree.leaf (-1) 0 5 0)))))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 2 0 0)) (TTree.node (TTree.leaf (-1) 0 2 0) (TTree.node (TTree.leaf (-1) 1 2 0) (TTree.leaf (1) 0 3 0)))), (5, 8, 9), (TTree.node (TTree.leaf (1) 1 1 0) (TTree.leaf (-1) 1 2 0))⟩]
  border := [(2, 8, 9), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (7, 10, 12), (9, 10, 11)]
  ident0 := ⟨0, 2, [(TTree.node (TTree.node (TTree.leaf (-2) 1 0 1) (TTree.node (TTree.leaf (-57) 2 0 1) (TTree.leaf (-29) 1 1 1))) (TTree.node (TTree.leaf (-10) 0 2 1) (TTree.node (TTree.leaf (18) 1 2 1) (TTree.leaf (8) 0 3 1)))), TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (57) 0 0 1), (TTree.node (TTree.node (TTree.leaf (-12) 0 0 1) (TTree.leaf (57) 1 0 1)) (TTree.node (TTree.leaf (6) 0 1 1) (TTree.leaf (8) 0 2 1))), (TTree.node (TTree.leaf (-13) 0 0 1) (TTree.leaf (-31) 0 1 1)), (TTree.node (TTree.leaf (-13) 0 0 1) (TTree.leaf (39) 0 1 1))], (TTree.leaf (2) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.node (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 0 2 1)) (TTree.node (TTree.leaf (1) 1 2 1) (TTree.leaf (1) 1 3 1))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 1 1), (TTree.leaf (1) 0 2 1), (TTree.leaf (1) 0 2 1)], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 2 0 1) (TTree.leaf (-1) 3 0 1)) (TTree.node (TTree.leaf (1) 2 1 1) (TTree.node (TTree.leaf (1) 3 1 1) (TTree.leaf (1) 1 3 1)))) (TTree.node (TTree.node (TTree.leaf (2) 2 3 1) (TTree.node (TTree.leaf (1) 3 3 1) (TTree.leaf (-1) 1 4 1))) (TTree.node (TTree.leaf (1) 2 4 1) (TTree.node (TTree.leaf (1) 3 4 1) (TTree.leaf (-2) 2 5 1)))))⟩]
  allowed := []

theorem cert80_ok : checkCert cert80 = true := by decide +kernel

end TL
