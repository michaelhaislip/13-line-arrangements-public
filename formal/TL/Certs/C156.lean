import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert156 : Cert where
  bl := [(0, 1, 11), (0, 3, 12), (0, 5, 8), (0, 6, 10), (0, 7, 9), (1, 2, 9), (1, 4, 12), (1, 6, 8), (1, 7, 10), (2, 3, 7), (2, 4, 11), (2, 6, 12), (2, 8, 10), (3, 5, 6), (3, 8, 11), (3, 9, 10), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 7, 11), (5, 9, 12), (6, 9, 11), (7, 8, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 10 0 6 true, .meet 8 1 6 2 10, .param 11 0 1 false, .meet 9 1 2 6 11, .meet 12 2 6 10 11, .meet 3 0 12 8 11, .meet 4 1 12 2 11, .meet 5 0 8 3 6, .meet 7 0 9 1 10]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-2) 1 0 0)) (TTree.node (TTree.leaf (1) 2 0 0) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (-2) 1 1 0)))), (8, 9, 12), (TTree.leaf (1) 0 1 0)⟩]
  border := [(2, 3, 7), (3, 9, 10), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 7, 11), (5, 9, 12), (7, 8, 12)]
  ident0 := ⟨0, 43, [(TTree.node (TTree.leaf (43) 0 0 1) (TTree.node (TTree.leaf (-43) 1 0 1) (TTree.leaf (7) 0 1 1))), (TTree.node (TTree.node (TTree.leaf (-10) 0 0 1) (TTree.node (TTree.leaf (84) 1 0 1) (TTree.leaf (-32) 2 0 1))) (TTree.node (TTree.leaf (-13) 0 1 1) (TTree.node (TTree.leaf (53) 1 1 1) (TTree.leaf (-9) 0 2 1)))), TTree.nil, (TTree.node (TTree.leaf (-28) 0 0 1) (TTree.node (TTree.leaf (-10) 1 0 1) (TTree.leaf (2) 0 1 1))), (TTree.node (TTree.leaf (17) 0 1 1) (TTree.node (TTree.leaf (-21) 1 1 1) (TTree.leaf (9) 0 2 1))), (TTree.node (TTree.leaf (-2) 0 0 1) (TTree.leaf (-32) 1 0 1)), TTree.nil, (TTree.node (TTree.node (TTree.leaf (17) 0 0 1) (TTree.node (TTree.leaf (-10) 1 0 1) (TTree.leaf (32) 2 0 1))) (TTree.node (TTree.leaf (13) 0 1 1) (TTree.node (TTree.leaf (-21) 1 1 1) (TTree.leaf (9) 0 2 1))))], (TTree.leaf (43) 0 0 0), TTree.nil⟩
  idents := [⟨43, 1, [(TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (42) 1 0 1) (TTree.leaf (31) 0 1 1))), (TTree.node (TTree.node (TTree.leaf (33) 0 0 1) (TTree.node (TTree.leaf (28) 1 0 1) (TTree.leaf (1) 2 0 1))) (TTree.node (TTree.leaf (39) 0 1 1) (TTree.node (TTree.leaf (16) 1 1 1) (TTree.leaf (5) 0 2 1)))), TTree.nil, (TTree.node (TTree.leaf (33) 0 0 1) (TTree.node (TTree.leaf (33) 1 0 1) (TTree.leaf (7) 0 1 1))), (TTree.node (TTree.leaf (8) 0 1 1) (TTree.node (TTree.leaf (31) 1 1 1) (TTree.leaf (33) 0 2 1))), (TTree.node (TTree.leaf (41) 0 0 1) (TTree.node (TTree.leaf (39) 1 0 1) (TTree.leaf (5) 0 1 1))), (TTree.leaf (5) 0 0 1), (TTree.node (TTree.node (TTree.leaf (41) 0 0 1) (TTree.node (TTree.leaf (28) 1 0 1) (TTree.leaf (4) 2 0 1))) (TTree.node (TTree.leaf (42) 0 1 1) (TTree.node (TTree.leaf (26) 1 1 1) (TTree.leaf (33) 0 2 1))))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (-1) 2 0 1)) (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.leaf (1) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (2) 2 1 1) (TTree.leaf (-4) 3 1 1)) (TTree.node (TTree.leaf (1) 4 1 1) (TTree.node (TTree.leaf (-3) 0 2 1) (TTree.leaf (-2) 1 2 1))))) (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 2 2 1) (TTree.leaf (-1) 3 2 1)) (TTree.node (TTree.leaf (1) 4 2 1) (TTree.node (TTree.leaf (-3) 0 3 1) (TTree.leaf (-4) 1 3 1)))) (TTree.node (TTree.node (TTree.leaf (-4) 2 3 1) (TTree.leaf (-1) 0 4 1)) (TTree.node (TTree.leaf (-3) 1 4 1) (TTree.node (TTree.leaf (-2) 2 4 1) (TTree.leaf (-1) 1 5 1))))))⟩]
  allowed := []

theorem cert156_ok : checkCert cert156 = true := by decide +kernel

end TL
