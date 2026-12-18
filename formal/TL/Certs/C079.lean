import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert79 : Cert where
  bl := [(0, 1, 7), (0, 4, 9), (0, 5, 12), (0, 6, 10), (0, 8, 11), (1, 2, 10), (1, 5, 11), (1, 6, 12), (1, 8, 9), (2, 3, 8), (2, 4, 12), (2, 6, 11), (2, 7, 9), (3, 4, 11), (3, 5, 10), (3, 6, 7), (3, 9, 12), (4, 6, 8), (4, 7, 10), (5, 6, 9), (5, 7, 8), (7, 11, 12), (8, 10, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.meet 10 0 6 1 2, .param 7 0 1 true, .param 12 1 6 false, .meet 4 2 12 7 10, .meet 8 4 6 10 12, .meet 9 0 4 1 8, .meet 11 0 8 2 6, .meet 3 2 8 4 11, .meet 5 0 12 1 11]⟩
  forced := none
  factors := []
  border := [(2, 7, 9), (3, 5, 10), (3, 6, 7), (3, 9, 12), (5, 6, 9), (5, 7, 8), (7, 11, 12), (9, 10, 11)]
  ident0 := ⟨0, 2633, [(TTree.leaf (3364) 0 0 0), (TTree.node (TTree.leaf (4341) 0 0 0) (TTree.leaf (-3306) 0 1 0)), (TTree.node (TTree.node (TTree.leaf (-2439) 0 0 0) (TTree.leaf (179) 1 0 0)) (TTree.node (TTree.leaf (2523) 0 1 0) (TTree.node (TTree.leaf (-406) 1 1 0) (TTree.leaf (-1682) 0 2 0)))), TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (1984) 0 0 0) (TTree.leaf (-358) 1 0 0)) (TTree.node (TTree.leaf (-6206) 0 1 0) (TTree.node (TTree.leaf (812) 1 1 0) (TTree.leaf (3364) 0 2 0)))), (TTree.node (TTree.node (TTree.node (TTree.leaf (5057) 0 0 0) (TTree.leaf (-11255) 0 1 0)) (TTree.node (TTree.leaf (-9040) 1 1 0) (TTree.node (TTree.leaf (-4341) 2 1 0) (TTree.leaf (-4341) 3 1 0)))) (TTree.node (TTree.node (TTree.leaf (5887) 0 2 0) (TTree.node (TTree.leaf (7163) 1 2 0) (TTree.leaf (3306) 2 2 0))) (TTree.node (TTree.leaf (3306) 3 2 0) (TTree.node (TTree.leaf (-1682) 0 3 0) (TTree.leaf (1682) 1 3 0))))), (TTree.node (TTree.node (TTree.node (TTree.leaf (731) 0 0 0) (TTree.leaf (5057) 1 0 0)) (TTree.node (TTree.leaf (-3364) 0 1 0) (TTree.leaf (-13888) 1 1 0))) (TTree.node (TTree.node (TTree.leaf (-4520) 2 1 0) (TTree.leaf (3364) 0 2 0)) (TTree.node (TTree.leaf (2523) 1 2 0) (TTree.node (TTree.leaf (3712) 2 2 0) (TTree.leaf (1682) 1 3 0)))))], TTree.nil, TTree.nil⟩
  idents := [⟨2633, 1, [TTree.nil, (TTree.leaf (1318) 0 0 0), (TTree.node (TTree.leaf (1317) 0 0 0) (TTree.leaf (2274) 1 0 0)), (TTree.leaf (121) 0 0 0), TTree.nil, (TTree.node (TTree.leaf (240) 0 0 0) (TTree.leaf (718) 1 0 0)), (TTree.node (TTree.node (TTree.leaf (2515) 0 0 0) (TTree.node (TTree.leaf (1317) 0 1 0) (TTree.leaf (594) 1 1 0))) (TTree.node (TTree.leaf (1315) 2 1 0) (TTree.node (TTree.leaf (1315) 3 1 0) (TTree.leaf (121) 2 2 0)))), (TTree.node (TTree.node (TTree.leaf (2632) 0 0 0) (TTree.leaf (2515) 1 0 0)) (TTree.node (TTree.leaf (1316) 1 1 0) (TTree.leaf (1674) 2 1 0)))], TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (1) 1 1 0)) (TTree.node (TTree.leaf (-2) 2 1 0) (TTree.node (TTree.leaf (-1) 3 1 0) (TTree.leaf (2) 4 1 0)))) (TTree.node (TTree.node (TTree.leaf (1) 2 2 0) (TTree.leaf (3) 3 2 0)) (TTree.node (TTree.leaf (-2) 5 2 0) (TTree.node (TTree.leaf (1) 5 3 0) (TTree.leaf (1) 6 3 0)))))⟩]
  allowed := []

theorem cert79_ok : checkCert cert79 = true := by decide +kernel

end TL
