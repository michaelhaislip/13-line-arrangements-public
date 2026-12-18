import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert78 : Cert where
  bl := [(0, 1, 7), (0, 4, 9), (0, 5, 11), (0, 6, 12), (0, 8, 10), (1, 3, 12), (1, 5, 10), (1, 6, 11), (1, 8, 9), (2, 3, 8), (2, 4, 11), (2, 5, 12), (2, 6, 10), (2, 7, 9), (3, 4, 10), (3, 6, 7), (3, 9, 11), (4, 6, 8), (4, 7, 12), (5, 6, 9), (5, 7, 8), (7, 10, 11), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 9, [.meet 7 0 1 2 9, .param 8 1 9 true, .param 5 7 8 false, .meet 10 0 8 1 5, .meet 11 0 5 7 10, .meet 12 2 5 8 11, .meet 3 1 12 2 8, .meet 4 0 9 2 11, .meet 6 0 12 1 11]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 3), (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (-2) 0 1 0)))⟩, ⟨(TTree.node (TTree.leaf (-2) 0 0 0) (TTree.node (TTree.leaf (2) 1 0 0) (TTree.leaf (-3) 0 1 0))), (5, 6, 7), (TTree.leaf (-1) 2 0 0)⟩]
  border := [(2, 6, 10), (3, 4, 10), (3, 6, 7), (3, 9, 11), (4, 6, 8), (4, 7, 12), (5, 6, 9), (9, 10, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.leaf (-4) 0 0 2) (TTree.leaf (8) 1 0 2)) (TTree.node (TTree.leaf (-4) 2 0 2) (TTree.node (TTree.leaf (-6) 0 1 2) (TTree.leaf (6) 1 1 2)))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (-4) 1 0 2) (TTree.node (TTree.leaf (4) 2 0 2) (TTree.leaf (-6) 1 1 2))), (TTree.node (TTree.leaf (4) 0 1 2) (TTree.node (TTree.leaf (-4) 1 1 2) (TTree.leaf (6) 0 2 2))), (TTree.node (TTree.node (TTree.leaf (-2) 0 0 2) (TTree.node (TTree.leaf (6) 1 0 2) (TTree.leaf (-4) 2 0 2))) (TTree.node (TTree.leaf (-11) 0 1 2) (TTree.node (TTree.leaf (14) 1 1 2) (TTree.leaf (-12) 0 2 2))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-2) 1 0 1)) (TTree.node (TTree.leaf (2) 2 0 1) (TTree.leaf (-3) 1 1 1))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert78_ok : checkCert cert78 = true := by decide +kernel

end TL
