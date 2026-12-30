package publicbox

import (
	"context"
	"fmt"
	"io"
	"net/http"
	"net/http/httptest"
	"testing"
	"time"
)

func ssURI(port int, password, name string) string {
	return fmt.Sprintf("ss://aes-128-gcm:%s@127.0.0.1:%d#%s", password, port, name)
}

func TestChainLinkRoundTrip(t *testing.T) {
	a := ssURI(1001, "pa", "A")
	b := ssURI(1002, "pb", "B")
	l, err := ParseLink(ChainLink(a, b, "my chain"))
	if err != nil {
		t.Fatal(err)
	}
	if !l.IsChain() || l.Name != "my chain" || l.Port != 1002 {
		t.Fatalf("got %+v", l)
	}
	ob := map[string]any{}
	for k, v := range l.Outbound {
		ob[k] = v
	}
	o := buildOptions(ob, nil, "")
	obs := o["outbounds"].([]any)
	if len(obs) != 2 {
		t.Fatalf("outbounds %v", obs)
	}
	entry := obs[0].(map[string]any)
	exit := obs[1].(map[string]any)
	if entry["tag"] != chainEntryTag || exit["detour"] != chainEntryTag || exit["tag"] != proxyTag {
		t.Fatalf("entry %v exit %v", entry, exit)
	}
	if _, left := exit[chainEntryKey]; left {
		t.Fatal("carrier key reached sing-box")
	}
	if _, left := l.Outbound[chainEntryKey]; !left {
		t.Fatal("link's outbound was changed")
	}
	// Default name; refuse nesting and junk.
	if l2, _ := ParseLink(ChainLink(a, b, "")); l2 == nil || l2.Name != "A → B" {
		t.Fatalf("default name %+v", l2)
	}
	if _, err := ParseLink(ChainLink(ChainLink(a, b, ""), b, "")); err == nil {
		t.Fatal("nested chain accepted")
	}
	if _, err := ParseLink("nyxchain://?entry=%%%&exit=x"); err == nil {
		t.Fatal("junk accepted")
	}
}

func TestChainEndToEnd(t *testing.T) {
	web := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		_, _ = io.WriteString(w, "hello")
	}))
	defer web.Close()
	p1, pw1 := ssServer(t)
	p2, pw2 := ssServer(t)
	chain, err := ParseLink(ChainLink(ssURI(p1, pw1, "entry"), ssURI(p2, pw2, "exit"), ""))
	if err != nil {
		t.Fatal(err)
	}
	r, err := NewRunner(func() string { return "127.0.0.1" })
	if err != nil {
		t.Fatal(err)
	}
	defer r.Stop()
	if err := r.Start(chain); err != nil {
		t.Fatal(err)
	}
	if got := getThroughSocks(t, r, web.URL); got != "hello" {
		t.Fatalf("got %q", got)
	}

	// A dead entry breaks the chain even though the exit is up: traffic
	// really goes through the entry first.
	dead, _ := freePort()
	broken, err := ParseLink(ChainLink(ssURI(dead, pw1, "dead"), ssURI(p2, pw2, "exit"), ""))
	if err != nil {
		t.Fatal(err)
	}
	res := Test(context.Background(), broken, web.URL, 2*time.Second, "127.0.0.1", false)
	if res.DelayMS > 0 {
		t.Fatalf("dead entry passed: %+v", res)
	}
	ok := Test(context.Background(), chain, web.URL, 3*time.Second, "127.0.0.1", false)
	if ok.DelayMS <= 0 {
		t.Fatalf("chain test failed: %+v", ok)
	}
}
