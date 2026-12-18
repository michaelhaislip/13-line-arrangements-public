import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert94 : Cert where
  bl := [(0, 1, 8), (0, 2, 7), (0, 5, 11), (0, 6, 10), (0, 9, 12), (1, 2, 10), (1, 3, 12), (1, 6, 11), (1, 7, 9), (2, 4, 11), (2, 6, 12), (2, 8, 9), (3, 4, 9), (3, 5, 10), (3, 6, 8), (3, 7, 11), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 3, [.param 12 1 3 true, .param 6 2 12 false, .meet 8 0 1 3 6, .meet 9 0 12 2 8, .meet 10 0 6 1 2, .meet 11 1 6 8 12, .meet 4 2 11 3 9, .meet 5 0 11 3 10, .meet 7 0 2 1 9]⟩
  forced := some (3, 4, 5)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert94_ok : checkCert cert94 = true := by decide +kernel

end TL
