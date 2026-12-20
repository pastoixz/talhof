-- Im Supabase-Dashboard: SQL Editor > New query > einfügen > Run

create table anmeldungen (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null check (char_length(name) between 1 and 100),
  email text not null check (char_length(email) between 3 and 150),
  personen int not null check (personen between 1 and 20),
  bemerkung text check (char_length(bemerkung) <= 500)
);

create table einstellungen (
  id int primary key default 1 check (id = 1),
  titel text default 'Monatliches Essen',
  datum date,
  uhrzeit time,
  ort text,
  max_gaeste int not null default 30,
  flyer_url text default 'flyer.jpg'
);
insert into einstellungen (id) values (1);

alter table anmeldungen enable row level security;
alter table einstellungen enable row level security;

-- Besucher: Einstellungen lesen; Anmeldungen NICHT lesen/schreiben (nur über Funktionen unten)
create policy "einstellungen lesen" on einstellungen for select to anon, authenticated using (true);
-- Admin (eingeloggt): alles
create policy "admin einstellungen" on einstellungen for update to authenticated using (true) with check (true);
create policy "admin lesen" on anmeldungen for select to authenticated using (true);
create policy "admin loeschen" on anmeldungen for delete to authenticated using (true);

-- Freie Plätze (öffentlich abrufbar, verrät keine Namen)
create function freie_plaetze() returns int
language sql security definer set search_path = public as $$
  select (select max_gaeste from einstellungen where id = 1)
       - coalesce((select sum(personen) from anmeldungen), 0)::int;
$$;

-- Anmeldung mit Platzprüfung
create function anmelden(p_name text, p_email text, p_personen int, p_bemerkung text)
returns text language plpgsql security definer set search_path = public as $$
begin
  perform pg_advisory_xact_lock(1);
  if p_name is null or length(trim(p_name)) = 0 or p_email !~ '^[^@\s]+@[^@\s]+$'
     or p_personen is null or p_personen < 1 or p_personen > 20 then
    return 'ungueltig';
  end if;
  if p_personen > freie_plaetze() then return 'voll'; end if;
  insert into anmeldungen (name, email, personen, bemerkung)
  values (trim(p_name), trim(p_email), p_personen, nullif(trim(coalesce(p_bemerkung, '')), ''));
  return 'ok';
end $$;

revoke all on function anmelden(text, text, int, text) from public;
revoke all on function freie_plaetze() from public;
grant execute on function anmelden(text, text, int, text) to anon, authenticated;
grant execute on function freie_plaetze() to anon, authenticated;
