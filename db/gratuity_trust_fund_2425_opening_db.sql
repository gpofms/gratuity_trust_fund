--
-- PostgreSQL database dump
--

-- Dumped from database version 14.2
-- Dumped by pg_dump version 14.2

-- Started on 2024-12-30 17:54:52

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
-- TOC entry 4 (class 2615 OID 89541986)
-- Name: gtf_2425; Type: SCHEMA; Schema: -; Owner: gmbports
--

CREATE SCHEMA gtf_2425;


ALTER SCHEMA gtf_2425 OWNER TO gmbports;

--
-- TOC entry 6 (class 2615 OID 24089352)
-- Name: ptf; Type: SCHEMA; Schema: -; Owner: gmbports
--

CREATE SCHEMA ptf;


ALTER SCHEMA ptf OWNER TO gmbports;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 244 (class 1259 OID 89542041)
-- Name: entries; Type: TABLE; Schema: gtf_2425; Owner: gmbports
--

CREATE TABLE gtf_2425.entries (
    id bigint NOT NULL,
    tag_id bigint,
    entrytype_id bigint,
    number bigint,
    date date,
    dr_total numeric(25,2) DEFAULT 0.00 NOT NULL,
    cr_total numeric(25,2) DEFAULT 0.00 NOT NULL,
    narration character varying(500)
);


ALTER TABLE gtf_2425.entries OWNER TO gmbports;

--
-- TOC entry 243 (class 1259 OID 89542040)
-- Name: entries_id_seq; Type: SEQUENCE; Schema: gtf_2425; Owner: gmbports
--

CREATE SEQUENCE gtf_2425.entries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gtf_2425.entries_id_seq OWNER TO gmbports;

--
-- TOC entry 3623 (class 0 OID 0)
-- Dependencies: 243
-- Name: entries_id_seq; Type: SEQUENCE OWNED BY; Schema: gtf_2425; Owner: gmbports
--

ALTER SEQUENCE gtf_2425.entries_id_seq OWNED BY gtf_2425.entries.id;


--
-- TOC entry 246 (class 1259 OID 89542052)
-- Name: entryitems; Type: TABLE; Schema: gtf_2425; Owner: gmbports
--

CREATE TABLE gtf_2425.entryitems (
    id bigint NOT NULL,
    entry_id bigint,
    ledger_id bigint,
    amount numeric(25,2) DEFAULT 0.00 NOT NULL,
    dc character(1),
    reconciliation_date date
);


ALTER TABLE gtf_2425.entryitems OWNER TO gmbports;

--
-- TOC entry 245 (class 1259 OID 89542051)
-- Name: entryitems_id_seq; Type: SEQUENCE; Schema: gtf_2425; Owner: gmbports
--

CREATE SEQUENCE gtf_2425.entryitems_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gtf_2425.entryitems_id_seq OWNER TO gmbports;

--
-- TOC entry 3624 (class 0 OID 0)
-- Dependencies: 245
-- Name: entryitems_id_seq; Type: SEQUENCE OWNED BY; Schema: gtf_2425; Owner: gmbports
--

ALTER SEQUENCE gtf_2425.entryitems_id_seq OWNED BY gtf_2425.entryitems.id;


--
-- TOC entry 240 (class 1259 OID 89542017)
-- Name: entrytypes; Type: TABLE; Schema: gtf_2425; Owner: gmbports
--

CREATE TABLE gtf_2425.entrytypes (
    id bigint NOT NULL,
    label character varying(255),
    name character varying(255),
    description character varying(255),
    base_type integer DEFAULT 0 NOT NULL,
    numbering integer DEFAULT 1 NOT NULL,
    prefix character varying(255),
    suffix character varying(255),
    zero_padding integer DEFAULT 0 NOT NULL,
    restriction_bankcash integer DEFAULT 1 NOT NULL
);


ALTER TABLE gtf_2425.entrytypes OWNER TO gmbports;

--
-- TOC entry 239 (class 1259 OID 89542016)
-- Name: entrytypes_id_seq; Type: SEQUENCE; Schema: gtf_2425; Owner: gmbports
--

CREATE SEQUENCE gtf_2425.entrytypes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gtf_2425.entrytypes_id_seq OWNER TO gmbports;

--
-- TOC entry 3625 (class 0 OID 0)
-- Dependencies: 239
-- Name: entrytypes_id_seq; Type: SEQUENCE OWNED BY; Schema: gtf_2425; Owner: gmbports
--

ALTER SEQUENCE gtf_2425.entrytypes_id_seq OWNED BY gtf_2425.entrytypes.id;


--
-- TOC entry 236 (class 1259 OID 89541988)
-- Name: groups; Type: TABLE; Schema: gtf_2425; Owner: gmbports
--

CREATE TABLE gtf_2425.groups (
    id bigint NOT NULL,
    parent_id bigint DEFAULT '0'::bigint,
    name character varying(255),
    code character varying(255) DEFAULT NULL::character varying,
    affects_gross integer DEFAULT 0,
    group_order_id numeric
);


ALTER TABLE gtf_2425.groups OWNER TO gmbports;

--
-- TOC entry 235 (class 1259 OID 89541987)
-- Name: groups_id_seq; Type: SEQUENCE; Schema: gtf_2425; Owner: gmbports
--

CREATE SEQUENCE gtf_2425.groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gtf_2425.groups_id_seq OWNER TO gmbports;

--
-- TOC entry 3626 (class 0 OID 0)
-- Dependencies: 235
-- Name: groups_id_seq; Type: SEQUENCE OWNED BY; Schema: gtf_2425; Owner: gmbports
--

ALTER SEQUENCE gtf_2425.groups_id_seq OWNED BY gtf_2425.groups.id;


--
-- TOC entry 238 (class 1259 OID 89542002)
-- Name: ledgers; Type: TABLE; Schema: gtf_2425; Owner: gmbports
--

CREATE TABLE gtf_2425.ledgers (
    id bigint NOT NULL,
    group_id bigint NOT NULL,
    name character varying(255),
    code character varying(255) DEFAULT NULL::character varying,
    op_balance numeric(25,2) DEFAULT 0.00,
    op_balance_dc character(1),
    type integer DEFAULT 0,
    reconciliation integer DEFAULT 0,
    notes character varying(500),
    ledger_order_id numeric
);


ALTER TABLE gtf_2425.ledgers OWNER TO gmbports;

--
-- TOC entry 237 (class 1259 OID 89542001)
-- Name: ledgers_id_seq; Type: SEQUENCE; Schema: gtf_2425; Owner: gmbports
--

CREATE SEQUENCE gtf_2425.ledgers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gtf_2425.ledgers_id_seq OWNER TO gmbports;

--
-- TOC entry 3627 (class 0 OID 0)
-- Dependencies: 237
-- Name: ledgers_id_seq; Type: SEQUENCE OWNED BY; Schema: gtf_2425; Owner: gmbports
--

ALTER SEQUENCE gtf_2425.ledgers_id_seq OWNED BY gtf_2425.ledgers.id;


--
-- TOC entry 250 (class 1259 OID 89542081)
-- Name: logs; Type: TABLE; Schema: gtf_2425; Owner: gmbports
--

CREATE TABLE gtf_2425.logs (
    id bigint NOT NULL,
    date timestamp without time zone NOT NULL,
    level integer NOT NULL,
    host_ip character varying(25) NOT NULL,
    "user" character varying(25) NOT NULL,
    url character varying(255) NOT NULL,
    user_agent character varying(100) NOT NULL,
    message character varying(255) NOT NULL
);


ALTER TABLE gtf_2425.logs OWNER TO gmbports;

--
-- TOC entry 249 (class 1259 OID 89542080)
-- Name: logs_id_seq; Type: SEQUENCE; Schema: gtf_2425; Owner: gmbports
--

CREATE SEQUENCE gtf_2425.logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gtf_2425.logs_id_seq OWNER TO gmbports;

--
-- TOC entry 3628 (class 0 OID 0)
-- Dependencies: 249
-- Name: logs_id_seq; Type: SEQUENCE OWNED BY; Schema: gtf_2425; Owner: gmbports
--

ALTER SEQUENCE gtf_2425.logs_id_seq OWNED BY gtf_2425.logs.id;


--
-- TOC entry 248 (class 1259 OID 89542060)
-- Name: settings; Type: TABLE; Schema: gtf_2425; Owner: gmbports
--

CREATE TABLE gtf_2425.settings (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    address character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    fy_start date NOT NULL,
    fy_end date NOT NULL,
    currency_symbol character varying(100) NOT NULL,
    currency_format character varying(100) NOT NULL,
    decimal_places integer DEFAULT 2 NOT NULL,
    date_format character varying(100) NOT NULL,
    timezone character varying(100) NOT NULL,
    manage_inventory integer DEFAULT 0 NOT NULL,
    account_locked integer DEFAULT 0 NOT NULL,
    email_use_default integer DEFAULT 0 NOT NULL,
    email_protocol character varying(10) NOT NULL,
    email_host character varying(255) NOT NULL,
    email_port integer NOT NULL,
    email_tls integer DEFAULT 0 NOT NULL,
    email_username character varying(255) NOT NULL,
    email_password character varying(255) NOT NULL,
    email_from character varying(255) NOT NULL,
    print_paper_height numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_paper_width numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_top numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_bottom numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_left numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_right numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_orientation character(1) NOT NULL,
    print_page_format character(1) NOT NULL,
    database_version integer NOT NULL,
    settings character varying(2048) DEFAULT NULL::character varying
);


ALTER TABLE gtf_2425.settings OWNER TO gmbports;

--
-- TOC entry 247 (class 1259 OID 89542059)
-- Name: settings_id_seq; Type: SEQUENCE; Schema: gtf_2425; Owner: gmbports
--

CREATE SEQUENCE gtf_2425.settings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gtf_2425.settings_id_seq OWNER TO gmbports;

--
-- TOC entry 3629 (class 0 OID 0)
-- Dependencies: 247
-- Name: settings_id_seq; Type: SEQUENCE OWNED BY; Schema: gtf_2425; Owner: gmbports
--

ALTER SEQUENCE gtf_2425.settings_id_seq OWNED BY gtf_2425.settings.id;


--
-- TOC entry 242 (class 1259 OID 89542032)
-- Name: tags; Type: TABLE; Schema: gtf_2425; Owner: gmbports
--

CREATE TABLE gtf_2425.tags (
    id bigint NOT NULL,
    title character varying(255),
    color character(6),
    background character(6)
);


ALTER TABLE gtf_2425.tags OWNER TO gmbports;

--
-- TOC entry 241 (class 1259 OID 89542031)
-- Name: tags_id_seq; Type: SEQUENCE; Schema: gtf_2425; Owner: gmbports
--

CREATE SEQUENCE gtf_2425.tags_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gtf_2425.tags_id_seq OWNER TO gmbports;

--
-- TOC entry 3630 (class 0 OID 0)
-- Dependencies: 241
-- Name: tags_id_seq; Type: SEQUENCE OWNED BY; Schema: gtf_2425; Owner: gmbports
--

ALTER SEQUENCE gtf_2425.tags_id_seq OWNED BY gtf_2425.tags.id;


--
-- TOC entry 234 (class 1259 OID 30536841)
-- Name: ptf24entries; Type: TABLE; Schema: ptf; Owner: gmbports
--

CREATE TABLE ptf.ptf24entries (
    id bigint NOT NULL,
    tag_id bigint,
    entrytype_id bigint NOT NULL,
    number bigint,
    date date NOT NULL,
    dr_total numeric(25,2) DEFAULT 0.00 NOT NULL,
    cr_total numeric(25,2) DEFAULT 0.00 NOT NULL,
    narration character varying(500) NOT NULL
);


ALTER TABLE ptf.ptf24entries OWNER TO gmbports;

--
-- TOC entry 233 (class 1259 OID 30536840)
-- Name: ptf24entries_id_seq; Type: SEQUENCE; Schema: ptf; Owner: gmbports
--

CREATE SEQUENCE ptf.ptf24entries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE ptf.ptf24entries_id_seq OWNER TO gmbports;

--
-- TOC entry 3631 (class 0 OID 0)
-- Dependencies: 233
-- Name: ptf24entries_id_seq; Type: SEQUENCE OWNED BY; Schema: ptf; Owner: gmbports
--

ALTER SEQUENCE ptf.ptf24entries_id_seq OWNED BY ptf.ptf24entries.id;


--
-- TOC entry 226 (class 1259 OID 24091614)
-- Name: ptf24entryitems; Type: TABLE; Schema: ptf; Owner: gmbports
--

CREATE TABLE ptf.ptf24entryitems (
    id bigint NOT NULL,
    entry_id bigint NOT NULL,
    ledger_id bigint NOT NULL,
    amount numeric(25,2) DEFAULT 0.00 NOT NULL,
    dc character(1) NOT NULL,
    reconciliation_date date
);


ALTER TABLE ptf.ptf24entryitems OWNER TO gmbports;

--
-- TOC entry 225 (class 1259 OID 24091613)
-- Name: ptf24entryitems_id_seq; Type: SEQUENCE; Schema: ptf; Owner: gmbports
--

CREATE SEQUENCE ptf.ptf24entryitems_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE ptf.ptf24entryitems_id_seq OWNER TO gmbports;

