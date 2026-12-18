import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert91 : Cert where
  bl := [(0, 1, 8), (0, 2, 7), (0, 5, 10), (0, 6, 11), (0, 9, 12), (1, 3, 10), (1, 5, 11), (1, 6, 12), (1, 7, 9), (2, 3, 12), (2, 4, 11), (2, 6, 10), (2, 8, 9), (3, 4, 9), (3, 6, 8), (3, 7, 11), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.param 8 0 1 true, .param 12 1 6 false, .meet 3 2 12 6 8, .meet 9 0 12 2 8, .meet 10 1 3 2 6, .meet 11 0 6 8 12, .meet 4 2 11 3 9, .meet 5 0 10 1 11, .meet 7 0 2 1 9]⟩
  forced := some (4, 7, 10)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert91_ok : checkCert cert91 = true := by decide +kernel

end TL
