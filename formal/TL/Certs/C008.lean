import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert8 : Cert where
  bl := [(0, 1, 8), (0, 2, 7), (0, 5, 10), (0, 6, 11), (0, 9, 12), (1, 3, 9), (1, 4, 10), (1, 6, 12), (1, 7, 11), (2, 3, 11), (2, 4, 12), (2, 6, 10), (2, 8, 9), (3, 5, 12), (3, 6, 7), (3, 8, 10), (4, 5, 11), (4, 6, 8), (4, 7, 9), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 3, [.param 9 1 3 true, .meet 8 0 1 2 9, .param 10 3 8 false, .meet 11 2 3 9 10, .meet 12 0 9 8 11, .meet 4 1 10 2 12, .meet 5 0 10 3 12, .meet 6 0 11 1 12, .meet 7 0 2 1 11]⟩
  forced := some (1, 5, 7)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert8_ok : checkCert cert8 = true := by decide +kernel

end TL