--
-- TOC entry 3632 (class 0 OID 0)
-- Dependencies: 225
-- Name: ptf24entryitems_id_seq; Type: SEQUENCE OWNED BY; Schema: ptf; Owner: gmbports
--

ALTER SEQUENCE ptf.ptf24entryitems_id_seq OWNED BY ptf.ptf24entryitems.id;


--
-- TOC entry 222 (class 1259 OID 24091579)
-- Name: ptf24entrytypes; Type: TABLE; Schema: ptf; Owner: gmbports
--

CREATE TABLE ptf.ptf24entrytypes (
    id bigint NOT NULL,
    label character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(255) NOT NULL,
    base_type integer DEFAULT 0 NOT NULL,
    numbering integer DEFAULT 1 NOT NULL,
    prefix character varying(255) NOT NULL,
    suffix character varying(255) NOT NULL,
    zero_padding integer DEFAULT 0 NOT NULL,
    restriction_bankcash integer DEFAULT 1 NOT NULL
);


ALTER TABLE ptf.ptf24entrytypes OWNER TO gmbports;

--
-- TOC entry 221 (class 1259 OID 24091578)
-- Name: ptf24entrytypes_id_seq; Type: SEQUENCE; Schema: ptf; Owner: gmbports
--

CREATE SEQUENCE ptf.ptf24entrytypes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE ptf.ptf24entrytypes_id_seq OWNER TO gmbports;

--
-- TOC entry 3633 (class 0 OID 0)
-- Dependencies: 221
-- Name: ptf24entrytypes_id_seq; Type: SEQUENCE OWNED BY; Schema: ptf; Owner: gmbports
--

ALTER SEQUENCE ptf.ptf24entrytypes_id_seq OWNED BY ptf.ptf24entrytypes.id;


--
-- TOC entry 231 (class 1259 OID 25673738)
-- Name: ptf24groups_id_seq; Type: SEQUENCE; Schema: ptf; Owner: gmbports
--

CREATE SEQUENCE ptf.ptf24groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE ptf.ptf24groups_id_seq OWNER TO gmbports;

--
-- TOC entry 232 (class 1259 OID 25673739)
-- Name: ptf24groups; Type: TABLE; Schema: ptf; Owner: gmbports
--

CREATE TABLE ptf.ptf24groups (
    id bigint DEFAULT nextval('ptf.ptf24groups_id_seq'::regclass) NOT NULL,
    parent_id bigint,
    name character varying,
    code character varying,
    affects_gross integer,
    group_order_id integer
);


ALTER TABLE ptf.ptf24groups OWNER TO gmbports;

--
-- TOC entry 220 (class 1259 OID 24091562)
-- Name: ptf24ledgers; Type: TABLE; Schema: ptf; Owner: gmbports
--

CREATE TABLE ptf.ptf24ledgers (
    id bigint NOT NULL,
    group_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    code character varying(255) DEFAULT NULL::character varying,
    op_balance numeric(25,2) DEFAULT 0.00 NOT NULL,
    op_balance_dc character(1) NOT NULL,
    type integer DEFAULT 0 NOT NULL,
    reconciliation integer DEFAULT 0 NOT NULL,
    notes character varying(500) NOT NULL,
    ledger_order_id integer
);


ALTER TABLE ptf.ptf24ledgers OWNER TO gmbports;

--
-- TOC entry 219 (class 1259 OID 24091561)
-- Name: ptf24ledgers_id_seq; Type: SEQUENCE; Schema: ptf; Owner: gmbports
--

CREATE SEQUENCE ptf.ptf24ledgers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE ptf.ptf24ledgers_id_seq OWNER TO gmbports;

--
-- TOC entry 3634 (class 0 OID 0)
-- Dependencies: 219
-- Name: ptf24ledgers_id_seq; Type: SEQUENCE OWNED BY; Schema: ptf; Owner: gmbports
--

ALTER SEQUENCE ptf.ptf24ledgers_id_seq OWNED BY ptf.ptf24ledgers.id;


--
-- TOC entry 230 (class 1259 OID 24091643)
-- Name: ptf24logs; Type: TABLE; Schema: ptf; Owner: gmbports
--

CREATE TABLE ptf.ptf24logs (
    id bigint NOT NULL,
    date timestamp without time zone NOT NULL,
    level integer NOT NULL,
    host_ip character varying(25) NOT NULL,
    "user" character varying(25) NOT NULL,
    url character varying(255) NOT NULL,
    user_agent character varying(100) NOT NULL,
    message character varying(255) NOT NULL
);


ALTER TABLE ptf.ptf24logs OWNER TO gmbports;

--
-- TOC entry 229 (class 1259 OID 24091642)
-- Name: ptf24logs_id_seq; Type: SEQUENCE; Schema: ptf; Owner: gmbports
--

CREATE SEQUENCE ptf.ptf24logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE ptf.ptf24logs_id_seq OWNER TO gmbports;

--
-- TOC entry 3635 (class 0 OID 0)
-- Dependencies: 229
-- Name: ptf24logs_id_seq; Type: SEQUENCE OWNED BY; Schema: ptf; Owner: gmbports
--

ALTER SEQUENCE ptf.ptf24logs_id_seq OWNED BY ptf.ptf24logs.id;


--
-- TOC entry 228 (class 1259 OID 24091622)
-- Name: ptf24settings; Type: TABLE; Schema: ptf; Owner: gmbports
--

CREATE TABLE ptf.ptf24settings (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    address character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    fy_start date NOT NULL,
    fy_end date NOT NULL,
    currency_symbol character varying(100) NOT NULL,
    currency_format character varying(100) NOT NULL,
    decimal_places integer DEFAULT 2 NOT NULL,
    date_format character varying(100) NOT NULL,
    timezone character varying(100) NOT NULL,
    manage_inventory integer DEFAULT 0 NOT NULL,
    account_locked integer DEFAULT 0 NOT NULL,
    email_use_default integer DEFAULT 0 NOT NULL,
    email_protocol character varying(10) NOT NULL,
    email_host character varying(255) NOT NULL,
    email_port integer NOT NULL,
    email_tls integer DEFAULT 0 NOT NULL,
    email_username character varying(255) NOT NULL,
    email_password character varying(255) NOT NULL,
    email_from character varying(255) NOT NULL,
    print_paper_height numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_paper_width numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_top numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_bottom numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_left numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_right numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_orientation character(1) NOT NULL,
    print_page_format character(1) NOT NULL,
    database_version integer NOT NULL,
    settings character varying(2048) DEFAULT NULL::character varying
);


ALTER TABLE ptf.ptf24settings OWNER TO gmbports;

--
-- TOC entry 227 (class 1259 OID 24091621)
-- Name: ptf24settings_id_seq; Type: SEQUENCE; Schema: ptf; Owner: gmbports
--

CREATE SEQUENCE ptf.ptf24settings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE ptf.ptf24settings_id_seq OWNER TO gmbports;

--
-- TOC entry 3636 (class 0 OID 0)
-- Dependencies: 227
-- Name: ptf24settings_id_seq; Type: SEQUENCE OWNED BY; Schema: ptf; Owner: gmbports
--

ALTER SEQUENCE ptf.ptf24settings_id_seq OWNED BY ptf.ptf24settings.id;


--
-- TOC entry 224 (class 1259 OID 24091594)
-- Name: ptf24tags; Type: TABLE; Schema: ptf; Owner: gmbports
--

CREATE TABLE ptf.ptf24tags (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    color character(6) NOT NULL,
    background character(6) NOT NULL
);


ALTER TABLE ptf.ptf24tags OWNER TO gmbports;

--
-- TOC entry 223 (class 1259 OID 24091593)
-- Name: ptf24tags_id_seq; Type: SEQUENCE; Schema: ptf; Owner: gmbports
--

CREATE SEQUENCE ptf.ptf24tags_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE ptf.ptf24tags_id_seq OWNER TO gmbports;

--
-- TOC entry 3637 (class 0 OID 0)
-- Dependencies: 223
-- Name: ptf24tags_id_seq; Type: SEQUENCE OWNED BY; Schema: ptf; Owner: gmbports
--

ALTER SEQUENCE ptf.ptf24tags_id_seq OWNED BY ptf.ptf24tags.id;


--
-- TOC entry 212 (class 1259 OID 24089354)
-- Name: zwzaccounts; Type: TABLE; Schema: ptf; Owner: gmbports
--

CREATE TABLE ptf.zwzaccounts (
    id integer NOT NULL,
    label character varying(255) NOT NULL,
    db_datasource character varying(255) DEFAULT NULL::character varying,
    db_database character varying(255) DEFAULT NULL::character varying,
    db_host character varying(255) DEFAULT NULL::character varying,
    db_port integer,
    db_login character varying(255) DEFAULT NULL::character varying,
    db_password character varying(255) DEFAULT NULL::character varying,
    db_prefix character varying(255) DEFAULT NULL::character varying,
    db_persistent character varying(255) DEFAULT NULL::character varying,
    db_schema character varying(255) DEFAULT NULL::character varying,
    db_unixsocket character varying(255) DEFAULT NULL::character varying,
    db_settings character varying(255) DEFAULT NULL::character varying,
    ssl_key character varying(255) DEFAULT NULL::character varying,
    ssl_cert character varying(255) DEFAULT NULL::character varying,
    ssl_ca character varying(255) DEFAULT NULL::character varying,
    hidden integer DEFAULT 0 NOT NULL,
    others character varying(255) DEFAULT NULL::character varying
);


ALTER TABLE ptf.zwzaccounts OWNER TO gmbports;

--
-- TOC entry 211 (class 1259 OID 24089353)
-- Name: zwzaccounts_id_seq; Type: SEQUENCE; Schema: ptf; Owner: gmbports
--

CREATE SEQUENCE ptf.zwzaccounts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE ptf.zwzaccounts_id_seq OWNER TO gmbports;

--
-- TOC entry 3638 (class 0 OID 0)
-- Dependencies: 211
-- Name: zwzaccounts_id_seq; Type: SEQUENCE OWNED BY; Schema: ptf; Owner: gmbports
--

ALTER SEQUENCE ptf.zwzaccounts_id_seq OWNED BY ptf.zwzaccounts.id;


--
-- TOC entry 216 (class 1259 OID 24089399)
-- Name: zwzsettings; Type: TABLE; Schema: ptf; Owner: gmbports
--

CREATE TABLE ptf.zwzsettings (
    id integer NOT NULL,
    sitename character varying(255) DEFAULT NULL::character varying,
    drcr_toby character varying(255) DEFAULT NULL::character varying,
    enable_logging integer DEFAULT 0 NOT NULL,
    row_count integer DEFAULT 10 NOT NULL,
    user_registration integer DEFAULT 0 NOT NULL,
    admin_verification integer DEFAULT 0 NOT NULL,
    email_verification integer DEFAULT 0 NOT NULL,
    email_protocol character varying(255) DEFAULT NULL::character varying,
    email_host character varying(255) DEFAULT NULL::character varying,
    email_port integer DEFAULT 0,
    email_tls integer DEFAULT 0,
    email_username character varying(255) DEFAULT NULL::character varying,
    email_password character varying(255) DEFAULT NULL::character varying,
    email_from character varying(255) DEFAULT NULL::character varying,
    others character varying(255) DEFAULT NULL::character varying
);


ALTER TABLE ptf.zwzsettings OWNER TO gmbports;

--
-- TOC entry 215 (class 1259 OID 24089398)
-- Name: zwzsettings_id_seq; Type: SEQUENCE; Schema: ptf; Owner: gmbports
--

CREATE SEQUENCE ptf.zwzsettings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE ptf.zwzsettings_id_seq OWNER TO gmbports;

--
-- TOC entry 3639 (class 0 OID 0)
-- Dependencies: 215
-- Name: zwzsettings_id_seq; Type: SEQUENCE OWNED BY; Schema: ptf; Owner: gmbports
--

ALTER SEQUENCE ptf.zwzsettings_id_seq OWNED BY ptf.zwzsettings.id;


--
-- TOC entry 218 (class 1259 OID 24089423)
-- Name: zwzuseraccounts; Type: TABLE; Schema: ptf; Owner: gmbports
--

CREATE TABLE ptf.zwzuseraccounts (
    id integer NOT NULL,
    wzuser_id integer NOT NULL,
    wzaccount_id integer NOT NULL,
    role character varying(255) DEFAULT NULL::character varying
);


ALTER TABLE ptf.zwzuseraccounts OWNER TO gmbports;

--
-- TOC entry 217 (class 1259 OID 24089422)
-- Name: zwzuseraccounts_id_seq; Type: SEQUENCE; Schema: ptf; Owner: gmbports
--

CREATE SEQUENCE ptf.zwzuseraccounts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE ptf.zwzuseraccounts_id_seq OWNER TO gmbports;

--
-- TOC entry 3640 (class 0 OID 0)
-- Dependencies: 217
-- Name: zwzuseraccounts_id_seq; Type: SEQUENCE OWNED BY; Schema: ptf; Owner: gmbports
--

ALTER SEQUENCE ptf.zwzuseraccounts_id_seq OWNED BY ptf.zwzuseraccounts.id;


--
-- TOC entry 214 (class 1259 OID 24089378)
-- Name: zwzusers; Type: TABLE; Schema: ptf; Owner: gmbports
--

