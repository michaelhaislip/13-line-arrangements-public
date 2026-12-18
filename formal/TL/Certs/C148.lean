import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert148 : Cert where
  bl := [(0, 1, 11), (0, 2, 12), (0, 5, 6), (0, 7, 9), (0, 8, 10), (1, 2, 9), (1, 4, 12), (1, 6, 8), (1, 7, 10), (2, 3, 8), (2, 6, 10), (2, 7, 11), (3, 4, 11), (3, 5, 7), (3, 6, 12), (3, 9, 10), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 8, 11), (5, 9, 12), (6, 9, 11), (7, 8, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 9 1 2 true, .meet 11 0 1 6 9, .meet 7 0 9 2 11, .meet 10 1 7 2 6, .meet 12 0 2 10 11, .meet 3 6 12 9 10, .meet 4 1 12 3 11, .meet 5 0 6 3 7, .meet 8 0 10 1 6]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 3), (TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (3) 0 1 0)) (TTree.node (TTree.leaf (-3) 0 2 0) (TTree.leaf (2) 0 3 0)))⟩]
  border := [(2, 3, 8), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 8, 11), (5, 9, 12), (7, 8, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.leaf (161) 0 0 0) (TTree.leaf (105) 0 1 0)) (TTree.node (TTree.leaf (-63) 0 2 0) (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (-252) 0 1 1)))), TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 0), TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (248) 0 0 0) (TTree.node (TTree.leaf (76) 0 1 0) (TTree.leaf (-65) 0 2 0))) (TTree.node (TTree.leaf (2) 0 3 0) (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (-252) 0 1 1))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (248) 0 1 0)) (TTree.node (TTree.leaf (-1004) 0 2 0) (TTree.node (TTree.leaf (1007) 0 3 0) (TTree.leaf (-252) 0 4 0)))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert148_ok : checkCert cert148 = true := by decide +kernel

end TL
