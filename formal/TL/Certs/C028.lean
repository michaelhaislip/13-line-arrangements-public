import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert28 : Cert where
  bl := [(0, 2, 12), (0, 3, 6), (0, 4, 11), (0, 7, 9), (0, 8, 10), (1, 2, 7), (1, 3, 11), (1, 4, 12), (1, 6, 8), (1, 9, 10), (2, 5, 8), (2, 6, 10), (2, 9, 11), (3, 5, 9), (3, 7, 10), (3, 8, 12), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 6, 11), (5, 7, 12), (6, 9, 12), (7, 8, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 7 1 2 true, .param 9 0 7 false, .meet 10 1 9 2 6, .meet 12 0 2 6 9, .meet 3 0 6 7 10, .meet 4 1 12 6 7, .meet 5 3 9 4 10, .meet 8 0 10 1 6, .meet 11 0 4 1 3]⟩
  forced := some (0, 4, 5)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert28_ok : checkCert cert28 = true := by decide +kernel

end TL
