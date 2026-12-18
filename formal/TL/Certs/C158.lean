import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert158 : Cert where
  bl := [(0, 1, 12), (0, 2, 7), (0, 4, 11), (0, 6, 9), (0, 8, 10), (1, 3, 6), (1, 5, 11), (1, 7, 8), (1, 9, 10), (2, 3, 12), (2, 4, 8), (2, 6, 10), (2, 9, 11), (3, 5, 9), (3, 7, 10), (3, 8, 11), (4, 5, 10), (4, 6, 12), (4, 7, 9), (5, 6, 8), (5, 7, 12), (6, 7, 11), (8, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 3 1 6 true, .meet 12 0 1 2 3, .param 9 0 6 false, .meet 10 1 9 2 6, .meet 11 2 9 10 12, .meet 4 0 11 6 12, .meet 5 1 11 3 9, .meet 7 0 2 3 10, .meet 8 0 10 1 7]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 5), (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.leaf (-1) 1 1 0)))⟩]
  border := [(2, 4, 8), (3, 8, 11), (4, 5, 10), (4, 7, 9), (5, 6, 8), (5, 7, 12), (6, 7, 11), (8, 9, 12)]
  ident0 := ⟨0, 1, [TTree.nil, (TTree.leaf (8) 0 0 0), (TTree.leaf (1) 0 0 0), (TTree.leaf (4) 0 0 0), (TTree.leaf (-1) 0 0 0), TTree.nil, (TTree.node (TTree.node (TTree.leaf (17) 0 0 0) (TTree.leaf (8) 1 0 0)) (TTree.node (TTree.leaf (-2) 2 0 0) (TTree.leaf (4) 0 0 1))), (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (34) 0 0 0) (TTree.leaf (-12) 1 0 0)) (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (-22) 0 1 0))) (TTree.node (TTree.node (TTree.leaf (-10) 1 1 0) (TTree.leaf (2) 2 1 0)) (TTree.node (TTree.leaf (5) 0 2 0) (TTree.leaf (1) 1 2 0)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 2 2 0) (TTree.leaf (-1) 3 2 0)) (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (-36) 1 0 1))) (TTree.node (TTree.node (TTree.leaf (8) 2 0 1) (TTree.leaf (-4) 0 1 1)) (TTree.node (TTree.leaf (8) 1 1 1) (TTree.node (TTree.leaf (-2) 2 1 1) (TTree.leaf (4) 0 2 1))))))], (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-34) 1 0 0)) (TTree.node (TTree.leaf (-64) 2 0 0) (TTree.node (TTree.leaf (16) 3 0 0) (TTree.leaf (9) 1 1 0)))) (TTree.node (TTree.node (TTree.leaf (-18) 2 1 0) (TTree.leaf (4) 3 1 0)) (TTree.node (TTree.leaf (8) 2 2 0) (TTree.node (TTree.leaf (-2) 3 2 0) (TTree.leaf (4) 1 3 0))))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert158_ok : checkCert cert158 = true := by decide +kernel

end TL
