# Review checks

Read only the parts that the project uses. Each line is something to look for, not a finding by itself.

## Access

- Every request for a record checks the owner or a role on the server. Compare reading, changing, deleting, listing, exporting and downloading: often one of them is missing.
- "Not yours" and "does not exist" give the same answer, so nobody can find out which records exist.
- A new route is closed until someone opens it.
- A person cannot set their own role, price, owner or status by adding a field to a request.
- With Supabase, Row Level Security is on for every table in an exposed schema, with rules only for the actions that users need. An action without a rule is refused, which is safe. Also check views (`security_invoker = true`), `security definer` functions, and what `anon` and `authenticated` may do. Test it as two different people.
- A Supabase secret key (`sb_secret_...`) or the older `service_role` key stays on the server, because both skip these rules. A publishable key (`sb_publishable_...`) or the older `anon` key may be public if the rules are right.

## Input

| Where the input goes | Safe way |
|---|---|
| A database query | Parameters, not joined text |
| A command | Do not use a shell. Pass arguments as a list |
| A file path | Resolve it, then check that it is still inside the allowed folder. Better: look the file up by an ID |
| A page | The framework's normal output, or `textContent`. Treat `innerHTML` and similar as a risk |
| A web address that the server opens | An allowed list. Block internal addresses, also after a redirect |
| A redirect | Only to known addresses |

Check type, length and range on the server, even if the page checks them too.

## Uploads

- Allow only signed-in people and only the types that are needed. Check the content, not just the ending or the type that the browser sends.
- Limit the size before the whole file is in memory. Limit the number too.
- Make a new file name. Store files outside the public folder.
- Send downloads as an attachment with `X-Content-Type-Options: nosniff`, so an uploaded page cannot run on your site.
- Check who may download, not only who may upload.

## Sign-in and sessions

- Passwords use Argon2id, or scrypt if that is not available, with a random salt for each person. In an older system, bcrypt is fine with a work factor of 10 or more and a limit of 72 bytes. Prefer a known sign-in service or library.
- Guesses are limited. Error messages, sign-up and password reset do not show which accounts exist.
- Reset links work once and end soon.
- Sessions end after a time and on sign-out. A new session starts after sign-in.
- Session cookies use `HttpOnly`, `Secure` and `SameSite`. A token in `localStorage` can be read by any script on the page.
- If cookies sign people in, requests that change something are protected from other sites (CSRF).

## Browser and API

- CORS names the allowed sites. It is not a sign-in check.
- Security headers fit the site: Content-Security-Policy, `X-Content-Type-Options`, `Referrer-Policy` and a rule for frames.
- Requests have size and rate limits, most of all sign-in, search, messages and anything that costs money.
- Errors return a short message. Details go to the server log.
- Bad input gives an error answer and does not stop the server.

## Secrets and logs

- Search the code, the settings and the Git history by the name or shape of a key, never by its value. Show file names only. Do not add `-p`, because it prints the value.

  | Where | Command |
  |---|---|
  | Files in Git | `git grep -lE 'pattern'` |
  | New and ignored files | `git grep -lE --untracked --no-exclude-standard 'pattern'` |
  | Old versions | `git log --all --format=%h --name-only -G'pattern'` |

- Values built into a web page or a phone app are public, also when they come from an environment variable.
- Some keys are made to be public. Check that they are limited to your site or app.
- Development and live systems use different keys.
- Logs hold no passwords, full tokens or needless personal data. They do record failed sign-ins, changes of rights and admin actions.

## Packages and servers

- A lock file is in Git. The project's own audit command, such as `npm audit`, was run. Read what each result means for this app before you rate it.
- New packages come from the right name and owner. Look-alike names are a known trick.
- Build jobs have only the rights they need. Outside contributions cannot reach live keys.
- Debug mode is off, storage is not public by accident, and the database is not open to the internet.
- Backups exist, and someone has restored one.

## Phone apps

- Tokens are in the Keychain on iOS, or protected by the Keystore on Android, not in plain storage.
- The server checks every right. The app can be changed by its user.
- Links that open the app are checked like any other input.
- The app asks only for permissions that it uses.
- Pin certificates only with a plan for replacing them. A mistake locks everyone out.

## Personal data

- Collect only what the feature needs. Know where it goes, who can see it and when it is deleted.
- People can ask for their data and for its deletion.
- Laws depend on the place, for example the Data Privacy Act of 2012 (RA 10173) in the Philippines and the GDPR in the EU. Point out gaps. Do not say that a project complies.

## Official lists

- [OWASP Top 10:2025](https://owasp.org/Top10/2025/): the most common risks
- [OWASP API Security Top 10 2023](https://owasp.org/API-Security/editions/2023/en/0x11-t10/): risks in APIs
- [OWASP Cheat Sheets](https://cheatsheetseries.owasp.org/): how to do one thing safely
- [OWASP ASVS](https://owasp.org/www-project-application-security-verification-standard/) and [MASVS](https://mas.owasp.org/MASVS/): full requirements for websites and phone apps
