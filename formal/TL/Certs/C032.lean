import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert32 : Cert where
  bl := [(0, 1, 3), (0, 5, 11), (0, 6, 8), (0, 7, 12), (0, 9, 10), (1, 2, 10), (1, 6, 12), (1, 7, 9), (1, 8, 11), (2, 4, 5), (2, 6, 9), (2, 7, 11), (2, 8, 12), (3, 4, 12), (3, 6, 7), (3, 8, 10), (3, 9, 11), (4, 6, 11), (4, 7, 10), (4, 8, 9), (5, 6, 10), (5, 7, 8), (5, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 9 2 6 true, .meet 10 0 9 1 2, .param 12 1 6 false, .meet 5 6 10 9 12, .meet 7 0 12 1 9, .meet 8 0 6 2 12, .meet 11 0 5 1 8, .meet 3 0 1 6 7, .meet 4 2 5 3 12]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (2) 1 1 0)) (TTree.node (TTree.leaf (1) 0 2 0) (TTree.node (TTree.leaf (3) 1 2 0) (TTree.leaf (1) 1 3 0)))), (7, 10, 11), (TTree.node (TTree.leaf (1) 1 0 0) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (1) 1 1 0)))⟩]
  border := [(2, 7, 11), (3, 8, 10), (3, 9, 11), (4, 6, 11), (4, 7, 10), (4, 8, 9), (5, 7, 8), (10, 11, 12)]
  ident0 := ⟨0, 2, [(TTree.node (TTree.leaf (5) 1 0 1) (TTree.leaf (5) 0 1 1)), (TTree.node (TTree.node (TTree.leaf (-2) 0 0 1) (TTree.node (TTree.leaf (-8) 1 0 1) (TTree.leaf (-15) 2 0 1))) (TTree.node (TTree.node (TTree.leaf (-8) 0 1 1) (TTree.leaf (-13) 1 1 1)) (TTree.node (TTree.leaf (-8) 2 1 1) (TTree.leaf (-3) 1 2 1)))), (TTree.leaf (3) 0 0 1), TTree.nil, TTree.nil, (TTree.leaf (-2) 0 0 1), (TTree.leaf (-8) 0 0 1), (TTree.node (TTree.leaf (-8) 0 0 1) (TTree.node (TTree.leaf (-10) 1 0 1) (TTree.leaf (2) 0 1 1)))], (TTree.leaf (2) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.node (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 0 1 1)) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 0 2 1))), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 2 1 1) (TTree.leaf (1) 0 2 1)) (TTree.node (TTree.leaf (1) 1 2 1) (TTree.leaf (1) 2 2 1)))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 1 1)), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 0 1)) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 0 2 1)))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 1 0 1) (TTree.node (TTree.leaf (1) 3 0 1) (TTree.leaf (-2) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (2) 3 1 1) (TTree.leaf (-1) 0 2 1)) (TTree.node (TTree.leaf (-5) 1 2 1) (TTree.leaf (-2) 2 2 1)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 3 1) (TTree.leaf (-5) 1 3 1)) (TTree.node (TTree.leaf (-4) 2 3 1) (TTree.leaf (-2) 3 3 1))) (TTree.node (TTree.node (TTree.leaf (-1) 0 4 1) (TTree.leaf (-4) 1 4 1)) (TTree.node (TTree.leaf (-3) 2 4 1) (TTree.leaf (-1) 3 4 1)))))⟩]
  allowed := []

theorem cert32_ok : checkCert cert32 = true := by decide +kernel

end TL
