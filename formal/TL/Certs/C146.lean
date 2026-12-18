import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert146 : Cert where
  bl := [(0, 1, 11), (0, 2, 12), (0, 5, 6), (0, 7, 9), (0, 8, 10), (1, 2, 7), (1, 4, 12), (1, 6, 8), (1, 9, 10), (2, 3, 9), (2, 6, 10), (2, 8, 11), (3, 4, 11), (3, 5, 8), (3, 6, 12), (3, 7, 10), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 7, 11), (5, 9, 12), (6, 9, 11), (7, 8, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 7 1 2 true, .param 8 1 6 false, .meet 10 0 8 2 6, .meet 11 0 1 2 8, .meet 12 0 2 7 8, .meet 3 6 12 7 10, .meet 4 1 12 3 11, .meet 5 0 6 3 8, .meet 9 0 7 1 10]⟩
  forced := some (0, 1, 3)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert146_ok : checkCert cert146 = true := by decide +kernel

end TL
