import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert30 : Cert where
  bl := [(0, 3, 8), (0, 4, 11), (0, 5, 10), (0, 6, 12), (0, 7, 9), (1, 3, 10), (1, 4, 12), (1, 5, 9), (1, 6, 11), (1, 7, 8), (2, 3, 11), (2, 4, 7), (2, 5, 12), (2, 6, 10), (2, 8, 9), (3, 6, 9), (3, 7, 12), (4, 6, 8), (4, 9, 10), (5, 6, 7), (5, 8, 11), (7, 10, 11), (8, 10, 12), (9, 11, 12)]
  plan := ⟨0, 1, 3, 5, [.meet 10 0 5 1 3, .param 8 0 3 true, .param 7 1 8 false, .meet 9 0 7 1 5, .meet 11 5 8 7 10, .meet 12 3 7 8 10, .meet 2 3 11 5 12, .meet 4 0 11 1 12, .meet 6 0 12 1 11]⟩
  forced := some (2, 3, 9)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert30_ok : checkCert cert30 = true := by decide +kernel

end TL
