package update

import (
	"crypto/ed25519"
	"crypto/sha256"
	"encoding/base64"
	"encoding/hex"
	"fmt"
	"testing"

	"github.com/nyxonfx/NyxonFX/core/internal/signing"
)

// The checksum list the release job signs carries the version under the
// new name and under the name before 1.0.27 (for the cores of those
// versions); either one, or both when they agree, binds the package.
func TestTheVersionCommentUnderEitherName(t *testing.T) {
	pub, priv, _ := ed25519.GenerateKey(nil)
	old := signing.Key
	signing.Key = base64.StdEncoding.EncodeToString(pub)
	t.Cleanup(func() { signing.Key = old })
	const name = "NyxonFX-Windows-x64.zip"
	sum := sha256.Sum256([]byte("package"))
	line := fmt.Sprintf("%s  %s\n", hex.EncodeToString(sum[:]), name)
	for _, c := range []struct {
		what, comments string
		ok             bool
	}{
		{"new name", versionPrefix + "1.2.3\n", true},
		{"old name", legacyVersionPrefix + "1.2.3\n", true},
		{"both", versionPrefix + "1.2.3\n" + legacyVersionPrefix + "1.2.3\n", true},
		{"both, one older", versionPrefix + "1.2.3\n" + legacyVersionPrefix + "1.2.2\n", false},
		{"repeated", versionPrefix + "1.2.3\n" + versionPrefix + "1.2.3\n", false},
		{"none", "", false},
	} {
		sums := []byte(line + c.comments)
		sig := []byte(base64.StdEncoding.EncodeToString(ed25519.Sign(priv, sums)))
		_, err := checkedPackageHash(sums, sig, name, "1.2.3")
		if (err == nil) != c.ok {
			t.Errorf("%s: err=%v", c.what, err)
		}
	}
}
