import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert234 : Cert where
  bl := [(0, 5, 9), (0, 6, 10), (0, 7, 8), (0, 11, 12), (1, 2, 10), (1, 3, 9), (1, 5, 12), (1, 6, 8), (1, 7, 11), (2, 4, 11), (2, 5, 7), (2, 6, 12), (2, 8, 9), (3, 4, 12), (3, 5, 6), (3, 7, 10), (3, 8, 11), (4, 5, 8), (4, 6, 7), (4, 9, 10), (5, 10, 11), (6, 9, 11), (7, 9, 12), (8, 10, 12)]
  plan := ⟨0, 1, 2, 6, [.meet 10 0 6 1 2, .param 8 1 6 true, .meet 12 2 6 8 10, .param 5 1 12 false, .meet 7 0 8 2 5, .meet 9 0 5 2 8, .meet 11 0 12 1 7, .meet 3 1 9 5 6, .meet 4 2 11 3 12]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (1) 2 1 0)) (TTree.node (TTree.leaf (-2) 0 2 0) (TTree.node (TTree.leaf (-1) 1 2 0) (TTree.leaf (-1) 0 3 0)))), (7, 9, 10), (TTree.leaf (-1) 0 0 0)⟩]
  border := [(3, 7, 10), (3, 8, 11), (4, 5, 8), (4, 6, 7), (4, 9, 10), (5, 10, 11), (6, 9, 11), (7, 9, 12)]
  ident0 := ⟨0, 2, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (2) 0 0 1) (TTree.node (TTree.leaf (-19) 1 0 1) (TTree.leaf (6) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (-20) 1 1 1) (TTree.leaf (-5) 0 2 1)) (TTree.node (TTree.leaf (20) 1 2 1) (TTree.leaf (-30) 0 3 1)))), (TTree.node (TTree.leaf (4) 0 0 1) (TTree.node (TTree.leaf (-15) 0 1 1) (TTree.leaf (30) 0 2 1))), (TTree.node (TTree.leaf (23) 0 0 1) (TTree.node (TTree.leaf (-35) 0 1 1) (TTree.leaf (10) 0 2 1)))], (TTree.leaf (2) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 1 1)) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 1 2 1))), (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 1 1 1)), (TTree.node (TTree.leaf (1) 1 0 1) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (1) 1 1 1)))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.leaf (-1) 2 1 1) (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (1) 1 2 1))) (TTree.node (TTree.leaf (1) 0 3 1) (TTree.node (TTree.leaf (1) 2 3 1) (TTree.leaf (1) 1 5 1))))⟩]
  allowed := []

theorem cert234_ok : checkCert cert234 = true := by decide +kernel

end TL
