import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert206 : Cert where
  bl := [(0, 2, 8), (0, 3, 10), (0, 4, 9), (0, 6, 12), (0, 7, 11), (1, 2, 12), (1, 3, 7), (1, 5, 10), (1, 6, 11), (1, 8, 9), (2, 5, 11), (2, 6, 10), (2, 7, 9), (3, 4, 11), (3, 6, 8), (3, 9, 12), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.meet 12 0 6 1 2, .param 8 0 2 true, .meet 11 1 6 8 12, .param 3 6 8 false, .meet 7 0 11 1 3, .meet 9 1 8 2 7, .meet 10 0 3 2 6, .meet 4 0 9 3 11, .meet 5 1 10 2 11]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 2 0 0)) (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.leaf (-2) 1 1 0))), (7, 8, 10), (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (1) 0 1 0))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (-2) 2 0 0)) (TTree.node (TTree.leaf (1) 1 1 0) (TTree.node (TTree.leaf (1) 2 1 0) (TTree.leaf (1) 0 2 0)))), (9, 10, 12), (TTree.leaf (-1) 0 1 0)⟩]
  border := [(3, 9, 12), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (7, 10, 12), (9, 10, 11)]
  ident0 := ⟨0, 4, [(TTree.node (TTree.leaf (9) 0 0 1) (TTree.node (TTree.leaf (14) 1 0 1) (TTree.leaf (-20) 0 1 1))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (7) 1 0 1) (TTree.leaf (-10) 0 1 1)), (TTree.node (TTree.leaf (9) 0 0 1) (TTree.node (TTree.leaf (7) 1 0 1) (TTree.leaf (-12) 0 1 1))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-4) 1 0 1) (TTree.leaf (-8) 2 0 1)) (TTree.node (TTree.leaf (-14) 0 1 1) (TTree.leaf (-9) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (4) 2 1 1) (TTree.leaf (18) 0 2 1)) (TTree.node (TTree.leaf (3) 1 2 1) (TTree.leaf (-10) 0 3 1)))), TTree.nil], (TTree.leaf (4) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.leaf (1) 0 0 1), TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1), (TTree.node (TTree.leaf (1) 0 1 1) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 0 2 1))), (TTree.node (TTree.node (TTree.leaf (1) 1 0 1) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 2 1 1))) (TTree.node (TTree.leaf (1) 0 2 1) (TTree.node (TTree.leaf (1) 1 2 1) (TTree.leaf (1) 0 3 1)))), TTree.nil], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 2 0 1) (TTree.node (TTree.leaf (2) 3 0 1) (TTree.leaf (1) 4 0 1))) (TTree.node (TTree.node (TTree.leaf (-2) 2 1 1) (TTree.leaf (-2) 3 1 1)) (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (1) 1 2 1)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (2) 2 2 1) (TTree.leaf (1) 3 2 1)) (TTree.node (TTree.leaf (-1) 0 3 1) (TTree.leaf (-1) 1 3 1))) (TTree.node (TTree.node (TTree.leaf (-2) 2 3 1) (TTree.leaf (-1) 1 4 1)) (TTree.node (TTree.leaf (1) 2 4 1) (TTree.leaf (1) 1 5 1)))))⟩]
  allowed := []

theorem cert206_ok : checkCert cert206 = true := by decide +kernel

end TL
