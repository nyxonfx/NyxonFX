package publicbox

import (
	"fmt"
	"strings"
	"testing"
)

// A source of thousands gives at most maxPerSource new configs to one
// refresh, each once, none the refresh already has.
func TestSampleLinksCapsDedupesAndSkipsSeen(t *testing.T) {
	var b strings.Builder
	for i := range 3000 {
		fmt.Fprintf(&b, "trojan://pw%d@10.0.%d.%d:443?security=tls&sni=example.com#n%d\n", i, i/250, i%250, i)
	}
	links := ParseList(b.String())
	if len(links) != 3000 {
		t.Fatalf("parsed %d links", len(links))
	}
	seen := map[string]bool{links[0].Key(): true}
	got := sampleLinks(links, maxPerSource, seen)
	if len(got) != maxPerSource {
		t.Fatalf("sampled %d, want %d", len(got), maxPerSource)
	}
	keys := map[string]bool{}
	for _, l := range got {
		k := l.Key()
		if keys[k] || seen[k] {
			t.Fatalf("duplicate or already seen: %s", l.URI)
		}
		keys[k] = true
	}
	// A small source is taken whole, each config once.
	small := append(append([]*Link{}, links[:20]...), links[:20]...)
	if n := len(sampleLinks(small, maxPerSource, map[string]bool{})); n != 20 {
		t.Fatalf("small source: %d, want 20", n)
	}
}

// Only configs under the switch limit stay, the fastest perCountry of each
// country; the slower ones stand in only when nothing is under it.
func TestTrimPoolKeepsFastPerCountry(t *testing.T) {
	entry := func(c string, ms int) Entry {
		return Entry{URI: fmt.Sprintf("x://%s%d", c, ms), Country: c, DelayMS: ms}
	}
	p := PoolData{Countries: map[string][]Entry{
		"DE": {entry("DE", 150), entry("DE", 90), entry("DE", 120)},
		"NL": {entry("NL", 60)},
	}}
	slow := []Entry{entry("US", 400)}
	if kept := trimPool(&p, slow, 2); kept != 3 {
		t.Fatalf("kept %d, want 3", kept)
	}
	if de := p.Countries["DE"]; len(de) != 2 || de[0].DelayMS != 90 || de[1].DelayMS != 120 {
		t.Fatalf("DE = %+v", de)
	}
	if _, ok := p.Countries["US"]; ok {
		t.Fatal("a config over the limit was kept beside faster ones")
	}
	empty := PoolData{Countries: map[string][]Entry{}}
	if kept := trimPool(&empty, []Entry{entry("US", 500), entry("US", 300), entry("US", 700)}, 2); kept != 2 {
		t.Fatalf("fallback kept %d, want 2", kept)
	}
	if us := empty.Countries["US"]; us[0].DelayMS != 300 {
		t.Fatalf("fallback US = %+v", us)
	}
}
