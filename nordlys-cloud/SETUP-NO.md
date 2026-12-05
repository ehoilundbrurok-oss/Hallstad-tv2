# Nordlys – gratis skylagring og publisering

Dette gjør at redigeringer kan synkroniseres til en felles database. Du må gjøre førstegangsoppsettet selv i kontoene dine; jeg kan ikke opprette kontoer eller publisere til dem fra denne chatten.

## 1. Opprett gratis database
1. Gå til https://supabase.com/ og opprett et gratis prosjekt.
2. I prosjektet åpner du **SQL Editor**, limer inn `supabase-setup.sql` og trykker Run.
3. Gå til **Authentication → Providers / Sign In** og slå av offentlig registrering (Allow new users to sign up).
4. Gå til **Authentication → Users** og opprett/inviter bare din egen redaktørkonto.
5. Gå til **Project Settings → API** og kopier Project URL og anon/publishable key.

## 2. Koble Nordlys til databasen
Åpne `nordlys-config.js` og erstatt `YOUR_SUPABASE_PROJECT_URL` og `YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY` med prosjektverdiene. Den offentlige anon/publishable-nøkkelen kan ligge i nettleseren; aldri legg inn service_role/secret key.

## 3. Publiser gratis
1. Gå til https://app.netlify.com/ og logg inn/opprett gratis konto.
2. Dra hele mappen `nordlys-cloud` (med index.html og nordlys-config.js) til Netlifys manuelle deploy-område, eller følg Netlifys veiledning for manuell deploy.
3. Åpne den publiserte nettadressen. Test at forsiden vises, logg inn med redaktørkontoen, gjør en endring og trykk **Lagre utkast**. Åpne nettadressen i et privat vindu for å kontrollere at besøkende ser den.

## Viktige begrensninger
- Dette er en startpakke, ikke en tjeneste som allerede er deployet. En offentlig nettadresse og felles database virker først etter trinnene over.
- Nåværende app synkroniserer side- og artikkeldata. Ikke legg hemmelig informasjon i innholdet.
- SQL-policyene gir alle autentiserte brukere skriverettighet. Derfor må offentlig registrering være AV, og kun betrodde redaktørkontoer skal finnes. For en større redaksjon bør dette oppgraderes med en egen rolle-tabell og strengere policies.
- Publisering oppdaterer databaseinnholdet; endringer i selve HTML/CSS-koden krever ny deploy.
