-- Lets more than one administrator receive the admin emails (a new registration, evidence submitted, an expert interested in an opportunity).
-- Additive and safe: one new setting row, empty by default, so nothing changes until an address is added.
-- The addresses are NOT in this file. Add them with SQL, comma separated (see the README, "Settings you can change").
insert into public.verification_settings (key, value, description)
values ('admin_extra_notify_emails', '', 'Extra administrator addresses (comma separated, at most 4) that also receive the admin emails: new registration, evidence submitted, expert interested in an opportunity.')
on conflict (key) do nothing;
