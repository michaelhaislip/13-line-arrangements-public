import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert113 : Cert where
  bl := [(0, 1, 8), (0, 2, 10), (0, 3, 11), (0, 6, 12), (0, 7, 9), (1, 2, 9), (1, 4, 12), (1, 6, 11), (1, 7, 10), (2, 5, 12), (2, 6, 7), (2, 8, 11), (3, 4, 5), (3, 6, 9), (3, 7, 12), (3, 8, 10), (4, 6, 10), (4, 7, 8), (4, 9, 11), (5, 6, 8), (5, 7, 11), (5, 9, 10), (8, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 3, [.param 10 0 2 true, .meet 8 0 1 3 10, .meet 11 0 3 2 8, .param 12 10 11 false, .meet 6 0 12 1 11, .meet 7 1 10 2 6, .meet 9 0 7 1 2, .meet 4 1 12 6 10, .meet 5 2 12 3 4]⟩
  forced := some (7, 8, 12)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert113_ok : checkCert cert113 = true := by decide +kernel

end TL
