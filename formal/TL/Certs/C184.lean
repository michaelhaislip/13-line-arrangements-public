import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert184 : Cert where
  bl := [(0, 1, 12), (0, 2, 11), (0, 4, 7), (0, 6, 10), (0, 8, 9), (1, 2, 10), (1, 3, 9), (1, 6, 11), (1, 7, 8), (2, 5, 8), (2, 6, 12), (2, 7, 9), (3, 4, 10), (3, 5, 11), (3, 6, 7), (3, 8, 12), (4, 5, 12), (4, 6, 8), (4, 9, 11), (5, 6, 9), (5, 7, 10), (7, 11, 12), (8, 10, 11), (9, 10, 12)]
  plan := ⟨0, 1, 2, 5, [.param 10 1 2 true, .param 7 5 10 false, .meet 8 1 7 2 5, .meet 9 0 8 2 7, .meet 11 0 2 8 10, .meet 12 0 1 7 11, .meet 3 1 9 5 11, .meet 4 0 7 3 10, .meet 6 0 10 1 11]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 2, 6), (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (1) 1 1 0)))⟩, ⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 4 0 0) (TTree.leaf (1) 4 1 0)) (TTree.node (TTree.leaf (-2) 2 2 0) (TTree.leaf (-1) 3 2 0))) (TTree.node (TTree.node (TTree.leaf (1) 2 3 0) (TTree.leaf (1) 3 3 0)) (TTree.node (TTree.leaf (1) 0 4 0) (TTree.node (TTree.leaf (2) 1 4 0) (TTree.leaf (1) 2 4 0))))), (4, 8, 12), (TTree.node (TTree.leaf (-1) 1 1 0) (TTree.leaf (-1) 2 1 0))⟩]
  border := [(2, 6, 12), (3, 6, 7), (3, 8, 12), (4, 5, 12), (4, 6, 8), (4, 9, 11), (5, 6, 9)]
  ident0 := ⟨0, 21, [(TTree.node (TTree.node (TTree.leaf (14) 1 0 1) (TTree.node (TTree.leaf (-14) 0 1 1) (TTree.leaf (-33) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (-7) 2 1 1) (TTree.leaf (17) 0 2 1)) (TTree.node (TTree.leaf (19) 1 2 1) (TTree.leaf (10) 2 2 1)))), (TTree.node (TTree.leaf (35) 0 0 1) (TTree.leaf (-8) 0 1 1)), (TTree.node (TTree.leaf (14) 0 0 1) (TTree.leaf (-20) 0 1 1)), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (7) 2 0 1) (TTree.leaf (14) 3 0 1)) (TTree.node (TTree.leaf (42) 1 1 1) (TTree.leaf (-3) 2 1 1))) (TTree.node (TTree.node (TTree.leaf (-20) 3 1 1) (TTree.leaf (21) 0 2 1)) (TTree.node (TTree.leaf (3) 1 2 1) (TTree.leaf (-10) 2 2 1))))], (TTree.leaf (21) 0 0 0), TTree.nil⟩
  idents := [⟨3, 1, [(TTree.node (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (1) 1 1 1)) (TTree.node (TTree.leaf (1) 2 1 1) (TTree.node (TTree.leaf (2) 0 2 1) (TTree.leaf (1) 2 2 1)))), TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 1 1)), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (2) 2 0 1) (TTree.node (TTree.leaf (1) 3 0 1) (TTree.leaf (2) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 2 1 1) (TTree.leaf (1) 3 1 1)) (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (2) 2 2 1))))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (-3) 3 2 1) (TTree.node (TTree.leaf (-2) 4 2 1) (TTree.leaf (-1) 5 2 1))) (TTree.node (TTree.node (TTree.leaf (1) 3 3 1) (TTree.leaf (1) 4 3 1)) (TTree.node (TTree.leaf (1) 1 4 1) (TTree.leaf (3) 2 4 1)))) (TTree.node (TTree.node (TTree.leaf (2) 3 4 1) (TTree.node (TTree.leaf (1) 4 4 1) (TTree.leaf (1) 5 4 1))) (TTree.node (TTree.node (TTree.leaf (1) 1 5 1) (TTree.leaf (2) 2 5 1)) (TTree.node (TTree.leaf (2) 3 5 1) (TTree.leaf (1) 4 5 1)))))⟩]
  allowed := [7]

theorem cert184_ok : checkCert cert184 = true := by decide +kernel

end TL
