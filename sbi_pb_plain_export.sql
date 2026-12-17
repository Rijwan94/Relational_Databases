--
-- PostgreSQL database dump
--

-- Dumped from database version 16.3
-- Dumped by pg_dump version 16.3

-- Started on 2024-09-22 22:00:11

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 5 (class 2615 OID 25993)
-- Name: sbi_pb; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA sbi_pb;


ALTER SCHEMA sbi_pb OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 216 (class 1259 OID 26003)
-- Name: abbreviations; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.abbreviations (
    abbreviationid integer NOT NULL,
    abbreviation character varying(10),
    fullform character varying(255)
);


ALTER TABLE sbi_pb.abbreviations OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 26066)
-- Name: account; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.account (
    accountid integer NOT NULL,
    customerid integer,
    accountnumber character varying(20),
    accounttypeid integer,
    ifsccode character varying(11),
    micrcode character varying(9),
    branchname character varying(255),
    branchtelephonenumber character varying(15),
    balance numeric(15,2),
    dateopened date,
    status character varying(50),
    abbreviationid integer
);


ALTER TABLE sbi_pb.account OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 26008)
-- Name: accounttypes; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.accounttypes (
    accounttypeid integer NOT NULL,
    typename character varying(50),
    description text,
    abbreviationid integer
);


ALTER TABLE sbi_pb.accounttypes OWNER TO postgres;

--
-- TOC entry 248 (class 1259 OID 26614)
-- Name: assets; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.assets (
    assetid integer NOT NULL,
    customerid integer,
    assettype character varying(50),
    assetvalue numeric(15,2),
    purchasedate date,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.assets OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 26020)
-- Name: banks; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.banks (
    bankid integer NOT NULL,
    bankname character varying(255),
    ifsccode character varying(11),
    branch character varying(255),
    address text,
    contactnumber character varying(15),
    abbreviationid integer
);


ALTER TABLE sbi_pb.banks OWNER TO postgres;

--
-- TOC entry 244 (class 1259 OID 26534)
-- Name: bonds; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.bonds (
    bondid integer NOT NULL,
    customerid integer,
    bondtype character varying(50),
    investmentamount numeric(15,2),
    maturityamount numeric(15,2),
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.bonds OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 26032)
-- Name: branches; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.branches (
    branchid integer NOT NULL,
    bankid integer,
    branchname character varying(255),
    address text,
    contactnumber character varying(15),
    abbreviationid integer
);


ALTER TABLE sbi_pb.branches OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 26310)
-- Name: certificate; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.certificate (
    certificateid integer NOT NULL,
    customerid integer,
    certificatetype character varying(50),
    issuedate date,
    expirydate date,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.certificate OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 26133)
-- Name: chequebook; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.chequebook (
    chequebookid integer NOT NULL,
    accountid integer,
    issuedate date,
    numberofleaves integer,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.chequebook OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 26432)
-- Name: crossselloffer; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.crossselloffer (
    offerid integer NOT NULL,
    customerid integer,
    offertype character varying(50),
    offerdetails text,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.crossselloffer OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 26049)