CREATE TABLE ptf.zwzusers (
    id integer NOT NULL,
    username character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    fullname character varying(255) DEFAULT NULL::character varying,
    email character varying(255) DEFAULT NULL::character varying,
    timezone character varying(255) DEFAULT NULL::character varying,
    role character varying(255) DEFAULT NULL::character varying,
    status integer DEFAULT 0 NOT NULL,
    verification_key character varying(255) DEFAULT NULL::character varying,
    email_verified integer DEFAULT 0 NOT NULL,
    admin_verified integer DEFAULT 0 NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    all_accounts integer DEFAULT 0 NOT NULL,
    default_account integer DEFAULT 0 NOT NULL,
    others character varying(255) DEFAULT NULL::character varying
);


ALTER TABLE ptf.zwzusers OWNER TO gmbports;

--
-- TOC entry 213 (class 1259 OID 24089377)
-- Name: zwzusers_id_seq; Type: SEQUENCE; Schema: ptf; Owner: gmbports
--

CREATE SEQUENCE ptf.zwzusers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE ptf.zwzusers_id_seq OWNER TO gmbports;

--
-- TOC entry 3641 (class 0 OID 0)
-- Dependencies: 213
-- Name: zwzusers_id_seq; Type: SEQUENCE OWNED BY; Schema: ptf; Owner: gmbports
--

ALTER SEQUENCE ptf.zwzusers_id_seq OWNED BY ptf.zwzusers.id;


--
-- TOC entry 3354 (class 2604 OID 89542044)
-- Name: entries id; Type: DEFAULT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.entries ALTER COLUMN id SET DEFAULT nextval('gtf_2425.entries_id_seq'::regclass);


--
-- TOC entry 3357 (class 2604 OID 89542055)
-- Name: entryitems id; Type: DEFAULT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.entryitems ALTER COLUMN id SET DEFAULT nextval('gtf_2425.entryitems_id_seq'::regclass);


--
-- TOC entry 3348 (class 2604 OID 89542020)
-- Name: entrytypes id; Type: DEFAULT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.entrytypes ALTER COLUMN id SET DEFAULT nextval('gtf_2425.entrytypes_id_seq'::regclass);


--
-- TOC entry 3339 (class 2604 OID 89541991)
-- Name: groups id; Type: DEFAULT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.groups ALTER COLUMN id SET DEFAULT nextval('gtf_2425.groups_id_seq'::regclass);


--
-- TOC entry 3343 (class 2604 OID 89542005)
-- Name: ledgers id; Type: DEFAULT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.ledgers ALTER COLUMN id SET DEFAULT nextval('gtf_2425.ledgers_id_seq'::regclass);


--
-- TOC entry 3372 (class 2604 OID 89542084)
-- Name: logs id; Type: DEFAULT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.logs ALTER COLUMN id SET DEFAULT nextval('gtf_2425.logs_id_seq'::regclass);


--
-- TOC entry 3359 (class 2604 OID 89542063)
-- Name: settings id; Type: DEFAULT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.settings ALTER COLUMN id SET DEFAULT nextval('gtf_2425.settings_id_seq'::regclass);


--
-- TOC entry 3353 (class 2604 OID 89542035)
-- Name: tags id; Type: DEFAULT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.tags ALTER COLUMN id SET DEFAULT nextval('gtf_2425.tags_id_seq'::regclass);


--
-- TOC entry 3336 (class 2604 OID 30536844)
-- Name: ptf24entries id; Type: DEFAULT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24entries ALTER COLUMN id SET DEFAULT nextval('ptf.ptf24entries_id_seq'::regclass);


--
-- TOC entry 3319 (class 2604 OID 24091617)
-- Name: ptf24entryitems id; Type: DEFAULT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24entryitems ALTER COLUMN id SET DEFAULT nextval('ptf.ptf24entryitems_id_seq'::regclass);


--
-- TOC entry 3313 (class 2604 OID 24091582)
-- Name: ptf24entrytypes id; Type: DEFAULT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24entrytypes ALTER COLUMN id SET DEFAULT nextval('ptf.ptf24entrytypes_id_seq'::regclass);


--
-- TOC entry 3308 (class 2604 OID 24091565)
-- Name: ptf24ledgers id; Type: DEFAULT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24ledgers ALTER COLUMN id SET DEFAULT nextval('ptf.ptf24ledgers_id_seq'::regclass);


--
-- TOC entry 3334 (class 2604 OID 24091646)
-- Name: ptf24logs id; Type: DEFAULT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24logs ALTER COLUMN id SET DEFAULT nextval('ptf.ptf24logs_id_seq'::regclass);


--
-- TOC entry 3321 (class 2604 OID 24091625)
-- Name: ptf24settings id; Type: DEFAULT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24settings ALTER COLUMN id SET DEFAULT nextval('ptf.ptf24settings_id_seq'::regclass);


--
-- TOC entry 3318 (class 2604 OID 24091597)
-- Name: ptf24tags id; Type: DEFAULT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24tags ALTER COLUMN id SET DEFAULT nextval('ptf.ptf24tags_id_seq'::regclass);


--
-- TOC entry 3261 (class 2604 OID 24089357)
-- Name: zwzaccounts id; Type: DEFAULT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.zwzaccounts ALTER COLUMN id SET DEFAULT nextval('ptf.zwzaccounts_id_seq'::regclass);


--
-- TOC entry 3290 (class 2604 OID 24089402)
-- Name: zwzsettings id; Type: DEFAULT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.zwzsettings ALTER COLUMN id SET DEFAULT nextval('ptf.zwzsettings_id_seq'::regclass);


--
-- TOC entry 3306 (class 2604 OID 24089426)
-- Name: zwzuseraccounts id; Type: DEFAULT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.zwzuseraccounts ALTER COLUMN id SET DEFAULT nextval('ptf.zwzuseraccounts_id_seq'::regclass);


--
-- TOC entry 3277 (class 2604 OID 24089381)
-- Name: zwzusers id; Type: DEFAULT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.zwzusers ALTER COLUMN id SET DEFAULT nextval('ptf.zwzusers_id_seq'::regclass);


--
-- TOC entry 3611 (class 0 OID 89542041)
-- Dependencies: 244
-- Data for Name: entries; Type: TABLE DATA; Schema: gtf_2425; Owner: gmbports
--



--
-- TOC entry 3613 (class 0 OID 89542052)
-- Dependencies: 246
-- Data for Name: entryitems; Type: TABLE DATA; Schema: gtf_2425; Owner: gmbports
--



--
-- TOC entry 3607 (class 0 OID 89542017)
-- Dependencies: 240
-- Data for Name: entrytypes; Type: TABLE DATA; Schema: gtf_2425; Owner: gmbports
--

INSERT INTO gtf_2425.entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (1, 'receipt', 'Receipt', 'Received in Bank account or Cash account', 1, 1, '', '', 0, 2);
INSERT INTO gtf_2425.entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (2, 'payment', 'Payment', 'Payment made from Bank account or Cash account', 1, 1, '', '', 0, 3);
INSERT INTO gtf_2425.entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (3, 'contra', 'Contra', 'Transfer between Bank account and Cash account', 1, 1, '', '', 0, 4);
INSERT INTO gtf_2425.entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (4, 'journal', 'Journal', 'Transaction that does not involve a Bank account or Cash account', 1, 1, '', '', 0, 5);


--
-- TOC entry 3603 (class 0 OID 89541988)
-- Dependencies: 236
-- Data for Name: groups; Type: TABLE DATA; Schema: gtf_2425; Owner: gmbports
--

INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (1, NULL, 'ASSETS', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (5, 1, 'INVESTMENTS', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (19, 5, 'Category - A', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (20, 5, 'Category - B', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (21, 5, 'Category - C', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (22, 5, 'Category-D', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (23, 5, 'Insurance', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (6, 1, 'TDS Receivable', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (7, 1, 'Opening Balance Difference Account', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (8, 1, 'CURRENT ASSETS, LOANS & ADVANCES', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (24, 8, 'LOANS & ADVANCES', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (25, 8, 'CURRENT ASSETS', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (26, 25, 'CASH & BANK BALANCES', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (27, 26, 'BANK BALANCES', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (2, NULL, 'LIABILITIES', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (9, 2, 'Income & Expenditure - Previous Year', NULL, 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (10, 2, 'Trust Deposit - HBA', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (11, 2, 'GRATUITY PAYABLE', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (13, 2, 'TDR interest given from SBI', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (14, 2, 'Trust Fund A/c', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (15, 2, 'CURRENT LIABILITIES', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (3, NULL, 'INCOME', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (16, 3, 'INTEREST', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (17, 3, 'OTHER INCOME', '', 0, NULL);
INSERT INTO gtf_2425.groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (4, NULL, 'EXPENSE', '', 0, NULL);


--
-- TOC entry 3605 (class 0 OID 89542002)
-- Dependencies: 238
-- Data for Name: ledgers; Type: TABLE DATA; Schema: gtf_2425; Owner: gmbports
--

INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (24, 19, 'Nippon Gilt Fund', NULL, 10000000.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (22, 19, '8.28% GOI 2027', NULL, 20000000.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (14, 19, 'SBI-Magnum Gilt Short Term Growth', NULL, 13500000.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (16, 19, 'ICICI Prudential MF Gilt Investment', NULL, 5085815.14, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (18, 19, '8.30% GOI 2040', NULL, 9500000.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (19, 19, '9.72% Punjab SDL 2023', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (20, 19, '8.26% GOI 2027', NULL, 15000000.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (23, 19, '8.97% GOI 2030', NULL, 18000000.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (27, 19, 'UPPCL 8.97% 2024', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (8, 19, '6.01% GOI -2028', NULL, 16500000.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (34, 20, 'Reliance Home Finance Bond', NULL, 20000000.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (30, 20, 'Accrued Interest on PFC Bond', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (28, 20, 'SSNNL 11.5%', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (29, 20, 'PFC DDB 2022', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (31, 20, 'India Infoline bonds', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (32, 20, 'SREI Equipment finance Bond', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (33, 20, 'IL&FS Transportation Ltd.', NULL, 45952055.61, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (125, 21, 'Nippon Liquid Fund', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (238, 21, 'GSFS Fund', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (51, 22, '12% SREI Infrastructure Bond', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (52, 22, 'Premium paid at the time of purchase 12% SREI Bond', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (54, 22, 'ICICI Prudential Saving Fund', NULL, 15500000.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (55, 22, 'ICICI Bluechip Equity Fund', NULL, 10000000.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (56, 22, 'HDFC ETF', NULL, 24500000.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (57, 22, 'SBI Corporate Fund', NULL, 15000000.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (58, 23, 'BAJAJ LIFE INSURANCE', NULL, 106388168.81, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (59, 23, 'INDIA FIRST LIFE INSURANCE', NULL, 105556194.63, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (116, 24, 'Accrued Interest on 8.26% GOI 2027', NULL, 196882.19, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (79, 24, 'Accrued Interest on 8.97% GOI 2030', NULL, 517556.71, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (60, 24, 'Accrued Interest  on 6.01% GOI', NULL, 13584.25, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (78, 24, 'Accrued Interest on 8.28% GOI', NULL, 45369.25, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (243, 24, 'Interest Receivable', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (84, 24, 'Accrued Interest on 8.97% UPPCL 2024', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (85, 24, 'Accrued Interest on 9.72% Panjab SDL 2023', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (82, 24, 'Accrued Interest on 8.30% GOI 2040', NULL, 192264.38, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (128, 25, 'Interest Receivable on RHFL', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (3, 25, 'Interest Receivable on SREI', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (97, 25, 'Interest Receivable on ITNL', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (99, 25, 'Premium paid on 8.97% UPPCL', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (94, 25, 'Premium paid on GOI', NULL, 262798.94, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (91, 27, 'State Bank of India, A/c No 10005450326', NULL, 174870868.09, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (93, 27, 'Indusind Bank - 890', NULL, 145435.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (92, 27, 'HDFC Bank A/c No. 1901000014784', NULL, 1334501.68, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (242, 2, 'Provisions for Interest Receivable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (244, 9, 'Surplus of Previous Year', NULL, 569787107.75, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (129, 11, 'Bharuch - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (130, 11, 'Bhavnagar - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (131, 11, 'Gandhinagar - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (132, 11, 'Jafrabad - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (133, 11, 'Jamnagar - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (134, 11, 'Surat - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (135, 11, 'Mandvi - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (136, 11, 'Navlakhi - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (137, 11, 'Okha - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (138, 11, 'Porbandar - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (139, 11, 'Veraval - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (140, 14, 'Contribution from GMB', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (141, 14, 'Gratuity Trust Fund', NULL, 1295568863.61, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (147, 14, 'GMB Recovery of Over Payment', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (162, 14, 'GMB Recovery of Society', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (239, 15, 'Discount  on IL&FS Bond', NULL, 130000.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (240, 15, 'Discount  on GOI 8.30% - 2040', NULL, 15045.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (152, 15, 'Gratuity Payment Recovery', NULL, 1570.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (166, 15, 'Current Liab.', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (241, 15, 'Discount  on GOI', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (170, 15, 'With heald amount of gratuity', NULL, 2719352.00, 'C', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (245, 3, 'Interest On 9.72% at Punjab SDL', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (206, 3, 'Interest on India infoline bonds', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (211, 3, 'Interest on 8.97% UPPCL', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (212, 3, 'Interest ON 9% IL&FS', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (194, 3, 'Amortization of Discount on GOI', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (220, 3, 'Interest on 6.01% GOI 2028', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (215, 3, 'Profit on Redemption of Nippon Liquid Fund ', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (193, 3, 'Interest on PFC Bond', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (195, 3, 'Interest on Saving Account', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (201, 3, 'Interest on GSFS FD', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (207, 3, 'Interest on SREi equipment Bonds', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (210, 3, 'Interest on life insurance', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (214, 3, 'profit on Redemption of Kotak Liquid Direct Plan Growth', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (216, 3, 'Profit on Redimption of DSP Mutual Fund', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (217, 3, 'Profit on Redemption of Axis Mutual Fund', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (218, 3, 'Profit on Redemption of SBI Mutual Fund', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (187, 3, 'Interest on 12.00% SREI Bond.', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (197, 3, 'Interest on GOI 2030 8.97%', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (198, 3, 'Interest on GOI 2040 8.30%', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (199, 3, 'Interest on GOI 8.26', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (200, 3, 'Interest on 8.28% GOi 2027', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (202, 3, 'Interest on rvnl bond', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (204, 3, 'Interest on reliance home', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (189, 17, 'Miscellaneous Income', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (190, 17, 'Bank Charges Return', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (231, 4, 'Okha - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (232, 4, 'Porbandar - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (233, 4, 'Veraval - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (235, 4, 'Amortization of premium paid on 12% shri infra bond', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (221, 4, 'Amortisation of Premium Piad on GOI', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (223, 4, 'Bharuch - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (222, 4, 'Bank charges', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (224, 4, 'Bhavnagar - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (225, 4, 'Gandhinagar - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (226, 4, 'Jafrabad - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (227, 4, 'Jamnagar - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (228, 4, 'Surat - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (229, 4, 'Mandvi - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO gtf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (230, 4, 'Navlakhi - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);


--
-- TOC entry 3617 (class 0 OID 89542081)
-- Dependencies: 250
-- Data for Name: logs; Type: TABLE DATA; Schema: gtf_2425; Owner: gmbports
--



--
-- TOC entry 3615 (class 0 OID 89542060)
-- Dependencies: 248
-- Data for Name: settings; Type: TABLE DATA; Schema: gtf_2425; Owner: gmbports
--

INSERT INTO gtf_2425.settings (id, name, address, email, fy_start, fy_end, currency_symbol, currency_format, decimal_places, date_format, timezone, manage_inventory, account_locked, email_use_default, email_protocol, email_host, email_port, email_tls, email_username, email_password, email_from, print_paper_height, print_paper_width, print_margin_top, print_margin_bottom, print_margin_left, print_margin_right, print_orientation, print_page_format, database_version, settings) VALUES (1, 'GRATUITYTRUST2425', 'GMB', 'dantaniprakash08@gmail.com', '2024-04-01', '2025-03-31', 'INR', '##,###.##', 2, 'd-M-Y|dd-M-yy', 'UTC', 0, 0, 1, 'Smtp', '', 0, 0, '', '', '', 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 'P', 'H', 6, NULL);


--
-- TOC entry 3609 (class 0 OID 89542032)
-- Dependencies: 242
-- Data for Name: tags; Type: TABLE DATA; Schema: gtf_2425; Owner: gmbports
--

INSERT INTO gtf_2425.tags (id, title, color, background) VALUES (1, 'SBI - JV', '3838ff', 'ffffff');
INSERT INTO gtf_2425.tags (id, title, color, background) VALUES (2, 'HDFC-JV', '0000d6', '4dff4d');
INSERT INTO gtf_2425.tags (id, title, color, background) VALUES (3, 'IndusInd-JV', '700070', 'f7f7f7');


--
-- TOC entry 3601 (class 0 OID 30536841)
-- Dependencies: 234
-- Data for Name: ptf24entries; Type: TABLE DATA; Schema: ptf; Owner: gmbports
--

INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (1, 1, 4, 1, '2023-04-05', 155000000.00, 155000000.00, 'SBI-JV/05-Apr-23/1');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (2, 1, 4, 2, '2023-04-13', 7861257.00, 7861257.00, 'SBI-JV/13-Apr-23/2');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (3, 1, 4, 3, '2023-04-13', 7861257.00, 7861257.00, 'SBI-JV/13-Apr-23/3');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (4, 1, 4, 4, '2023-05-04', 677170.00, 677170.00, 'SBI-JV/04-May-23/4');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (5, 1, 4, 5, '2023-05-10', 737538.00, 737538.00, 'SBI-JV/10-May-23/5');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (6, 1, 4, 6, '2023-05-15', 8090546.00, 8090546.00, 'SBI-JV/15-May-23/6');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (7, 1, 4, 7, '2023-05-24', 10070480.00, 10070480.00, 'SBI-JV/24-May-23/7');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (8, 1, 4, 8, '2023-05-29', 30000000.00, 30000000.00, 'SBI-JV/29-May-23/8');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (9, 1, 4, 9, '2023-05-29', 450990.00, 450990.00, 'SBI-JV/29-May-23/9');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (10, 1, 4, 10, '2023-06-02', 10960251.00, 10960251.00, 'SBI-JV/02-Jun-23/10');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (11, 1, 4, 11, '2023-06-02', 10945251.00, 10945251.00, 'SBI-JV/02-Jun-23/11');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (12, 1, 4, 12, '2023-06-19', 86995.00, 86995.00, 'SBI-JV/19-Jun-23/12');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (13, 1, 4, 13, '2023-06-19', 86995.00, 86995.00, 'SBI-JV/19-Jun-23/13');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (14, 1, 4, 14, '2023-06-25', 189975.00, 189975.00, 'SBI-JV/25-Jun-23/14');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (15, 1, 4, 15, '2023-07-10', 9488254.00, 9488254.00, 'SBI-JV/10-Jul-23/15');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (16, 1, 4, 16, '2023-07-10', 9488254.00, 9488254.00, 'SBI-JV/10-Jul-23/16');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (17, 1, 4, 17, '2023-07-11', 6000000.00, 6000000.00, 'SBI-JV/11-Jul-23/17');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (18, 1, 4, 18, '2023-07-11', 34000000.00, 34000000.00, 'SBI-JV/11-Jul-23/18');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (19, 1, 4, 19, '2023-08-04', 30573882.00, 30573882.00, 'SBI-JV/04-Aug-23/19');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (20, 1, 4, 20, '2023-08-05', 27301492.00, 27301492.00, 'SBI-JV/05-Aug-23/20');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (21, 1, 4, 21, '2023-08-05', 27261492.00, 27261492.00, 'SBI-JV/05-Aug-23/21');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (22, 1, 4, 22, '2023-08-16', 8014239.00, 8014239.00, 'SBI-JV/16-Aug-23/22');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (23, 1, 4, 23, '2023-09-01', 53000000.00, 53000000.00, 'SBI-JV/01-Sep-23/23');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (25, 1, 4, 25, '2023-09-11', 17313953.00, 17313953.00, 'SBI-JV/11-Sep-23/25');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (26, 1, 4, 26, '2023-09-13', 45000000.00, 45000000.00, 'SBI-JV/13-Sep-23/26');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (27, 1, 4, 27, '2023-09-25', 121341.00, 121341.00, 'SBI-JV/25-Sep-23/27');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (28, 1, 4, 28, '2023-10-06', 10303086.00, 10303086.00, 'SBI-JV/06-Oct-23/28');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (29, 1, 4, 29, '2023-10-11', 11108214.00, 11108214.00, 'SBI-JV/11-Oct-23/29');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (31, 1, 4, 31, '2023-10-17', 34799.00, 34799.00, 'SBI-JV/17-Oct-23/31');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (32, 1, 4, 32, '2023-11-01', 1400000.00, 1400000.00, 'SBI-JV/01-Nov-23/32');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (33, 1, 4, 33, '2023-11-09', 10351143.00, 10351143.00, 'SBI-JV/09-Nov-23/33');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (34, 1, 4, 34, '2023-11-09', 10331143.00, 10331143.00, 'SBI-JV/09-Nov-23/34');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (35, 1, 4, 35, '2023-11-14', 7831767.00, 7831767.00, 'SBI-JV/14-Nov-23/35');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (36, 1, 4, 36, '2023-11-17', 3686.00, 3686.00, 'SBI-JV/17-Nov-23/36');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (37, 1, 4, 37, '2023-11-18', 2.00, 2.00, 'SBI-JV/18-Nov-23/37');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (38, 1, 4, 38, '2023-12-11', 8737884.00, 8737884.00, 'SBI-JV/11-Dec-23/38');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (39, 1, 4, 39, '2023-12-11', 8737884.00, 8737884.00, 'SBI-JV/11-Dec-23/39');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (40, 1, 4, 40, '2023-12-22', 918398.00, 918398.00, 'SBI-JV/22-Dec-23/40');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (41, 1, 4, 41, '2023-12-25', 54275.00, 54275.00, 'SBI-JV/25-Dec-23/41');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (42, 1, 4, 42, '2024-01-23', 15734619.00, 15734619.00, 'SBI-JV/23-Jan-24/42');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (43, 1, 4, 43, '2024-01-23', 1200000.00, 1200000.00, 'SBI-JV/23-Jan-24/43');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (44, 1, 4, 44, '2024-01-29', 16032801.00, 16032801.00, 'SBI-JV/29-Jan-24/44');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (45, 1, 4, 45, '2024-01-29', 16022801.00, 16022801.00, 'SBI-JV/29-Jan-24/45');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (46, 1, 4, 46, '2024-02-15', 7669570.00, 7669570.00, 'SBI-JV/15-Feb-24/46');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (47, 1, 4, 47, '2024-02-26', 5274021.00, 5274021.00, 'SBI-JV/26-Feb-24/47');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (48, 1, 4, 48, '2024-03-06', 13472835.00, 13472835.00, 'SBI-JV/06-Mar-24/48');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (49, 1, 4, 49, '2024-03-06', 13296104.00, 13296104.00, 'SBI-JV/06-Mar-24/49');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (50, 1, 4, 50, '2024-03-06', 146731.00, 146731.00, 'SBI-JV/06-Mar-24/50');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (51, 1, 4, 51, '2024-01-23', 660000.00, 660000.00, 'SBI-JV/23-Jan-24/51');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (52, 1, 4, 52, '2024-03-21', 832128.00, 832128.00, 'SBI-JV/21-Mar-24/52');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (53, 1, 4, 53, '2024-03-21', 832128.00, 832128.00, 'SBI-JV/21-Mar-24/53');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (54, 1, 4, 54, '2024-03-25', 39114.00, 39114.00, 'SBI-JV/25-Mar-24/54');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (55, 1, 4, 55, '2024-03-27', 37098173.00, 37098173.00, 'SBI-JV/27-Mar-24/55');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (56, 1, 4, 56, '2024-03-30', 135544286.00, 135544286.00, 'SBI-JV/30-Mar-24/56');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (57, 2, 4, 1, '2023-05-29', 1000.00, 1000.00, 'HDFC-JV/29-May-23/1');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (58, 2, 4, 2, '2023-05-30', 90.00, 90.00, 'HDFC-JV/30-May-23/2');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (59, 2, 4, 3, '2023-05-30', 90.00, 90.00, 'HDFC-JV/30-May-23/3');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (60, 2, 4, 4, '2023-06-05', 807300.00, 807300.00, 'HDFC-JV/05-Jun-23/4');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (61, 2, 4, 5, '2023-06-16', 1180.00, 1180.00, 'HDFC-JV/16-Jun-23/5');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (62, 2, 4, 6, '2023-06-16', 1770.00, 1770.00, 'HDFC-JV/16-Jun-23/6');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (63, 2, 4, 7, '2023-06-30', 39577.00, 39577.00, 'HDFC-JV/30-Jun-23/7');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (64, 2, 4, 8, '2023-07-03', 394250.00, 394250.00, 'HDFC-JV/03-Jul-23/8');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (65, 2, 4, 9, '2023-08-02', 619500.00, 619500.00, 'HDFC-JV/02-Aug-23/9');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (66, 2, 4, 10, '2023-08-18', 1770.00, 1770.00, 'HDFC-JV/18-Aug-23/10');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (67, 2, 4, 11, '2023-08-28', 2430000.00, 2430000.00, 'HDFC-JV/28-Aug-23/11');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (68, 2, 4, 12, '2023-08-28', 50000000.00, 50000000.00, 'HDFC-JV/28-Aug-23/12');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (70, 2, 4, 14, '2023-09-21', 495825.00, 495825.00, 'HDFC-JV/21-Sep-23/14');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (71, 2, 4, 15, '2023-10-01', 28676.00, 28676.00, 'HDFC-JV/01-Oct-23/15');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (72, 2, 4, 16, '2023-12-05', 807300.00, 807300.00, 'HDFC-JV/05-Dec-23/16');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (73, 2, 4, 17, '2024-01-01', 5646.00, 5646.00, 'HDFC-JV/01-Jan-24/17');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (74, 2, 4, 18, '2024-01-02', 394250.00, 394250.00, 'HDFC-JV/02-Jan-24/18');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (75, 2, 4, 19, '2024-01-22', 1770.00, 1770.00, 'HDFC-JV/22-Jan-24/19');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (76, 2, 4, 20, '2024-02-02', 619500.00, 619500.00, 'HDFC-JV/02-Feb-24/20');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (78, 2, 4, 22, '2024-03-26', 495825.00, 495825.00, 'HDFC-JV/26-Mar-24/22');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (79, 3, 4, 1, '1970-01-01', 0.00, 0.00, 'IndusInd-JV//1');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (80, 3, 4, 2, '2023-06-30', 1492.00, 1492.00, 'IndusInd-JV/30-Jun-23/2');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (81, 3, 4, 3, '2023-09-30', 1449.00, 1449.00, 'IndusInd-JV/30-Sep-23/3');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (24, 1, 4, 24, '2023-09-11', 17353953.00, 17353953.00, 'SBI-JV/11-Sep-23/24');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (69, 2, 4, 101, '2023-09-21', 828000.00, 828000.00, 'HDFC-JV/21-Sep-23/13');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (77, 2, 4, 102, '2024-03-21', 828000.00, 828000.00, 'HDFC-JV/21-Mar-24/21');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (82, 3, 4, 4, '2023-12-30', 1419.00, 1419.00, 'IndusInd-JV/30-Dec-23/4');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (83, 3, 4, 5, '2024-03-31', 1421.00, 1421.00, 'IndusInd-JV/31-Mar-24/5');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (30, 1, 4, 30, '2023-10-11', 11073415.00, 11073415.00, 'SBI-JV/11-Oct-23/30');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (87, NULL, 4, 58, '2023-10-18', 4047944.39, 4047944.39, 'The amount received as 8 % against as per Interim Distribution Plan by Court Order');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (89, NULL, 4, 60, '2024-03-31', 12737755.10, 12737755.10, 'Interest on life insurance
');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (90, NULL, 4, 61, '2024-03-31', 965656.78, 965656.78, 'ACCRUED INTEREST');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (91, NULL, 4, 62, '2024-03-31', 235633.06, 235633.06, '');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (92, 2, 4, 103, '2024-03-31', 5108.00, 5108.00, 'Interest on saving account - credited on 01.04.2024 (value dt. 31.03.2024)');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (88, NULL, 4, 59, '2023-10-19', 40000000.00, 40000000.00, 'The amount received against as per Distribution Plan by Court Order');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (86, NULL, 4, 57, '2023-04-01', 1690123.00, 1690123.00, 'Accrued Intrest Entry');
INSERT INTO ptf.ptf24entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (93, NULL, 4, 63, '2024-03-31', 3067398.00, 3067398.00, '');


--
-- TOC entry 3593 (class 0 OID 24091614)
-- Dependencies: 226
-- Data for Name: ptf24entryitems; Type: TABLE DATA; Schema: ptf; Owner: gmbports
--

INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (1, 1, 238, 155000000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (2, 1, 91, 155000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (3, 2, 224, 1299063.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (4, 2, 130, 1299063.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (5, 2, 227, 4935044.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (6, 2, 133, 4935044.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (7, 2, 232, 729484.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (8, 2, 138, 729484.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (9, 2, 233, 897666.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (10, 2, 139, 897666.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (11, 3, 130, 1299063.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (12, 3, 133, 4935044.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (13, 3, 138, 729484.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (14, 3, 139, 897666.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (15, 3, 91, 7861257.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (16, 4, 227, 338585.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (17, 4, 133, 338585.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (18, 4, 133, 338585.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (19, 4, 91, 338585.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (20, 5, 227, 368769.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (21, 5, 133, 368769.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (22, 5, 133, 368769.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (23, 5, 91, 368769.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (24, 6, 91, 8090546.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (25, 6, 211, 590546.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (26, 6, 27, 7500000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (27, 7, 91, 10070480.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (28, 7, 201, 70480.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (29, 7, 238, 10000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (30, 8, 91, 30000000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (31, 8, 31, 30000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (32, 9, 91, 450990.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (33, 9, 206, 450990.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (34, 10, 223, 36432.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (35, 10, 129, 36432.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (36, 10, 224, 2222055.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (37, 10, 130, 2222055.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (38, 10, 225, 1335444.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (39, 10, 131, 1335444.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (40, 10, 227, 1436954.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (41, 10, 133, 1436954.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (42, 10, 231, 3075166.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (43, 10, 170, 15000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (44, 10, 137, 3060166.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (45, 10, 232, 2186478.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (46, 10, 138, 2186478.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (47, 10, 233, 667722.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (48, 10, 139, 667722.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (49, 11, 129, 36432.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (50, 11, 130, 2222055.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (51, 11, 131, 1335444.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (52, 11, 133, 1436954.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (53, 11, 137, 3060166.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (54, 11, 138, 2186478.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (55, 11, 139, 667722.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (56, 11, 91, 10945251.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (57, 12, 224, 66825.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (58, 12, 130, 66825.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (59, 12, 233, 20170.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (60, 12, 139, 20170.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (61, 13, 130, 66825.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (62, 13, 139, 20170.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (63, 13, 91, 86995.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (64, 14, 91, 189975.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (65, 14, 195, 189975.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (66, 15, 224, 2608980.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (67, 15, 170, 10000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (68, 15, 130, 2618980.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (69, 15, 233, 1375242.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (70, 15, 139, 1375242.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (71, 15, 225, 4063231.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (72, 15, 131, 4063231.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (73, 15, 230, 100443.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (74, 15, 136, 100443.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (75, 15, 227, 653122.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (76, 15, 133, 653122.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (77, 15, 232, 677236.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (78, 15, 138, 677236.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (79, 16, 130, 2618980.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (80, 16, 139, 1375242.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (81, 16, 131, 4063231.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (82, 16, 136, 100443.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (83, 16, 133, 653122.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (84, 16, 138, 677236.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (85, 16, 91, 9488254.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (86, 17, 91, 6000000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (87, 17, 92, 6000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (88, 18, 238, 34000000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (89, 18, 91, 34000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (90, 19, 91, 30573882.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (91, 19, 201, 573882.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (92, 19, 238, 30000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (93, 20, 224, 5259968.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (94, 20, 170, 10000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (95, 20, 130, 5249968.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (96, 20, 225, 14649296.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (97, 20, 170, 30000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (98, 20, 131, 14619296.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (99, 20, 226, 645248.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (100, 20, 132, 645248.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (101, 20, 227, 4073842.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (102, 20, 133, 4073842.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (103, 20, 231, 581250.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (104, 20, 137, 581250.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (105, 20, 233, 2091888.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (106, 20, 139, 2091888.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (107, 21, 130, 5249968.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (108, 21, 131, 14619296.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (109, 21, 132, 645248.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (110, 21, 133, 4073842.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (111, 21, 137, 581250.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (112, 21, 139, 2091888.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (113, 21, 91, 27261492.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (114, 22, 91, 8014239.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (115, 22, 211, 514239.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (116, 22, 27, 7500000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (117, 23, 91, 53000000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (118, 23, 92, 53000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (138, 25, 129, 3041225.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (139, 25, 130, 2339451.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (140, 25, 131, 1420172.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (141, 25, 132, 707586.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (142, 25, 133, 2000843.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (143, 25, 135, 1215270.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (144, 25, 136, 2353890.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (145, 25, 139, 4235516.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (146, 25, 91, 17313953.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (147, 26, 238, 45000000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (148, 26, 91, 45000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (149, 27, 91, 121341.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (150, 27, 195, 121341.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (151, 28, 91, 10303086.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (152, 28, 201, 303086.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (153, 28, 238, 10000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (154, 29, 223, 922432.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (155, 29, 129, 922432.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (156, 29, 224, 5374966.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (157, 29, 130, 5374966.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (158, 29, 227, 1377409.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (159, 29, 133, 1377409.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (160, 29, 232, 176996.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (161, 29, 138, 176996.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (162, 29, 233, 3246411.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (163, 29, 170, 10000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (164, 29, 139, 3256411.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (171, 31, 133, 34799.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (172, 31, 91, 34799.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (173, 32, 91, 1400000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (174, 32, 92, 1400000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (175, 33, 224, 1546664.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (176, 33, 130, 1546664.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (177, 33, 225, 1856863.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (178, 33, 170, 10000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (179, 33, 131, 1846863.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (180, 33, 227, 1366623.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (181, 33, 170, 10000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (182, 33, 133, 1356623.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (183, 33, 232, 4132380.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (184, 33, 138, 4132380.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (185, 33, 233, 1448613.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (186, 33, 139, 1448613.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (187, 34, 130, 1546664.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (188, 34, 131, 1846863.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (189, 34, 133, 1356623.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (190, 34, 138, 4132380.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (191, 34, 139, 1448613.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (192, 34, 91, 10331143.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (193, 35, 91, 7831767.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (194, 35, 211, 331767.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (195, 35, 27, 7500000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (196, 36, 91, 3686.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (197, 36, 211, 3686.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (198, 37, 91, 2.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (199, 37, 211, 2.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (200, 38, 224, 1610493.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (201, 38, 130, 1610493.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (202, 38, 225, 1415172.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (203, 38, 131, 1415172.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (204, 38, 227, 2595177.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (205, 38, 133, 2595177.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (206, 38, 232, 2367282.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (207, 38, 138, 2367282.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (208, 38, 233, 749760.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (209, 38, 139, 749760.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (210, 39, 130, 1610493.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (211, 39, 131, 1415172.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (212, 39, 133, 2595177.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (213, 39, 138, 2367282.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (214, 39, 139, 749760.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (215, 39, 91, 8737884.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (216, 40, 227, 459199.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (217, 40, 133, 459199.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (218, 40, 133, 459199.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (219, 40, 91, 459199.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (220, 41, 91, 54275.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (221, 41, 195, 54275.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (222, 42, 91, 15734619.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (223, 42, 201, 734619.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (224, 42, 238, 15000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (225, 43, 91, 1200000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (226, 43, 92, 1200000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (227, 44, 223, 24000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (228, 44, 129, 24000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (229, 44, 224, 4842981.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (230, 44, 130, 4842981.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (231, 44, 225, 2788170.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (232, 44, 131, 2788170.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (233, 44, 170, 10000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (234, 44, 227, 2853811.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (235, 44, 133, 2863811.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (236, 44, 170, 30000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (237, 44, 231, 724200.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (238, 44, 170, 10000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (239, 44, 137, 744200.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (240, 44, 232, 951258.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (241, 44, 138, 951258.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (242, 44, 228, 2338314.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (243, 44, 134, 2338314.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (244, 44, 233, 1470067.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (245, 44, 139, 1470067.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (246, 45, 129, 24000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (247, 45, 130, 4842981.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (248, 45, 131, 2788170.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (249, 45, 133, 2863811.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (250, 45, 137, 744200.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (251, 45, 138, 951258.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (252, 45, 134, 2338314.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (253, 45, 139, 1470067.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (254, 45, 91, 16022801.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (255, 46, 91, 7669570.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (256, 46, 211, 169570.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (257, 46, 27, 7500000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (258, 47, 91, 5274021.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (259, 47, 201, 274021.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (260, 47, 238, 5000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (261, 48, 224, 4343086.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (262, 48, 147, 146731.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (263, 48, 170, 10000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (264, 48, 130, 4186355.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (265, 48, 225, 2830344.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (266, 48, 131, 2830344.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (267, 48, 227, 1717419.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (268, 48, 133, 1717419.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (269, 48, 232, 2000000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (270, 48, 170, 10000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (271, 48, 138, 1990000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (272, 48, 233, 2581986.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (273, 48, 170, 10000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (274, 48, 139, 2571986.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (275, 49, 130, 4186355.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (276, 49, 131, 2830344.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (277, 49, 133, 1717419.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (278, 49, 138, 1990000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (279, 49, 139, 2571986.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (280, 49, 91, 13296104.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (281, 50, 147, 146731.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (282, 50, 91, 146731.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (283, 51, 91, 660000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (284, 51, 92, 660000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (285, 52, 225, 832128.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (286, 52, 131, 832128.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (287, 53, 131, 832128.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (288, 53, 91, 832128.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (289, 54, 91, 39114.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (290, 54, 195, 39114.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (291, 55, 91, 37098173.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (292, 55, 201, 2098173.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (293, 55, 238, 35000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (294, 56, 91, 135544286.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (295, 56, 201, 6544286.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (296, 56, 238, 129000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (297, 57, 222, 1000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (298, 57, 92, 1000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (299, 58, 222, 90.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (300, 58, 92, 90.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (301, 59, 222, 90.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (302, 59, 92, 90.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (303, 60, 92, 807300.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (304, 60, 197, 807300.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (305, 61, 92, 1180.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (306, 61, 222, 1180.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (307, 62, 92, 1770.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (308, 62, 222, 1770.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (309, 63, 92, 39577.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (310, 63, 195, 39577.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (311, 64, 92, 394250.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (312, 64, 198, 394250.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (313, 65, 92, 619500.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (314, 65, 199, 619500.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (315, 66, 222, 1770.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (316, 66, 92, 1770.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (317, 67, 92, 2430000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (318, 67, 245, 2430000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (319, 68, 92, 50000000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (320, 68, 19, 50000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (323, 70, 92, 495825.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (324, 70, 220, 495825.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (325, 71, 92, 28676.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (326, 71, 195, 28676.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (327, 72, 92, 807300.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (328, 72, 197, 807300.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (329, 73, 92, 5646.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (330, 73, 195, 5646.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (331, 74, 92, 394250.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (332, 74, 198, 394250.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (333, 75, 92, 1770.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (334, 75, 222, 1770.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (335, 76, 92, 619500.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (336, 76, 199, 619500.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (339, 78, 92, 495825.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (340, 78, 220, 495825.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (341, 80, 93, 1492.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (342, 80, 195, 1492.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (343, 81, 93, 1449.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (344, 81, 195, 1449.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (345, 82, 93, 1419.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (346, 82, 195, 1419.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (347, 83, 93, 1421.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (348, 83, 195, 1421.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (351, 30, 129, 922432.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (352, 30, 130, 5374966.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (353, 30, 133, 1342610.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (354, 30, 138, 176996.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (355, 30, 139, 3256411.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (356, 30, 91, 11073415.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (359, 24, 223, 3051225.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (360, 24, 170, 10000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (361, 24, 129, 3041225.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (362, 24, 224, 2339451.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (363, 24, 130, 2339451.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (364, 24, 225, 1415172.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (365, 24, 170, 5000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (366, 24, 131, 1420172.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (367, 24, 226, 707586.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (368, 24, 132, 707586.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (369, 24, 227, 2000843.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (370, 24, 133, 2000843.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (371, 24, 229, 1215270.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (372, 24, 135, 1215270.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (373, 24, 230, 2373890.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (374, 24, 170, 20000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (375, 24, 136, 2353890.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (376, 24, 233, 4245516.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (377, 24, 170, 10000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (378, 24, 139, 4235516.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (391, 87, 91, 4047944.39, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (392, 87, 33, 4047944.39, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (395, 89, 58, 6528567.18, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (396, 89, 210, 6528567.18, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (397, 89, 59, 6209187.92, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (398, 89, 210, 6209187.92, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (399, 90, 116, 196882.19, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (400, 90, 199, 196882.19, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (401, 90, 78, 45369.25, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (402, 90, 200, 45369.25, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (403, 90, 60, 13584.25, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (404, 90, 220, 13584.25, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (405, 90, 79, 517556.71, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (406, 90, 197, 517556.71, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (407, 90, 82, 192264.38, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (408, 90, 198, 192264.38, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (423, 91, 240, 940.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (424, 91, 194, 940.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (425, 91, 239, 65000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (426, 91, 194, 65000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (427, 91, 241, 161318.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (428, 91, 194, 161318.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (429, 91, 221, 8375.06, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (430, 91, 94, 8375.06, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (431, 69, 92, 828000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (432, 69, 200, 828000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (433, 77, 92, 828000.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (434, 77, 200, 828000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (435, 92, 92, 5108.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (436, 92, 195, 5108.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (437, 88, 91, 5986424.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (438, 88, 141, 34013576.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (439, 88, 32, 40000000.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (440, 86, 211, 324394.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (441, 86, 84, 324394.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (442, 86, 199, 193488.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (443, 86, 116, 193488.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (444, 86, 200, 45370.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (445, 86, 78, 45370.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (446, 86, 220, 10867.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (447, 86, 60, 10867.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (448, 86, 211, 513133.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (449, 86, 79, 513133.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (450, 86, 198, 190104.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (451, 86, 82, 190104.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (452, 86, 245, 412767.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (453, 86, 85, 412767.00, 'C', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (454, 93, 242, 3067398.00, 'D', NULL);
INSERT INTO ptf.ptf24entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (455, 93, 3, 3067398.00, 'C', NULL);


--
-- TOC entry 3589 (class 0 OID 24091579)
-- Dependencies: 222
-- Data for Name: ptf24entrytypes; Type: TABLE DATA; Schema: ptf; Owner: gmbports
--

INSERT INTO ptf.ptf24entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (1, 'receipt', 'Receipt', 'Received in Bank account or Cash account', 1, 1, '', '', 0, 2);
INSERT INTO ptf.ptf24entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (2, 'payment', 'Payment', 'Payment made from Bank account or Cash account', 1, 1, '', '', 0, 3);
INSERT INTO ptf.ptf24entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (3, 'contra', 'Contra', 'Transfer between Bank account and Cash account', 1, 1, '', '', 0, 4);
INSERT INTO ptf.ptf24entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (4, 'journal', 'Journal', 'Transaction that does not involve a Bank account or Cash account', 1, 1, '', '', 0, 5);


--
-- TOC entry 3599 (class 0 OID 25673739)
-- Dependencies: 232
-- Data for Name: ptf24groups; Type: TABLE DATA; Schema: ptf; Owner: gmbports
--

INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (3, NULL, 'INCOME', '', 0, 3);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (1, NULL, 'ASSETS', '', 0, 1);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (2, NULL, 'LIABILITIES', '', 0, 2);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (5, 1, 'INVESTMENTS', '', 0, 1);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (6, 1, 'TDS Receivable', '', 0, 2);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (7, 1, 'Opening Balance Difference Account', '', 0, 3);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (8, 1, 'CURRENT ASSETS, LOANS & ADVANCES', '', 0, 4);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (10, 2, 'Trust Deposit - HBA', '', 0, 2);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (11, 2, 'GRATUITY PAYABLE', '', 0, 3);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (13, 2, 'TDR interest given from SBI', '', 0, 5);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (14, 2, 'Trust Fund A/c', '', 0, 6);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (15, 2, 'CURRENT LIABILITIES', '', 0, 7);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (16, 3, 'INTEREST', '', 0, 1);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (17, 3, 'OTHER INCOME', '', 0, 2);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (19, 5, 'Category - A', '', 0, 1);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (20, 5, 'Category - B', '', 0, 2);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (21, 5, 'Category - C', '', 0, 3);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (22, 5, 'Category-D', '', 0, 4);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (23, 5, 'Insurance', '', 0, 5);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (24, 8, 'LOANS & ADVANCES', '', 0, 1);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (25, 8, 'CURRENT ASSETS', '', 0, 2);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (26, 25, 'CASH & BANK BALANCES', '', 0, 1);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (27, 26, 'BANK BALANCES', '', 0, 1);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (4, NULL, 'EXPENSE', '', 0, 4);
INSERT INTO ptf.ptf24groups (id, parent_id, name, code, affects_gross, group_order_id) VALUES (9, 2, 'Income & Expenditure - Previous Year', NULL, 0, 1);


--
-- TOC entry 3587 (class 0 OID 24091562)
-- Dependencies: 220
-- Data for Name: ptf24ledgers; Type: TABLE DATA; Schema: ptf; Owner: gmbports
--

INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (24, 19, 'Nippon Gilt Fund', NULL, 10000000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (243, 24, 'Interest Receivable', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (244, 9, 'Surplus of Previous Year', NULL, 569787107.75, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (22, 19, '8.28% GOI 2027', NULL, 20000000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (34, 20, 'Reliance Home Finance Bond', NULL, 20000000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (14, 19, 'SBI-Magnum Gilt Short Term Growth', NULL, 13500000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (16, 19, 'ICICI Prudential MF Gilt Investment', NULL, 5085815.14, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (18, 19, '8.30% GOI 2040', NULL, 9500000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (19, 19, '9.72% Punjab SDL 2023', NULL, 50000000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (20, 19, '8.26% GOI 2027', NULL, 15000000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (23, 19, '8.97% GOI 2030', NULL, 18000000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (245, 3, 'Interest On 9.72% at Punjab SDL', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (30, 20, 'Accrued Interest on PFC Bond', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (27, 19, 'UPPCL 8.97% 2024', NULL, 30000000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (28, 20, 'SSNNL 11.5%', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (29, 20, 'PFC DDB 2022', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (31, 20, 'India Infoline bonds', NULL, 30000000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (32, 20, 'SREI Equipment finance Bond', NULL, 40000000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (33, 20, 'IL&FS Transportation Ltd.', NULL, 50000000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (51, 22, '12% SREI Infrastructure Bond', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (52, 22, 'Premium paid at the time of purchase 12% SREI Bond', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (54, 22, 'ICICI Prudential Saving Fund', NULL, 15500000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (55, 22, 'ICICI Bluechip Equity Fund', NULL, 10000000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (56, 22, 'HDFC ETF', NULL, 24500000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (57, 22, 'SBI Corporate Fund', NULL, 15000000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (58, 23, 'BAJAJ LIFE INSURANCE', NULL, 99859601.63, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (59, 23, 'INDIA FIRST LIFE INSURANCE', NULL, 99347006.71, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (79, 24, 'Accrued Interest on 8.97% GOI 2030', NULL, 513133.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (239, 15, 'Discount  on IL&FS Bond', NULL, 195000.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (8, 19, '6.01% GOI -2028', NULL, 16500000.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (60, 24, 'Accrued Interest  on 6.01% GOI', NULL, 10867.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (3, 25, 'Interest Receivable on SREI', NULL, 3067398.00, 'D', 0, 0, '', 4);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (78, 24, 'Accrued Interest on 8.28% GOI', NULL, 45370.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (231, 4, 'Okha - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (232, 4, 'Porbandar - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (233, 4, 'Veraval - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (82, 24, 'Accrued Interest on 8.30% GOI 2040', NULL, 190104.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (97, 25, 'Interest Receivable on ITNL', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (99, 25, 'Premium paid on 8.97% UPPCL', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (125, 21, 'Nippon Liquid Fund', NULL, 0.00, 'C', 0, 0, '', 5);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (128, 25, 'Interest Receivable on RHFL', NULL, 0.00, 'C', 0, 0, '', 3);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (240, 15, 'Discount  on GOI 8.30% - 2040', NULL, 15985.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (94, 25, 'Premium paid on GOI', NULL, 271174.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (84, 24, 'Accrued Interest on 8.97% UPPCL 2024', NULL, 324394.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (85, 24, 'Accrued Interest on 9.72% Panjab SDL 2023', NULL, 412767.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (140, 14, 'Contribution from GMB', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (235, 4, 'Amortization of premium paid on 12% shri infra bond', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (116, 24, 'Accrued Interest on 8.26% GOI 2027', NULL, 193488.00, 'D', 0, 0, '', 1);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (129, 11, 'Bharuch - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (130, 11, 'Bhavnagar - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (131, 11, 'Gandhinagar - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (132, 11, 'Jafrabad - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (133, 11, 'Jamnagar - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (134, 11, 'Surat - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (135, 11, 'Mandvi - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (136, 11, 'Navlakhi - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (137, 11, 'Okha - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (138, 11, 'Porbandar - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (139, 11, 'Veraval - Gratuity Payable', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (152, 15, 'Gratuity Payment Recovery', NULL, 1570.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (141, 14, 'Gratuity Trust Fund', NULL, 1329582439.61, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (147, 14, 'GMB Recovery of Over Payment', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (91, 27, 'State Bank of India, A/c No 10005450326', NULL, 164111207.70, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (93, 27, 'Indusind Bank - 890', NULL, 139654.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (92, 27, 'HDFC Bank A/c No. 1901000014784', NULL, 4793974.68, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (206, 3, 'Interest on India infoline bonds', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (211, 3, 'Interest on 8.97% UPPCL', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (162, 14, 'GMB Recovery of Society', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (212, 3, 'Interest ON 9% IL&FS', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (166, 15, 'Current Liab.', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (194, 3, 'Amortization of Discount on GOI', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (220, 3, 'Interest on 6.01% GOI 2028', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (241, 15, 'Discount  on GOI', NULL, 161318.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (221, 4, 'Amortisation of Premium Piad on GOI', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (223, 4, 'Bharuch - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (215, 3, 'Profit on Redemption of Nippon Liquid Fund ', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (170, 15, 'With heald amount of gratuity', NULL, 2629352.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (189, 17, 'Miscellaneous Income', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (190, 17, 'Bank Charges Return', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (193, 3, 'Interest on PFC Bond', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (195, 3, 'Interest on Saving Account', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (201, 3, 'Interest on GSFS FD', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (207, 3, 'Interest on SREi equipment Bonds', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (222, 4, 'Bank charges', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (210, 3, 'Interest on life insurance', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (224, 4, 'Bhavnagar - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (214, 3, 'profit on Redemption of Kotak Liquid Direct Plan Growth', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (225, 4, 'Gandhinagar - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (216, 3, 'Profit on Redimption of DSP Mutual Fund', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (217, 3, 'Profit on Redemption of Axis Mutual Fund', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (218, 3, 'Profit on Redemption of SBI Mutual Fund', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (226, 4, 'Jafrabad - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (227, 4, 'Jamnagar - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (228, 4, 'Surat - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (229, 4, 'Mandvi - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (230, 4, 'Navlakhi - Gratuity Expense', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (187, 3, 'Interest on 12.00% SREI Bond.', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (197, 3, 'Interest on GOI 2030 8.97%', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (198, 3, 'Interest on GOI 2040 8.30%', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (199, 3, 'Interest on GOI 8.26', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (200, 3, 'Interest on 8.28% GOi 2027', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (202, 3, 'Interest on rvnl bond', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (204, 3, 'Interest on reliance home', NULL, 0.00, 'C', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (238, 21, 'GSFS Fund', NULL, 0.00, 'D', 0, 0, '', NULL);
INSERT INTO ptf.ptf24ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes, ledger_order_id) VALUES (242, 2, 'Provisions for Interest Receivable', NULL, 3067398.00, 'C', 0, 0, '', NULL);


--
-- TOC entry 3597 (class 0 OID 24091643)
-- Dependencies: 230
-- Data for Name: ptf24logs; Type: TABLE DATA; Schema: ptf; Owner: gmbports
--

INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (1, '2024-04-05 11:13:37', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Sa', 'Added Journal entry numbered 3');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (2, '2024-04-05 11:33:28', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/ledgers/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Sa', 'Added Ledger : GSFS');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (3, '2024-04-05 11:34:35', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/238', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Sa', 'Edited Ledger : GSFS FD');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (4, '2024-04-19 07:35:20', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/ledgers/delete/71', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Sa', 'Deleted Ledger : Gujarat Maritime Board');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (5, '2024-04-19 07:36:49', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/ledgers/delete/172', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Sa', 'Deleted Ledger : Disc. on IL&FS Bond');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (6, '2024-04-19 07:37:29', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/ledgers/delete/171', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Sa', 'Deleted Ledger : Disc. on Gsec 8.30% - 2040');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (7, '2024-04-19 07:37:49', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/groups/delete/12', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Sa', 'Deleted Group : Transfer entry from GTF to PTF saving a/c');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (8, '2024-04-19 07:38:22', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/ledgers/delete/167', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Sa', 'Deleted Ledger : Disc. on Gsec');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (9, '2024-04-19 07:39:52', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/125', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Sa', 'Edited Ledger : Nippon Liquid Fund');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (10, '2024-04-19 07:41:08', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/128', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Sa', 'Edited Ledger : Interest Receivable on RHFL');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (11, '2024-04-19 07:41:31', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/3', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Sa', 'Edited Ledger : Interest Receivable on SREI');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (12, '2024-04-19 07:42:12', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/116', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Sa', 'Edited Ledger : Accrued Interest on 8.26% GOI 2027');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (13, '2024-04-20 08:04:47', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/91', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:124.0) Gecko/20100101 Firefox/124.0', 'Edited Ledger : State Bank of India, A/c No 10005450326');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (14, '2024-04-20 08:05:12', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/93', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:124.0) Gecko/20100101 Firefox/124.0', 'Edited Ledger : Indusind Bank - 890');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (15, '2024-04-20 08:05:36', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:124.0) Gecko/20100101 Firefox/124.0', 'Edited Ledger : HDFC Bank A/c No. 1901000014784');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (16, '2024-04-20 08:09:12', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/221', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:124.0) Gecko/20100101 Firefox/124.0', 'Edited Ledger : Amortisation of Premium Piad on  Govt. Sec.');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (17, '2024-04-20 08:09:36', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:124.0) Gecko/20100101 Firefox/124.0', 'Edited Ledger : Bank charges');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (18, '2024-04-20 08:42:40', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/243', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:124.0) Gecko/20100101 Firefox/124.0', 'Edited Ledger : Interest Receivable');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (19, '2024-04-20 08:46:55', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/243', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:124.0) Gecko/20100101 Firefox/124.0', 'Edited Ledger : Interest Receivable');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (20, '2024-04-20 08:51:11', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/3', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:124.0) Gecko/20100101 Firefox/124.0', 'Edited Ledger : Interest Receivable on SREI');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (21, '2024-04-20 08:51:33', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/94', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:124.0) Gecko/20100101 Firefox/124.0', 'Edited Ledger : Premium paid on G/Sec');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (22, '2024-04-20 08:53:31', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/243', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:124.0) Gecko/20100101 Firefox/124.0', 'Edited Ledger : Interest Receivable');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (23, '2024-04-20 09:57:52', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/groups/edit/9', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:124.0) Gecko/20100101 Firefox/124.0', 'Edited Group : Profit & Loss - Previous Year');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (24, '2024-04-20 10:00:07', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/ledgers/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:124.0) Gecko/20100101 Firefox/124.0', 'Added Ledger : Surplus of Previous Year');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (25, '2024-05-15 07:00:22', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/entries/edit/journal/24', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:125.0) Gecko/20100101 Firefox/125.0', 'Edited Journal entry numbered 24');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (26, '2024-06-07 09:52:45', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/webzash/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/125.0.0.0 Sa', 'Added Journal entry numbered 57');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (27, '2024-06-07 10:00:13', 1, '172.16.11.143', 'admin', 'http://172.16.14.26/webzash/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:126.0) Gecko/20100101 Firefox/126.0', 'Added Journal entry numbered 58');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (28, '2024-06-07 10:02:27', 1, '172.16.11.143', 'admin', 'http://172.16.14.26/webzash/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:126.0) Gecko/20100101 Firefox/126.0', 'Added Journal entry numbered 59');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (29, '2024-06-07 10:04:32', 1, '172.16.11.143', 'admin', 'http://172.16.14.26/webzash/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:126.0) Gecko/20100101 Firefox/126.0', 'Added Journal entry numbered 60');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (30, '2024-06-07 10:08:55', 1, '172.16.11.143', 'admin', 'http://172.16.14.26/webzash/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:126.0) Gecko/20100101 Firefox/126.0', 'Added Journal entry numbered 61');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (31, '2024-06-07 10:12:17', 1, '172.16.11.143', 'admin', 'http://172.16.14.26/webzash/ledgers/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:126.0) Gecko/20100101 Firefox/126.0', 'Added Ledger : Accrued Interest on 9.72% PUN SDL 2023');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (32, '2024-06-07 10:13:16', 1, '172.16.11.143', 'admin', 'http://172.16.14.26/webzash/ledgers/delete/246', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:126.0) Gecko/20100101 Firefox/126.0', 'Deleted Ledger : Accrued Interest on 9.72% PUN SDL 2023');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (33, '2024-06-07 10:16:28', 1, '172.16.11.143', 'admin', 'http://172.16.14.26/webzash/entries/edit/journal/86', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:126.0) Gecko/20100101 Firefox/126.0', 'Edited Journal entry numbered 57');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (34, '2024-06-07 11:04:05', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:125.0) Gecko/20100101 Firefox/125.0', 'Added Journal entry numbered 62');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (35, '2024-06-07 13:23:20', 1, '172.16.14.174', 'admin', 'http://172.16.14.26/webzash/entries/edit/journal/69', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Sa', 'Edited Journal entry numbered 101');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (36, '2024-06-07 13:24:39', 1, '172.16.14.174', 'admin', 'http://172.16.14.26/webzash/entries/edit/journal/77', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Sa', 'Edited Journal entry numbered 102');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (37, '2024-06-07 13:26:49', 1, '172.16.14.174', 'admin', 'http://172.16.14.26/webzash/ledgers/edit/223', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Sa', 'Edited Ledger : Bharuch - Gratuity Expense');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (38, '2024-06-07 13:27:09', 1, '172.16.14.174', 'admin', 'http://172.16.14.26/webzash/groups/delete/18', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Sa', 'Deleted Group : Gratuity Exp');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (39, '2024-06-07 13:31:25', 1, '172.16.14.174', 'admin', 'http://172.16.14.26/webzash/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Sa', 'Added Journal entry numbered 103');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (40, '2024-06-18 08:00:42', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/webzash/entries/edit/journal/88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/125.0.0.0 Sa', 'Edited Journal entry numbered 59');
INSERT INTO ptf.ptf24logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (41, '2024-06-19 10:28:10', 1, '172.16.14.104', 'admin', 'http://172.16.14.26/webzash/entries/edit/journal/86', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 57');


--
-- TOC entry 3595 (class 0 OID 24091622)
-- Dependencies: 228
-- Data for Name: ptf24settings; Type: TABLE DATA; Schema: ptf; Owner: gmbports
--

INSERT INTO ptf.ptf24settings (id, name, address, email, fy_start, fy_end, currency_symbol, currency_format, decimal_places, date_format, timezone, manage_inventory, account_locked, email_use_default, email_protocol, email_host, email_port, email_tls, email_username, email_password, email_from, print_paper_height, print_paper_width, print_margin_top, print_margin_bottom, print_margin_left, print_margin_right, print_orientation, print_page_format, database_version, settings) VALUES (1, 'GMBGTF', 'GMB', 'dantaniprakash08@gmail.com', '2023-04-01', '2024-03-31', 'INR', '##,###.##', 2, 'd-M-Y|dd-M-yy', 'UTC', 0, 1, 1, 'Smtp', '', 0, 0, '', '', '', 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 'P', 'H', 6, NULL);


--
-- TOC entry 3591 (class 0 OID 24091594)
-- Dependencies: 224
-- Data for Name: ptf24tags; Type: TABLE DATA; Schema: ptf; Owner: gmbports
--

INSERT INTO ptf.ptf24tags (id, title, color, background) VALUES (1, 'SBI - JV', '3838ff', 'ffffff');
INSERT INTO ptf.ptf24tags (id, title, color, background) VALUES (2, 'HDFC-JV', '0000d6', '4dff4d');
INSERT INTO ptf.ptf24tags (id, title, color, background) VALUES (3, 'IndusInd-JV', '700070', 'f7f7f7');


--
-- TOC entry 3579 (class 0 OID 24089354)
-- Dependencies: 212
-- Data for Name: zwzaccounts; Type: TABLE DATA; Schema: ptf; Owner: gmbports
--

INSERT INTO ptf.zwzaccounts (id, label, db_datasource, db_database, db_host, db_port, db_login, db_password, db_prefix, db_persistent, db_schema, db_unixsocket, db_settings, ssl_key, ssl_cert, ssl_ca, hidden, others) VALUES (1, 'GMBGTF202324', 'Database/Postgres', 'gmb_pension', '172.16.14.18', 5432, 'gmbports', 'gmbports', 'ptf24', '0', 'ptf', '', '', NULL, NULL, NULL, 0, NULL);
INSERT INTO ptf.zwzaccounts (id, label, db_datasource, db_database, db_host, db_port, db_login, db_password, db_prefix, db_persistent, db_schema, db_unixsocket, db_settings, ssl_key, ssl_cert, ssl_ca, hidden, others) VALUES (2, 'GRATUITYTRUSTFUND2425', 'Database/Postgres', 'gmb_pension', '172.16.14.18', 5432, 'gmbports', 'gmbports', '', '0', 'gtf_2425', '', '', NULL, NULL, NULL, 0, NULL);


--
-- TOC entry 3583 (class 0 OID 24089399)
-- Dependencies: 216
-- Data for Name: zwzsettings; Type: TABLE DATA; Schema: ptf; Owner: gmbports
--

INSERT INTO ptf.zwzsettings (id, sitename, drcr_toby, enable_logging, row_count, user_registration, admin_verification, email_verification, email_protocol, email_host, email_port, email_tls, email_username, email_password, email_from, others) VALUES (1, 'GMBGTF', 'drcr', 1, 10, 0, 1, 0, 'Smtp', '', 0, 0, 'admin', 'Gmb@2024', '', NULL);


--
-- TOC entry 3585 (class 0 OID 24089423)
-- Dependencies: 218
-- Data for Name: zwzuseraccounts; Type: TABLE DATA; Schema: ptf; Owner: gmbports
--



--
-- TOC entry 3581 (class 0 OID 24089378)
-- Dependencies: 214
-- Data for Name: zwzusers; Type: TABLE DATA; Schema: ptf; Owner: gmbports
--

INSERT INTO ptf.zwzusers (id, username, password, fullname, email, timezone, role, status, verification_key, email_verified, admin_verified, retry_count, all_accounts, default_account, others) VALUES (1, 'admin', 'fe7dbd63d0da60b0c7e1f20b563c0f4b620c6ac8', 'Gratuity', 'dantaniprakash08@gmail.com', 'UTC', 'admin', 1, '', 1, 1, 0, 1, 1, NULL);


--
-- TOC entry 3642 (class 0 OID 0)
-- Dependencies: 243
-- Name: entries_id_seq; Type: SEQUENCE SET; Schema: gtf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gtf_2425.entries_id_seq', 1, false);


--
-- TOC entry 3643 (class 0 OID 0)
-- Dependencies: 245
-- Name: entryitems_id_seq; Type: SEQUENCE SET; Schema: gtf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gtf_2425.entryitems_id_seq', 1, false);


--
-- TOC entry 3644 (class 0 OID 0)
-- Dependencies: 239
-- Name: entrytypes_id_seq; Type: SEQUENCE SET; Schema: gtf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gtf_2425.entrytypes_id_seq', 4, true);


--
-- TOC entry 3645 (class 0 OID 0)
-- Dependencies: 235
-- Name: groups_id_seq; Type: SEQUENCE SET; Schema: gtf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gtf_2425.groups_id_seq', 27, true);


--
-- TOC entry 3646 (class 0 OID 0)
-- Dependencies: 237
-- Name: ledgers_id_seq; Type: SEQUENCE SET; Schema: gtf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gtf_2425.ledgers_id_seq', 245, true);


--
-- TOC entry 3647 (class 0 OID 0)
-- Dependencies: 249
-- Name: logs_id_seq; Type: SEQUENCE SET; Schema: gtf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gtf_2425.logs_id_seq', 1, false);


--
-- TOC entry 3648 (class 0 OID 0)
-- Dependencies: 247
-- Name: settings_id_seq; Type: SEQUENCE SET; Schema: gtf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gtf_2425.settings_id_seq', 1, true);


--
-- TOC entry 3649 (class 0 OID 0)
-- Dependencies: 241
-- Name: tags_id_seq; Type: SEQUENCE SET; Schema: gtf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gtf_2425.tags_id_seq', 3, true);


--
-- TOC entry 3650 (class 0 OID 0)
-- Dependencies: 233
-- Name: ptf24entries_id_seq; Type: SEQUENCE SET; Schema: ptf; Owner: gmbports
--

SELECT pg_catalog.setval('ptf.ptf24entries_id_seq', 93, true);


--
-- TOC entry 3651 (class 0 OID 0)
-- Dependencies: 225
-- Name: ptf24entryitems_id_seq; Type: SEQUENCE SET; Schema: ptf; Owner: gmbports
--

SELECT pg_catalog.setval('ptf.ptf24entryitems_id_seq', 455, true);


--
-- TOC entry 3652 (class 0 OID 0)
-- Dependencies: 221
-- Name: ptf24entrytypes_id_seq; Type: SEQUENCE SET; Schema: ptf; Owner: gmbports
--

SELECT pg_catalog.setval('ptf.ptf24entrytypes_id_seq', 4, true);


--
-- TOC entry 3653 (class 0 OID 0)
-- Dependencies: 231
-- Name: ptf24groups_id_seq; Type: SEQUENCE SET; Schema: ptf; Owner: gmbports
--

SELECT pg_catalog.setval('ptf.ptf24groups_id_seq', 30, true);


--
-- TOC entry 3654 (class 0 OID 0)
-- Dependencies: 219
-- Name: ptf24ledgers_id_seq; Type: SEQUENCE SET; Schema: ptf; Owner: gmbports
--

SELECT pg_catalog.setval('ptf.ptf24ledgers_id_seq', 246, true);


--
-- TOC entry 3655 (class 0 OID 0)
-- Dependencies: 229
-- Name: ptf24logs_id_seq; Type: SEQUENCE SET; Schema: ptf; Owner: gmbports
--

SELECT pg_catalog.setval('ptf.ptf24logs_id_seq', 41, true);


--
-- TOC entry 3656 (class 0 OID 0)
-- Dependencies: 227
-- Name: ptf24settings_id_seq; Type: SEQUENCE SET; Schema: ptf; Owner: gmbports
--

SELECT pg_catalog.setval('ptf.ptf24settings_id_seq', 1, true);


--
-- TOC entry 3657 (class 0 OID 0)
-- Dependencies: 223
-- Name: ptf24tags_id_seq; Type: SEQUENCE SET; Schema: ptf; Owner: gmbports
--

SELECT pg_catalog.setval('ptf.ptf24tags_id_seq', 3, true);


--
-- TOC entry 3658 (class 0 OID 0)
-- Dependencies: 211
-- Name: zwzaccounts_id_seq; Type: SEQUENCE SET; Schema: ptf; Owner: gmbports
--

SELECT pg_catalog.setval('ptf.zwzaccounts_id_seq', 2, true);


--
-- TOC entry 3659 (class 0 OID 0)
-- Dependencies: 215
-- Name: zwzsettings_id_seq; Type: SEQUENCE SET; Schema: ptf; Owner: gmbports
--

SELECT pg_catalog.setval('ptf.zwzsettings_id_seq', 1, false);


--
-- TOC entry 3660 (class 0 OID 0)
-- Dependencies: 217
-- Name: zwzuseraccounts_id_seq; Type: SEQUENCE SET; Schema: ptf; Owner: gmbports
--

SELECT pg_catalog.setval('ptf.zwzuseraccounts_id_seq', 1, false);


--
-- TOC entry 3661 (class 0 OID 0)
-- Dependencies: 213
-- Name: zwzusers_id_seq; Type: SEQUENCE SET; Schema: ptf; Owner: gmbports
--

SELECT pg_catalog.setval('ptf.zwzusers_id_seq', 1, true);


--
-- TOC entry 3422 (class 2606 OID 89542050)
-- Name: entries entries_pkey; Type: CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.entries
    ADD CONSTRAINT entries_pkey PRIMARY KEY (id);


--
-- TOC entry 3424 (class 2606 OID 89542058)
-- Name: entryitems entryitems_pkey; Type: CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.entryitems
    ADD CONSTRAINT entryitems_pkey PRIMARY KEY (id);


--
-- TOC entry 3414 (class 2606 OID 89542030)
-- Name: entrytypes entrytypes_label_key; Type: CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.entrytypes
    ADD CONSTRAINT entrytypes_label_key UNIQUE (label);


--
-- TOC entry 3416 (class 2606 OID 89542028)
-- Name: entrytypes entrytypes_pkey; Type: CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.entrytypes
    ADD CONSTRAINT entrytypes_pkey PRIMARY KEY (id);


--
-- TOC entry 3406 (class 2606 OID 89542000)
-- Name: groups groups_name_key; Type: CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.groups
    ADD CONSTRAINT groups_name_key UNIQUE (name);


--
-- TOC entry 3408 (class 2606 OID 89541998)
-- Name: groups groups_pkey; Type: CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.groups
    ADD CONSTRAINT groups_pkey PRIMARY KEY (id);


--
-- TOC entry 3410 (class 2606 OID 89542015)
-- Name: ledgers ledgers_name_key; Type: CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.ledgers
    ADD CONSTRAINT ledgers_name_key UNIQUE (name);


--
-- TOC entry 3412 (class 2606 OID 89542013)
-- Name: ledgers ledgers_pkey; Type: CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.ledgers
    ADD CONSTRAINT ledgers_pkey PRIMARY KEY (id);


--
-- TOC entry 3428 (class 2606 OID 89542088)
-- Name: logs logs_pkey; Type: CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.logs
    ADD CONSTRAINT logs_pkey PRIMARY KEY (id);


--
-- TOC entry 3426 (class 2606 OID 89542079)
-- Name: settings settings_pkey; Type: CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.settings
    ADD CONSTRAINT settings_pkey PRIMARY KEY (id);


--
-- TOC entry 3418 (class 2606 OID 89542037)
-- Name: tags tags_pkey; Type: CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.tags
    ADD CONSTRAINT tags_pkey PRIMARY KEY (id);


--
-- TOC entry 3420 (class 2606 OID 89542039)
-- Name: tags tags_title_key; Type: CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.tags
    ADD CONSTRAINT tags_title_key UNIQUE (title);


--
-- TOC entry 3404 (class 2606 OID 30536850)
-- Name: ptf24entries ptf24entries_pkey; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24entries
    ADD CONSTRAINT ptf24entries_pkey PRIMARY KEY (id);


--
-- TOC entry 3396 (class 2606 OID 24091620)
-- Name: ptf24entryitems ptf24entryitems_pkey; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24entryitems
    ADD CONSTRAINT ptf24entryitems_pkey PRIMARY KEY (id);


--
-- TOC entry 3388 (class 2606 OID 24091592)
-- Name: ptf24entrytypes ptf24entrytypes_label_key; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24entrytypes
    ADD CONSTRAINT ptf24entrytypes_label_key UNIQUE (label);


--
-- TOC entry 3390 (class 2606 OID 24091590)
-- Name: ptf24entrytypes ptf24entrytypes_pkey; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24entrytypes
    ADD CONSTRAINT ptf24entrytypes_pkey PRIMARY KEY (id);


--
-- TOC entry 3402 (class 2606 OID 25673746)
-- Name: ptf24groups ptf24groups_pkey; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24groups
    ADD CONSTRAINT ptf24groups_pkey PRIMARY KEY (id);


--
-- TOC entry 3382 (class 2606 OID 24091577)
-- Name: ptf24ledgers ptf24ledgers_code_key; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24ledgers
    ADD CONSTRAINT ptf24ledgers_code_key UNIQUE (code);


--
-- TOC entry 3384 (class 2606 OID 24091575)
-- Name: ptf24ledgers ptf24ledgers_name_key; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24ledgers
    ADD CONSTRAINT ptf24ledgers_name_key UNIQUE (name);


--
-- TOC entry 3386 (class 2606 OID 24091573)
-- Name: ptf24ledgers ptf24ledgers_pkey; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24ledgers
    ADD CONSTRAINT ptf24ledgers_pkey PRIMARY KEY (id);


--
-- TOC entry 3400 (class 2606 OID 24091650)
-- Name: ptf24logs ptf24logs_pkey; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24logs
    ADD CONSTRAINT ptf24logs_pkey PRIMARY KEY (id);


--
-- TOC entry 3398 (class 2606 OID 24091641)
-- Name: ptf24settings ptf24settings_pkey; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24settings
    ADD CONSTRAINT ptf24settings_pkey PRIMARY KEY (id);


--
-- TOC entry 3392 (class 2606 OID 24091599)
-- Name: ptf24tags ptf24tags_pkey; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24tags
    ADD CONSTRAINT ptf24tags_pkey PRIMARY KEY (id);


--
-- TOC entry 3394 (class 2606 OID 24091601)
-- Name: ptf24tags ptf24tags_title_key; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24tags
    ADD CONSTRAINT ptf24tags_title_key UNIQUE (title);


--
-- TOC entry 3374 (class 2606 OID 24089376)
-- Name: zwzaccounts zwzaccounts_pkey; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.zwzaccounts
    ADD CONSTRAINT zwzaccounts_pkey PRIMARY KEY (id);


--
-- TOC entry 3378 (class 2606 OID 24089421)
-- Name: zwzsettings zwzsettings_pkey; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.zwzsettings
    ADD CONSTRAINT zwzsettings_pkey PRIMARY KEY (id);


--
-- TOC entry 3380 (class 2606 OID 24089429)
-- Name: zwzuseraccounts zwzuseraccounts_pkey; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.zwzuseraccounts
    ADD CONSTRAINT zwzuseraccounts_pkey PRIMARY KEY (id);


--
-- TOC entry 3376 (class 2606 OID 24089397)
-- Name: zwzusers zwzusers_pkey; Type: CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.zwzusers
    ADD CONSTRAINT zwzusers_pkey PRIMARY KEY (id);


--
-- TOC entry 3435 (class 2606 OID 89542099)
-- Name: entries entries_fk_check_entrytype_id; Type: FK CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.entries
    ADD CONSTRAINT entries_fk_check_entrytype_id FOREIGN KEY (entrytype_id) REFERENCES gtf_2425.entrytypes(id);


--
-- TOC entry 3436 (class 2606 OID 89542104)
-- Name: entries entries_fk_check_tag_id; Type: FK CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.entries
    ADD CONSTRAINT entries_fk_check_tag_id FOREIGN KEY (tag_id) REFERENCES gtf_2425.tags(id);


--
-- TOC entry 3437 (class 2606 OID 89542109)
-- Name: entryitems entryitems_fk_check_entry_id; Type: FK CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.entryitems
    ADD CONSTRAINT entryitems_fk_check_entry_id FOREIGN KEY (entry_id) REFERENCES gtf_2425.entries(id);


--
-- TOC entry 3438 (class 2606 OID 89542114)
-- Name: entryitems entryitems_fk_check_ledger_id; Type: FK CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.entryitems
    ADD CONSTRAINT entryitems_fk_check_ledger_id FOREIGN KEY (ledger_id) REFERENCES gtf_2425.ledgers(id);


--
-- TOC entry 3433 (class 2606 OID 89542089)
-- Name: groups groups_fk_check_parent_id; Type: FK CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.groups
    ADD CONSTRAINT groups_fk_check_parent_id FOREIGN KEY (parent_id) REFERENCES gtf_2425.groups(id);


--
-- TOC entry 3434 (class 2606 OID 89542094)
-- Name: ledgers ledgers_fk_check_group_id; Type: FK CONSTRAINT; Schema: gtf_2425; Owner: gmbports
--

ALTER TABLE ONLY gtf_2425.ledgers
    ADD CONSTRAINT ledgers_fk_check_group_id FOREIGN KEY (group_id) REFERENCES gtf_2425.groups(id);


--
-- TOC entry 3431 (class 2606 OID 30536851)
-- Name: ptf24entries entries_fk_check_entrytype_id; Type: FK CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24entries
    ADD CONSTRAINT entries_fk_check_entrytype_id FOREIGN KEY (entrytype_id) REFERENCES ptf.ptf24entrytypes(id);


--
-- TOC entry 3432 (class 2606 OID 30536856)
-- Name: ptf24entries entries_fk_check_tag_id; Type: FK CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.ptf24entries
    ADD CONSTRAINT entries_fk_check_tag_id FOREIGN KEY (tag_id) REFERENCES ptf.ptf24tags(id);


--
-- TOC entry 3430 (class 2606 OID 24089435)
-- Name: zwzuseraccounts zwzuseraccounts_wzaccount_id_fkey; Type: FK CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.zwzuseraccounts
    ADD CONSTRAINT zwzuseraccounts_wzaccount_id_fkey FOREIGN KEY (wzaccount_id) REFERENCES ptf.zwzaccounts(id);


--
-- TOC entry 3429 (class 2606 OID 24089430)
-- Name: zwzuseraccounts zwzuseraccounts_wzuser_id_fkey; Type: FK CONSTRAINT; Schema: ptf; Owner: gmbports
--

ALTER TABLE ONLY ptf.zwzuseraccounts
    ADD CONSTRAINT zwzuseraccounts_wzuser_id_fkey FOREIGN KEY (wzuser_id) REFERENCES ptf.zwzusers(id);


-- Completed on 2024-12-30 17:54:53

--
-- PostgreSQL database dump complete
--

