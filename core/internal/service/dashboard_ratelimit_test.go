package service

import (
	"testing"
	"time"
)

func TestDashboardLoginLockout(t *testing.T) {
	s := newDashboardServer(nil)
	now := time.Unix(1_800_000_000, 0)
	for i := 0; i < maxLoginFailures; i++ {
		if s.loginLocked("203.0.113.9", now) {
			t.Fatalf("locked after %d failures", i)
		}
		s.loginFailed("203.0.113.9", now)
	}
	if !s.loginLocked("203.0.113.9", now.Add(time.Minute)) {
		t.Fatal("expected a lockout after the limit")
	}
	if s.loginLocked("198.51.100.7", now) {
		t.Fatal("another address must not be locked")
	}
	if s.loginLocked("203.0.113.9", now.Add(loginFailureWindow)) {
		t.Fatal("the lockout must end with its window")
	}
	s.loginFailed("198.51.100.7", now)
	s.loginSucceeded("198.51.100.7")
	if _, ok := s.failures["198.51.100.7"]; ok {
		t.Fatal("a good login must forget the failures")
	}
}
