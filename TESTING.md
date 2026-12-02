# Verification
Source files were reviewed for consistent form fields, prepared SQL, password hashing, output escaping, CSRF validation, authenticated profile ownership and event sign-up uniqueness.
PHP syntax parsing passed for app.php, index.php and config.example.php using php-parser with PHP 8.2 grammar. JavaScript syntax checking passed using node --check. Browser and PHP/MySQL runtime checks are pending because the build environment does not include PHP or MySQL. No successful database execution is claimed.

## XAMPP acceptance checks
1. Import schema.sql twice: tables and sample events should not duplicate.
2. Open every public page and inspect at desktop and mobile widths.
3. Register with valid values; confirm arrival at Dashboard.
4. Try duplicate email and mismatched passwords; errors should display.
5. Sign out; open Dashboard directly; expect redirect to Login.
6. Try wrong password; expect generic login error. Use correct credentials to sign in.
7. Join an event twice; only one record should exist for that member/event.
8. Cancel a sign-up; Dashboard should update.
9. Edit profile, reload and sign out/in; changes should persist.
10. Confirm password_hash values in members are hashes, not plaintext.
11. Check keyboard navigation, menu and event filters.
12. Capture each page using sample membership details.

## Scope
This is a new post-project application. It does not reuse the intentionally vulnerable login code from earlier assignments.

