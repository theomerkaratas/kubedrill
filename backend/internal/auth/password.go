// Package auth is the accounts and sessions service: PostgreSQL, scrypt passwords, cookie sessions.
package auth

import (
	"crypto/rand"
	"crypto/sha256"
	"crypto/subtle"
	"encoding/base64"
	"encoding/hex"
	"errors"
	"fmt"
	"strings"
	"unicode"

	"golang.org/x/crypto/scrypt"
)

// The scrypt parameters recommended by OWASP (16 MiB per hash). They are part of the stored
// format: changing them would lock out every existing account.
const (
	scryptN      = 1 << 14
	scryptR      = 8
	scryptP      = 5
	scryptKeyLen = 32
	saltLen      = 16
)

// hashPassword returns "<salt hex>$<scrypt hex>", the format the Python service stored.
func hashPassword(password string) (string, error) {
	salt := make([]byte, saltLen)
	if _, err := rand.Read(salt); err != nil {
		return "", err
	}
	digest, err := scrypt.Key([]byte(password), salt, scryptN, scryptR, scryptP, scryptKeyLen)
	if err != nil {
		return "", err
	}
	return hex.EncodeToString(salt) + "$" + hex.EncodeToString(digest), nil
}

// passwordMatches reports whether password hashes to stored. An error means stored is malformed.
func passwordMatches(password, stored string) (bool, error) {
	saltHex, digestHex, ok := strings.Cut(stored, "$")
	if !ok || strings.Contains(digestHex, "$") {
		return false, errors.New("stored password hash is malformed")
	}
	salt, err := hex.DecodeString(saltHex)
	if err != nil {
		return false, fmt.Errorf("stored password salt: %w", err)
	}
	want, err := hex.DecodeString(digestHex)
	if err != nil {
		return false, fmt.Errorf("stored password digest: %w", err)
	}
	got, err := scrypt.Key([]byte(password), salt, scryptN, scryptR, scryptP, scryptKeyLen)
	if err != nil {
		return false, err
	}
	return subtle.ConstantTimeCompare(got, want) == 1, nil
}

func newToken() (string, error) {
	b := make([]byte, 32)
	if _, err := rand.Read(b); err != nil {
		return "", err
	}
	return base64.RawURLEncoding.EncodeToString(b), nil
}

func tokenHash(token string) []byte {
	sum := sha256.Sum256([]byte(token))
	return sum[:]
}

// validEmail is ^[^@\s]+@[^@\s]+$ with Python's notion of whitespace.
func validEmail(email string) bool {
	local, domain, ok := strings.Cut(email, "@")
	if !ok || local == "" || domain == "" || strings.Contains(domain, "@") {
		return false
	}
	return !strings.ContainsFunc(email, func(r rune) bool {
		return unicode.IsSpace(r) || (r >= 0x1c && r <= 0x1f)
	})
}
