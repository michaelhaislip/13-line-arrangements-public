import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert124 : Cert where
  bl := [(0, 1, 10), (0, 2, 8), (0, 4, 9), (0, 6, 11), (0, 7, 12), (1, 3, 7), (1, 4, 11), (1, 6, 12), (1, 8, 9), (2, 3, 12), (2, 5, 11), (2, 6, 10), (2, 7, 9), (3, 5, 10), (3, 6, 8), (3, 9, 11), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (7, 10, 11), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 6, [.meet 10 0 1 2 6, .param 11 0 6 true, .param 4 1 11 false, .meet 7 4 6 10 11, .meet 8 0 2 4 10, .meet 9 0 4 1 8, .meet 12 0 7 1 6, .meet 3 1 7 2 12, .meet 5 2 11 3 10]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (1) 2 0 0) (TTree.node (TTree.leaf (3) 3 0 0) (TTree.leaf (2) 4 0 0))) (TTree.node (TTree.leaf (-2) 1 1 0) (TTree.node (TTree.leaf (-7) 2 1 0) (TTree.leaf (-6) 3 1 0)))) (TTree.node (TTree.node (TTree.leaf (1) 0 2 0) (TTree.node (TTree.leaf (5) 1 2 0) (TTree.leaf (5) 2 2 0))) (TTree.node (TTree.leaf (-1) 3 2 0) (TTree.node (TTree.leaf (-1) 0 3 0) (TTree.leaf (-2) 1 3 0))))), (5, 9, 12), (TTree.leaf (-1) 0 2 0)⟩]
  border := [(2, 7, 9), (3, 6, 8), (3, 9, 11), (4, 5, 12), (5, 6, 9), (5, 7, 8), (8, 11, 12), (9, 10, 12)]
  ident0 := ⟨0, 2, [(TTree.node (TTree.node (TTree.leaf (5) 0 0 1) (TTree.leaf (15) 1 0 1)) (TTree.node (TTree.leaf (-8) 0 1 1) (TTree.node (TTree.leaf (-3) 0 2 1) (TTree.leaf (-1) 0 3 1)))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (-10) 0 0 1) (TTree.leaf (-15) 1 0 1)) (TTree.node (TTree.leaf (11) 0 1 1) (TTree.node (TTree.leaf (5) 0 2 1) (TTree.leaf (1) 0 3 1)))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-5) 0 0 1) (TTree.leaf (-13) 1 0 1)) (TTree.node (TTree.leaf (2) 2 0 1) (TTree.leaf (11) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (-4) 1 1 1) (TTree.leaf (5) 0 2 1)) (TTree.node (TTree.leaf (-1) 1 2 1) (TTree.leaf (1) 0 3 1))))], (TTree.leaf (2) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.leaf (1) 4 0 1), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 3 0 1) (TTree.leaf (1) 4 0 1)), (TTree.node (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 2 0 1)) (TTree.node (TTree.leaf (1) 4 0 1) (TTree.leaf (1) 0 1 1)))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 5 0 1) (TTree.node (TTree.leaf (2) 6 0 1) (TTree.leaf (1) 1 1 1))) (TTree.node (TTree.leaf (3) 2 1 1) (TTree.node (TTree.leaf (2) 3 1 1) (TTree.leaf (-1) 4 1 1)))) (TTree.node (TTree.node (TTree.leaf (-3) 5 1 1) (TTree.node (TTree.leaf (-1) 6 1 1) (TTree.leaf (-1) 0 2 1))) (TTree.node (TTree.node (TTree.leaf (-3) 1 2 1) (TTree.leaf (-2) 2 2 1)) (TTree.node (TTree.leaf (1) 0 3 1) (TTree.leaf (1) 1 3 1)))))⟩]
  allowed := []

theorem cert124_ok : checkCert cert124 = true := by decide +kernel

end TL
