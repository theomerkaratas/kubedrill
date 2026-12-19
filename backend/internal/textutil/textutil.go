// Package textutil holds the string helpers the services share. They behave like the Python
// they replace, because the output they handle was split and cut that way.
package textutil

import (
	"strings"
	"unicode/utf8"
)

// SplitLines splits like Python's str.splitlines: on \n, \r\n, \r and the Unicode line breaks.
func SplitLines(s string) []string {
	var lines []string
	start := 0
	for i, r := range s {
		end := i
		switch r {
		case '\n':
			if i > start && s[i-1] == '\r' {
				end = i - 1 // \r\n is one break
			}
		case '\r':
			if strings.HasPrefix(s[i:], "\r\n") {
				continue // the \n ends the line
			}
		case '\v', '\f', '\x1c', '\x1d', '\x1e', '\u0085', '\u2028', '\u2029':
		default:
			continue
		}
		lines = append(lines, s[start:end])
		start = i + utf8.RuneLen(r)
	}
	if start < len(s) {
		lines = append(lines, s[start:])
	}
	return lines
}

// Head is the first n characters of s.
func Head(s string, n int) string {
	if utf8.RuneCountInString(s) <= n {
		return s
	}
	return string([]rune(s)[:n])
}

// Tail is the last n characters of s.
func Tail(s string, n int) string {
	if c := utf8.RuneCountInString(s); c > n {
		return string([]rune(s)[c-n:])
	}
	return s
}
