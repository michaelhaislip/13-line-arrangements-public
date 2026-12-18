import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert48 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 5, 10), (0, 6, 12), (0, 9, 11), (1, 3, 9), (1, 5, 12), (1, 6, 11), (1, 8, 10), (2, 3, 11), (2, 4, 12), (2, 6, 10), (2, 7, 9), (3, 4, 10), (3, 6, 8), (3, 7, 12), (4, 5, 11), (4, 6, 7), (4, 8, 9), (5, 6, 9), (5, 7, 8), (7, 10, 11), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 6, [.param 8 0 2 true, .meet 10 1 8 2 6, .param 3 6 8 false, .meet 11 1 6 2 3, .meet 12 0 6 8 11, .meet 4 2 12 3 10, .meet 5 0 10 1 12, .meet 7 0 1 3 12, .meet 9 0 11 1 3]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (-1) 2 0 0) (TTree.node (TTree.leaf (-2) 1 1 0) (TTree.leaf (-1) 0 2 0))) (TTree.node (TTree.node (TTree.leaf (2) 1 2 0) (TTree.leaf (1) 2 2 0)) (TTree.node (TTree.leaf (1) 0 3 0) (TTree.leaf (1) 1 3 0)))), (5, 7, 11), (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (-1) 1 1 0))⟩, ⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 2 0 0) (TTree.leaf (-1) 1 1 0)) (TTree.node (TTree.leaf (2) 1 2 0) (TTree.leaf (3) 2 2 0))) (TTree.node (TTree.node (TTree.leaf (1) 3 2 0) (TTree.leaf (1) 0 3 0)) (TTree.node (TTree.leaf (2) 1 3 0) (TTree.leaf (1) 2 3 0)))), (7, 9, 10), (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (1) 0 1 0))⟩]
  border := [(2, 7, 9), (4, 5, 11), (4, 6, 7), (4, 8, 9), (5, 6, 9), (5, 7, 8), (7, 10, 11), (9, 10, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (-1) 1 0 1)), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (-195) 1 0 1) (TTree.leaf (-132) 2 0 1)) (TTree.node (TTree.leaf (-30) 3 0 1) (TTree.leaf (-4) 4 0 1))) (TTree.node (TTree.node (TTree.leaf (-64) 0 1 1) (TTree.leaf (-61) 1 1 1)) (TTree.node (TTree.leaf (-16) 2 1 1) (TTree.leaf (-2) 3 1 1)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (-27) 0 2 1) (TTree.leaf (-39) 1 2 1)) (TTree.node (TTree.leaf (-10) 2 2 1) (TTree.leaf (-1) 3 2 1))) (TTree.node (TTree.node (TTree.leaf (-18) 0 3 1) (TTree.leaf (-13) 1 3 1)) (TTree.node (TTree.leaf (-2) 2 3 1) (TTree.node (TTree.leaf (-1) 0 4 1) (TTree.leaf (-1) 1 4 1)))))), (TTree.node (TTree.node (TTree.leaf (-69) 0 0 1) (TTree.leaf (-58) 1 0 1)) (TTree.node (TTree.leaf (-14) 2 0 1) (TTree.leaf (-2) 3 0 1))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-132) 0 0 1) (TTree.node (TTree.leaf (-252) 1 0 1) (TTree.leaf (-145) 2 0 1))) (TTree.node (TTree.leaf (-32) 3 0 1) (TTree.node (TTree.leaf (-4) 4 0 1) (TTree.leaf (-90) 0 1 1)))) (TTree.node (TTree.node (TTree.leaf (-58) 1 1 1) (TTree.node (TTree.leaf (-14) 2 1 1) (TTree.leaf (-2) 3 1 1))) (TTree.node (TTree.leaf (11) 0 2 1) (TTree.node (TTree.leaf (2) 0 3 1) (TTree.leaf (4) 0 4 1))))), (TTree.node (TTree.node (TTree.node (TTree.leaf (68) 0 0 1) (TTree.node (TTree.leaf (252) 1 0 1) (TTree.leaf (145) 2 0 1))) (TTree.node (TTree.leaf (32) 3 0 1) (TTree.node (TTree.leaf (4) 4 0 1) (TTree.leaf (63) 0 1 1)))) (TTree.node (TTree.node (TTree.leaf (58) 1 1 1) (TTree.node (TTree.leaf (14) 2 1 1) (TTree.leaf (2) 3 1 1))) (TTree.node (TTree.leaf (-30) 0 2 1) (TTree.node (TTree.leaf (-3) 0 3 1) (TTree.leaf (-4) 0 4 1)))))], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert48_ok : checkCert cert48 = true := by decide +kernel

end TL
