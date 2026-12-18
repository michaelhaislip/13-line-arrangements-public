import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert4 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 4, 12), (0, 6, 10), (0, 9, 11), (1, 3, 9), (1, 5, 11), (1, 6, 12), (1, 8, 10), (2, 3, 10), (2, 5, 12), (2, 6, 11), (2, 7, 9), (3, 4, 11), (3, 6, 8), (3, 7, 12), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 6, 9), (5, 7, 8), (7, 10, 11), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 3, [.param 9 1 3 true, .meet 7 0 1 2 9, .param 12 3 7 false, .meet 10 2 3 9 12, .meet 11 0 9 7 10, .meet 4 0 12 3 11, .meet 5 1 11 2 12, .meet 6 0 10 1 12, .meet 8 0 2 1 10]⟩
  forced := some (1, 4, 8)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert4_ok : checkCert cert4 = true := by decide +kernel

end TL
