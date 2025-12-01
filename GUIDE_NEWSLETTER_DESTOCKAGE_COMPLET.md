# 🚀 GUIDE COMPLET BREVO - PREMIÈRE CAMPAGNE EMAIL
## Qualiwatt "Noël avant l'heure" - TVA 5,5%

---

## 📋 TABLE DES MATIÈRES
1. [Setup Initial Brevo](#setup-initial)
2. [Import des Leads](#import-leads)
3. [Création des Listes Segmentées](#segmentation)
4. [Configuration Campagne 1](#campagne1)
5. [Configuration Campagne 2 & 3](#campagne2)
6. [Optimisation & Monitoring](#monitoring)
7. [Troubleshooting](#troubleshooting)

---

## <a name="setup-initial"></a>🔧 ÉTAPE 1 : SETUP INITIAL BREVO

### Créer un compte Brevo
1. Allez sur **https://www.brevo.com/**
2. Cliquez **"S'inscrire gratuitement"**
3. Remplissez :
   - Email : (votre email professionnel)
   - Mot de passe : (min 8 caractères)
   - Prénom : (votre prénom)
   - Nom : (votre nom)
   - Entreprise : **Qualiwatt**
   - Pays : **France**
4. Cliquez **"Créer un compte"**

### Valider votre email
- Vérifiez votre boîte email
- Cliquez le lien de confirmation
- Vous êtes connecté à Brevo ✅

### Vérifier votre adresse de sender
1. Allez dans **Paramètres > Senders** (en haut à droite)
2. Cliquez **"Ajouter un sender"**
3. Remplissez :
   - Nom : **Qualiwatt**
   - Email : **noreply@qualiwatt.com** (ou votre email)
   - Téléphone : **(votre numéro)**
4. Cliquez **"Ajouter"**
5. Brevo envoie une confirmation → vérifiez votre email

⚠️ **IMPORTANT** : Sans cette étape, vous ne pouvez pas envoyer !

---

## <a name="import-leads"></a>📥 ÉTAPE 2 : IMPORTER VOS LEADS

### Préparer le fichier
1. Vous avez : `LEADS_QUALIWATT_CLEANED.xlsx`
2. Ouvrez-le dans Excel
3. Assurez-vous que les colonnes sont :
   - Civilité | Nom | Prénom | Email | Tél (Normalisé) | Score Qualité | Statut

✅ **C'est bon** si vous voyez ces colonnes

### Importer dans Brevo
1. Dans Brevo, allez à **Contacts > Listes de contacts**
2. Cliquez **"Créer une liste"**
3. Donnez un nom : **"Qualiwatt_Noel_Tous"**
4. Cliquez **"Créer"**
5. Cliquez sur la liste créée
6. Cliquez **"Importer des contacts"**
7. Choisissez votre fichier `LEADS_QUALIWATT_CLEANED.xlsx`
8. Cliquez **"Continuer"**

### Mapper les colonnes
Brevo vous demande de "mapper" les colonnes :

```
Fichier                    →  Brevo Field
═══════════════════════════════════════════
Email                      →  Email *
Prénom                     →  PRENOM
Nom                        →  NOM
Civilité                   →  CIVILITE
Tél (Normalisé)            →  TELEPHONE
Score Qualité              →  SCORE_QUALITE
Statut                     →  STATUT
```

- Email = **OBLIGATOIRE** (marquez avec *)
- Cliquez sur chaque colonne et sélectionnez le champ correspondant
- Les autres sont optionnels mais utiles pour personnalisation

9. Cliquez **"Importer"**

⏳ **PATIENCE** : 10 000 contacts = quelques minutes

---

## <a name="segmentation"></a>🎯 ÉTAPE 3 : CRÉER 3 LISTES SEGMENTÉES

Une fois l'import terminé, créez 3 listes :

### LISTE 1 : "BF_Premium_Décideurs"
1. Allez dans **Contacts > Listes de contacts**
2. Cliquez **"Créer une liste"**
3. Nom : **BF_Premium_Décideurs**
4. Description : **Score >= 3.5 (meilleurs leads)**
5. Cliquez **"Créer"**
6. Cliquez sur la liste
7. Cliquez **"Ajouter des contacts"** → **"Utiliser le filtre"**
8. Configurer le filtre :
   ```
   SCORE_QUALITE  |  est supérieur ou égal à  |  3.5
   ```
9. Cliquez **"Appliquer"**

**Résultat attendu** : ~5 638 contacts

### LISTE 2 : "BF_Standard_Explorateurs"
1. Créer nouvelle liste : **BF_Standard_Explorateurs**
2. Ajouter des contacts avec filtre :
   ```
   SCORE_QUALITE  |  est supérieur ou égal à  |  2
   ET
   SCORE_QUALITE  |  est inférieur à          |  3.5
   ```

**Résultat attendu** : ~4 452 contacts

### LISTE 3 : "BF_Quick_Opportunité"
1. Créer nouvelle liste : **BF_Quick_Opportunité**
2. Ajouter des contacts avec filtre :
   ```
   SCORE_QUALITE  |  est inférieur à  |  2
   ```

**Résultat attendu** : ~990 contacts

✅ **VÉRIFICATION** : 5 638 + 4 452 + 990 = 11 080 ✅

---

## <a name="campagne1"></a>📧 ÉTAPE 4 : CRÉER CAMPAGNE 1 (DÉCIDEURS)

### Accéder à la création
1. Allez dans **Campaigns > Campaigns**
2. Cliquez **"Créer une campagne"**
3. Sélectionnez **"Email campaign"** (pas SMS, pas Automation)
4. Cliquez **"Créer"**

### Configurer les détails
1. **Nom de campagne** : `BF_2024_Premium_Lundi_09h`
2. **Audience** : Sélectionnez **"BF_Premium_Décideurs"**
3. Cliquez **"Continuer"**

### Ajouter le contenu
1. Cliquez **"Choisir un template"** → **"Créer à partir de zéro"**
2. **Sujet d'email** :

**OPTION A (Data-driven - testez celui-ci)** :
```
{{PRENOM}}, avant le 31 décembre : sécurisez votre TVA 5,5% solaire
```

**OPTION B (Émotionnel - backup)** :
```
{{PRENOM}}, votre cadeau énergétique avant Noël
```

3. **Prénom du sender** : `Qualiwatt`
4. **Email du sender** : `noreply@qualiwatt.com`

### Copier le template HTML
1. Cliquez **"Éditeur personnalisé"**
2. Cliquez **"Code HTML"**
3. Prenez le contenu du fichier `email_fortune500_noel.html`
4. Collez-le entièrement dans Brevo
5. Cliquez **"Appliquer"**

### Remplacer les variables
Dans Brevo, remplacez :
- `{{PRENOM}}` → déjà là ✅
- `{{LIEN_DEVIS}}` → votre URL (ex: https://qualiwatt.com/devis)
- `{{TELEPHONE}}` → votre numéro (ex: 01 23 45 67 89)
- `{{ADRESSE}}` → votre adresse
- `{{LIEN_UNSUBSCRIBE}}` → Brevo ajoute automatiquement
- `{{LIEN_PREFERENCES}}` → Brevo ajoute automatiquement
- `{{LIEN_MENTIONS}}` → votre URL mentions légales

### Configurer l'envoi
1. Allez dans **"Planifier"**
2. Sélectionnez **"Programmer"**
3. **Date** : Lundi (à venir)
4. **Heure** : 09:00
5. Cliquez **"Continuer"**

### Tester avant envoi
1. Cliquez **"Tester"**
2. Entrez VOTRE email
3. Cliquez **"Envoyer un test"**
4. **Vérifiez dans votre boîte** :
   - Le prénom s'affiche-t-il ? ✅
   - Les liens fonctionnent-ils ? ✅
   - Le design est-il correct (mobile + desktop) ? ✅

### Programmer l'envoi
1. Une fois testé, cliquez **"Programmer l'envoi"**
2. Confirmez la date/heure
3. Cliquez **"Programmer"**

✅ **CAMPAGNE 1 PRÊTE !**

---

## <a name="campagne2"></a>📧 ÉTAPE 5 & 6 : CRÉER CAMPAGNES 2 & 3

### CAMPAGNE 2 (Mercredi, Explorateurs)
1. Allez dans **Campaigns > Campaigns**
2. Cliquez **"Créer une campagne"**
3. **Même processus que Campagne 1**, MAIS :
   - Nom : `BF_2024_Standard_Mercredi_14h`
   - Audience : **BF_Standard_Explorateurs**
   - Sujet : `{{PRENOM}}, avant le 31 décembre : TVA réduite 5,5% solaire`
   - Programmer : **Mercredi 14:00**

### CAMPAGNE 3 (Vendredi, Opportunité)
1. Allez dans **Campaigns > Campaigns**
2. Cliquez **"Créer une campagne"**
3. **Même processus**, MAIS :
   - Nom : `BF_2024_Quick_Vendredi_19h`
   - Audience : **BF_Quick_Opportunité**
   - Sujet : `Votre fenêtre Noël Qualiwatt expire dimanche (code: {{PRENOM}})`
   - Programmer : **Vendredi 19:00**

---

## <a name="monitoring"></a>📊 ÉTAPE 7 : MONITORING & OPTIMISATION

### Pendant les 4 heures suivant l'envoi

1. Allez dans **Campaigns > Campaigns**
2. Cliquez sur votre campagne
3. Regardez en temps réel :
   ```
   Envoyés : 5 638
   Ouvertures : ??? (cible 35%+)
   Clics : ??? (cible 4%+)
   ```

### BENCHMARK À SUIVRE

```
MÉTRIQUE              CIBLE       BON        MAUVAIS
═════════════════════════════════════════════════════
Open Rate            35%+        28-35%     <20%
Click Rate           4%+         3-5%       <2%
Unsubscribe          <0.5%       0-0.3%     >1%
```

### Si les ouvertures sont faibles (< 25%)
1. Vérifiez : L'email a-t-il été envoyé ? (oui ?)
2. L'objet est-il bien visible ? (testez sur téléphone)
3. Attendez 24h (les emails continuent d'être ouverts)

### Si les clics sont bons mais pas de conversions
1. Vérifiez le lien devis → fonctionne-t-il ?
2. La page devis est-elle mobile-friendly ?
3. Le CTA est-il assez visible ?

---

## <a name="troubleshooting"></a>⚠️ TROUBLESHOOTING - PROBLÈMES COURANTS

### "Je n'ai pas reçu le test"
❌ Vérifier 1 : Votre sender est-il validé ? (Paramètres > Senders)
❌ Vérifier 2 : Avez-vous un filtre anti-spam actif ?
❌ Vérifier 3 : Attendez 5 minutes

### "Les variables {{PRENOM}} ne s'affichent pas"
❌ Vérifier 1 : Le champ PRENOM est-il mappé correctement ?
❌ Vérifier 2 : La syntaxe est-elle {{PRENOM}} (double accolade) ?
❌ Vérifier 3 : Tous les contacts ont-ils un prénom ?

### "Le design HTML n'apparaît pas bien"
❌ Vérifier 1 : Avez-vous mis le HTML dans "Éditeur personnalisé" ?
❌ Vérifier 2 : Y a-t-il des erreurs de syntaxe HTML ?
❌ Vérifier 3 : Testez sur mobile (les emails responsive c'est crucial)

### "L'envoi a échoué"
❌ Vérifier 1 : Votre compte est-il validé ? (vérifiez email + téléphone)
❌ Vérifier 2 : Avez-vous un plan Brevo payant ? (gratuit = limites)
❌ Vérifier 3 : Avez-vous assez de crédits email ? (gratuit = 300/jour)

---

## 📈 TRACKING & ANALYTICS AVANCÉE

### Ajouter un tracking UTM (optionnel mais utile)

Ajouter à TOUS les liens :

```
{{LIEN_DEVIS}}?utm_source=brevo&utm_medium=email&utm_campaign=noel_2024
```

Cela vous permet de voir dans Google Analytics d'où viennent vos conversions !

### Créer un tableau de bord Brevo

1. Allez dans **Dashboards**
2. Cliquez **"Créer un dashboard"**
3. Ajoutez des widgets :
   - Open rate par campagne
   - Click rate par campagne
   - Device breakdown
   - Top links clicked

---

## ✅ CHECKLIST AVANT PREMIER ENVOI

- [ ] Compte Brevo créé et validé
- [ ] Sender email validé (vérifiez email)
- [ ] Leads importés (10 080 contacts)
- [ ] 3 listes segmentées créées
- [ ] Campagne 1 créée et testée
- [ ] Sujet d'email < 50 caractères ✅
- [ ] {{PRENOM}} apparaît dans le test ✅
- [ ] Tous les liens fonctionnent ✅
- [ ] CTA visible sur mobile ✅
- [ ] Campagne 2 programmée (Mercredi)
- [ ] Campagne 3 programmée (Vendredi)
- [ ] Vous avez votre URL devis ✅
- [ ] Vous avez votre numéro SAV ✅

---

## 🎓 CONSEILS POUR MAXIMISER RÉSULTATS

### TIMING D'ENVOI (Science-backed)
- **Lundi 9h** : Meilleur taux ouverture (avant travail)
- **Mercredi 14h** : Bonne pause déj (réflexion)
- **Vendredi 19h** : Soirée (relax, decision-making)

### SUJET D'EMAIL (A/B Testing)
- Mettez le prénom au début ({{PRENOM}}, ...)
- Utilisez des chiffres (5,5%, 31 décembre, etc.)
- Créez urgence (expire, avant, limité)
- Testez DEUX versions = split 50/50

### MOBILE-FIRST
- 65% des emails ouverts sur TÉLÉPHONE
- Testez TOUJOURS sur téléphone
- CTA bouton (pas lien texte) sur téléphone

### FOLLOW-UP SEQUENCE (BONUS)
Après première campagne, envoyez :
1. **Jour 2** : "Vous avez manqué ?" (non-openers)
2. **Jour 4** : Témoignage + social proof
3. **Jour 6** : "Les créneaux s'épuisent" (urgence)
4. **Jour 7** : "Dernier jour avant année nouvelle"

Cela ajoute 25-35% à vos conversions !

---

## 💡 RESSOURCES BREVO

- **Support Brevo** : https://support.brevo.com/hc/fr
- **Knowledge Base** : https://docs.brevo.com
- **Tutoriels vidéo** : https://www.youtube.com/BrevoMarketing

---

## 🎯 RÉSULTAT ATTENDU APRÈS CAMPAGNE 1

```
Envoyés          : 5 638
Taux ouverture   : 35-42%  → 1 973 - 2 368 opens
Taux clic        : 4-6%    → 79 - 142 clics
Taux conversion  : 2-4%    → 1.6 - 5.7 devis

CHIFFRE D'AFFAIRES ESTIMÉ : €40 000 - €140 000
```

**C'est juste une estimation !** Les vrais chiffres dépendent de votre offre + prix.

---

**Vous êtes prêt(e) pour votre première campagne ! 🚀**

Des questions pendant la mise en place ? Revenez-moi ! 💪
