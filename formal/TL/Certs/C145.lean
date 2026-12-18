import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert145 : Cert where
  bl := [(0, 1, 11), (0, 2, 12), (0, 3, 9), (0, 6, 7), (0, 8, 10), (1, 3, 8), (1, 5, 12), (1, 6, 9), (1, 7, 10), (2, 4, 6), (2, 5, 7), (2, 8, 11), (2, 9, 10), (3, 4, 11), (3, 6, 10), (3, 7, 12), (4, 5, 10), (4, 7, 8), (4, 9, 12), (5, 6, 11), (5, 8, 9), (6, 8, 12), (7, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 5, [.meet 12 0 2 1 5, .param 11 0 1 true, .param 6 5 11 false, .meet 7 0 6 2 5, .meet 8 2 11 6 12, .meet 9 1 6 5 8, .meet 10 0 8 1 7, .meet 3 0 9 1 8, .meet 4 2 6 3 11]⟩
  forced := some (1, 3, 7)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert145_ok : checkCert cert145 = true := by decide +kernel

end TL
