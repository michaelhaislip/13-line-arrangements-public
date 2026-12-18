import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert226 : Cert where
  bl := [(0, 5, 8), (0, 6, 7), (0, 9, 10), (0, 11, 12), (1, 2, 10), (1, 4, 9), (1, 5, 11), (1, 6, 8), (1, 7, 12), (2, 3, 12), (2, 5, 7), (2, 6, 11), (2, 8, 9), (3, 4, 11), (3, 5, 10), (3, 6, 9), (3, 7, 8), (4, 5, 6), (4, 7, 10), (4, 8, 12), (5, 9, 12), (6, 10, 12), (7, 9, 11), (8, 10, 11)]
  plan := ⟨0, 1, 2, 5, [.param 11 1 5 true, .param 12 0 11 false, .meet 7 1 12 2 5, .meet 9 5 12 7 11, .meet 10 0 9 1 2, .meet 3 2 12 5 10, .meet 4 1 9 3 11, .meet 6 0 7 2 11, .meet 8 0 5 1 6]⟩
  forced := some (2, 3, 8)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert226_ok : checkCert cert226 = true := by decide +kernel

end TL
