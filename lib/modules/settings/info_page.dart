import 'package:easy_four_diy/core/utils.dart';
import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  final String title;
  final String body;
  final String? emailLabel;

  const InfoPage({
    super.key,
    required this.title,
    required this.body,
    this.emailLabel,
  });

  static bool _english(BuildContext context) =>
      Localizations.localeOf(context).languageCode == 'en';

  static InfoPage privacy(BuildContext context) {
    final en = _english(context);
    return InfoPage(
      title: en ? privacyTitleEn : privacyTitle,
      body: en ? privacyBodyEn : privacyBody,
      emailLabel: 'Info@Easy4Diy.com',
    );
  }

  static InfoPage terms(BuildContext context) {
    final en = _english(context);
    return InfoPage(
      title: en ? termsTitleEn : termsTitle,
      body: en ? termsBodyEn : termsBody,
      emailLabel: 'Info@Easy4Diy.com',
    );
  }

  static InfoPage help(BuildContext context) {
    final en = _english(context);
    return InfoPage(
      title: en ? helpTitleEn : helpTitle,
      body: en ? helpBodyEn : helpBody,
      emailLabel: en ? 'Email us' : 'E-mail ons',
    );
  }

  static InfoPage about(BuildContext context) {
    final en = _english(context);
    return InfoPage(
      title: en ? aboutTitleEn : aboutTitle,
      body: en ? aboutBodyEn : aboutBody,
      emailLabel: 'Info@Easy4Diy.com',
    );
  }

  static const privacyTitle = 'Privacybeleid Easy4Diy';
  static const privacyTitleEn = 'Privacy Policy Easy4Diy';
  static const termsTitle = 'Algemene voorwaarden';
  static const termsTitleEn = 'Terms & Conditions';
  static const helpTitle = 'Hulp & Ondersteuning';
  static const helpTitleEn = 'Help & Support';
  static const aboutTitle = 'Over Easy4DIY';
  static const aboutTitleEn = 'About Easy4DIY';

  static const privacyBody = '''Welkom bij Easy4Diy. Easy4Diy is een applicatie (de "App") en handelsnaam van DigyFix.com. Wij respecteren je privacy en vinden het belangrijk dat je erop kunt vertrouwen dat wij zorgvuldig met je gegevens omgaan. In dit privacybeleid leggen we uit welke gegevens we verzamelen via de App, waarom we dat doen, en welke rechten je hebt.

DigyFix.com (hierna: "wij", "ons" of "onze") is de verwerkingsverantwoordelijke voor de verwerking van je persoonsgegevens zoals beschreven in dit beleid.

1. Welke gegevens verzamelen we?

Afhankelijk van hoe je de App gebruikt, kunnen we de volgende persoonsgegevens van je verzamelen:

· Accountgegevens: Als je een account aanmaakt, verzamelen we je naam, e-mailadres en een wachtwoord.
· Klus- en Projectgegevens: Informatie die je invoert om je klus te plannen, zoals gekozen vakgebieden, specifieke klussen, ingevoerde afmetingen (lengte, breedte, hoogte), geselecteerde materialen en gereedschappen.
· Locatiegegevens (indien van toepassing): Als je toestemming geeft, kunnen we je globale locatie gebruiken om bouwmarkten of "De Vakman" in jouw buurt te vinden. Dit kun je altijd uitschakelen in je telefooninstellingen.
· Betalingsgegevens: Voor het afsluiten van een abonnement verwerken we factuurgegevens. Betalingen worden verwerkt door een beveiligde, externe betaalprovider. Wij slaan zelf geen volledige creditcardgegevens op.
· Communicatiegegevens: Als je contact met ons opneemt (bijvoorbeeld via de klantenservice of de FAQ), bewaren we deze correspondentie.
· Technische Gegevens: Informatie over je apparaat (type telefoon, besturingssysteem), IP-adres, app-versie en crash-rapporten. Dit helpt ons de App te verbeteren en te beveiligen.

2. Waarom verwerken we deze gegevens? (Doeleinden)

Wij gebruiken je gegevens uitsluitend voor de volgende doeleinden:

· Om de App te laten werken: Je klusgegevens gebruiken we om materialen te berekenen, prijzen te tonen en stap-voor-stap handleidingen te genereren.
· Accountbeheer: Om je in te laten loggen en je voortgang op te slaan.
· Abonnementen en Betalingen: Om je abonnement te activeren en te factureren.
· Klantenservice: Om je vragen te beantwoorden via ons supportkanaal.
· Verbetering van de App: Door middel van geanonimiseerde statistieken en crash-logs.
· Communicatie (met jouw toestemming): Om je updates, nieuwsbrieven of promoties te sturen.

3. Op welke rechtsgrond baseren we dit?

Wij verwerken je gegevens op basis van de volgende rechtsgronden uit de Algemene Verordening Gegevensbescherming (AVG):

· Uitvoering van een overeenkomst: Omdat je gebruikmaakt van onze App en/of een abonnement hebt afgesloten.
· Toestemming: Voor specifieke zaken, zoals het versturen van marketing-e-mails of het gebruik van GPS-locatie.
· Gerechtvaardigd belang: Om de App te verbeteren, te beveiligen tegen fraude en onze dienstverlening te optimaliseren.

4. Delen we je gegevens met derden?

Wij verkopen je gegevens nooit aan derden. We delen je gegevens alleen als dat strikt noodzakelijk is:

· Met "De Vakman": Als je expliciet kiest voor de optie "Vraag eenvoudig een offerte aan" (Stap 7 in de app), delen we de door jou ingevulde klusomschrijving en afmetingen met de betreffende vakman of het aangesloten netwerk.
· Met Dienstverleners: Bedrijven die ons helpen met de App, zoals hostingproviders, betaalproviders en analytics-diensten. Zij mogen je gegevens alleen gebruiken om hun dienst aan ons te leveren.
· Wettelijke verplichtingen: Als de wet ons hiertoe verplicht (bijv. bij fraudeonderzoek).

5. Bewaartermijnen

Wij bewaren je persoonsgegevens niet langer dan strikt noodzakelijk is voor de doeleinden waarvoor ze zijn verzameld.

· Je accountgegevens bewaren we zolang je een actief account hebt.
· Factuurgegevens bewaren we 7 jaar vanwege de fiscale bewaarplicht.
· Als je je account verwijdert, verwijderen of anonimiseren we je gegevens binnen 30 dagen, tenzij er een wettelijke bewaarplicht geldt.

6. Beveiliging van je gegevens

DigyFix.com neemt de bescherming van je gegevens serieus en neemt passende maatregelen om misbruik, verlies, onbevoegde toegang, ongewenste openbaarmaking en ongeoorloofde wijziging tegen te gaan. De verbinding met de App is beveiligd via SSL/TLS.

7. Jouw rechten

Op grond van de AVG heb je een aantal rechten met betrekking tot je persoonsgegevens:

· Recht op inzage: Je kunt opvragen welke gegevens wij van je hebben.
· Recht op rectificatie: Je kunt onjuiste gegevens laten aanpassen.
· Recht op gegevenswissing (Vergetelheid): Je kunt vragen om je gegevens te verwijderen.
· Recht op beperking van de verwerking: Je kunt vragen om minder gegevens te laten verwerken.
· Recht op dataportabiliteit: Je kunt je gegevens opvragen in een gangbaar bestandsformaat.
· Recht van bezwaar: Je kunt bezwaar maken tegen het gebruik van je gegevens voor marketing.

Om gebruik te maken van je rechten, kun je contact met ons opnemen via de gegevens onderaan dit document. We reageren binnen 30 dagen op je verzoek. Je hebt ook altijd het recht om een klacht in te dienen bij de Autoriteit Persoonsgegevens in Nederland.

8. Kinderen

Onze App is niet gericht op kinderen onder de 16 jaar. Wij verzamelen niet bewust persoonsgegevens van kinderen onder de 16 jaar. Als je vermoedt dat een kind jonger dan 16 jaar gegevens heeft verstrekt, neem dan contact met ons op, zodat we deze kunnen verwijderen.

9. Wijzigingen in dit Privacybeleid

Wij kunnen dit privacybeleid van tijd tot tijd aanpassen (bijvoorbeeld bij nieuwe functies in de App). De meest recente versie is altijd te vinden in de App en op onze website (www.easy4diy.com). Bij ingrijpende wijzigingen zullen we je via de App of per e-mail op de hoogte stellen.

10. Contact

Heb je vragen over dit privacybeleid of over de manier waarop wij met je gegevens omgaan? Neem dan contact met ons op:

Verwerkingsverantwoordelijke:

· Bedrijf: DigyFix.com (Moederbedrijf van Easy4Diy)
· Adres: Stationsstraat 109, 3112 VT Schiedam, Nederland
· KvK-nummer: 42089918
· Website Moederbedrijf: www.digyfix.com

Contactgegevens voor de Applicatie (Easy4Diy):

· Website App: www.easy4diy.com
· E-mail (Gebruikers & Support): Info@Easy4Diy.com
· E-mail (Algemeen/Administratie): Easy4Diy@hotmail.com en DigyFix@hotmail.com''';

  static const privacyBodyEn = '''Welcome to Easy4Diy. Easy4Diy is an application (the "App") and a trade name of DigyFix.com. We respect your privacy and want you to trust that we handle your data with care. This privacy policy explains which data we collect through the App, why we do that, and which rights you have.

DigyFix.com ("we", "us" or "our") is the controller for the processing of your personal data as described in this policy.

1. Which data do we collect?

Depending on how you use the App, we may collect the following personal data:

· Account data: If you create an account, we collect your name, email address and a password.
· Job and project data: Information you enter to plan a job, such as the chosen trade, the specific job, the measurements (length, width, height), and the selected materials and tools.
· Location data (if applicable): If you give permission, we can use your general location to find hardware stores or "The Tradesperson" near you. You can always turn this off in your phone settings.
· Payment data: To take out a subscription we process billing details. Payments are handled by a secure external payment provider. We do not store full credit-card details ourselves.
· Communication data: If you contact us (for example through customer service or the FAQ), we keep that correspondence.
· Technical data: Information about your device (phone type, operating system), IP address, app version and crash reports. This helps us improve and secure the App.

2. Why do we process this data?

We use your data only for the following purposes:

· To run the App: We use your job data to calculate materials, show prices and generate step-by-step guides.
· Account management: So you can sign in and we can save your progress.
· Subscriptions and payments: To activate and invoice your subscription.
· Customer service: To answer your questions through our support channel.
· Improving the App: Through anonymised statistics and crash logs.
· Communication (with your consent): To send you updates, newsletters or promotions.

3. What is the legal basis?

We process your data on the following bases from the General Data Protection Regulation (GDPR):

· Performance of a contract: Because you use our App and/or have taken out a subscription.
· Consent: For specific things, such as sending marketing emails or using GPS location.
· Legitimate interest: To improve the App, protect it against fraud and optimise our service.

4. Do we share your data with third parties?

We never sell your data to third parties. We share your data only when that is strictly necessary:

· With "The Tradesperson": If you explicitly choose "Easily request a quote" (step 7 in the app), we share the job description and measurements you entered with that tradesperson or the connected network.
· With service providers: Companies that help us with the App, such as hosting providers, payment providers and analytics services. They may use your data only to provide their service to us.
· Legal obligations: If the law requires us to (for example in a fraud investigation).

5. Retention

We do not keep your personal data longer than is strictly necessary for the purposes for which it was collected.

· We keep your account data for as long as you have an active account.
· We keep invoice data for 7 years because of the tax retention duty.
· If you delete your account, we delete or anonymise your data within 30 days, unless a legal retention duty applies.

6. Security of your data

DigyFix.com takes the protection of your data seriously and takes appropriate measures against misuse, loss, unauthorised access, unwanted disclosure and unauthorised alteration. The connection to the App is secured with SSL/TLS.

7. Your rights

Under the GDPR you have a number of rights regarding your personal data:

· Right of access: You can ask which data we hold about you.
· Right to rectification: You can have incorrect data corrected.
· Right to erasure: You can ask us to delete your data.
· Right to restriction of processing: You can ask us to process less of your data.
· Right to data portability: You can ask for your data in a common file format.
· Right to object: You can object to the use of your data for marketing.

To use your rights, contact us with the details at the bottom of this document. We respond to your request within 30 days. You also always have the right to lodge a complaint with the Dutch Data Protection Authority (Autoriteit Persoonsgegevens).

8. Children

Our App is not aimed at children under 16. We do not knowingly collect personal data from children under 16. If you suspect that a child under 16 has provided data, contact us so we can delete it.

9. Changes to this privacy policy

We may change this privacy policy from time to time (for example when the App gains new features). The latest version is always available in the App and on our website (www.easy4diy.com). For major changes we will notify you through the App or by email.

10. Contact

Do you have questions about this privacy policy or about how we handle your data? Contact us:

Controller:

· Company: DigyFix.com (parent company of Easy4Diy)
· Address: Stationsstraat 109, 3112 VT Schiedam, the Netherlands
· Chamber of Commerce number: 42089918
· Parent-company website: www.digyfix.com

Contact details for the application (Easy4Diy):

· App website: www.easy4diy.com
· Email (users & support): Info@Easy4Diy.com
· Email (general / administration): Easy4Diy@hotmail.com and DigyFix@hotmail.com''';

  static const termsBody = '''Easy4DIY is een applicatie en handelsnaam van DigyFix.com.

1. Gebruik van de app
De berekeningen, materiaallijsten en prijzen in de app zijn een indicatie. Prijzen bij de bouwmarkt kunnen afwijken door acties, locatie of leveringskosten.

2. Abonnement
Een abonnement sluit je af en zeg je op via je Google Play- of Apple-account. De betaling loopt via die winkel.

3. Account
Je kunt je account en gegevens verwijderen via Instellingen of door contact op te nemen met support. Wij verwijderen je gegevens binnen 30 dagen, tenzij een wettelijke bewaarplicht geldt.

4. Contact
DigyFix.com
Stationsstraat 109, 3112 VT Schiedam
KvK-nummer: 42089918
E-mail: Info@Easy4Diy.com
Website: www.easy4diy.com''';

  static const termsBodyEn = '''Easy4DIY is an application and a trade name of DigyFix.com.

1. Use of the app
The calculations, material lists and prices in the app are an indication. Hardware-store prices can differ because of offers, location or delivery costs.

2. Subscription
You take out and cancel a subscription through your Google Play or Apple account. Payment runs through that store.

3. Account
You can delete your account and data through Settings or by contacting support. We delete your data within 30 days, unless a legal retention duty applies.

4. Contact
DigyFix.com
Stationsstraat 109, 3112 VT Schiedam
Chamber of Commerce number: 42089918
Email: Info@Easy4Diy.com
Website: www.easy4diy.com''';

  static const helpBody = '''Hoe kunnen we je helpen?
Welkom bij de helpdesk van Easy4Diy. We willen dat je klus zo soepel mogelijk verloopt. Bekijk hieronder de meestgestelde vragen of neem direct contact met ons op.

Veelgestelde Vragen (FAQ)

1. Hoe werkt de Easy4Diy app precies?
De app begeleidt je in 7 eenvoudige stappen. Jij kiest je vakgebied, de klus en de afmetingen (Stap 1 t/m 3). Vervolgens rekent de app automatisch de materialen, prijzen en gereedschappen voor je uit (Stap 4 t/m 7). Zo weet je precies wat je nodig hebt voordat je naar de bouwmarkt gaat.

2. Werkt de app ook zonder internet?
Ja, de basisinformatie en je opgeslagen klussen zijn offline beschikbaar. Let op: voor het live ophalen van de meest actuele prijzen en het bekijken van video's heb je wel een internetverbinding nodig.

3. Zijn de prijzen in de app actueel?
De app rekent met de meest recente gemiddelde prijzen van bouwmarkten. Houd er rekening mee dat prijzen kunnen afwijken door acties, locatie of leveringskosten. De app geeft je een zeer goede indicatie van de kosten.

4. Hoe werkt het jaarabonnement en de korting?
Je kunt gebruikmaken van een jaarabonnement met 45% korting (dat staat gelijk aan 5 maanden cadeau). Je kunt je abonnement beheren en opzeggen via de instellingen van je Google Play- of Apple-account.

5. Kan ik een offerte aanvragen bij een echte vakman?
Ja, dat is Stap 7 in de app. Als je een klus hebt ingevoerd, kun je kiezen voor "De Vakman". De app stuurt jouw klusomschrijving en afmetingen dan door naar het netwerk van aangesloten professionals. Zij nemen vervolgens contact met je op voor een offerte.

6. Ik ben mijn wachtwoord vergeten, wat nu?
Ga naar het inlogscherm en klik op "Wachtwoord vergeten?". Je ontvangt dan een e-mail met instructies om een nieuw wachtwoord in te stellen.

7. Hoe kan ik mijn account verwijderen?
Je hebt het recht om je account en gegevens te verwijderen. Ga naar Instellingen > Overig > Account verwijderen (of neem contact op met onze support). Wij verwijderen je gegevens binnen 30 dagen, tenzij er een wettelijke bewaarplicht geldt.

Staat je vraag er niet tussen?

Ons supportteam staat klaar om je te helpen! We streven ernaar om je vraag binnen 2 werkdagen te beantwoorden.

· E-mail ons: Info@Easy4Diy.com
· Bekijk de video-uitleg: Hoe werkt Easy4Diy?

Heb je een suggestie voor de app of loop je tegen een technische fout aan? Laat het ons weten via de mail! We bouwen de app samen met jou.''';

  static const helpBodyEn = '''How can we help?
Welcome to the Easy4Diy help desk. We want your job to go as smoothly as possible. Read the frequently asked questions below or contact us directly.

Frequently asked questions (FAQ)

1. How does the Easy4Diy app work?
The app guides you in 7 simple steps. You choose the trade, the job and the measurements (steps 1 to 3). The app then calculates the materials, prices and tools for you (steps 4 to 7). That way you know exactly what you need before you go to the hardware store.

2. Does the app work without internet?
Yes, the basic information and your saved jobs are available offline. Note: you do need an internet connection to fetch the latest prices and to watch videos.

3. Are the prices in the app up to date?
The app calculates with the latest average hardware-store prices. Prices can differ because of offers, location or delivery costs. The app gives you a solid indication of the cost.

4. How do the yearly subscription and the discount work?
You can use a yearly subscription with a 45% discount (equal to 5 months free). You can manage and cancel your subscription in the settings of your Google Play or Apple account.

5. Can I request a quote from a real tradesperson?
Yes, that is step 7 in the app. After you enter a job, you can choose "The Tradesperson". The app then sends your job description and measurements to the network of connected professionals. They contact you for a quote.

6. I forgot my password. What now?
Go to the sign-in screen and tap "Forgot password?". You will receive an email with instructions to set a new password.

7. How can I delete my account?
You have the right to delete your account and data. Go to Settings > Other > Delete account (or contact our support). We delete your data within 30 days, unless a legal retention duty applies.

Is your question not listed?

Our support team is ready to help. We aim to answer your question within 2 working days.

· Email us: Info@Easy4Diy.com
· Watch the video: How does Easy4Diy work?

Do you have a suggestion for the app, or did you run into a technical error? Tell us by email. We build the app together with you.''';

  static const aboutBody = '''Stap voor stap.
Dat is ons motto! Easy4DIY is dé app die klussen zonder stress mogelijk maakt. Of je nu een beginner bent of een ervaren klusser, wij begeleiden je stap voor stap van het eerste idee tot het eindresultaat.

Met onze slimme app bereken je eenvoudig de benodigde materialen, gereedschappen en kosten voor jouw project. Jij zet de eerste stappen en kiest de afmetingen, de app doet de rest. Zo weet je precies waar je aan begint en hoef je niet onnodig vaak naar de bouwmarkt. Bespaar tijd, geld en frustratie, en start vandaag nog met jouw klus!

App Versie:
Version 10.0

Ontwikkelaar:
Deze applicatie is een product van DigyFix.com.
Stationsstraat 109, 3112 VT Schiedam
KvK-nummer: 42089918

Contact & Support:
Voor vragen, suggesties of technische ondersteuning kun je contact met ons opnemen via:
E-mail: Info@Easy4Diy.com
Website: www.easy4diy.com

©️ 2024 DigyFix.com. Alle rechten voorbehouden.''';

  static const aboutBodyEn = '''Step by step.
That is our motto. Easy4DIY is the app that makes jobs possible without stress. Whether you are a beginner or an experienced DIYer, we guide you step by step from the first idea to the finished result.

With our app you calculate the materials, tools and costs for your project. You take the first steps and choose the measurements, and the app does the rest. You know exactly what you are starting, and you do not have to go to the hardware store more often than needed. Save time, money and frustration, and start your job today.

App version:
Version 10.0

Developer:
This application is a product of DigyFix.com.
Stationsstraat 109, 3112 VT Schiedam
Chamber of Commerce number: 42089918

Contact & support:
For questions, suggestions or technical support you can contact us at:
Email: Info@Easy4Diy.com
Website: www.easy4diy.com

©️ 2024 DigyFix.com. All rights reserved.''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Utils.kDarkBlue,
        foregroundColor: Colors.white,
        title: Text(
          title,
          style: Utils.getTextStyle(
            baseSize: 16,
            isBold: true,
            color: Colors.white,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            body,
            style: Utils.getTextStyle(
              baseSize: 14,
              isBold: false,
              color: Colors.black87,
            ),
          ),
          if (emailLabel != null) ...[
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: Utils.sendMail,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Utils.kOrange,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  emailLabel!,
                  style: Utils.getTextStyle(
                    baseSize: 14,
                    isBold: true,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
