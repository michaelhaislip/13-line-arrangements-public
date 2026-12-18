import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert129 : Cert where
  bl := [(0, 1, 10), (0, 2, 11), (0, 5, 9), (0, 6, 12), (0, 7, 8), (1, 3, 7), (1, 4, 12), (1, 6, 11), (1, 8, 9), (2, 4, 8), (2, 5, 12), (2, 6, 10), (2, 7, 9), (3, 4, 10), (3, 5, 11), (3, 6, 8), (3, 9, 12), (4, 6, 9), (4, 7, 11), (5, 6, 7), (5, 8, 10), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.meet 10 0 1 2 6, .meet 11 0 2 1 6, .param 12 0 6 true, .param 5 2 12 false, .meet 7 5 6 10 12, .meet 8 0 7 5 10, .meet 9 0 5 1 8, .meet 3 1 7 5 11, .meet 4 1 12 2 8]⟩
  forced := some (0, 3, 6)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert129_ok : checkCert cert129 = true := by decide +kernel

end TL
