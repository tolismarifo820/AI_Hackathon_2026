---

#  MoneyBall AI: Google Boy Dashboard

Το **MoneyBall AI** είναι ένας προηγμένος Intelligent Agent που μετατρέπει τα σύνθετα βιομετρικά δεδομένα αθλητών σε κλινικές αναλύσεις και προβλέψεις τραυματισμών. Χρησιμοποιεί μια υβριδική προσέγγιση γνώσης, συνδυάζοντας ιδιωτικά δεδομένα από μια βάση **MySQL** με παγκόσμια αθλητική γνώση μέσω του **Wikipedia API**.

## 🧠 Τεχνική Αρχιτεκτονική

Το σύστημα ακολουθεί μια modular αρχιτεκτονική βασισμένη σε microservices, πλήρως "containerized" με Docker:

* 
**AI Reasoning Engine**: LangChain SQL Agent βασισμένος στο μοντέλο **GPT-4.1**.


* **Backend API**: **FastAPI** (Python 3.9-slim) για τη διαχείριση των prompts και της μνήμης (ChatMessageHistory).
* **Frontend Dashboard**: **Streamlit** για διαδραστική οπτικοποίηση δεδομένων και live chat.
* **Database**: **MySQL 8.0** για την αποθήκευση βιομετρικών στοιχείων, ιστορικού τραυματισμών και wearables data.

---

## 🚀 Βασικά Χαρακτηριστικά

* 
**Hybrid Data Sourcing**: Ο Agent μπορεί να ανακτήσει ταυτόχρονα το Heart Rate ενός αθλητή από την SQL και το ιατρικό του ιστορικό από τη Wikipedia.


* **Medical Metrics Dashboard**: Live παρακολούθηση της ετοιμότητας της ομάδας (Squad Readiness) και των αθλητών υψηλού κινδύνου.
* **Resilient Design**: Ενσωματωμένο **Exponential Backoff Retry Logic** (15 προσπάθειες) για τη διασφάλιση της σύνδεσης backend-database κατά την εκκίνηση.
* **Role-Based Access Control (RBAC)**: Έτοιμα SQL σενάρια για διαχωρισμό δικαιωμάτων μεταξύ Αθλητών, Προπονητών και Γιατρών.

---

## 🛠️ Οδηγίες Εγκατάστασης

### 1. Ρύθμιση Περιβάλλοντος

Δημιουργήστε ένα αρχείο `.env` στον κεντρικό φάκελο με τις εξής παραμέτρους:

```env
OPENAI_API_KEY=your_key_here
DATABASE_URL=mysql+pymysql://root:root_pass@db:3306/biodatarace

```

### 2. Deployment με Docker

Εκτελέστε την παρακάτω εντολή για το χτίσιμο και την εκκίνηση των υπηρεσιών:

```powershell
docker-compose up -d --build

```

### 3. Πρόσβαση

* 
**Dashboard**: `http://localhost:8501` 


* 
**API Documentation**: `http://localhost:8000/docs` 



---

## 🧬 Γιατί GPT-4.1;

Η επιλογή του μοντέλου έγινε με βάση την ανάγκη για **Clinical Precision** και **Tool Reliability**:

| Χαρακτηριστικό | Πλεονέκτημα |
| --- | --- |
| **SQL Stability** | Υψηλή ακρίβεια στη σύνταξη JOIN queries χωρίς σφάλματα παραμέτρων.

 |
| **Context Window** | 1M tokens για πλήρη ανάλυση του database schema και του ιστορικού.

 |
| **Reasoning** | Μετατροπή "ξερών" δεδομένων σε ιατρική αξιολόγηση (π.χ. ανάλυση σοβαρότητας αποθεραπείας).

 |

---

## 📊 Παραδείγματα Χρήσης

* 
*"Ποιοι αθλητές είναι τραυματίες και ποιο είναι το πλάνο αποκατάστασής τους;"* 


* 
*"Σύγκρινε τη σοβαρότητα των τραυματισμών μεταξύ του Κώστα και του Usain."* 


* 
*"Ποιος έχει τον υψηλότερο κίνδυνο τραυματισμού βάσει των τελευταίων 3 βιομετρικών μετρήσεων;"* 



---
