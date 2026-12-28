# ISO policy builder

Drafts ISO/IEC 27001:2022 policies, a risk register, an audit checklist and a Statement of Applicability from a client's details, and saves them as a Word file.

- `index.html` is the whole site. Any static host can serve it.
- `supabase/migrations` holds the database table and its access rules. Each user can reach only their own clients.
- The key in `index.html` is Supabase's publishable key, which is meant to be public. Never add a secret or service key here.

The output is a draft. A competent person must review it before use.
