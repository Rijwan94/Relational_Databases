# State Bank of India (SBI) — Product Dissection & Relational Database Schema

End-to-end financial product dissection and normalized **37-table PostgreSQL relational database design** (`sbi_pb`) completed for the **AlmaBetter Module 3: Relational Databases (SQL) Capstone**.

- **Live Interactive Schema Explorer:** [Open Live SBI Schema (`sbi_pb.html`)](https://rijwan94.github.io/Practice/sbi_pb.html)
- **Full Documentation:** `PRODUCT DISSECTION of SBI -Rijwan Shaikh.pdf`
- **SQL DDL Export:** `sbi_pb_plain_export.sql` *(37 normalized tables)*
- **ERD Diagram:** `sbi_pb_erd.png`
- **Certificate ID:** `90503174400351` (06.10.2025) • [Verify on LinkedIn](https://www.linkedin.com/posts/rijwanshaikh_almabetter-certification-almabetter-activity-7459299383243612160-skbh)

---

### Schema Highlights (`sbi_pb`)
Reverse-engineered SBI's retail & digital banking workflows (YONO, Internet Banking, Deposits, Loans, Tax & Compliance) into **37 normalized relational entities** with strict Primary Key / Foreign Key referential integrity:

- **Core Customer & Account:** `customer`, `account`, `accounttypes`, `banks`, `branches`, `nominee`, `onlinebanking`, `digilocker`, `abbreviations`
- **Transactions & Controls:** `transaction`, `deposit`, `withdrawal`, `demanddraft`, `payments`, `standinginstruction`, `transferofaccount`, `transactionlimit`, `transactionsaudit`
- **Lending & Wealth Products:** `loan`, `loanclosure`, `fixeddeposit`, `recurringdeposit`, `golddeposit`, `bonds`, `mutualfund`, `assets`, `liabilities`, `insurance`, `financialgoals`, `crossselloffer`
- **Compliance & Auxiliary:** `taxfiling`, `tds`, `form15g15h`, `pensionslip`, `chequebook`, `safedepositlocker`, `notifications`, `interestrate`, `certificate`
