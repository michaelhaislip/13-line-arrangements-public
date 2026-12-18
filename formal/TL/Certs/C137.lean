import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert137 : Cert where
  bl := [(0, 1, 11), (0, 2, 9), (0, 4, 12), (0, 6, 7), (0, 8, 10), (1, 3, 6), (1, 5, 7), (1, 8, 12), (1, 9, 10), (2, 3, 8), (2, 4, 11), (2, 6, 10), (2, 7, 12), (3, 5, 12), (3, 7, 10), (3, 9, 11), (4, 5, 10), (4, 6, 8), (4, 7, 9), (5, 6, 11), (5, 8, 9), (6, 9, 12), (7, 8, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 7 0 6 true, .param 9 0 2 false, .meet 10 1 9 2 6, .meet 12 2 7 6 9, .meet 3 1 6 7 10, .meet 4 0 12 7 9, .meet 5 1 7 3 12, .meet 8 0 10 1 12, .meet 11 0 1 2 4]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 2, 4), (TTree.leaf (1) 0 0 0)⟩, ⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (4) 1 0 0)) (TTree.node (TTree.leaf (-5) 2 0 0) (TTree.leaf (2) 3 0 0))) (TTree.node (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.leaf (2) 1 1 0)) (TTree.node (TTree.leaf (-2) 2 1 0) (TTree.leaf (-2) 1 2 0)))), (5, 10, 11), (TTree.leaf (1) 1 2 0)⟩]
  border := [(2, 3, 8), (3, 9, 11), (4, 5, 10), (4, 6, 8), (5, 6, 11), (5, 8, 9), (7, 8, 11), (10, 11, 12)]
  ident0 := ⟨0, 6, [(TTree.node (TTree.leaf (6) 0 0 1) (TTree.node (TTree.leaf (124) 1 0 1) (TTree.leaf (92) 0 1 1))), (TTree.node (TTree.leaf (-17) 0 0 1) (TTree.node (TTree.leaf (-62) 1 0 1) (TTree.leaf (-46) 0 1 1))), TTree.nil, (TTree.node (TTree.leaf (-69) 0 0 1) (TTree.leaf (33) 0 1 1)), TTree.nil, TTree.nil, (TTree.node (TTree.leaf (-119) 0 0 1) (TTree.node (TTree.leaf (198) 1 0 1) (TTree.leaf (158) 0 1 1))), (TTree.node (TTree.leaf (34) 0 0 1) (TTree.node (TTree.leaf (-198) 1 0 1) (TTree.leaf (-125) 0 1 1)))], (TTree.leaf (6) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.leaf (1) 0 0 1), TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 1 1)), TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1)], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 2 0 1) (TTree.leaf (2) 3 0 1)) (TTree.node (TTree.leaf (-1) 4 0 1) (TTree.leaf (1) 3 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 1 2 1) (TTree.leaf (2) 2 2 1)) (TTree.node (TTree.leaf (-1) 3 2 1) (TTree.node (TTree.leaf (1) 1 3 1) (TTree.leaf (-1) 2 3 1)))))⟩, ⟨3, 1, [(TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (2) 1 0 1)), (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (2) 1 0 1)), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (2) 1 0 1)), (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 0 1))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.leaf (-2) 2 0 1) (TTree.node (TTree.leaf (2) 3 0 1) (TTree.leaf (-2) 2 1 1))) (TTree.node (TTree.leaf (1) 3 1 1) (TTree.node (TTree.leaf (2) 4 1 1) (TTree.leaf (1) 2 2 1))))⟩]
  allowed := []

theorem cert137_ok : checkCert cert137 = true := by decide +kernel

end TL
