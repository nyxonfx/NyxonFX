package mobile

import (
	"testing"

	"github.com/armanlife/arman-vpn-client/core/internal/publicbox"
)

func signupLink(server string) *publicbox.Link {
	return &publicbox.Link{Protocol: "vless", Outbound: map[string]any{"server": server, "server_port": 443}}
}

func TestSignupCandidatesSkipTriedAndDuplicates(t *testing.T) {
	a, b, c, d := signupLink("a"), signupLink("b"), signupLink("c"), signupLink("d")
	dupA := signupLink("a")
	tried := map[string]bool{b.Key(): true}
	got := signupCandidates([]*publicbox.Link{a, dupA, b, c, d}, tried, 2)
	if len(got) != 2 || got[0] != a || got[1] != c {
		t.Fatalf("candidates = %v, want a then c", got)
	}
	if n := len(signupCandidates([]*publicbox.Link{a, b}, map[string]bool{a.Key(): true, b.Key(): true}, 8)); n != 0 {
		t.Fatalf("all tried: got %d candidates", n)
	}
}

func TestSignupProxyNextWithoutEngine(t *testing.T) {
	publicMu.Lock()
	saved := publicManager
	publicManager = nil
	publicMu.Unlock()
	defer func() {
		publicMu.Lock()
		publicManager = saved
		publicMu.Unlock()
	}()
	if got := SignupProxyNext(); got != "" {
		t.Fatalf("SignupProxyNext without engine = %q", got)
	}
}
