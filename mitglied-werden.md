---
title: Mitglied werden
eyebrow: Wir suchen Verstärkung
permalink: /mitglied-werden/
layout: page
---

Du bist ...

- ... zwischen 18 und 45 Jahre alt?
- ... motiviert, neue Kameradinnen und Kameraden kennenzulernen?
- ... bereit, dein Wissen durch Übungen und Kurse zu erweitern?

Dann melde dich bei uns. Wir setzen uns mit dir in Verbindung.

<h2>Interessiert?</h2>

<form class="form-grid" action="{{ site.formular_url }}" method="POST">
  <input type="hidden" name="_subject" value="Webseite: Interesse an Mitgliedschaft">
  <input type="text" name="_honey" style="display:none" tabindex="-1" autocomplete="off">
  <div>
    <label for="name">Name</label>
    <input type="text" id="name" name="name" required>
  </div>
  <div>
    <label for="telefon">Telefon</label>
    <input type="tel" id="telefon" name="telefon">
  </div>
  <div>
    <label for="email">E-Mail *</label>
    <input type="email" id="email" name="email" required>
  </div>
  <div>
    <button class="btn btn-primary" type="submit">Anfrage senden</button>
  </div>
</form>
