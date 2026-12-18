import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert59 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 5, 12), (0, 6, 10), (0, 9, 11), (1, 3, 9), (1, 4, 12), (1, 6, 11), (1, 8, 10), (2, 3, 10), (2, 5, 11), (2, 6, 12), (2, 7, 9), (3, 4, 11), (3, 6, 8), (3, 7, 12), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 6, 9), (5, 7, 8), (7, 10, 11), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 6, [.param 7 0 1 true, .param 10 0 6 false, .meet 8 0 2 1 10, .meet 11 1 6 7 10, .meet 12 2 6 8 11, .meet 3 2 10 6 8, .meet 4 1 12 3 11, .meet 5 0 12 2 11, .meet 9 0 11 1 3]⟩
  forced := some (4, 5, 7)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert59_ok : checkCert cert59 = true := by decide +kernel

end TL