-- Name: customer; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.customer (
    customerid integer NOT NULL,
    firstname character varying(255),
    middlename character varying(255),
    surname character varying(255),
    spousename character varying(255),
    dateofbirth date,
    bloodgroup character varying(10),
    mobilenumber character varying(15),
    emailid character varying(255),
    nomineedetails text,
    kycstatus character varying(50),
    permanentaddress text,
    currentaddress text,
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.customer OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 26153)
-- Name: demanddraft; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.demanddraft (
    demanddraftid integer NOT NULL,
    accountid integer,
    amount numeric(15,2),
    issueddate date,
    beneficiaryname character varying(255),
    branchname character varying(255),
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.demanddraft OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 26175)
-- Name: deposit; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.deposit (
    depositid integer NOT NULL,
    accountid integer,
    depositdate date,
    depositamount numeric(15,2),
    deposittype character varying(50),
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.deposit OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 26350)
-- Name: digilocker; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.digilocker (
    digilockerid integer NOT NULL,
    customerid integer,
    documenttype character varying(50),
    uploaddate date,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.digilocker OWNER TO postgres;

--
-- TOC entry 251 (class 1259 OID 26664)
-- Name: financialgoals; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.financialgoals (
    goalid integer NOT NULL,
    customerid integer,
    goaltype character varying(50),
    targetamount numeric(15,2),
    achievedamount numeric(15,2),
    targetdate date,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.financialgoals OWNER TO postgres;

--
-- TOC entry 245 (class 1259 OID 26554)
-- Name: fixeddeposit; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.fixeddeposit (
    depositid integer NOT NULL,
    customerid integer,
    depositamount numeric(15,2),
    interestrate numeric(5,2),
    maturitydate date,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.fixeddeposit OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 26454)
-- Name: form15g15h; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.form15g15h (
    formid integer NOT NULL,
    customerid integer,
    formtype character varying(50),
    filingdate date,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.form15g15h OWNER TO postgres;

--
-- TOC entry 247 (class 1259 OID 26594)
-- Name: golddeposit; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.golddeposit (
    depositid integer NOT NULL,
    customerid integer,
    goldweight numeric(10,2),
    depositamount numeric(15,2),
    maturitydate date,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.golddeposit OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 26290)
-- Name: insurance; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.insurance (
    insuranceid integer NOT NULL,
    customerid integer,
    policynumber character varying(50),
    coverageamount numeric(15,2),
    premiumamount numeric(15,2),
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.insurance OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 26275)
-- Name: interestrate; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.interestrate (
    rateid integer NOT NULL,
    accounttypeid integer,
    interestrate numeric(5,2),
    effectivedate date,
    status character varying(50),
    abbreviationid integer
);


ALTER TABLE sbi_pb.interestrate OWNER TO postgres;

--
-- TOC entry 249 (class 1259 OID 26634)
-- Name: liabilities; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.liabilities (
    liabilityid integer NOT NULL,
    customerid integer,
    liabilitytype character varying(50),
    liabilityamount numeric(15,2),
    duedate date,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.liabilities OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 26108)
-- Name: loan; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.loan (
    loanid integer NOT NULL,
    customerid integer,
    accountid integer,
    loantype character varying(50),
    principalamount numeric(15,2),
    interestrate numeric(5,2),
    tenure integer,
    emiamount numeric(15,2),
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.loan OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 26392)
-- Name: loanclosure; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.loanclosure (
    closureid integer NOT NULL,
    loanid integer,
    closuredate date,
    closureamount numeric(15,2),
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.loanclosure OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 26514)
-- Name: mutualfund; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.mutualfund (
    fundid integer NOT NULL,
    customerid integer,
    fundtype character varying(50),
    investmentamount numeric(15,2),
    currentvalue numeric(15,2),
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.mutualfund OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 26255)
-- Name: nominee; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.nominee (
    nomineeid integer NOT NULL,
    customerid integer,
    nomineename character varying(255),
    relationship character varying(50),
    nomineeshare numeric(5,2),
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.nominee OWNER TO postgres;

--
-- TOC entry 250 (class 1259 OID 26654)
-- Name: paymentmodes; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.paymentmodes (
    paymentmodeid integer NOT NULL,
    paymentmodename character varying(50),
    abbreviationid integer
);


ALTER TABLE sbi_pb.paymentmodes OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 26412)
-- Name: pensionslip; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.pensionslip (
    slipid integer NOT NULL,
    customerid integer,
    pensionamount numeric(15,2),
    issuedate date,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.pensionslip OWNER TO postgres;

--
-- TOC entry 246 (class 1259 OID 26574)
-- Name: recurringdeposit; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.recurringdeposit (
    depositid integer NOT NULL,
    customerid integer,
    depositamount numeric(15,2),
    interestrate numeric(5,2),
    maturitydate date,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.recurringdeposit OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 26330)
-- Name: safedepositlocker; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.safedepositlocker (
    lockerid integer NOT NULL,
    customerid integer,
    lockernumber character varying(20),
    branchname character varying(255),
    rentamount numeric(15,2),
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.safedepositlocker OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 26215)
-- Name: standinginstruction; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.standinginstruction (
    instructionid integer NOT NULL,
    accountid integer,
    instructiontype character varying(50),
    amount numeric(15,2),
    frequency character varying(50),
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.standinginstruction OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 26474)
-- Name: taxfiling; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.taxfiling (
    filingid integer NOT NULL,
    customerid integer,
    filingyear integer,
    filingamount numeric(15,2),
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.taxfiling OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 26494)
-- Name: tds; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.tds (
    tdsid integer NOT NULL,
    customerid integer,
    tdsamount numeric(15,2),
    tdsdate date,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.tds OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 26086)
-- Name: transaction; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.transaction (
    transactionid integer NOT NULL,
    accountid integer,
    transactiondate date,
    amount numeric(15,2),
    transactiontype character varying(50),
    description text,
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.transaction OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 26235)
-- Name: transactionlimit; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.transactionlimit (
    limitid integer NOT NULL,
    accountid integer,
    limittype character varying(50),
    limitamount numeric(15,2),
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.transactionlimit OWNER TO postgres;

--
-- TOC entry 252 (class 1259 OID 26684)
-- Name: transactionsaudit; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.transactionsaudit (
    auditid integer NOT NULL,
    transactionid integer,
    auditdate date,
    changes text,
    auditor character varying(255),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.transactionsaudit OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 26370)
-- Name: transferofaccount; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.transferofaccount (
    transferid integer NOT NULL,
    customerid integer,
    oldbranch character varying(255),
    newbranch character varying(255),
    transferdate date,
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.transferofaccount OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 26195)
-- Name: withdrawal; Type: TABLE; Schema: sbi_pb; Owner: postgres
--

CREATE TABLE sbi_pb.withdrawal (
    withdrawalid integer NOT NULL,
    accountid integer,
    withdrawaldate date,
    withdrawalamount numeric(15,2),
    status character varying(50),
    abbreviationid integer,
    accounttypeid integer
);


ALTER TABLE sbi_pb.withdrawal OWNER TO postgres;

--
-- TOC entry 5095 (class 0 OID 26003)
-- Dependencies: 216
-- Data for Name: abbreviations; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.abbreviations (abbreviationid, abbreviation, fullform) FROM stdin;
\.


--
-- TOC entry 5100 (class 0 OID 26066)
-- Dependencies: 221
-- Data for Name: account; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.account (accountid, customerid, accountnumber, accounttypeid, ifsccode, micrcode, branchname, branchtelephonenumber, balance, dateopened, status, abbreviationid) FROM stdin;
\.


--
-- TOC entry 5096 (class 0 OID 26008)
-- Dependencies: 217
-- Data for Name: accounttypes; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.accounttypes (accounttypeid, typename, description, abbreviationid) FROM stdin;
\.


--
-- TOC entry 5127 (class 0 OID 26614)
-- Dependencies: 248
-- Data for Name: assets; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.assets (assetid, customerid, assettype, assetvalue, purchasedate, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5097 (class 0 OID 26020)
-- Dependencies: 218
-- Data for Name: banks; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.banks (bankid, bankname, ifsccode, branch, address, contactnumber, abbreviationid) FROM stdin;
\.


--
-- TOC entry 5123 (class 0 OID 26534)
-- Dependencies: 244
-- Data for Name: bonds; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.bonds (bondid, customerid, bondtype, investmentamount, maturityamount, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5098 (class 0 OID 26032)
-- Dependencies: 219
-- Data for Name: branches; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.branches (branchid, bankid, branchname, address, contactnumber, abbreviationid) FROM stdin;
\.


--
-- TOC entry 5112 (class 0 OID 26310)
-- Dependencies: 233
-- Data for Name: certificate; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.certificate (certificateid, customerid, certificatetype, issuedate, expirydate, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5103 (class 0 OID 26133)
-- Dependencies: 224
-- Data for Name: chequebook; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.chequebook (chequebookid, accountid, issuedate, numberofleaves, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5118 (class 0 OID 26432)
-- Dependencies: 239
-- Data for Name: crossselloffer; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.crossselloffer (offerid, customerid, offertype, offerdetails, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5099 (class 0 OID 26049)
-- Dependencies: 220
-- Data for Name: customer; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.customer (customerid, firstname, middlename, surname, spousename, dateofbirth, bloodgroup, mobilenumber, emailid, nomineedetails, kycstatus, permanentaddress, currentaddress, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5104 (class 0 OID 26153)
-- Dependencies: 225
-- Data for Name: demanddraft; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.demanddraft (demanddraftid, accountid, amount, issueddate, beneficiaryname, branchname, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5105 (class 0 OID 26175)
-- Dependencies: 226
-- Data for Name: deposit; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.deposit (depositid, accountid, depositdate, depositamount, deposittype, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5114 (class 0 OID 26350)
-- Dependencies: 235
-- Data for Name: digilocker; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.digilocker (digilockerid, customerid, documenttype, uploaddate, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5130 (class 0 OID 26664)
-- Dependencies: 251
-- Data for Name: financialgoals; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.financialgoals (goalid, customerid, goaltype, targetamount, achievedamount, targetdate, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5124 (class 0 OID 26554)
-- Dependencies: 245
-- Data for Name: fixeddeposit; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.fixeddeposit (depositid, customerid, depositamount, interestrate, maturitydate, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5119 (class 0 OID 26454)
-- Dependencies: 240
-- Data for Name: form15g15h; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.form15g15h (formid, customerid, formtype, filingdate, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5126 (class 0 OID 26594)
-- Dependencies: 247
-- Data for Name: golddeposit; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.golddeposit (depositid, customerid, goldweight, depositamount, maturitydate, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5111 (class 0 OID 26290)
-- Dependencies: 232
-- Data for Name: insurance; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.insurance (insuranceid, customerid, policynumber, coverageamount, premiumamount, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5110 (class 0 OID 26275)
-- Dependencies: 231
-- Data for Name: interestrate; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.interestrate (rateid, accounttypeid, interestrate, effectivedate, status, abbreviationid) FROM stdin;
\.


--
-- TOC entry 5128 (class 0 OID 26634)
-- Dependencies: 249
-- Data for Name: liabilities; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.liabilities (liabilityid, customerid, liabilitytype, liabilityamount, duedate, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5102 (class 0 OID 26108)
-- Dependencies: 223
-- Data for Name: loan; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.loan (loanid, customerid, accountid, loantype, principalamount, interestrate, tenure, emiamount, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5116 (class 0 OID 26392)
-- Dependencies: 237
-- Data for Name: loanclosure; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.loanclosure (closureid, loanid, closuredate, closureamount, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5122 (class 0 OID 26514)
-- Dependencies: 243
-- Data for Name: mutualfund; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.mutualfund (fundid, customerid, fundtype, investmentamount, currentvalue, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5109 (class 0 OID 26255)
-- Dependencies: 230
-- Data for Name: nominee; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.nominee (nomineeid, customerid, nomineename, relationship, nomineeshare, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5129 (class 0 OID 26654)
-- Dependencies: 250
-- Data for Name: paymentmodes; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.paymentmodes (paymentmodeid, paymentmodename, abbreviationid) FROM stdin;
\.


--
-- TOC entry 5117 (class 0 OID 26412)
-- Dependencies: 238
-- Data for Name: pensionslip; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.pensionslip (slipid, customerid, pensionamount, issuedate, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5125 (class 0 OID 26574)
-- Dependencies: 246
-- Data for Name: recurringdeposit; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.recurringdeposit (depositid, customerid, depositamount, interestrate, maturitydate, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5113 (class 0 OID 26330)
-- Dependencies: 234
-- Data for Name: safedepositlocker; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.safedepositlocker (lockerid, customerid, lockernumber, branchname, rentamount, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5107 (class 0 OID 26215)
-- Dependencies: 228
-- Data for Name: standinginstruction; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.standinginstruction (instructionid, accountid, instructiontype, amount, frequency, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5120 (class 0 OID 26474)
-- Dependencies: 241
-- Data for Name: taxfiling; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.taxfiling (filingid, customerid, filingyear, filingamount, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5121 (class 0 OID 26494)
-- Dependencies: 242
-- Data for Name: tds; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.tds (tdsid, customerid, tdsamount, tdsdate, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5101 (class 0 OID 26086)
-- Dependencies: 222
-- Data for Name: transaction; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.transaction (transactionid, accountid, transactiondate, amount, transactiontype, description, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5108 (class 0 OID 26235)
-- Dependencies: 229
-- Data for Name: transactionlimit; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.transactionlimit (limitid, accountid, limittype, limitamount, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5131 (class 0 OID 26684)
-- Dependencies: 252
-- Data for Name: transactionsaudit; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.transactionsaudit (auditid, transactionid, auditdate, changes, auditor, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5115 (class 0 OID 26370)
-- Dependencies: 236
-- Data for Name: transferofaccount; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.transferofaccount (transferid, customerid, oldbranch, newbranch, transferdate, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 5106 (class 0 OID 26195)
-- Dependencies: 227
-- Data for Name: withdrawal; Type: TABLE DATA; Schema: sbi_pb; Owner: postgres
--

COPY sbi_pb.withdrawal (withdrawalid, accountid, withdrawaldate, withdrawalamount, status, abbreviationid, accounttypeid) FROM stdin;
\.


--
-- TOC entry 4779 (class 2606 OID 26007)
-- Name: abbreviations abbreviations_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.abbreviations
    ADD CONSTRAINT abbreviations_pkey PRIMARY KEY (abbreviationid);


--
-- TOC entry 4789 (class 2606 OID 26070)
-- Name: account account_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.account
    ADD CONSTRAINT account_pkey PRIMARY KEY (accountid);


--
-- TOC entry 4781 (class 2606 OID 26014)
-- Name: accounttypes accounttypes_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.accounttypes
    ADD CONSTRAINT accounttypes_pkey PRIMARY KEY (accounttypeid);


--
-- TOC entry 4843 (class 2606 OID 26618)
-- Name: assets assets_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.assets
    ADD CONSTRAINT assets_pkey PRIMARY KEY (assetid);


--
-- TOC entry 4783 (class 2606 OID 26026)
-- Name: banks banks_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.banks
    ADD CONSTRAINT banks_pkey PRIMARY KEY (bankid);


--
-- TOC entry 4835 (class 2606 OID 26538)
-- Name: bonds bonds_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.bonds
    ADD CONSTRAINT bonds_pkey PRIMARY KEY (bondid);


--
-- TOC entry 4785 (class 2606 OID 26038)
-- Name: branches branches_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.branches
    ADD CONSTRAINT branches_pkey PRIMARY KEY (branchid);


--
-- TOC entry 4813 (class 2606 OID 26314)
-- Name: certificate certificate_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.certificate
    ADD CONSTRAINT certificate_pkey PRIMARY KEY (certificateid);


--
-- TOC entry 4795 (class 2606 OID 26137)
-- Name: chequebook chequebook_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.chequebook
    ADD CONSTRAINT chequebook_pkey PRIMARY KEY (chequebookid);


--
-- TOC entry 4825 (class 2606 OID 26438)
-- Name: crossselloffer crossselloffer_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.crossselloffer
    ADD CONSTRAINT crossselloffer_pkey PRIMARY KEY (offerid);


--
-- TOC entry 4787 (class 2606 OID 26055)
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (customerid);


--
-- TOC entry 4797 (class 2606 OID 26159)
-- Name: demanddraft demanddraft_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.demanddraft
    ADD CONSTRAINT demanddraft_pkey PRIMARY KEY (demanddraftid);


--
-- TOC entry 4799 (class 2606 OID 26179)
-- Name: deposit deposit_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.deposit
    ADD CONSTRAINT deposit_pkey PRIMARY KEY (depositid);


--
-- TOC entry 4817 (class 2606 OID 26354)
-- Name: digilocker digilocker_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.digilocker
    ADD CONSTRAINT digilocker_pkey PRIMARY KEY (digilockerid);


--
-- TOC entry 4849 (class 2606 OID 26668)
-- Name: financialgoals financialgoals_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.financialgoals
    ADD CONSTRAINT financialgoals_pkey PRIMARY KEY (goalid);


--
-- TOC entry 4837 (class 2606 OID 26558)
-- Name: fixeddeposit fixeddeposit_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.fixeddeposit
    ADD CONSTRAINT fixeddeposit_pkey PRIMARY KEY (depositid);


--
-- TOC entry 4827 (class 2606 OID 26458)
-- Name: form15g15h form15g15h_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.form15g15h
    ADD CONSTRAINT form15g15h_pkey PRIMARY KEY (formid);


--
-- TOC entry 4841 (class 2606 OID 26598)
-- Name: golddeposit golddeposit_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.golddeposit
    ADD CONSTRAINT golddeposit_pkey PRIMARY KEY (depositid);


--
-- TOC entry 4811 (class 2606 OID 26294)
-- Name: insurance insurance_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.insurance
    ADD CONSTRAINT insurance_pkey PRIMARY KEY (insuranceid);


--
-- TOC entry 4809 (class 2606 OID 26279)
-- Name: interestrate interestrate_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.interestrate
    ADD CONSTRAINT interestrate_pkey PRIMARY KEY (rateid);


--
-- TOC entry 4845 (class 2606 OID 26638)
-- Name: liabilities liabilities_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.liabilities
    ADD CONSTRAINT liabilities_pkey PRIMARY KEY (liabilityid);


--
-- TOC entry 4793 (class 2606 OID 26112)
-- Name: loan loan_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.loan
    ADD CONSTRAINT loan_pkey PRIMARY KEY (loanid);


--
-- TOC entry 4821 (class 2606 OID 26396)
-- Name: loanclosure loanclosure_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.loanclosure
    ADD CONSTRAINT loanclosure_pkey PRIMARY KEY (closureid);


--
-- TOC entry 4833 (class 2606 OID 26518)
-- Name: mutualfund mutualfund_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.mutualfund
    ADD CONSTRAINT mutualfund_pkey PRIMARY KEY (fundid);


--
-- TOC entry 4807 (class 2606 OID 26259)
-- Name: nominee nominee_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.nominee
    ADD CONSTRAINT nominee_pkey PRIMARY KEY (nomineeid);


--
-- TOC entry 4847 (class 2606 OID 26658)
-- Name: paymentmodes paymentmodes_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.paymentmodes
    ADD CONSTRAINT paymentmodes_pkey PRIMARY KEY (paymentmodeid);


--
-- TOC entry 4823 (class 2606 OID 26416)
-- Name: pensionslip pensionslip_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.pensionslip
    ADD CONSTRAINT pensionslip_pkey PRIMARY KEY (slipid);


--
-- TOC entry 4839 (class 2606 OID 26578)
-- Name: recurringdeposit recurringdeposit_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.recurringdeposit
    ADD CONSTRAINT recurringdeposit_pkey PRIMARY KEY (depositid);


--
-- TOC entry 4815 (class 2606 OID 26334)
-- Name: safedepositlocker safedepositlocker_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.safedepositlocker
    ADD CONSTRAINT safedepositlocker_pkey PRIMARY KEY (lockerid);


--
-- TOC entry 4803 (class 2606 OID 26219)
-- Name: standinginstruction standinginstruction_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.standinginstruction
    ADD CONSTRAINT standinginstruction_pkey PRIMARY KEY (instructionid);


--
-- TOC entry 4829 (class 2606 OID 26478)
-- Name: taxfiling taxfiling_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.taxfiling
    ADD CONSTRAINT taxfiling_pkey PRIMARY KEY (filingid);


--
-- TOC entry 4831 (class 2606 OID 26498)
-- Name: tds tds_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.tds
    ADD CONSTRAINT tds_pkey PRIMARY KEY (tdsid);


--
-- TOC entry 4791 (class 2606 OID 26092)
-- Name: transaction transaction_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transaction
    ADD CONSTRAINT transaction_pkey PRIMARY KEY (transactionid);


--
-- TOC entry 4805 (class 2606 OID 26239)
-- Name: transactionlimit transactionlimit_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transactionlimit
    ADD CONSTRAINT transactionlimit_pkey PRIMARY KEY (limitid);


--
-- TOC entry 4851 (class 2606 OID 26690)
-- Name: transactionsaudit transactionsaudit_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transactionsaudit
    ADD CONSTRAINT transactionsaudit_pkey PRIMARY KEY (auditid);


--
-- TOC entry 4819 (class 2606 OID 26376)
-- Name: transferofaccount transferofaccount_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transferofaccount
    ADD CONSTRAINT transferofaccount_pkey PRIMARY KEY (transferid);


--
-- TOC entry 4801 (class 2606 OID 26199)
-- Name: withdrawal withdrawal_pkey; Type: CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.withdrawal
    ADD CONSTRAINT withdrawal_pkey PRIMARY KEY (withdrawalid);


--
-- TOC entry 4858 (class 2606 OID 26081)
-- Name: account account_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.account
    ADD CONSTRAINT account_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4859 (class 2606 OID 26076)
-- Name: account account_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.account
    ADD CONSTRAINT account_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4860 (class 2606 OID 26071)
-- Name: account account_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.account
    ADD CONSTRAINT account_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4852 (class 2606 OID 26015)
-- Name: accounttypes accounttypes_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.accounttypes
    ADD CONSTRAINT accounttypes_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4939 (class 2606 OID 26624)
-- Name: assets assets_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.assets
    ADD CONSTRAINT assets_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4940 (class 2606 OID 26629)
-- Name: assets assets_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.assets
    ADD CONSTRAINT assets_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4941 (class 2606 OID 26619)
-- Name: assets assets_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.assets
    ADD CONSTRAINT assets_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4853 (class 2606 OID 26027)
-- Name: banks banks_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.banks
    ADD CONSTRAINT banks_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4927 (class 2606 OID 26544)
-- Name: bonds bonds_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.bonds
    ADD CONSTRAINT bonds_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4928 (class 2606 OID 26549)
-- Name: bonds bonds_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.bonds
    ADD CONSTRAINT bonds_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4929 (class 2606 OID 26539)
-- Name: bonds bonds_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.bonds
    ADD CONSTRAINT bonds_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4854 (class 2606 OID 26044)
-- Name: branches branches_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.branches
    ADD CONSTRAINT branches_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4855 (class 2606 OID 26039)
-- Name: branches branches_bankid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.branches
    ADD CONSTRAINT branches_bankid_fkey FOREIGN KEY (bankid) REFERENCES sbi_pb.banks(bankid);


--
-- TOC entry 4894 (class 2606 OID 26320)
-- Name: certificate certificate_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.certificate
    ADD CONSTRAINT certificate_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4895 (class 2606 OID 26325)
-- Name: certificate certificate_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.certificate
    ADD CONSTRAINT certificate_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4896 (class 2606 OID 26315)
-- Name: certificate certificate_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.certificate
    ADD CONSTRAINT certificate_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4868 (class 2606 OID 26143)
-- Name: chequebook chequebook_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.chequebook
    ADD CONSTRAINT chequebook_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4869 (class 2606 OID 26138)
-- Name: chequebook chequebook_accountid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.chequebook
    ADD CONSTRAINT chequebook_accountid_fkey FOREIGN KEY (accountid) REFERENCES sbi_pb.account(accountid);


--
-- TOC entry 4870 (class 2606 OID 26148)
-- Name: chequebook chequebook_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.chequebook
    ADD CONSTRAINT chequebook_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4912 (class 2606 OID 26444)
-- Name: crossselloffer crossselloffer_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.crossselloffer
    ADD CONSTRAINT crossselloffer_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4913 (class 2606 OID 26449)
-- Name: crossselloffer crossselloffer_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.crossselloffer
    ADD CONSTRAINT crossselloffer_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4914 (class 2606 OID 26439)
-- Name: crossselloffer crossselloffer_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.crossselloffer
    ADD CONSTRAINT crossselloffer_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4856 (class 2606 OID 26056)
-- Name: customer customer_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.customer
    ADD CONSTRAINT customer_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4857 (class 2606 OID 26061)
-- Name: customer customer_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.customer
    ADD CONSTRAINT customer_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4871 (class 2606 OID 26165)
-- Name: demanddraft demanddraft_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.demanddraft
    ADD CONSTRAINT demanddraft_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4872 (class 2606 OID 26160)
-- Name: demanddraft demanddraft_accountid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.demanddraft
    ADD CONSTRAINT demanddraft_accountid_fkey FOREIGN KEY (accountid) REFERENCES sbi_pb.account(accountid);


--
-- TOC entry 4873 (class 2606 OID 26170)
-- Name: demanddraft demanddraft_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.demanddraft
    ADD CONSTRAINT demanddraft_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4874 (class 2606 OID 26185)
-- Name: deposit deposit_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.deposit
    ADD CONSTRAINT deposit_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4875 (class 2606 OID 26180)
-- Name: deposit deposit_accountid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.deposit
    ADD CONSTRAINT deposit_accountid_fkey FOREIGN KEY (accountid) REFERENCES sbi_pb.account(accountid);


--
-- TOC entry 4876 (class 2606 OID 26190)
-- Name: deposit deposit_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.deposit
    ADD CONSTRAINT deposit_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4900 (class 2606 OID 26360)
-- Name: digilocker digilocker_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.digilocker
    ADD CONSTRAINT digilocker_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4901 (class 2606 OID 26365)
-- Name: digilocker digilocker_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.digilocker
    ADD CONSTRAINT digilocker_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4902 (class 2606 OID 26355)
-- Name: digilocker digilocker_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.digilocker
    ADD CONSTRAINT digilocker_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4946 (class 2606 OID 26674)
-- Name: financialgoals financialgoals_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.financialgoals
    ADD CONSTRAINT financialgoals_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4947 (class 2606 OID 26679)
-- Name: financialgoals financialgoals_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.financialgoals
    ADD CONSTRAINT financialgoals_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4948 (class 2606 OID 26669)
-- Name: financialgoals financialgoals_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.financialgoals
    ADD CONSTRAINT financialgoals_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4930 (class 2606 OID 26564)
-- Name: fixeddeposit fixeddeposit_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.fixeddeposit
    ADD CONSTRAINT fixeddeposit_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4931 (class 2606 OID 26569)
-- Name: fixeddeposit fixeddeposit_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.fixeddeposit
    ADD CONSTRAINT fixeddeposit_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4932 (class 2606 OID 26559)
-- Name: fixeddeposit fixeddeposit_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.fixeddeposit
    ADD CONSTRAINT fixeddeposit_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4915 (class 2606 OID 26464)
-- Name: form15g15h form15g15h_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.form15g15h
    ADD CONSTRAINT form15g15h_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4916 (class 2606 OID 26469)
-- Name: form15g15h form15g15h_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.form15g15h
    ADD CONSTRAINT form15g15h_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4917 (class 2606 OID 26459)
-- Name: form15g15h form15g15h_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.form15g15h
    ADD CONSTRAINT form15g15h_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4936 (class 2606 OID 26604)
-- Name: golddeposit golddeposit_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.golddeposit
    ADD CONSTRAINT golddeposit_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4937 (class 2606 OID 26609)
-- Name: golddeposit golddeposit_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.golddeposit
    ADD CONSTRAINT golddeposit_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4938 (class 2606 OID 26599)
-- Name: golddeposit golddeposit_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.golddeposit
    ADD CONSTRAINT golddeposit_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4891 (class 2606 OID 26300)
-- Name: insurance insurance_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.insurance
    ADD CONSTRAINT insurance_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4892 (class 2606 OID 26305)
-- Name: insurance insurance_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.insurance
    ADD CONSTRAINT insurance_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4893 (class 2606 OID 26295)
-- Name: insurance insurance_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.insurance
    ADD CONSTRAINT insurance_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4889 (class 2606 OID 26285)
-- Name: interestrate interestrate_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.interestrate
    ADD CONSTRAINT interestrate_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4890 (class 2606 OID 26280)
-- Name: interestrate interestrate_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.interestrate
    ADD CONSTRAINT interestrate_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4942 (class 2606 OID 26644)
-- Name: liabilities liabilities_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.liabilities
    ADD CONSTRAINT liabilities_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4943 (class 2606 OID 26649)
-- Name: liabilities liabilities_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.liabilities
    ADD CONSTRAINT liabilities_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4944 (class 2606 OID 26639)
-- Name: liabilities liabilities_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.liabilities
    ADD CONSTRAINT liabilities_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4864 (class 2606 OID 26123)
-- Name: loan loan_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.loan
    ADD CONSTRAINT loan_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4865 (class 2606 OID 26118)
-- Name: loan loan_accountid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.loan
    ADD CONSTRAINT loan_accountid_fkey FOREIGN KEY (accountid) REFERENCES sbi_pb.account(accountid);


--
-- TOC entry 4866 (class 2606 OID 26128)
-- Name: loan loan_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.loan
    ADD CONSTRAINT loan_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4867 (class 2606 OID 26113)
-- Name: loan loan_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.loan
    ADD CONSTRAINT loan_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4906 (class 2606 OID 26402)
-- Name: loanclosure loanclosure_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.loanclosure
    ADD CONSTRAINT loanclosure_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4907 (class 2606 OID 26407)
-- Name: loanclosure loanclosure_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.loanclosure
    ADD CONSTRAINT loanclosure_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4908 (class 2606 OID 26397)
-- Name: loanclosure loanclosure_loanid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.loanclosure
    ADD CONSTRAINT loanclosure_loanid_fkey FOREIGN KEY (loanid) REFERENCES sbi_pb.loan(loanid);


--
-- TOC entry 4924 (class 2606 OID 26524)
-- Name: mutualfund mutualfund_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.mutualfund
    ADD CONSTRAINT mutualfund_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4925 (class 2606 OID 26529)
-- Name: mutualfund mutualfund_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.mutualfund
    ADD CONSTRAINT mutualfund_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4926 (class 2606 OID 26519)
-- Name: mutualfund mutualfund_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.mutualfund
    ADD CONSTRAINT mutualfund_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4886 (class 2606 OID 26265)
-- Name: nominee nominee_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.nominee
    ADD CONSTRAINT nominee_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4887 (class 2606 OID 26270)
-- Name: nominee nominee_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.nominee
    ADD CONSTRAINT nominee_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4888 (class 2606 OID 26260)
-- Name: nominee nominee_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.nominee
    ADD CONSTRAINT nominee_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4945 (class 2606 OID 26659)
-- Name: paymentmodes paymentmodes_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.paymentmodes
    ADD CONSTRAINT paymentmodes_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4909 (class 2606 OID 26422)
-- Name: pensionslip pensionslip_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.pensionslip
    ADD CONSTRAINT pensionslip_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4910 (class 2606 OID 26427)
-- Name: pensionslip pensionslip_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.pensionslip
    ADD CONSTRAINT pensionslip_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4911 (class 2606 OID 26417)
-- Name: pensionslip pensionslip_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.pensionslip
    ADD CONSTRAINT pensionslip_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4933 (class 2606 OID 26584)
-- Name: recurringdeposit recurringdeposit_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.recurringdeposit
    ADD CONSTRAINT recurringdeposit_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4934 (class 2606 OID 26589)
-- Name: recurringdeposit recurringdeposit_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.recurringdeposit
    ADD CONSTRAINT recurringdeposit_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4935 (class 2606 OID 26579)
-- Name: recurringdeposit recurringdeposit_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.recurringdeposit
    ADD CONSTRAINT recurringdeposit_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4897 (class 2606 OID 26340)
-- Name: safedepositlocker safedepositlocker_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.safedepositlocker
    ADD CONSTRAINT safedepositlocker_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4898 (class 2606 OID 26345)
-- Name: safedepositlocker safedepositlocker_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.safedepositlocker
    ADD CONSTRAINT safedepositlocker_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4899 (class 2606 OID 26335)
-- Name: safedepositlocker safedepositlocker_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.safedepositlocker
    ADD CONSTRAINT safedepositlocker_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4880 (class 2606 OID 26225)
-- Name: standinginstruction standinginstruction_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.standinginstruction
    ADD CONSTRAINT standinginstruction_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4881 (class 2606 OID 26220)
-- Name: standinginstruction standinginstruction_accountid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.standinginstruction
    ADD CONSTRAINT standinginstruction_accountid_fkey FOREIGN KEY (accountid) REFERENCES sbi_pb.account(accountid);


--
-- TOC entry 4882 (class 2606 OID 26230)
-- Name: standinginstruction standinginstruction_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.standinginstruction
    ADD CONSTRAINT standinginstruction_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4918 (class 2606 OID 26484)
-- Name: taxfiling taxfiling_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.taxfiling
    ADD CONSTRAINT taxfiling_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4919 (class 2606 OID 26489)
-- Name: taxfiling taxfiling_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.taxfiling
    ADD CONSTRAINT taxfiling_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4920 (class 2606 OID 26479)
-- Name: taxfiling taxfiling_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.taxfiling
    ADD CONSTRAINT taxfiling_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4921 (class 2606 OID 26504)
-- Name: tds tds_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.tds
    ADD CONSTRAINT tds_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4922 (class 2606 OID 26509)
-- Name: tds tds_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.tds
    ADD CONSTRAINT tds_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4923 (class 2606 OID 26499)
-- Name: tds tds_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.tds
    ADD CONSTRAINT tds_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4861 (class 2606 OID 26098)
-- Name: transaction transaction_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transaction
    ADD CONSTRAINT transaction_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4862 (class 2606 OID 26093)
-- Name: transaction transaction_accountid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transaction
    ADD CONSTRAINT transaction_accountid_fkey FOREIGN KEY (accountid) REFERENCES sbi_pb.account(accountid);


--
-- TOC entry 4863 (class 2606 OID 26103)
-- Name: transaction transaction_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transaction
    ADD CONSTRAINT transaction_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4883 (class 2606 OID 26245)
-- Name: transactionlimit transactionlimit_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transactionlimit
    ADD CONSTRAINT transactionlimit_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4884 (class 2606 OID 26240)
-- Name: transactionlimit transactionlimit_accountid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transactionlimit
    ADD CONSTRAINT transactionlimit_accountid_fkey FOREIGN KEY (accountid) REFERENCES sbi_pb.account(accountid);


--
-- TOC entry 4885 (class 2606 OID 26250)
-- Name: transactionlimit transactionlimit_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transactionlimit
    ADD CONSTRAINT transactionlimit_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4949 (class 2606 OID 26696)
-- Name: transactionsaudit transactionsaudit_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transactionsaudit
    ADD CONSTRAINT transactionsaudit_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4950 (class 2606 OID 26701)
-- Name: transactionsaudit transactionsaudit_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transactionsaudit
    ADD CONSTRAINT transactionsaudit_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4951 (class 2606 OID 26691)
-- Name: transactionsaudit transactionsaudit_transactionid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transactionsaudit
    ADD CONSTRAINT transactionsaudit_transactionid_fkey FOREIGN KEY (transactionid) REFERENCES sbi_pb.transaction(transactionid);


--
-- TOC entry 4903 (class 2606 OID 26382)
-- Name: transferofaccount transferofaccount_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transferofaccount
    ADD CONSTRAINT transferofaccount_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4904 (class 2606 OID 26387)
-- Name: transferofaccount transferofaccount_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transferofaccount
    ADD CONSTRAINT transferofaccount_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


--
-- TOC entry 4905 (class 2606 OID 26377)
-- Name: transferofaccount transferofaccount_customerid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.transferofaccount
    ADD CONSTRAINT transferofaccount_customerid_fkey FOREIGN KEY (customerid) REFERENCES sbi_pb.customer(customerid);


--
-- TOC entry 4877 (class 2606 OID 26205)
-- Name: withdrawal withdrawal_abbreviationid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.withdrawal
    ADD CONSTRAINT withdrawal_abbreviationid_fkey FOREIGN KEY (abbreviationid) REFERENCES sbi_pb.abbreviations(abbreviationid);


--
-- TOC entry 4878 (class 2606 OID 26200)
-- Name: withdrawal withdrawal_accountid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.withdrawal
    ADD CONSTRAINT withdrawal_accountid_fkey FOREIGN KEY (accountid) REFERENCES sbi_pb.account(accountid);


--
-- TOC entry 4879 (class 2606 OID 26210)
-- Name: withdrawal withdrawal_accounttypeid_fkey; Type: FK CONSTRAINT; Schema: sbi_pb; Owner: postgres
--

ALTER TABLE ONLY sbi_pb.withdrawal
    ADD CONSTRAINT withdrawal_accounttypeid_fkey FOREIGN KEY (accounttypeid) REFERENCES sbi_pb.accounttypes(accounttypeid);


-- Completed on 2024-09-22 22:00:12

--
-- PostgreSQL database dump complete
--

