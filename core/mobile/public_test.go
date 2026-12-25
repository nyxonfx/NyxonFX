package mobile

import (
	"encoding/json"
	"os"
	"strings"
	"testing"
)

func TestPublicAPI(t *testing.T) {
	if !PublicRunning() && PublicStatus() == "" {
		t.Fatal("status before init")
	}
	dir := t.TempDir()
	if err := PublicInit(dir, "9.9.9.9, bad"); err != nil {
		t.Fatal(err)
	}
	path, err := PublicTunConfig(1400)
	if err != nil {
		t.Fatal(err)
	}
	b, err := os.ReadFile(path)
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(string(b), "address: '127.0.0.1'") || !strings.Contains(string(b), "mtu: 1400") {
		t.Fatalf("tun config:\n%s", b)
	}
	// The same port again: the tunnel does not move.
	path2, _ := PublicTunConfig(1400)
	b2, _ := os.ReadFile(path2)
	if string(b) != string(b2) {
		t.Fatal("tun config changed")
	}
	out, err := PublicSetSettings(`{"max_delay_ms":400,"country":"DE"}`)
	if err != nil || !strings.Contains(out, `"max_delay_ms":400`) || !strings.Contains(PublicSettings(), `"country":"DE"`) {
		t.Fatalf("settings %s %v", out, err)
	}
	res, err := PublicBatchTest(`["not a link"]`)
	if err != nil {
		t.Fatal(err)
	}
	var list []map[string]any
	if err := json.Unmarshal([]byte(res), &list); err != nil || len(list) != 1 || list[0]["delay_ms"].(float64) != -1 {
		t.Fatalf("batch %s", res)
	}
	if PublicTest("nope") != -1 || PublicDelay() != -1 {
		t.Fatal("test of nothing")
	}
	if err := PublicStart("nope", ""); err == nil {
		t.Fatal("started nothing")
	}
	if !strings.Contains(PublicPool(), "countries") {
		t.Fatal(PublicPool())
	}
	PublicStop()
}
