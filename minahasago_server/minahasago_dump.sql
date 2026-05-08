--
-- PostgreSQL database dump
--

\restrict xgPhlFL4Saf69ogJHaqoDZaHQPKjunHmIA3nO5ACPfd1Am6jepODFgLDCjVKWaF

-- Dumped from database version 16.11 (Debian 16.11-1.pgdg12+1)
-- Dumped by pg_dump version 16.11 (Debian 16.11-1.pgdg12+1)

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
-- Name: gen_random_uuid_v7(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.gen_random_uuid_v7() RETURNS uuid
    LANGUAGE plpgsql
    AS $$
begin
  -- use random v4 uuid as starting point (which has the same variant we need)
  -- then overlay timestamp
  -- then set version 7 by flipping the 2 and 1 bit in the version 4 string
  return encode(
    set_bit(
      set_bit(
        overlay(uuid_send(gen_random_uuid())
                placing substring(int8send(floor(extract(epoch from clock_timestamp()) * 1000)::bigint) from 3)
                from 1 for 6
        ),
        52, 1
      ),
      53, 1
    ),
    'hex')::uuid;
end
$$;


ALTER FUNCTION public.gen_random_uuid_v7() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: destination; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.destination (
    id bigint NOT NULL,
    name text NOT NULL,
    description text,
    latitude double precision NOT NULL,
    longitude double precision NOT NULL,
    district text,
    category text,
    source text,
    "createdAt" timestamp without time zone NOT NULL
);


ALTER TABLE public.destination OWNER TO postgres;

--
-- Name: destination_edge; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.destination_edge (
    id bigint NOT NULL,
    "fromId" bigint NOT NULL,
    "toId" bigint NOT NULL,
    "distanceKm" double precision NOT NULL
);


ALTER TABLE public.destination_edge OWNER TO postgres;

--
-- Name: destination_edge_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.destination_edge_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.destination_edge_id_seq OWNER TO postgres;

--
-- Name: destination_edge_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.destination_edge_id_seq OWNED BY public.destination_edge.id;


--
-- Name: destination_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.destination_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.destination_id_seq OWNER TO postgres;

--
-- Name: destination_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.destination_id_seq OWNED BY public.destination.id;


--
-- Name: group_member; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.group_member (
    id bigint NOT NULL,
    "groupId" bigint NOT NULL,
    "userIdentifier" text NOT NULL,
    role text NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL,
    "leftAt" timestamp without time zone
);


ALTER TABLE public.group_member OWNER TO postgres;

--
-- Name: group_member_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.group_member_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.group_member_id_seq OWNER TO postgres;

--
-- Name: group_member_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.group_member_id_seq OWNED BY public.group_member.id;


--
-- Name: member_location; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.member_location (
    id bigint NOT NULL,
    "groupId" bigint NOT NULL,
    "userId" bigint NOT NULL,
    lat double precision NOT NULL,
    lon double precision NOT NULL,
    accuracy double precision,
    heading double precision,
    speed double precision,
    "updatedAt" timestamp without time zone NOT NULL
);


ALTER TABLE public.member_location OWNER TO postgres;

--
-- Name: member_location_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.member_location_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.member_location_id_seq OWNER TO postgres;

--
-- Name: member_location_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.member_location_id_seq OWNED BY public.member_location.id;


--
-- Name: serverpod_auth_core_jwt_refresh_token; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_core_jwt_refresh_token (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "extraClaims" text,
    method text NOT NULL,
    "fixedSecret" bytea NOT NULL,
    "rotatingSecretHash" text NOT NULL,
    "lastUpdatedAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.serverpod_auth_core_jwt_refresh_token OWNER TO postgres;

--
-- Name: serverpod_auth_core_profile; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_core_profile (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "authUserId" uuid NOT NULL,
    "userName" text,
    "fullName" text,
    email text,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "imageId" uuid
);


ALTER TABLE public.serverpod_auth_core_profile OWNER TO postgres;

--
-- Name: serverpod_auth_core_profile_image; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_core_profile_image (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "userProfileId" uuid NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "storageId" text NOT NULL,
    path text NOT NULL,
    url text NOT NULL
);


ALTER TABLE public.serverpod_auth_core_profile_image OWNER TO postgres;

--
-- Name: serverpod_auth_core_session; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_core_session (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "lastUsedAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "expiresAt" timestamp without time zone,
    "expireAfterUnusedFor" bigint,
    "sessionKeyHash" bytea NOT NULL,
    "sessionKeySalt" bytea NOT NULL,
    method text NOT NULL
);


ALTER TABLE public.serverpod_auth_core_session OWNER TO postgres;

--
-- Name: serverpod_auth_core_user; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_core_user (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "scopeNames" json NOT NULL,
    blocked boolean NOT NULL
);


ALTER TABLE public.serverpod_auth_core_user OWNER TO postgres;

--
-- Name: serverpod_auth_idp_apple_account; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_idp_apple_account (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "userIdentifier" text NOT NULL,
    "refreshToken" text NOT NULL,
    "refreshTokenRequestedWithBundleIdentifier" boolean NOT NULL,
    "lastRefreshedAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    email text,
    "isEmailVerified" boolean,
    "isPrivateEmail" boolean,
    "firstName" text,
    "lastName" text
);


ALTER TABLE public.serverpod_auth_idp_apple_account OWNER TO postgres;

--
-- Name: serverpod_auth_idp_email_account; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_idp_email_account (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    email text NOT NULL,
    "passwordHash" text NOT NULL
);


ALTER TABLE public.serverpod_auth_idp_email_account OWNER TO postgres;

--
-- Name: serverpod_auth_idp_email_account_password_reset_request; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_idp_email_account_password_reset_request (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "emailAccountId" uuid NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "challengeId" uuid NOT NULL,
    "setPasswordChallengeId" uuid
);


ALTER TABLE public.serverpod_auth_idp_email_account_password_reset_request OWNER TO postgres;

--
-- Name: serverpod_auth_idp_email_account_request; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_idp_email_account_request (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    email text NOT NULL,
    "challengeId" uuid NOT NULL,
    "createAccountChallengeId" uuid
);


ALTER TABLE public.serverpod_auth_idp_email_account_request OWNER TO postgres;

--
-- Name: serverpod_auth_idp_firebase_account; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_idp_firebase_account (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "authUserId" uuid NOT NULL,
    created timestamp without time zone NOT NULL,
    email text,
    phone text,
    "userIdentifier" text NOT NULL
);


ALTER TABLE public.serverpod_auth_idp_firebase_account OWNER TO postgres;

--
-- Name: serverpod_auth_idp_google_account; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_idp_google_account (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "authUserId" uuid NOT NULL,
    created timestamp without time zone NOT NULL,
    email text NOT NULL,
    "userIdentifier" text NOT NULL
);


ALTER TABLE public.serverpod_auth_idp_google_account OWNER TO postgres;

--
-- Name: serverpod_auth_idp_passkey_account; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_idp_passkey_account (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "keyId" bytea NOT NULL,
    "keyIdBase64" text NOT NULL,
    "clientDataJSON" bytea NOT NULL,
    "attestationObject" bytea NOT NULL,
    "originalChallenge" bytea NOT NULL
);


ALTER TABLE public.serverpod_auth_idp_passkey_account OWNER TO postgres;

--
-- Name: serverpod_auth_idp_passkey_challenge; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_idp_passkey_challenge (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    challenge bytea NOT NULL
);


ALTER TABLE public.serverpod_auth_idp_passkey_challenge OWNER TO postgres;

--
-- Name: serverpod_auth_idp_rate_limited_request_attempt; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_idp_rate_limited_request_attempt (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    domain text NOT NULL,
    source text NOT NULL,
    nonce text NOT NULL,
    "ipAddress" text,
    "attemptedAt" timestamp without time zone NOT NULL,
    "extraData" json
);


ALTER TABLE public.serverpod_auth_idp_rate_limited_request_attempt OWNER TO postgres;

--
-- Name: serverpod_auth_idp_secret_challenge; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_idp_secret_challenge (
    id uuid DEFAULT public.gen_random_uuid_v7() NOT NULL,
    "challengeCodeHash" text NOT NULL
);


ALTER TABLE public.serverpod_auth_idp_secret_challenge OWNER TO postgres;

--
-- Name: serverpod_auth_key; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_auth_key (
    id bigint NOT NULL,
    "userId" bigint NOT NULL,
    hash text NOT NULL,
    "scopeNames" json NOT NULL,
    method text NOT NULL
);


ALTER TABLE public.serverpod_auth_key OWNER TO postgres;

--
-- Name: serverpod_auth_key_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_auth_key_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_auth_key_id_seq OWNER TO postgres;

--
-- Name: serverpod_auth_key_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_auth_key_id_seq OWNED BY public.serverpod_auth_key.id;


--
-- Name: serverpod_cloud_storage; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_cloud_storage (
    id bigint NOT NULL,
    "storageId" text NOT NULL,
    path text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    expiration timestamp without time zone,
    "byteData" bytea NOT NULL,
    verified boolean NOT NULL
);


ALTER TABLE public.serverpod_cloud_storage OWNER TO postgres;

--
-- Name: serverpod_cloud_storage_direct_upload; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_cloud_storage_direct_upload (
    id bigint NOT NULL,
    "storageId" text NOT NULL,
    path text NOT NULL,
    expiration timestamp without time zone NOT NULL,
    "authKey" text NOT NULL
);


ALTER TABLE public.serverpod_cloud_storage_direct_upload OWNER TO postgres;

--
-- Name: serverpod_cloud_storage_direct_upload_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_cloud_storage_direct_upload_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_cloud_storage_direct_upload_id_seq OWNER TO postgres;

--
-- Name: serverpod_cloud_storage_direct_upload_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_cloud_storage_direct_upload_id_seq OWNED BY public.serverpod_cloud_storage_direct_upload.id;


--
-- Name: serverpod_cloud_storage_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_cloud_storage_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_cloud_storage_id_seq OWNER TO postgres;

--
-- Name: serverpod_cloud_storage_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_cloud_storage_id_seq OWNED BY public.serverpod_cloud_storage.id;


--
-- Name: serverpod_email_auth; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_email_auth (
    id bigint NOT NULL,
    "userId" bigint NOT NULL,
    email text NOT NULL,
    hash text NOT NULL
);


ALTER TABLE public.serverpod_email_auth OWNER TO postgres;

--
-- Name: serverpod_email_auth_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_email_auth_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_email_auth_id_seq OWNER TO postgres;

--
-- Name: serverpod_email_auth_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_email_auth_id_seq OWNED BY public.serverpod_email_auth.id;


--
-- Name: serverpod_email_create_request; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_email_create_request (
    id bigint NOT NULL,
    "userName" text NOT NULL,
    email text NOT NULL,
    hash text NOT NULL,
    "verificationCode" text NOT NULL
);


ALTER TABLE public.serverpod_email_create_request OWNER TO postgres;

--
-- Name: serverpod_email_create_request_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_email_create_request_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_email_create_request_id_seq OWNER TO postgres;

--
-- Name: serverpod_email_create_request_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_email_create_request_id_seq OWNED BY public.serverpod_email_create_request.id;


--
-- Name: serverpod_email_failed_sign_in; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_email_failed_sign_in (
    id bigint NOT NULL,
    email text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "ipAddress" text NOT NULL
);


ALTER TABLE public.serverpod_email_failed_sign_in OWNER TO postgres;

--
-- Name: serverpod_email_failed_sign_in_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_email_failed_sign_in_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_email_failed_sign_in_id_seq OWNER TO postgres;

--
-- Name: serverpod_email_failed_sign_in_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_email_failed_sign_in_id_seq OWNED BY public.serverpod_email_failed_sign_in.id;


--
-- Name: serverpod_email_reset; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_email_reset (
    id bigint NOT NULL,
    "userId" bigint NOT NULL,
    "verificationCode" text NOT NULL,
    expiration timestamp without time zone NOT NULL
);


ALTER TABLE public.serverpod_email_reset OWNER TO postgres;

--
-- Name: serverpod_email_reset_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_email_reset_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_email_reset_id_seq OWNER TO postgres;

--
-- Name: serverpod_email_reset_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_email_reset_id_seq OWNED BY public.serverpod_email_reset.id;


--
-- Name: serverpod_future_call; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_future_call (
    id bigint NOT NULL,
    name text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    identifier text
);


ALTER TABLE public.serverpod_future_call OWNER TO postgres;

--
-- Name: serverpod_future_call_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_future_call_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_future_call_id_seq OWNER TO postgres;

--
-- Name: serverpod_future_call_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_future_call_id_seq OWNED BY public.serverpod_future_call.id;


--
-- Name: serverpod_google_refresh_token; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_google_refresh_token (
    id bigint NOT NULL,
    "userId" bigint NOT NULL,
    "refreshToken" text NOT NULL
);


ALTER TABLE public.serverpod_google_refresh_token OWNER TO postgres;

--
-- Name: serverpod_google_refresh_token_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_google_refresh_token_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_google_refresh_token_id_seq OWNER TO postgres;

--
-- Name: serverpod_google_refresh_token_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_google_refresh_token_id_seq OWNED BY public.serverpod_google_refresh_token.id;


--
-- Name: serverpod_health_connection_info; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_health_connection_info (
    id bigint NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    active bigint NOT NULL,
    closing bigint NOT NULL,
    idle bigint NOT NULL,
    granularity bigint NOT NULL
);


ALTER TABLE public.serverpod_health_connection_info OWNER TO postgres;

--
-- Name: serverpod_health_connection_info_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_health_connection_info_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_health_connection_info_id_seq OWNER TO postgres;

--
-- Name: serverpod_health_connection_info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_health_connection_info_id_seq OWNED BY public.serverpod_health_connection_info.id;


--
-- Name: serverpod_health_metric; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_health_metric (
    id bigint NOT NULL,
    name text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    value double precision NOT NULL,
    granularity bigint NOT NULL
);


ALTER TABLE public.serverpod_health_metric OWNER TO postgres;

--
-- Name: serverpod_health_metric_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_health_metric_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_health_metric_id_seq OWNER TO postgres;

--
-- Name: serverpod_health_metric_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_health_metric_id_seq OWNED BY public.serverpod_health_metric.id;


--
-- Name: serverpod_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_log (
    id bigint NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    reference text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    message text NOT NULL,
    error text,
    "stackTrace" text,
    "order" bigint NOT NULL
);


ALTER TABLE public.serverpod_log OWNER TO postgres;

--
-- Name: serverpod_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_log_id_seq OWNER TO postgres;

--
-- Name: serverpod_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_log_id_seq OWNED BY public.serverpod_log.id;


--
-- Name: serverpod_message_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_message_log (
    id bigint NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    endpoint text NOT NULL,
    "messageName" text NOT NULL,
    duration double precision NOT NULL,
    error text,
    "stackTrace" text,
    slow boolean NOT NULL,
    "order" bigint NOT NULL
);


ALTER TABLE public.serverpod_message_log OWNER TO postgres;

--
-- Name: serverpod_message_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_message_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_message_log_id_seq OWNER TO postgres;

--
-- Name: serverpod_message_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_message_log_id_seq OWNED BY public.serverpod_message_log.id;


--
-- Name: serverpod_method; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_method (
    id bigint NOT NULL,
    endpoint text NOT NULL,
    method text NOT NULL
);


ALTER TABLE public.serverpod_method OWNER TO postgres;

--
-- Name: serverpod_method_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_method_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_method_id_seq OWNER TO postgres;

--
-- Name: serverpod_method_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_method_id_seq OWNED BY public.serverpod_method.id;


--
-- Name: serverpod_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_migrations (
    id bigint NOT NULL,
    module text NOT NULL,
    version text NOT NULL,
    "timestamp" timestamp without time zone
);


ALTER TABLE public.serverpod_migrations OWNER TO postgres;

--
-- Name: serverpod_migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_migrations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_migrations_id_seq OWNER TO postgres;

--
-- Name: serverpod_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_migrations_id_seq OWNED BY public.serverpod_migrations.id;


--
-- Name: serverpod_query_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_query_log (
    id bigint NOT NULL,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    query text NOT NULL,
    duration double precision NOT NULL,
    "numRows" bigint,
    error text,
    "stackTrace" text,
    slow boolean NOT NULL,
    "order" bigint NOT NULL
);


ALTER TABLE public.serverpod_query_log OWNER TO postgres;

--
-- Name: serverpod_query_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_query_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_query_log_id_seq OWNER TO postgres;

--
-- Name: serverpod_query_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_query_log_id_seq OWNED BY public.serverpod_query_log.id;


--
-- Name: serverpod_readwrite_test; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_readwrite_test (
    id bigint NOT NULL,
    number bigint NOT NULL
);


ALTER TABLE public.serverpod_readwrite_test OWNER TO postgres;

--
-- Name: serverpod_readwrite_test_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_readwrite_test_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_readwrite_test_id_seq OWNER TO postgres;

--
-- Name: serverpod_readwrite_test_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_readwrite_test_id_seq OWNED BY public.serverpod_readwrite_test.id;


--
-- Name: serverpod_runtime_settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_runtime_settings (
    id bigint NOT NULL,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);


ALTER TABLE public.serverpod_runtime_settings OWNER TO postgres;

--
-- Name: serverpod_runtime_settings_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_runtime_settings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_runtime_settings_id_seq OWNER TO postgres;

--
-- Name: serverpod_runtime_settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_runtime_settings_id_seq OWNED BY public.serverpod_runtime_settings.id;


--
-- Name: serverpod_session_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_session_log (
    id bigint NOT NULL,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    module text,
    endpoint text,
    method text,
    duration double precision,
    "numQueries" bigint,
    slow boolean,
    error text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    touched timestamp without time zone NOT NULL
);


ALTER TABLE public.serverpod_session_log OWNER TO postgres;

--
-- Name: serverpod_session_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_session_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_session_log_id_seq OWNER TO postgres;

--
-- Name: serverpod_session_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_session_log_id_seq OWNED BY public.serverpod_session_log.id;


--
-- Name: serverpod_user_image; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_user_image (
    id bigint NOT NULL,
    "userId" bigint NOT NULL,
    version bigint NOT NULL,
    url text NOT NULL
);


ALTER TABLE public.serverpod_user_image OWNER TO postgres;

--
-- Name: serverpod_user_image_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_user_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_user_image_id_seq OWNER TO postgres;

--
-- Name: serverpod_user_image_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_user_image_id_seq OWNED BY public.serverpod_user_image.id;


--
-- Name: serverpod_user_info; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.serverpod_user_info (
    id bigint NOT NULL,
    "userIdentifier" text NOT NULL,
    "userName" text,
    "fullName" text,
    email text,
    created timestamp without time zone NOT NULL,
    "imageUrl" text,
    "scopeNames" json NOT NULL,
    blocked boolean NOT NULL
);


ALTER TABLE public.serverpod_user_info OWNER TO postgres;

--
-- Name: serverpod_user_info_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.serverpod_user_info_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.serverpod_user_info_id_seq OWNER TO postgres;

--
-- Name: serverpod_user_info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.serverpod_user_info_id_seq OWNED BY public.serverpod_user_info.id;


--
-- Name: tour_group; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tour_group (
    id bigint NOT NULL,
    name text,
    "joinCode" text NOT NULL,
    "ownerUserIdentifier" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


ALTER TABLE public.tour_group OWNER TO postgres;

--
-- Name: tour_group_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tour_group_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tour_group_id_seq OWNER TO postgres;

--
-- Name: tour_group_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tour_group_id_seq OWNED BY public.tour_group.id;


--
-- Name: user_role; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_role (
    id bigint NOT NULL,
    "userId" uuid NOT NULL,
    role text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


ALTER TABLE public.user_role OWNER TO postgres;

--
-- Name: user_role_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_role_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_role_id_seq OWNER TO postgres;

--
-- Name: user_role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_role_id_seq OWNED BY public.user_role.id;


--
-- Name: destination id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.destination ALTER COLUMN id SET DEFAULT nextval('public.destination_id_seq'::regclass);


--
-- Name: destination_edge id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.destination_edge ALTER COLUMN id SET DEFAULT nextval('public.destination_edge_id_seq'::regclass);


--
-- Name: group_member id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_member ALTER COLUMN id SET DEFAULT nextval('public.group_member_id_seq'::regclass);


--
-- Name: member_location id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.member_location ALTER COLUMN id SET DEFAULT nextval('public.member_location_id_seq'::regclass);


--
-- Name: serverpod_auth_key id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_key ALTER COLUMN id SET DEFAULT nextval('public.serverpod_auth_key_id_seq'::regclass);


--
-- Name: serverpod_cloud_storage id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_cloud_storage ALTER COLUMN id SET DEFAULT nextval('public.serverpod_cloud_storage_id_seq'::regclass);


--
-- Name: serverpod_cloud_storage_direct_upload id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_cloud_storage_direct_upload ALTER COLUMN id SET DEFAULT nextval('public.serverpod_cloud_storage_direct_upload_id_seq'::regclass);


--
-- Name: serverpod_email_auth id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_email_auth ALTER COLUMN id SET DEFAULT nextval('public.serverpod_email_auth_id_seq'::regclass);


--
-- Name: serverpod_email_create_request id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_email_create_request ALTER COLUMN id SET DEFAULT nextval('public.serverpod_email_create_request_id_seq'::regclass);


--
-- Name: serverpod_email_failed_sign_in id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_email_failed_sign_in ALTER COLUMN id SET DEFAULT nextval('public.serverpod_email_failed_sign_in_id_seq'::regclass);


--
-- Name: serverpod_email_reset id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_email_reset ALTER COLUMN id SET DEFAULT nextval('public.serverpod_email_reset_id_seq'::regclass);


--
-- Name: serverpod_future_call id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_future_call ALTER COLUMN id SET DEFAULT nextval('public.serverpod_future_call_id_seq'::regclass);


--
-- Name: serverpod_google_refresh_token id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_google_refresh_token ALTER COLUMN id SET DEFAULT nextval('public.serverpod_google_refresh_token_id_seq'::regclass);


--
-- Name: serverpod_health_connection_info id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_health_connection_info ALTER COLUMN id SET DEFAULT nextval('public.serverpod_health_connection_info_id_seq'::regclass);


--
-- Name: serverpod_health_metric id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_health_metric ALTER COLUMN id SET DEFAULT nextval('public.serverpod_health_metric_id_seq'::regclass);


--
-- Name: serverpod_log id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_log ALTER COLUMN id SET DEFAULT nextval('public.serverpod_log_id_seq'::regclass);


--
-- Name: serverpod_message_log id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_message_log ALTER COLUMN id SET DEFAULT nextval('public.serverpod_message_log_id_seq'::regclass);


--
-- Name: serverpod_method id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_method ALTER COLUMN id SET DEFAULT nextval('public.serverpod_method_id_seq'::regclass);


--
-- Name: serverpod_migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_migrations ALTER COLUMN id SET DEFAULT nextval('public.serverpod_migrations_id_seq'::regclass);


--
-- Name: serverpod_query_log id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_query_log ALTER COLUMN id SET DEFAULT nextval('public.serverpod_query_log_id_seq'::regclass);


--
-- Name: serverpod_readwrite_test id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_readwrite_test ALTER COLUMN id SET DEFAULT nextval('public.serverpod_readwrite_test_id_seq'::regclass);


--
-- Name: serverpod_runtime_settings id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_runtime_settings ALTER COLUMN id SET DEFAULT nextval('public.serverpod_runtime_settings_id_seq'::regclass);


--
-- Name: serverpod_session_log id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_session_log ALTER COLUMN id SET DEFAULT nextval('public.serverpod_session_log_id_seq'::regclass);


--
-- Name: serverpod_user_image id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_user_image ALTER COLUMN id SET DEFAULT nextval('public.serverpod_user_image_id_seq'::regclass);


--
-- Name: serverpod_user_info id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_user_info ALTER COLUMN id SET DEFAULT nextval('public.serverpod_user_info_id_seq'::regclass);


--
-- Name: tour_group id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tour_group ALTER COLUMN id SET DEFAULT nextval('public.tour_group_id_seq'::regclass);


--
-- Name: user_role id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_role ALTER COLUMN id SET DEFAULT nextval('public.user_role_id_seq'::regclass);


--
-- Data for Name: destination; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.destination (id, name, description, latitude, longitude, district, category, source, "createdAt") FROM stdin;
1	PEGUNUNGAN MASARANG	Objek Wisata	1.3256098619070344	124.87352847739525	TONDANO BARAT	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.44703
2	SUMBER MATA AIR LEWET	Objek Wisata	1.3047990197829376	124.90231390755551	TONDANO BARAT	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.448038
3	PEGUNUNGAN MAKAWEMBENG	Objek Wisata	1.3219558051884364	124.95611171856154	TONDANO UTARA	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.448038
4	AIR TERJUN TONSEA	Objek Wisata	1.3260825561740022	124.92195747828657	TONDANO UTARA	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.448038
5	SUNGAI TONDANO	Objek Wisata	1.2988348985412288	124.89233458429915	TONDANO TIMUR	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.448038
6	LOKASI FESBUDATON	Objek Wisata	1.216910156509774	124.81830004351461	TONDANO SELATAN	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.448038
7	PUNCAK URONGO	Objek Wisata	1.2368309995505753	124.87928239510107	TONDANO SELATAN	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.448038
8	PEMANDIAN AIR PANAS	Objek Wisata	1.2762377317532716	124.88833301164775	TONDANO SELATAN	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.448038
9	PULAU LIKRI	Objek Wisata	1.23485498250406	124.91646215867902	ERIS	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.448038
10	WISATA PEGUNUNGAN ERIS	Objek Wisata	1.4123993822886618	124.81215566533554	ERIS	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.448038
11	LEMBAH PINUS	Objek Wisata	1.2668705409383207	124.93599181654622	ERIS	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.448038
12	TANJUNG TONGKAINA	Objek Wisata	1.5716064384565165	124.81204422301208	ERIS	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.449039
13	DANAU TONDANO	Objek Wisata	1.2505663476600049	124.89878737717643	TONDANO BARAT	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.449039
14	LOKASI PARALAYANG KAWENG	Objek Wisata	1.167795165136765	124.90042694500544	KAKAS	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.449039
15	WISATA PEGUNUNGAN ERIS	Objek Wisata	1.4124038403470993	124.8121562617784	LANGOWAN BARAT	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.449039
16	WISATA PEGUNUNGAN KAWATAK	Objek Wisata	1.1350560738665358	124.83942367045402	LANGOWAN SELATAN	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.449039
17	AIR PANAS RANOLEWO	Objek Wisata	1.1664560502889818	124.82068959657283	LANGOWAN UTARA	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.449039
18	TELAGA WARNA AIR PANAS BENTUK WAJAN	Objek Wisata	1.168447218701156	124.82317177527956	LANGOWAN UTARA	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.449039
19	PEMANDIAN AIR PANAS KARUMENGA INDAH	Objek Wisata	1.1695406200587317	124.8326601664122	LANGOWAN UTARA	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.449039
20	PEMANDIAN AIR PANAS WINTOORAN	Objek Wisata	1.1730737030010718	124.8199868012063	LANGOWAN UTARA	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.449039
21	PEMANDIAN AIR PANAS UMUM	Objek Wisata	1.168637314336505	124.82269466726899	LANGOWAN UTARA	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.450038
22	WISATA PEGUNUNGAN	Objek Wisata	1.266233508459489	124.85131044174005	TOMPASO	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.450038
23	PEMANDIAN AIR PANAS BUKIT KASIH	Objek Wisata	1.164902168358818	124.76485662056793	TOMPASO	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.450038
24	AIR TERJUN KANDERA	Objek Wisata	1.1401247865304733	124.88654486522725	KAKAS	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.450038
25	PEMANDIAN AIR PANAS PASO	Objek Wisata	1.2082812145416677	124.85455024257523	KAKAS	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.450038
26	WISATA PEGUNUNGAN KOMBI	Objek Wisata	1.2431737241101173	124.97757529312484	KOMBI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.450038
27	AIR TERJUN KOMBI	Objek Wisata	1.3056482683663113	124.9892399632978	KOMBI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.450038
28	AIR TERJUN TUNAN	Objek Wisata	1.5615559147264662	124.9717396589175	KOMBI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.450038
29	WISATA PEGUNUNGAN LEMBEAN	Objek Wisata	1.3721118918750934	124.99631096083118	LEMBEAN TIMUR	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.451038
30	WISATA PEGUNUNGAN TINTINGAN	Objek Wisata	1.3709129319273905	124.88942320385874	TOMBULU	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.451038
31	WISATA ALAM MARUKUT	Objek Wisata	1.3713234593153576	124.88263649406257	TOMBULU	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.451038
32	AIR TERJUN KEMBES	Objek Wisata	1.3840237978853793	124.87493363244491	TOMBULU	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.451038
33	PEMANDIAN AIR PANAS	Objek Wisata	1.428704419175215	124.91734315023788	TOMBULU	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.451038
34	WISATA PEGUNUNGAN MANDOLANG	Objek Wisata	1.3643515801796307	124.79894321871775	MANDOLANG	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.451038
35	AIR TERJUN TAPAHAN TELU	Objek Wisata	1.3755767952797762	124.83385840638392	PINELENG	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.452041
36	TANJUNG KALAPA	Objek Wisata	1.4180685847434846	124.6188892240705	TOMBARIRI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.452041
37	AIR TERJUN LAUNDANO	Objek Wisata	1.2225425738701792	124.75732272289848	KAWANGKOAN	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.452041
38	AIR TERJUN KAYUUWI	Objek Wisata	1.217469200654012	124.77159899406288	KAWANGKOAN	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.452041
39	PEMANDIAN AIR PANAS	Objek Wisata	1.203180471226115	124.80254916850771	KAWANGKOAN	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.453039
40	SUNGAI NIMANGA (ARUNG JERAM)	Objek Wisata	1.2860521162892808	124.72435027952552	SONDER	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.453039
41	AIR TERJUN TIMBUKAR	Objek Wisata	1.293080522300028	124.72211490945294	SONDER	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.453039
42	PANTAI BUKIT TINGGI	Objek Wisata	1.0649185895809519	124.95973812067885	KAKAS BARAT	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.453543
43	PANTAI MAHEMBANG	Objek Wisata	1.0755079552149611	124.97195204504546	KAKAS	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.453543
44	PANTAI RUMBIA	Objek Wisata	1.0224202481280236	124.91395596612024	LANGOWAN SELATAN	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.453543
45	PANTAI WALENINSORIT	Objek Wisata	1.0470115567274199	124.93783616160748	LANGOWAN SELATAN	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.453543
46	PANTAI TUMPAAN	Objek Wisata	1.100268571554517	124.98916164402118	KAKAS	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.453543
47	PANTAI TRIPLE M	Objek Wisata	1.2440612012664427	125.05344059596602	KOMBI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.453543
48	PANTAI TINGGIAN	Objek Wisata	1.2375125082705214	125.05026577914944	KOMBI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.453543
49	PANTAI RANOWANGKO PANTERA	Objek Wisata	1.2074027037194102	125.04234302503042	KOMBI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.453543
50	PANTAI PAKEWA	Objek Wisata	1.2294885817575578	125.04834341258177	KOMBI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.453543
51	PANTAI BULO	Objek Wisata	1.4373267646486378	124.74152779425751	KOMBI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.45506
52	PANTAI TOULOUN	Objek Wisata	1.1961699729738446	125.03714329812043	KOMBI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.45506
53	PANTAI KAWIS	Objek Wisata	1.1774804871802425	125.03299895430398	KOMBI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.45506
54	PANTAI KAMENTI	Objek Wisata	1.1685168846595173	125.03041476476045	LEMBEAN TIMUR	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.45506
55	PANTAI RATU	Objek Wisata	1.27149747093444	125.05996194756659	KOMBI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.456071
56	PANTAI KORA KORA	Objek Wisata	1.1599038318973864	125.02721018082275	LEMBEAN TIMUR	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.456071
57	PANTAI LEMBEAN	Objek Wisata	1.1673814166431382	125.03031313459451	LEMBEAN TIMUR	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.456071
58	PANTAI MANGATASIK	Objek Wisata	1.394092767279301	124.6581144012906	TOMBARIRI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.456071
59	PANTAI TASIK RIA	Objek Wisata	1.411918682567889	124.70812786971781	TOMBARIRI	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.456071
60	PANTAI TATELI WERU	Objek Wisata	1.4483404398457005	124.74449815396848	MANDOLANG	WISATA ALAM	excel_2026_01	2026-02-13 01:28:39.456071
61	PA’DIOR/FESTIVAL PINAWETENGAN	Objek Wisata	1.159266872747515	124.77122342515125	TOMPASO	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.457788
62	KOLAM RENANG KALEONGKU	Objek Wisata	1.2725047754239642	124.87724911432798	TONDANO SELATAN	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.457788
63	KOLAM RENANG AIR PANAS	Objek Wisata	1.2762450965936964	124.88832622257604	TONDANO SELATAN	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.457788
64	WADUK SENDOUW	Objek Wisata	1.1541916333167925	124.82894352101331	LANGOWAN UTARA	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.459307
65	WALEPAPETAUPAN/TAMAN EMAN	Objek Wisata	1.2550775299776433	124.77804573550696	SONDER	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.459307
66	CISMAN HOT SPRING WATER	Objek Wisata	1.2772545320894106	124.8827660156027	TONDANO SELATAN	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.459905
67	PONDOK DAUN	Objek Wisata	1.4371454666913712	124.77153828442367	MANDOLANG	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.459905
68	KOLAM RENANG BLESSING	Objek Wisata	1.4366550242429046	124.77115213163776	MANDOLANG	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.459905
69	KOLAM RENANG NAVIGO	Objek Wisata	1.43650465706796	124.77071110261268	MANDOLANG	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.460911
70	LOMBAN PARK	Objek Wisata	1.4409783260108104	124.76765367990438	MANDOLANG	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.460911
71	BENTENG MORAYA	Objek Wisata	1.2907389730039782	124.90841101416261	TONDANO BARAT	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.460911
72	LAPANGAN SEPAK BOLA (STADION MAESA)	Objek Wisata	1.317564270498739	124.91257306174678	TONDANO UTARA	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.460911
73	LAPANGAN TENIS INDOOR SASARAN	Objek Wisata	1.3168811004728977	124.90922005623564	TONDANO UTARA	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.461914
74	LAPANGAN TENIS CENDER	Objek Wisata	1.3001962024369056	124.90955328946318	TONDANO BARAT	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.461914
75	LAPANGAN TENIS SCHWARZ	Objek Wisata	1.1558487413928547	124.8409069783875	LANGOWAN TIMUR	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.462423
76	PACUAN KUDA MAESA TOMPASO	Objek Wisata	1.1837744297465256	124.79554889591297	TOMPASO	WISATA BUATAN	excel_2026_01	2026-02-13 01:28:39.462423
77	MAKAM DR.SAM RATULANGI	Objek Wisata	1.3034065914572108	124.90518996687949	TONDANO BARAT	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.462423
78	PATUNG KORENGKENG SARAPUNG	Objek Wisata	1.2947389681658734	124.91009196418233	TONDANO BARAT	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.462423
79	LOJI TONDANO (SITUS)	Objek Wisata	1.3002344838942503	124.90448199133402	TONDANO BARAT	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.463929
80	MINAWANUA (BENTENG MORAYA)	Objek Wisata	1.290743688409339	124.90840815991552	TONDANO TIMUR	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.463929
81	GOA JEPANG	Objek Wisata	1.3266030003738007	124.92565208138745	TONDANO UTARA	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.463929
82	MAKAM KYAI MOJO (SITUS)	Objek Wisata	1.314223890227473	124.92892318416074	TONDANO UTARA	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.464936
83	TAMAN PURBAKALA WARUGA	Objek Wisata	1.3926570492518433	124.9636069120021	TONDANO UTARA	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.464936
84	MAKAM RIEDEL	Objek Wisata	1.3087532016364043	124.91764859312953	TONDANO TIMUR	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.464936
85	KUBURAN SCHWARZ	Objek Wisata	1.155474120173158	124.841348015226	LANGOWAN TIMUR	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.465965
86	WARUGA TOAR (SITUS)	Objek Wisata	1.0585832073414847	124.8815635846482	LANGOWAN SELATAN	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.465965
87	WARUGA TIMBUKAR (SITUS)	Objek Wisata	1.2906407159689088	124.71796277467695	SONDER	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.465965
88	WATU PINABETENGAN (SITUS)	Objek Wisata	1.1592630595977078	124.77122555779378	TOMPASO	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.466971
89	GEREJA TUA WATUMEA	Objek Wisata	1.2250725847555044	124.91277108240011	ERIS	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.466971
90	GOA PENINGGALAN JEPANG	Objek Wisata	1.2136854780149695	124.78897524992755	KAWANGKOAN	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.466971
91	WARUGA TALIKURAN (SITUS)	Objek Wisata	1.210824310171677	124.78418856595178	KAWANGKOAN	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.466971
92	WATU TUMOTOWA TALIKURAN (SITUS)	Objek Wisata	1.2426014991687488	124.8265403968616	KAWANGKOAN	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.467967
93	WARUGA / WATUTUMOTOWA (SITUS)	Objek Wisata	1.2228055271818723	124.7731623286593	KAWANGKOAN	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.467967
94	WARUGA MAMARIMBING (SITUS)	Objek Wisata	1.2078021794050513	124.79556827953442	KAWANGKOAN	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.469044
95	WATUTUMOTOWA TOI TOI (SITUS)	Objek Wisata	1.2155662822058457	124.78996724996261	KAWANGKOAN	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.469044
96	WARUGA (SITUS)	Objek Wisata	1.2382955137936356	124.82912028540548	KAWANGKOAN	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.470058
97	WARUGA WANUA URE (SITUS)	Objek Wisata	1.433550469625022	124.96059089891943	PINELENG	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.470058
98	BUKIT MEJA BATU DOTU WENGKANG GERUNGAN	Objek Wisata	1.2038066033684365	124.90400308645472	ERIS	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.470058
99	MAKAM IMAM BONJOL (SITUS)	Objek Wisata	1.415296759222881	124.8419232004645	PINELENG	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.470058
100	WATU PINATIK (SITUS)	Objek Wisata	1.3876473793664343	124.84585997688146	PINELENG	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.470058
101	BUKIT SALIB	Objek Wisata	1.4292775310553107	124.82467465474643	PINELENG	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.471563
102	BUKIT SALIB SUMARAYAR	Objek Wisata	1.1689620789411468	124.84487427441351	LANGOWAN TIMUR	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.472585
103	GOA MARIA	Objek Wisata	1.118430404587173	124.84448873552748	LANGOWAN SELATAN	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.472585
104	BUKIT SALIB LAUNDANO	Objek Wisata	1.1890364689077846	124.55181742327659	KAWANGKOAN	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.473251
105	TUGU DAN MUSEUM PERS MENDUR	Objek Wisata	1.2106724294990883	124.78969806126678	KAWANGKOAN UTARA	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.473251
106	SUMUR PINGKAN MATINDAS	Objek Wisata	1.4717091878767767	124.83591875404045	TOMBARIRI	WISATA BUDAYA	excel_2026_01	2026-02-13 01:28:39.473251
107	KALASEY BEACH PARK	Objek Wisata	1.439262021810852	124.77180177314574	MANDOLANG	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.473251
108	PANTAI INDAH KALASEY	Objek Wisata	1.4576116242334776	124.76827565509785	MANDOLANG	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.474266
109	SUMARU ENDO	Objek Wisata	1.234404953256648	124.86977978181199	REMBOKEN	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.474266
110	MERCURE MANADO TATELI BEACH RESORT	Objek Wisata	1.4529620430579737	124.75513043019745	MANDOLANG	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.474774
111	MINAHASA DIVERS	Objek Wisata	1.4589629817815863	124.8145303940624	MANDOLANG	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.474774
112	MUREX SNORKELING	Objek Wisata	1.4571981898252107	124.76208881888653	MANDOLANG	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.47578
113	MAPIA RESORT	Objek Wisata	1.4579558145511768	124.76686330622726	MANDOLANG	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.47578
114	MINAHASA LAGOON	Objek Wisata	1.3945546016593278	124.65602878650716	TOMBARIRI	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.47578
115	LUMBALUMBA RESORT	Objek Wisata	1.4228805537223586	124.71907398024949	TOMBARIRI	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.47578
116	MOKUPA BEACH	Objek Wisata	1.4189787910690035	124.71360147100712	TOMBARIRI	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.476782
117	MINAHASA PRIMA DIVE RESORT	Objek Wisata	1.27944185450595	124.63812910796742	TOMBARIRI	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.476782
118	NORTH SULAWESI WATER SPORT	Objek Wisata	1.4139626467353816	124.70836400971405	TOMBARIRI	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.476782
119	LARASCASSE PARADISE	Objek Wisata	1.4596348563515127	124.77481176522672	MANDOLANG	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.476782
120	BUKIT KASIH	Objek Wisata	1.1653474504432852	124.76599050653373	KAWANGKOAN	WISATA SEMI ALAMI	excel_2026_01	2026-02-13 01:28:39.478292
\.


--
-- Data for Name: destination_edge; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.destination_edge (id, "fromId", "toId", "distanceKm") FROM stdin;
\.


--
-- Data for Name: group_member; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.group_member (id, "groupId", "userIdentifier", role, "joinedAt", "leftAt") FROM stdin;
\.


--
-- Data for Name: member_location; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.member_location (id, "groupId", "userId", lat, lon, accuracy, heading, speed, "updatedAt") FROM stdin;
\.


--
-- Data for Name: serverpod_auth_core_jwt_refresh_token; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_core_jwt_refresh_token (id, "authUserId", "scopeNames", "extraClaims", method, "fixedSecret", "rotatingSecretHash", "lastUpdatedAt", "createdAt") FROM stdin;
\.


--
-- Data for Name: serverpod_auth_core_profile; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_core_profile (id, "authUserId", "userName", "fullName", email, "createdAt", "imageId") FROM stdin;
\.


--
-- Data for Name: serverpod_auth_core_profile_image; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_core_profile_image (id, "userProfileId", "createdAt", "storageId", path, url) FROM stdin;
\.


--
-- Data for Name: serverpod_auth_core_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_core_session (id, "authUserId", "scopeNames", "createdAt", "lastUsedAt", "expiresAt", "expireAfterUnusedFor", "sessionKeyHash", "sessionKeySalt", method) FROM stdin;
\.


--
-- Data for Name: serverpod_auth_core_user; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_core_user (id, "createdAt", "scopeNames", blocked) FROM stdin;
\.


--
-- Data for Name: serverpod_auth_idp_apple_account; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_idp_apple_account (id, "userIdentifier", "refreshToken", "refreshTokenRequestedWithBundleIdentifier", "lastRefreshedAt", "authUserId", "createdAt", email, "isEmailVerified", "isPrivateEmail", "firstName", "lastName") FROM stdin;
\.


--
-- Data for Name: serverpod_auth_idp_email_account; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_idp_email_account (id, "authUserId", "createdAt", email, "passwordHash") FROM stdin;
\.


--
-- Data for Name: serverpod_auth_idp_email_account_password_reset_request; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_idp_email_account_password_reset_request (id, "emailAccountId", "createdAt", "challengeId", "setPasswordChallengeId") FROM stdin;
\.


--
-- Data for Name: serverpod_auth_idp_email_account_request; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_idp_email_account_request (id, "createdAt", email, "challengeId", "createAccountChallengeId") FROM stdin;
\.


--
-- Data for Name: serverpod_auth_idp_firebase_account; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_idp_firebase_account (id, "authUserId", created, email, phone, "userIdentifier") FROM stdin;
\.


--
-- Data for Name: serverpod_auth_idp_google_account; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_idp_google_account (id, "authUserId", created, email, "userIdentifier") FROM stdin;
\.


--
-- Data for Name: serverpod_auth_idp_passkey_account; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_idp_passkey_account (id, "authUserId", "createdAt", "keyId", "keyIdBase64", "clientDataJSON", "attestationObject", "originalChallenge") FROM stdin;
\.


--
-- Data for Name: serverpod_auth_idp_passkey_challenge; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_idp_passkey_challenge (id, "createdAt", challenge) FROM stdin;
\.


--
-- Data for Name: serverpod_auth_idp_rate_limited_request_attempt; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_idp_rate_limited_request_attempt (id, domain, source, nonce, "ipAddress", "attemptedAt", "extraData") FROM stdin;
\.


--
-- Data for Name: serverpod_auth_idp_secret_challenge; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_idp_secret_challenge (id, "challengeCodeHash") FROM stdin;
\.


--
-- Data for Name: serverpod_auth_key; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_auth_key (id, "userId", hash, "scopeNames", method) FROM stdin;
\.


--
-- Data for Name: serverpod_cloud_storage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_cloud_storage (id, "storageId", path, "addedTime", expiration, "byteData", verified) FROM stdin;
1	public	serverpod/user_images/1-1.jpg	2026-02-13 00:46:53.512062	\N	\\xffd8ffe000104a46494600010100000100010000ffdb0084000a07070807060a0808080b0a0a0b0e18100e0d0d0e1d15161118231f2524221f2221262b372f26293429212230413134393b3e3e3e252e4449433c48373d3e3b010a0b0b0e0d0e1c10101c3b2822283b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3bffc00011080100010003011100021101031101ffc401a20000010501010101010100000000000000000102030405060708090a0b100002010303020403050504040000017d01020300041105122131410613516107227114328191a1082342b1c11552d1f02433627282090a161718191a25262728292a3435363738393a434445464748494a535455565758595a636465666768696a737475767778797a838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae1e2e3e4e5e6e7e8e9eaf1f2f3f4f5f6f7f8f9fa0100030101010101010101010000000000000102030405060708090a0b1100020102040403040705040400010277000102031104052131061241510761711322328108144291a1b1c109233352f0156272d10a162434e125f11718191a262728292a35363738393a434445464748494a535455565758595a636465666768696a737475767778797a82838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae2e3e4e5e6e7e8e9eaf2f3f4f5f6f7f8f9faffda000c03010002110311003f00eeebe3ce80a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002801c91bc8db514b1f403355184a6ed157024fb1dcffcfbc9ff007c9ad7eaf5bf95fdc2ba237478db6ba9561d88c56528ca2ed256631b52014005001400a012700649a12be804bf63b9ff009f793fef935bfd5eb7f2bfb85743248658803246c80f4dc31513a5387c49a0ba632b31850014005001400500140050014005001400500140050014005001400500140050014005005ed23fe3f87fba6bbf2ffe3fc889ec6ed7d099181aaffc7fbfd07f2af9cc7ff1dfc8da1b14eb88a0a002800a007c3feb93fde1fceae9fc6bd44f63a8afad303335aff5517fbc6bcaccfe089a40c7af10d02800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002802f691ff001fc3fdd35df97ff1fe444f6376be84c8c0d57fe3fdfe83f957ce63ff008efe46d0d8a75c45050014005003e1ff005c9fef0fe7574fe35ea27b1d457d698199ad7faa8bfde35e5667f044d2063d78868140050014005001400500140050014005001400500140050014005001400500140050014017b48ff8fe1fee9aefcbff008ff2227b1bb5f4264606abff001feff41fcabe731ffc77f23686c53ae2282800a002801f0ffae4ff00787f3aba7f1af513d8ea2beb4c0ccd6bfd545fef1af2b33f82269031ebc4340a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a00bda47fc7f0ff0074d77e5ffc7f9113d8ddafa13230355ff8ff007fa0fe55f398ff00e3bf91b43629d711414005001400f87fd727fbc3f9d5d3f8d7a89ec7515f5a60666b5feaa2ff0078d79599fc1134818f5e21a050014005001400500140050014005001400500140050014005001400500140050014005005ed23fe3f87fba6bbf2ff00e3fc889ec6ed7d099181aaff00c7fbfd07f2af9cc7ff001dfc8da1b14eb88a0a002800a007c3feb93fde1fceae9fc6bd44f63a8afad303335aff005517fbc6bcaccfe089a40c7af10d02800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002802f691ff1fc3fdd35df97ff001fe444f6376be84c8c0d57fe3fdfe83f957ce63ff8efe46d0d8a75c45050014005003e1ff5c9fef0fe7574fe35ea27b1d457d698199ad7faa8bfde35e5667f044d2063d78868140050014005001400500140050014005001400500140050014005001400500140050014017b48ff008fe1fee9aefcbff8ff002227b1bb5f4264606abff1feff0041fcabe731ff00c77f23686c53ae2282800a002801f0ff00ae4ff787f3aba7f1af513d8ea2beb4c0ccd6bfd545fef1af2b33f82269031ebc4340a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a00bda47fc7f0ff74d77e5ff00c7f9113d8ddafa13230355ff008ff7fa0fe55f398ffe3bf91b43629d711414005001400f87fd727fbc3f9d5d3f8d7a89ec7515f5a60666b5feaa2ff78d79599fc1134818f5e21a050014005001400500140050014005001400500140050014005001400500140050014005005dd24e2f947aa9aeecbddaba267b1bd5f446260eac317cc7d541af9ecc15abb3686c52ae0282800a0028024b71bae2303bb8fe75a5157a915e684f63a7afac3032f5b3f2423d49af27337eec57a9a40c8af14d02800a002800a002800a002800a002800a002800a002800a002800a002800a002800a0028026b497c9ba8e43d0373f4adf0f3f6756321357474b5f526065eb36e5912751f7786fa76af2732a4da551743483e864578a68140050014017b4a80cb742423e58f9fc7b57a180a4e7579ba2226f4376be80c8c3d5e50f74101e2318fc4d78198d4e6abcaba1ac16850af38b0a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002803774cbb13c22363fbc418fa8f5afa1c0e2154872bdd19495997594329560083c106bb9a4d599063dd690eac5adfe65fee93c8af12be5f24ef4b55d8d54fb945e0950e1e275faa9af3e54aa4778b2ae8458a463858d89f6149426f643b96adf4bb89482e3cb5f56ebf957651c0559bf7b444b9246d41025bc4238c600fd6bdda54a34a3cb1326ee32eee56d612edd7f847a9a8c4578d1873304aece75d99dcbb1c963926be6252726e4fa9b8da900a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002801d1c8f1387462ac3a115509ca12e68bd437366d7558a50166c46febd8ff00857bb87c7c27a4f47f81938b5b17c104641c83e95e8277d5102d300a0028029dcea505b8203798ff00dd5ff1ae2af8da54b45ab2945b316e2e24b9937c873e83b0af0ab569d697348d52b1156230a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a009239e58bfd5c8cbf435a42ace1f0bb0ac993aea9783fe5ae7eaa2ba163abafb5f90b950a754bc3ff2d00fa28a6f1f5df5fc1072a2092e67978925661e99e2b09d7ab3f8a4c76488ab1185001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005007fffd900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000	t
2	public	serverpod/user_images/2-1.jpg	2026-02-13 01:31:25.518776	\N	\\xffd8ffe000104a46494600010100000100010000ffdb0084000a07070807060a0808080b0a0a0b0e18100e0d0d0e1d15161118231f2524221f2221262b372f26293429212230413134393b3e3e3e252e4449433c48373d3e3b010a0b0b0e0d0e1c10101c3b2822283b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3b3bffc00011080100010003011100021101031101ffc401a20000010501010101010100000000000000000102030405060708090a0b100002010303020403050504040000017d01020300041105122131410613516107227114328191a1082342b1c11552d1f02433627282090a161718191a25262728292a3435363738393a434445464748494a535455565758595a636465666768696a737475767778797a838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae1e2e3e4e5e6e7e8e9eaf1f2f3f4f5f6f7f8f9fa0100030101010101010101010000000000000102030405060708090a0b1100020102040403040705040400010277000102031104052131061241510761711322328108144291a1b1c109233352f0156272d10a162434e125f11718191a262728292a35363738393a434445464748494a535455565758595a636465666768696a737475767778797a82838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae2e3e4e5e6e7e8e9eaf2f3f4f5f6f7f8f9faffda000c03010002110311003f00e92b610500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014012c36b7170a5a18249003825549c517024fecdbeff9f39ffefd9a2e803fb36fbfe7ce7ffbf668ba00fecdbeff009f39ff00efd9a2e803fb36fbfe7ce7ff00bf668ba00fecdbeff9f39ffefd9a2e803fb36fbfe7ce7ffbf668ba00fecdbeff009f39ff00efd9a2e803fb36fbfe7ce7ff00bf668ba011b4fbc452ed6b32aa8c9250e00a2e80af400500140050014005001400500140050014005001400500140050014005001400500140050074fe17ff008f39bfeba7f41512dc66dd40050014005001400500140050056d43fe41b75ff5c5ff0091a6b70386ad44140050014005001400500140050014005001400500140050014005001400500140050014013dbdf5d5aa9582668c1392050d2604dfdb1a87fcfdbd2e5401fdb1a87fcfdbd1ca803fb6350ff9fb7a39501d16837135ce9e649e42ede61193e981512566334252444e470429c5481c6ff6c6a1ff003f6f5af2a107f6c6a1ff003f6f472a00fed8d43fe7ede8e54035f55be91191ee5cab02083dc5164054a601400500140050014005001400500140050014005001400500140050014005001400500140050014005001401d5f86bfe4187feba9fe42b396e33526ff005127fba7f95481c056c20a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a00eafc35ff0020c3ff005d4ff2159cb719a937fa893fdd3fcaa40e02b61050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500757e1aff9061ffaea7f90ace5b8cd49bfd449fee9fe55207015b082800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002803abf0d7fc830ff00d753fc85672dc66a4dfea24ff74ff2a90380ad84140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001401d5f86bfe4187feba9fe42b396e33526ff5127fba7f95481c056c20a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a00eafc35ff20c3ff5d4ff002159cb719a937fa893fdd3fcaa40e02b61050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500757e1aff009061ff00aea7f90ace5b8cd49bfd449fee9fe55207015b082800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002803abf0d7fc830ffd753fc85672dc66a4dfea24ff0074ff002a90380ad84140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001401d5f86bfe4187feba9fe42b396e33526ff005127fba7f95481c056c20a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a002800a00eafc35ff0020c3ff005d4ff2159cb719a937fa893fdd3fcaa40e02b610500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005004b15ddcc2bb22b89635ce708e40a2c03cea17a460de4e41ff00a687fc68b202bd0014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005001400500140050014005007ffd900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000	t
\.


--
-- Data for Name: serverpod_cloud_storage_direct_upload; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_cloud_storage_direct_upload (id, "storageId", path, expiration, "authKey") FROM stdin;
\.


--
-- Data for Name: serverpod_email_auth; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_email_auth (id, "userId", email, hash) FROM stdin;
1	1	unima1@gmail.com	$argon2id$AaloMyW26eZr2qSo$H9cCc/9oQXRNod+SeVQGMZQ1w3sU1+4GEKlLyYnwWQE21fubPYL7B6GBMMa0AhSST20brwncBxIap4LMc9PNX8609v/moIZx9/5pdF1OuCJdsJ4ugxb1lgRjBlZC7Op0O87686CnYmhye96+QtK5igXoRDBE8KTeo6sHCtztxNAMQf8O6lPby4dPkooGTbbQbVx3rHEkgxhU7AA5bysGTwP6cH/AmH/3dnEmk7bj7xCW36e2XqqkayqNaGkBKHmytcuojTG4F8ukuTrKyHEY7ZsVR8kfKtMrcBZkLr9W9opNomPFUee5cuB6Efus/jP1kO8wFTAR8uAVOzLGlFPhcg==
2	2	test@gmail.com	$argon2id$P1hkgLLBWkcKPTC7$6Ft2ixVik6uGAW+HtZS6QTTtQoNt4F0uB0lSpey7AhSZ8dVX8OUDsApLk3tgzO1ehRViL94iZM8TnH/vXHKjjo7vti6HUpEiWVeFtH11GU92wMOyJY0Z002Ef8SUcUYlRiTzRKd4JDBLOHazSjE8H1Iod2y/BM+XVgeuWd0cJC7gqN1uosCtM80xv8FykF2vtnSSK13NXkyLaLSLSz1eok7xcQtxpvBdoMY81OUGEcwAtKQ/a5VNwlEzP9+H4mUOxsYxwmdmdv5SMjOJ9Cxsnh+SFtEfeFjM762WfciNYHy0JxM6FxOS1OKOMTyRR7RIyXP/sH+7HGb1Szo1D5u2EA==
\.


--
-- Data for Name: serverpod_email_create_request; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_email_create_request (id, "userName", email, hash, "verificationCode") FROM stdin;
\.


--
-- Data for Name: serverpod_email_failed_sign_in; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_email_failed_sign_in (id, email, "time", "ipAddress") FROM stdin;
\.


--
-- Data for Name: serverpod_email_reset; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_email_reset (id, "userId", "verificationCode", expiration) FROM stdin;
\.


--
-- Data for Name: serverpod_future_call; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_future_call (id, name, "time", "serializedObject", "serverId", identifier) FROM stdin;
\.


--
-- Data for Name: serverpod_google_refresh_token; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_google_refresh_token (id, "userId", "refreshToken") FROM stdin;
\.


--
-- Data for Name: serverpod_health_connection_info; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_health_connection_info (id, "serverId", "timestamp", active, closing, idle, granularity) FROM stdin;
\.


--
-- Data for Name: serverpod_health_metric; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_health_metric (id, name, "serverId", "timestamp", "isHealthy", value, granularity) FROM stdin;
\.


--
-- Data for Name: serverpod_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_log (id, "sessionLogId", "messageId", reference, "serverId", "time", "logLevel", message, error, "stackTrace", "order") FROM stdin;
1	3	\N	\N	default	2026-02-13 00:44:19.993328	0	authenticate aku7@gmail.com / XXXXXXXX	\N	\N	1
2	4	\N	\N	default	2026-02-13 00:46:12.05437	0	authenticate unima@gmail.com / XXXXXXXX	\N	\N	1
3	5	\N	\N	default	2026-02-13 00:46:20.201837	0	authenticate unima@gmail.com / XXXXXXXX	\N	\N	1
4	6	\N	\N	default	2026-02-13 00:46:33.040077	1	OTP SIGNUP for unima1@gmail.com = nOWmOMNL	\N	\N	1
5	7	\N	\N	default	2026-02-13 00:46:53.151316	0	creating user	\N	\N	1
6	7	\N	\N	default	2026-02-13 00:46:53.176207	0	creating email auth	\N	\N	2
7	7	\N	\N	default	2026-02-13 00:46:53.603914	0	returning created user	\N	\N	3
8	8	\N	\N	default	2026-02-13 00:46:53.728669	0	authenticate unima1@gmail.com / XXXXXXXX	\N	\N	1
9	8	\N	\N	default	2026-02-13 00:46:53.753141	0	 - found entry 	\N	\N	2
10	8	\N	\N	default	2026-02-13 00:46:53.852186	0	 - password is correct, userId: 1)	\N	\N	3
11	8	\N	\N	default	2026-02-13 00:46:53.863204	0	 - user found	\N	\N	4
12	8	\N	\N	default	2026-02-13 00:46:53.877479	0	 - user signed in	\N	\N	5
13	16	\N	\N	default	2026-02-13 01:02:17.784968	0	authenticate unima1@gmail.com / XXXXXXXX	\N	\N	1
14	16	\N	\N	default	2026-02-13 01:02:17.810586	0	 - found entry 	\N	\N	2
15	16	\N	\N	default	2026-02-13 01:02:17.962125	0	 - password is correct, userId: 1)	\N	\N	3
16	16	\N	\N	default	2026-02-13 01:02:17.976757	0	 - user found	\N	\N	4
17	16	\N	\N	default	2026-02-13 01:02:17.987627	0	 - user signed in	\N	\N	5
18	26	\N	\N	default	2026-02-13 01:28:39.570848	1	Import selesai. Inserted=120, Skipped=0, Sheet=Sheet1, Path=C:\\Users\\ASUS\\projects\\minahasago\\minahasago_server\\data\\destinasi.xlsx	\N	\N	1
19	29	\N	\N	default	2026-02-13 01:31:13.133885	1	OTP SIGNUP for test@gmail.com = lKTiz7oZ	\N	\N	1
20	30	\N	\N	default	2026-02-13 01:31:25.262652	0	creating user	\N	\N	1
21	30	\N	\N	default	2026-02-13 01:31:25.283989	0	creating email auth	\N	\N	2
22	30	\N	\N	default	2026-02-13 01:31:25.58806	0	returning created user	\N	\N	3
23	31	\N	\N	default	2026-02-13 01:31:25.671396	0	authenticate test@gmail.com / XXXXXXXX	\N	\N	1
24	31	\N	\N	default	2026-02-13 01:31:25.687278	0	 - found entry 	\N	\N	2
25	31	\N	\N	default	2026-02-13 01:31:25.753871	0	 - password is correct, userId: 2)	\N	\N	3
26	31	\N	\N	default	2026-02-13 01:31:25.755303	0	 - user found	\N	\N	4
27	31	\N	\N	default	2026-02-13 01:31:25.773107	0	 - user signed in	\N	\N	5
28	45	\N	\N	default	2026-02-22 19:41:45.268646	0	authenticate test@gmail.com / XXXXXXXX	\N	\N	1
29	45	\N	\N	default	2026-02-22 19:41:45.313735	0	 - found entry 	\N	\N	2
30	45	\N	\N	default	2026-02-22 19:41:45.509426	0	 - password is correct, userId: 2)	\N	\N	3
31	45	\N	\N	default	2026-02-22 19:41:45.5296	0	 - user found	\N	\N	4
32	45	\N	\N	default	2026-02-22 19:41:45.547334	0	 - user signed in	\N	\N	5
33	51	\N	\N	default	2026-02-22 19:42:48.25014	0	authenticate test@gmail.com / XXXXXXXX	\N	\N	1
34	51	\N	\N	default	2026-02-22 19:42:48.263189	0	 - found entry 	\N	\N	2
35	51	\N	\N	default	2026-02-22 19:42:48.375059	0	 - password is correct, userId: 2)	\N	\N	3
36	51	\N	\N	default	2026-02-22 19:42:48.388378	0	 - user found	\N	\N	4
37	51	\N	\N	default	2026-02-22 19:42:48.397555	0	 - user signed in	\N	\N	5
38	59	\N	\N	default	2026-02-22 19:47:58.008467	0	authenticate test@gmail.com / XXXXXXXX	\N	\N	1
39	59	\N	\N	default	2026-02-22 19:47:58.044155	0	 - found entry 	\N	\N	2
40	59	\N	\N	default	2026-02-22 19:47:58.198996	0	 - password is correct, userId: 2)	\N	\N	3
41	59	\N	\N	default	2026-02-22 19:47:58.2162	0	 - user found	\N	\N	4
42	59	\N	\N	default	2026-02-22 19:47:58.230129	0	 - user signed in	\N	\N	5
\.


--
-- Data for Name: serverpod_message_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_message_log (id, "sessionLogId", "serverId", "messageId", endpoint, "messageName", duration, error, "stackTrace", slow, "order") FROM stdin;
\.


--
-- Data for Name: serverpod_method; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_method (id, endpoint, method) FROM stdin;
\.


--
-- Data for Name: serverpod_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_migrations (id, module, version, "timestamp") FROM stdin;
1	minahasago	20260201075001027	2026-02-13 00:20:30.459559
2	serverpod	20251208110333922-v3-0-0	2026-02-13 00:20:30.459559
3	serverpod_auth	20250825102351908-v3-0-0	2026-02-13 00:20:30.459559
4	serverpod_auth_idp	20260109031533194	2026-02-13 00:20:30.459559
5	serverpod_auth_core	20251208110412389-v3-0-0	2026-02-13 00:20:30.459559
\.


--
-- Data for Name: serverpod_query_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_query_log (id, "serverId", "sessionLogId", "messageId", query, duration, "numRows", error, "stackTrace", slow, "order") FROM stdin;
\.


--
-- Data for Name: serverpod_readwrite_test; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_readwrite_test (id, number) FROM stdin;
\.


--
-- Data for Name: serverpod_runtime_settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_runtime_settings (id, "logSettings", "logSettingsOverrides", "logServiceCalls", "logMalformedCalls") FROM stdin;
1	{"__className__":"serverpod.LogSettings","logLevel":0,"logAllSessions":true,"logAllQueries":false,"logSlowSessions":true,"logStreamingSessionsContinuously":true,"logSlowQueries":true,"logFailedSessions":true,"logFailedQueries":true,"slowSessionDuration":1.0,"slowQueryDuration":1.0}	[]	f	f
\.


--
-- Data for Name: serverpod_session_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_session_log (id, "serverId", "time", module, endpoint, method, duration, "numQueries", slow, error, "stackTrace", "authenticatedUserId", "userId", "isOpen", touched) FROM stdin;
1	default	2026-02-13 00:43:45.084016	\N	serverpod_auth.status	getUserInfo	0.067327	0	f	\N	\N	\N	\N	f	2026-02-13 00:43:45.151861
2	default	2026-02-13 00:43:47.807921	\N	serverpod_auth.status	getUserInfo	0.00824	0	f	\N	\N	\N	\N	f	2026-02-13 00:43:47.816161
3	default	2026-02-13 00:44:19.979764	\N	serverpod_auth.email	authenticate	0.040422	1	f	\N	\N	\N	\N	f	2026-02-13 00:44:20.020186
4	default	2026-02-13 00:46:12.041875	\N	serverpod_auth.email	authenticate	0.020898	1	f	\N	\N	\N	\N	f	2026-02-13 00:46:12.062773
5	default	2026-02-13 00:46:20.191845	\N	serverpod_auth.email	authenticate	0.018386	1	f	\N	\N	\N	\N	f	2026-02-13 00:46:20.210231
6	default	2026-02-13 00:46:32.673752	\N	serverpod_auth.email	createAccountRequest	0.366856	3	f	\N	\N	\N	\N	f	2026-02-13 00:46:33.040608
7	default	2026-02-13 00:46:53.123552	\N	serverpod_auth.email	createAccount	0.502072	14	f	\N	\N	\N	\N	f	2026-02-13 00:46:53.625624
8	default	2026-02-13 00:46:53.720727	\N	serverpod_auth.email	authenticate	0.157266	3	f	\N	\N	\N	1	f	2026-02-13 00:46:53.877993
9	default	2026-02-13 00:46:53.959209	\N	serverpod_auth.status	getUserInfo	0.0172	1	f	\N	\N	\N	1	f	2026-02-13 00:46:53.976409
10	default	2026-02-13 00:46:54.899277	\N	destination	getAllDestinations	0.025239	1	f	\N	\N	\N	1	f	2026-02-13 00:46:54.924516
11	default	2026-02-13 00:46:55.069827	\N	group	getMyActiveGroup	0.0244	1	f	\N	\N	\N	1	f	2026-02-13 00:46:55.094227
12	default	2026-02-13 00:47:27.951422	\N	serverpod_auth.status	signOutDevice	0.026855	1	f	\N	\N	\N	\N	f	2026-02-13 00:47:27.978277
13	default	2026-02-13 00:47:28.086534	\N	serverpod_auth.status	getUserInfo	0.011487	0	f	\N	\N	\N	\N	f	2026-02-13 00:47:28.098021
14	default	2026-02-13 01:01:47.706388	\N	serverpod_auth.status	getUserInfo	0.03144	0	f	\N	\N	\N	\N	f	2026-02-13 01:01:47.737828
15	default	2026-02-13 01:01:50.972464	\N	serverpod_auth.status	getUserInfo	0.007327	0	f	\N	\N	\N	\N	f	2026-02-13 01:01:50.979791
16	default	2026-02-13 01:02:17.773876	\N	serverpod_auth.email	authenticate	0.213751	4	f	\N	\N	\N	1	f	2026-02-13 01:02:17.987627
17	default	2026-02-13 01:02:18.100501	\N	serverpod_auth.status	getUserInfo	0.014978	1	f	\N	\N	\N	1	f	2026-02-13 01:02:18.115479
18	default	2026-02-13 01:02:18.875257	\N	destination	getAllDestinations	0.016657	1	f	\N	\N	\N	1	f	2026-02-13 01:02:18.891914
19	default	2026-02-13 01:02:18.994198	\N	group	getMyActiveGroup	0.017032	1	f	\N	\N	\N	1	f	2026-02-13 01:02:19.01123
20	default	2026-02-13 01:05:23.097053	\N	serverpod_auth.status	getUserInfo	0.018364	1	f	\N	\N	\N	1	f	2026-02-13 01:05:23.115417
21	default	2026-02-13 01:05:24.960816	\N	serverpod_auth.status	getUserInfo	0.013113	1	f	\N	\N	\N	1	f	2026-02-13 01:05:24.973929
22	default	2026-02-13 01:05:26.630352	\N	destination	getAllDestinations	0.028886	1	f	\N	\N	\N	1	f	2026-02-13 01:05:26.659238
23	default	2026-02-13 01:05:26.73775	\N	group	getMyActiveGroup	0.014451	1	f	\N	\N	\N	1	f	2026-02-13 01:05:26.752201
24	default	2026-02-13 01:05:43.523838	\N	serverpod_auth.status	signOutDevice	0.021988	1	f	\N	\N	\N	\N	f	2026-02-13 01:05:43.545826
25	default	2026-02-13 01:05:43.746666	\N	serverpod_auth.status	getUserInfo	0.009178	0	f	\N	\N	\N	\N	f	2026-02-13 01:05:43.755844
26	default	2026-02-13 01:28:39.049575	\N	dev	importDestinations	0.530097	2	f	\N	\N	\N	\N	f	2026-02-13 01:28:39.579672
27	default	2026-02-13 01:30:11.118706	\N	serverpod_auth.status	getUserInfo	0.015582	0	f	\N	\N	\N	\N	f	2026-02-13 01:30:11.134288
28	default	2026-02-13 01:30:12.593243	\N	serverpod_auth.status	getUserInfo	0.005146	0	f	\N	\N	\N	\N	f	2026-02-13 01:30:12.598915
29	default	2026-02-13 01:31:12.917507	\N	serverpod_auth.email	createAccountRequest	0.216897	3	f	\N	\N	\N	\N	f	2026-02-13 01:31:13.134404
30	default	2026-02-13 01:31:25.245723	\N	serverpod_auth.email	createAccount	0.355807	14	f	\N	\N	\N	\N	f	2026-02-13 01:31:25.60153
31	default	2026-02-13 01:31:25.663494	\N	serverpod_auth.email	authenticate	0.110128	3	f	\N	\N	\N	2	f	2026-02-13 01:31:25.773622
32	default	2026-02-13 01:31:25.843199	\N	serverpod_auth.status	getUserInfo	0.019646	1	f	\N	\N	\N	2	f	2026-02-13 01:31:25.862845
33	default	2026-02-13 01:31:26.336898	\N	destination	getAllDestinations	0.027782	1	f	\N	\N	\N	2	f	2026-02-13 01:31:26.36468
34	default	2026-02-13 01:31:26.509405	\N	group	getMyActiveGroup	0.015924	1	f	\N	\N	\N	2	f	2026-02-13 01:31:26.525329
35	default	2026-02-13 01:32:31.104466	\N	serverpod_auth.status	getUserInfo	0.020158	1	f	\N	\N	\N	2	f	2026-02-13 01:32:31.124624
36	default	2026-02-13 01:32:32.604804	\N	serverpod_auth.status	getUserInfo	0.012531	1	f	\N	\N	\N	2	f	2026-02-13 01:32:32.617335
37	default	2026-02-13 01:32:34.664471	\N	destination	getAllDestinations	0.025651	1	f	\N	\N	\N	2	f	2026-02-13 01:32:34.690122
38	default	2026-02-13 01:32:34.92557	\N	group	getMyActiveGroup	0.011006	1	f	\N	\N	\N	2	f	2026-02-13 01:32:34.936576
39	default	2026-02-13 01:33:40.912084	\N	group	getMyActiveGroup	0.013427	1	f	\N	\N	\N	2	f	2026-02-13 01:33:40.925511
40	default	2026-02-13 01:33:44.199462	\N	group	getMyActiveGroup	0.013907	1	f	\N	\N	\N	2	f	2026-02-13 01:33:44.213369
41	default	2026-02-13 01:33:48.617376	\N	serverpod_auth.status	signOutDevice	0.022859	1	f	\N	\N	\N	\N	f	2026-02-13 01:33:48.640235
42	default	2026-02-13 01:33:48.74949	\N	serverpod_auth.status	getUserInfo	0.007013	0	f	\N	\N	\N	\N	f	2026-02-13 01:33:48.756503
43	default	2026-02-22 19:41:11.027315	\N	serverpod_auth.status	getUserInfo	0.15854	0	f	\N	\N	\N	\N	f	2026-02-22 19:41:11.186916
44	default	2026-02-22 19:41:13.16827	\N	serverpod_auth.status	getUserInfo	0.00726	0	f	\N	\N	\N	\N	f	2026-02-22 19:41:13.17553
45	default	2026-02-22 19:41:45.254996	\N	serverpod_auth.email	authenticate	0.293455	4	f	\N	\N	\N	2	f	2026-02-22 19:41:45.548451
46	default	2026-02-22 19:41:45.68512	\N	serverpod_auth.status	getUserInfo	0.019031	1	f	\N	\N	\N	2	f	2026-02-22 19:41:45.704151
47	default	2026-02-22 19:41:46.303705	\N	destination	getAllDestinations	0.079102	1	f	\N	\N	\N	2	f	2026-02-22 19:41:46.382807
48	default	2026-02-22 19:41:46.566989	\N	group	getMyActiveGroup	0.030413	1	f	\N	\N	\N	2	f	2026-02-22 19:41:46.597402
49	default	2026-02-22 19:42:15.262901	\N	serverpod_auth.status	signOutDevice	0.025056	1	f	\N	\N	\N	\N	f	2026-02-22 19:42:15.287957
50	default	2026-02-22 19:42:15.37544	\N	serverpod_auth.status	getUserInfo	0.011808	0	f	\N	\N	\N	\N	f	2026-02-22 19:42:15.387248
51	default	2026-02-22 19:42:48.241881	\N	serverpod_auth.email	authenticate	0.155674	4	f	\N	\N	\N	2	f	2026-02-22 19:42:48.397555
52	default	2026-02-22 19:42:48.482615	\N	serverpod_auth.status	getUserInfo	0.018382	1	f	\N	\N	\N	2	f	2026-02-22 19:42:48.500997
53	default	2026-02-22 19:42:48.625318	\N	destination	getAllDestinations	0.048224	1	f	\N	\N	\N	2	f	2026-02-22 19:42:48.673542
54	default	2026-02-22 19:42:48.633222	\N	group	getMyActiveGroup	0.082851	1	f	\N	\N	\N	2	f	2026-02-22 19:42:48.716073
55	default	2026-02-22 19:43:00.710955	\N	serverpod_auth.status	signOutDevice	0.018997	1	f	\N	\N	\N	\N	f	2026-02-22 19:43:00.729952
56	default	2026-02-22 19:43:00.77808	\N	serverpod_auth.status	getUserInfo	0.006888	0	f	\N	\N	\N	\N	f	2026-02-22 19:43:00.784968
57	default	2026-02-22 19:47:32.048171	\N	serverpod_auth.status	getUserInfo	0.065824	0	f	\N	\N	\N	\N	f	2026-02-22 19:47:32.114534
58	default	2026-02-22 19:47:34.009409	\N	serverpod_auth.status	getUserInfo	0.008833	0	f	\N	\N	\N	\N	f	2026-02-22 19:47:34.018242
59	default	2026-02-22 19:47:57.99594	\N	serverpod_auth.email	authenticate	0.235265	4	f	\N	\N	\N	2	f	2026-02-22 19:47:58.231205
60	default	2026-02-22 19:47:58.325504	\N	serverpod_auth.status	getUserInfo	0.015785	1	f	\N	\N	\N	2	f	2026-02-22 19:47:58.341289
61	default	2026-02-22 19:47:58.755943	\N	destination	getAllDestinations	0.06015	1	f	\N	\N	\N	2	f	2026-02-22 19:47:58.816093
62	default	2026-02-22 19:47:58.875073	\N	group	getMyActiveGroup	0.022788	1	f	\N	\N	\N	2	f	2026-02-22 19:47:58.897861
63	default	2026-02-22 19:48:47.88807	\N	serverpod_auth.status	signOutDevice	0.020015	1	f	\N	\N	\N	\N	f	2026-02-22 19:48:47.908085
64	default	2026-02-22 19:48:48.010964	\N	serverpod_auth.status	getUserInfo	0.00662	0	f	\N	\N	\N	\N	f	2026-02-22 19:48:48.018103
\.


--
-- Data for Name: serverpod_user_image; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_user_image (id, "userId", version, url) FROM stdin;
1	1	1	http://localhost:8080/serverpod_cloud_storage?method=file&path=serverpod%2Fuser_images%2F1-1.jpg
2	2	1	http://localhost:8080/serverpod_cloud_storage?method=file&path=serverpod%2Fuser_images%2F2-1.jpg
\.


--
-- Data for Name: serverpod_user_info; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.serverpod_user_info (id, "userIdentifier", "userName", "fullName", email, created, "imageUrl", "scopeNames", blocked) FROM stdin;
1	unima1@gmail.com	unima	\N	unima1@gmail.com	2026-02-13 00:46:53.150215	http://localhost:8080/serverpod_cloud_storage?method=file&path=serverpod%2Fuser_images%2F1-1.jpg	[]	f
2	test@gmail.com	test	\N	test@gmail.com	2026-02-13 01:31:25.262098	http://localhost:8080/serverpod_cloud_storage?method=file&path=serverpod%2Fuser_images%2F2-1.jpg	[]	f
\.


--
-- Data for Name: tour_group; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tour_group (id, name, "joinCode", "ownerUserIdentifier", "createdAt") FROM stdin;
\.


--
-- Data for Name: user_role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_role (id, "userId", role, "createdAt") FROM stdin;
\.


--
-- Name: destination_edge_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.destination_edge_id_seq', 1, false);


--
-- Name: destination_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.destination_id_seq', 120, true);


--
-- Name: group_member_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.group_member_id_seq', 1, false);


--
-- Name: member_location_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.member_location_id_seq', 1, false);


--
-- Name: serverpod_auth_key_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_auth_key_id_seq', 6, true);


--
-- Name: serverpod_cloud_storage_direct_upload_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_cloud_storage_direct_upload_id_seq', 1, false);


--
-- Name: serverpod_cloud_storage_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_cloud_storage_id_seq', 2, true);


--
-- Name: serverpod_email_auth_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_email_auth_id_seq', 2, true);


--
-- Name: serverpod_email_create_request_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_email_create_request_id_seq', 2, true);


--
-- Name: serverpod_email_failed_sign_in_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_email_failed_sign_in_id_seq', 1, false);


--
-- Name: serverpod_email_reset_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_email_reset_id_seq', 1, false);


--
-- Name: serverpod_future_call_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_future_call_id_seq', 1, false);


--
-- Name: serverpod_google_refresh_token_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_google_refresh_token_id_seq', 1, false);


--
-- Name: serverpod_health_connection_info_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_health_connection_info_id_seq', 1, false);


--
-- Name: serverpod_health_metric_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_health_metric_id_seq', 1, false);


--
-- Name: serverpod_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_log_id_seq', 42, true);


--
-- Name: serverpod_message_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_message_log_id_seq', 1, false);


--
-- Name: serverpod_method_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_method_id_seq', 1, false);


--
-- Name: serverpod_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_migrations_id_seq', 5, true);


--
-- Name: serverpod_query_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_query_log_id_seq', 1, false);


--
-- Name: serverpod_readwrite_test_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_readwrite_test_id_seq', 1, false);


--
-- Name: serverpod_runtime_settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_runtime_settings_id_seq', 1, true);


--
-- Name: serverpod_session_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_session_log_id_seq', 64, true);


--
-- Name: serverpod_user_image_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_user_image_id_seq', 2, true);


--
-- Name: serverpod_user_info_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.serverpod_user_info_id_seq', 2, true);


--
-- Name: tour_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tour_group_id_seq', 1, false);


--
-- Name: user_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_role_id_seq', 1, false);


--
-- Name: destination_edge destination_edge_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.destination_edge
    ADD CONSTRAINT destination_edge_pkey PRIMARY KEY (id);


--
-- Name: destination destination_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.destination
    ADD CONSTRAINT destination_pkey PRIMARY KEY (id);


--
-- Name: group_member group_member_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_member
    ADD CONSTRAINT group_member_pkey PRIMARY KEY (id);


--
-- Name: member_location member_location_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.member_location
    ADD CONSTRAINT member_location_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_core_jwt_refresh_token serverpod_auth_core_jwt_refresh_token_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_core_jwt_refresh_token
    ADD CONSTRAINT serverpod_auth_core_jwt_refresh_token_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_core_profile_image serverpod_auth_core_profile_image_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_core_profile_image
    ADD CONSTRAINT serverpod_auth_core_profile_image_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_core_profile serverpod_auth_core_profile_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_core_profile
    ADD CONSTRAINT serverpod_auth_core_profile_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_core_session serverpod_auth_core_session_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_core_session
    ADD CONSTRAINT serverpod_auth_core_session_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_core_user serverpod_auth_core_user_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_core_user
    ADD CONSTRAINT serverpod_auth_core_user_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_idp_apple_account serverpod_auth_idp_apple_account_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_apple_account
    ADD CONSTRAINT serverpod_auth_idp_apple_account_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_idp_email_account_password_reset_request serverpod_auth_idp_email_account_password_reset_request_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_email_account_password_reset_request
    ADD CONSTRAINT serverpod_auth_idp_email_account_password_reset_request_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_idp_email_account serverpod_auth_idp_email_account_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_email_account
    ADD CONSTRAINT serverpod_auth_idp_email_account_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_idp_email_account_request serverpod_auth_idp_email_account_request_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_email_account_request
    ADD CONSTRAINT serverpod_auth_idp_email_account_request_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_idp_firebase_account serverpod_auth_idp_firebase_account_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_firebase_account
    ADD CONSTRAINT serverpod_auth_idp_firebase_account_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_idp_google_account serverpod_auth_idp_google_account_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_google_account
    ADD CONSTRAINT serverpod_auth_idp_google_account_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_idp_passkey_account serverpod_auth_idp_passkey_account_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_passkey_account
    ADD CONSTRAINT serverpod_auth_idp_passkey_account_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_idp_passkey_challenge serverpod_auth_idp_passkey_challenge_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_passkey_challenge
    ADD CONSTRAINT serverpod_auth_idp_passkey_challenge_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_idp_rate_limited_request_attempt serverpod_auth_idp_rate_limited_request_attempt_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_rate_limited_request_attempt
    ADD CONSTRAINT serverpod_auth_idp_rate_limited_request_attempt_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_idp_secret_challenge serverpod_auth_idp_secret_challenge_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_secret_challenge
    ADD CONSTRAINT serverpod_auth_idp_secret_challenge_pkey PRIMARY KEY (id);


--
-- Name: serverpod_auth_key serverpod_auth_key_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_key
    ADD CONSTRAINT serverpod_auth_key_pkey PRIMARY KEY (id);


--
-- Name: serverpod_cloud_storage_direct_upload serverpod_cloud_storage_direct_upload_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_cloud_storage_direct_upload
    ADD CONSTRAINT serverpod_cloud_storage_direct_upload_pkey PRIMARY KEY (id);


--
-- Name: serverpod_cloud_storage serverpod_cloud_storage_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_cloud_storage
    ADD CONSTRAINT serverpod_cloud_storage_pkey PRIMARY KEY (id);


--
-- Name: serverpod_email_auth serverpod_email_auth_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_email_auth
    ADD CONSTRAINT serverpod_email_auth_pkey PRIMARY KEY (id);


--
-- Name: serverpod_email_create_request serverpod_email_create_request_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_email_create_request
    ADD CONSTRAINT serverpod_email_create_request_pkey PRIMARY KEY (id);


--
-- Name: serverpod_email_failed_sign_in serverpod_email_failed_sign_in_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_email_failed_sign_in
    ADD CONSTRAINT serverpod_email_failed_sign_in_pkey PRIMARY KEY (id);


--
-- Name: serverpod_email_reset serverpod_email_reset_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_email_reset
    ADD CONSTRAINT serverpod_email_reset_pkey PRIMARY KEY (id);


--
-- Name: serverpod_future_call serverpod_future_call_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_future_call
    ADD CONSTRAINT serverpod_future_call_pkey PRIMARY KEY (id);


--
-- Name: serverpod_google_refresh_token serverpod_google_refresh_token_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_google_refresh_token
    ADD CONSTRAINT serverpod_google_refresh_token_pkey PRIMARY KEY (id);


--
-- Name: serverpod_health_connection_info serverpod_health_connection_info_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_health_connection_info
    ADD CONSTRAINT serverpod_health_connection_info_pkey PRIMARY KEY (id);


--
-- Name: serverpod_health_metric serverpod_health_metric_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_health_metric
    ADD CONSTRAINT serverpod_health_metric_pkey PRIMARY KEY (id);


--
-- Name: serverpod_log serverpod_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_log
    ADD CONSTRAINT serverpod_log_pkey PRIMARY KEY (id);


--
-- Name: serverpod_message_log serverpod_message_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_message_log
    ADD CONSTRAINT serverpod_message_log_pkey PRIMARY KEY (id);


--
-- Name: serverpod_method serverpod_method_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_method
    ADD CONSTRAINT serverpod_method_pkey PRIMARY KEY (id);


--
-- Name: serverpod_migrations serverpod_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_migrations
    ADD CONSTRAINT serverpod_migrations_pkey PRIMARY KEY (id);


--
-- Name: serverpod_query_log serverpod_query_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_query_log
    ADD CONSTRAINT serverpod_query_log_pkey PRIMARY KEY (id);


--
-- Name: serverpod_readwrite_test serverpod_readwrite_test_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_readwrite_test
    ADD CONSTRAINT serverpod_readwrite_test_pkey PRIMARY KEY (id);


--
-- Name: serverpod_runtime_settings serverpod_runtime_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_runtime_settings
    ADD CONSTRAINT serverpod_runtime_settings_pkey PRIMARY KEY (id);


--
-- Name: serverpod_session_log serverpod_session_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_session_log
    ADD CONSTRAINT serverpod_session_log_pkey PRIMARY KEY (id);


--
-- Name: serverpod_user_image serverpod_user_image_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_user_image
    ADD CONSTRAINT serverpod_user_image_pkey PRIMARY KEY (id);


--
-- Name: serverpod_user_info serverpod_user_info_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_user_info
    ADD CONSTRAINT serverpod_user_info_pkey PRIMARY KEY (id);


--
-- Name: tour_group tour_group_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tour_group
    ADD CONSTRAINT tour_group_pkey PRIMARY KEY (id);


--
-- Name: user_role user_role_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_role
    ADD CONSTRAINT user_role_pkey PRIMARY KEY (id);


--
-- Name: destination_edge_from_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX destination_edge_from_idx ON public.destination_edge USING btree ("fromId");


--
-- Name: destination_edge_unique_from_to; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX destination_edge_unique_from_to ON public.destination_edge USING btree ("fromId", "toId");


--
-- Name: destination_location_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX destination_location_idx ON public.destination USING btree (latitude, longitude);


--
-- Name: group_member_group_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX group_member_group_idx ON public.group_member USING btree ("groupId");


--
-- Name: group_member_group_user_unique; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX group_member_group_user_unique ON public.group_member USING btree ("groupId", "userIdentifier");


--
-- Name: member_location_group_user_unique_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX member_location_group_user_unique_idx ON public.member_location USING btree ("groupId", "userId");


--
-- Name: serverpod_auth_apple_account_identifier; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_auth_apple_account_identifier ON public.serverpod_auth_idp_apple_account USING btree ("userIdentifier");


--
-- Name: serverpod_auth_core_jwt_refresh_token_last_updated_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX serverpod_auth_core_jwt_refresh_token_last_updated_at ON public.serverpod_auth_core_jwt_refresh_token USING btree ("lastUpdatedAt");


--
-- Name: serverpod_auth_firebase_account_user_identifier; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_auth_firebase_account_user_identifier ON public.serverpod_auth_idp_firebase_account USING btree ("userIdentifier");


--
-- Name: serverpod_auth_google_account_user_identifier; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_auth_google_account_user_identifier ON public.serverpod_auth_idp_google_account USING btree ("userIdentifier");


--
-- Name: serverpod_auth_idp_email_account_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_auth_idp_email_account_email ON public.serverpod_auth_idp_email_account USING btree (email);


--
-- Name: serverpod_auth_idp_email_account_request_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_auth_idp_email_account_request_email ON public.serverpod_auth_idp_email_account_request USING btree (email);


--
-- Name: serverpod_auth_idp_passkey_account_key_id_base64; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_auth_idp_passkey_account_key_id_base64 ON public.serverpod_auth_idp_passkey_account USING btree ("keyIdBase64");


--
-- Name: serverpod_auth_idp_rate_limited_request_attempt_composite; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX serverpod_auth_idp_rate_limited_request_attempt_composite ON public.serverpod_auth_idp_rate_limited_request_attempt USING btree (domain, source, nonce, "attemptedAt");


--
-- Name: serverpod_auth_key_userId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "serverpod_auth_key_userId_idx" ON public.serverpod_auth_key USING btree ("userId");


--
-- Name: serverpod_auth_profile_user_profile_email_auth_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_auth_profile_user_profile_email_auth_user_id ON public.serverpod_auth_core_profile USING btree ("authUserId");


--
-- Name: serverpod_cloud_storage_direct_upload_storage_path; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_cloud_storage_direct_upload_storage_path ON public.serverpod_cloud_storage_direct_upload USING btree ("storageId", path);


--
-- Name: serverpod_cloud_storage_expiration; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX serverpod_cloud_storage_expiration ON public.serverpod_cloud_storage USING btree (expiration);


--
-- Name: serverpod_cloud_storage_path_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_cloud_storage_path_idx ON public.serverpod_cloud_storage USING btree ("storageId", path);


--
-- Name: serverpod_email_auth_create_account_request_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_email_auth_create_account_request_idx ON public.serverpod_email_create_request USING btree (email);


--
-- Name: serverpod_email_auth_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_email_auth_email ON public.serverpod_email_auth USING btree (email);


--
-- Name: serverpod_email_failed_sign_in_email_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX serverpod_email_failed_sign_in_email_idx ON public.serverpod_email_failed_sign_in USING btree (email);


--
-- Name: serverpod_email_failed_sign_in_time_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX serverpod_email_failed_sign_in_time_idx ON public.serverpod_email_failed_sign_in USING btree ("time");


--
-- Name: serverpod_email_reset_verification_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_email_reset_verification_idx ON public.serverpod_email_reset USING btree ("verificationCode");


--
-- Name: serverpod_future_call_identifier_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX serverpod_future_call_identifier_idx ON public.serverpod_future_call USING btree (identifier);


--
-- Name: serverpod_future_call_serverId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "serverpod_future_call_serverId_idx" ON public.serverpod_future_call USING btree ("serverId");


--
-- Name: serverpod_future_call_time_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX serverpod_future_call_time_idx ON public.serverpod_future_call USING btree ("time");


--
-- Name: serverpod_google_refresh_token_userId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "serverpod_google_refresh_token_userId_idx" ON public.serverpod_google_refresh_token USING btree ("userId");


--
-- Name: serverpod_health_connection_info_timestamp_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_health_connection_info_timestamp_idx ON public.serverpod_health_connection_info USING btree ("timestamp", "serverId", granularity);


--
-- Name: serverpod_health_metric_timestamp_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_health_metric_timestamp_idx ON public.serverpod_health_metric USING btree ("timestamp", "serverId", name, granularity);


--
-- Name: serverpod_log_sessionLogId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "serverpod_log_sessionLogId_idx" ON public.serverpod_log USING btree ("sessionLogId");


--
-- Name: serverpod_method_endpoint_method_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_method_endpoint_method_idx ON public.serverpod_method USING btree (endpoint, method);


--
-- Name: serverpod_migrations_ids; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_migrations_ids ON public.serverpod_migrations USING btree (module);


--
-- Name: serverpod_query_log_sessionLogId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON public.serverpod_query_log USING btree ("sessionLogId");


--
-- Name: serverpod_session_log_isopen_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX serverpod_session_log_isopen_idx ON public.serverpod_session_log USING btree ("isOpen");


--
-- Name: serverpod_session_log_serverid_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX serverpod_session_log_serverid_idx ON public.serverpod_session_log USING btree ("serverId");


--
-- Name: serverpod_session_log_touched_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX serverpod_session_log_touched_idx ON public.serverpod_session_log USING btree (touched);


--
-- Name: serverpod_user_image_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX serverpod_user_image_user_id ON public.serverpod_user_image USING btree ("userId", version);


--
-- Name: serverpod_user_info_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX serverpod_user_info_email ON public.serverpod_user_info USING btree (email);


--
-- Name: serverpod_user_info_user_identifier; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX serverpod_user_info_user_identifier ON public.serverpod_user_info USING btree ("userIdentifier");


--
-- Name: tour_group_join_code_unique; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX tour_group_join_code_unique ON public.tour_group USING btree ("joinCode");


--
-- Name: user_role_user_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX user_role_user_idx ON public.user_role USING btree ("userId");


--
-- Name: member_location member_location_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.member_location
    ADD CONSTRAINT member_location_fk_0 FOREIGN KEY ("groupId") REFERENCES public.tour_group(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_core_jwt_refresh_token serverpod_auth_core_jwt_refresh_token_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_core_jwt_refresh_token
    ADD CONSTRAINT serverpod_auth_core_jwt_refresh_token_fk_0 FOREIGN KEY ("authUserId") REFERENCES public.serverpod_auth_core_user(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_core_profile serverpod_auth_core_profile_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_core_profile
    ADD CONSTRAINT serverpod_auth_core_profile_fk_0 FOREIGN KEY ("authUserId") REFERENCES public.serverpod_auth_core_user(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_core_profile serverpod_auth_core_profile_fk_1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_core_profile
    ADD CONSTRAINT serverpod_auth_core_profile_fk_1 FOREIGN KEY ("imageId") REFERENCES public.serverpod_auth_core_profile_image(id);


--
-- Name: serverpod_auth_core_profile_image serverpod_auth_core_profile_image_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_core_profile_image
    ADD CONSTRAINT serverpod_auth_core_profile_image_fk_0 FOREIGN KEY ("userProfileId") REFERENCES public.serverpod_auth_core_profile(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_core_session serverpod_auth_core_session_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_core_session
    ADD CONSTRAINT serverpod_auth_core_session_fk_0 FOREIGN KEY ("authUserId") REFERENCES public.serverpod_auth_core_user(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_idp_apple_account serverpod_auth_idp_apple_account_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_apple_account
    ADD CONSTRAINT serverpod_auth_idp_apple_account_fk_0 FOREIGN KEY ("authUserId") REFERENCES public.serverpod_auth_core_user(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_idp_email_account serverpod_auth_idp_email_account_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_email_account
    ADD CONSTRAINT serverpod_auth_idp_email_account_fk_0 FOREIGN KEY ("authUserId") REFERENCES public.serverpod_auth_core_user(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_idp_email_account_password_reset_request serverpod_auth_idp_email_account_password_reset_request_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_email_account_password_reset_request
    ADD CONSTRAINT serverpod_auth_idp_email_account_password_reset_request_fk_0 FOREIGN KEY ("emailAccountId") REFERENCES public.serverpod_auth_idp_email_account(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_idp_email_account_password_reset_request serverpod_auth_idp_email_account_password_reset_request_fk_1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_email_account_password_reset_request
    ADD CONSTRAINT serverpod_auth_idp_email_account_password_reset_request_fk_1 FOREIGN KEY ("challengeId") REFERENCES public.serverpod_auth_idp_secret_challenge(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_idp_email_account_password_reset_request serverpod_auth_idp_email_account_password_reset_request_fk_2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_email_account_password_reset_request
    ADD CONSTRAINT serverpod_auth_idp_email_account_password_reset_request_fk_2 FOREIGN KEY ("setPasswordChallengeId") REFERENCES public.serverpod_auth_idp_secret_challenge(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_idp_email_account_request serverpod_auth_idp_email_account_request_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_email_account_request
    ADD CONSTRAINT serverpod_auth_idp_email_account_request_fk_0 FOREIGN KEY ("challengeId") REFERENCES public.serverpod_auth_idp_secret_challenge(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_idp_email_account_request serverpod_auth_idp_email_account_request_fk_1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_email_account_request
    ADD CONSTRAINT serverpod_auth_idp_email_account_request_fk_1 FOREIGN KEY ("createAccountChallengeId") REFERENCES public.serverpod_auth_idp_secret_challenge(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_idp_firebase_account serverpod_auth_idp_firebase_account_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_firebase_account
    ADD CONSTRAINT serverpod_auth_idp_firebase_account_fk_0 FOREIGN KEY ("authUserId") REFERENCES public.serverpod_auth_core_user(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_idp_google_account serverpod_auth_idp_google_account_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_google_account
    ADD CONSTRAINT serverpod_auth_idp_google_account_fk_0 FOREIGN KEY ("authUserId") REFERENCES public.serverpod_auth_core_user(id) ON DELETE CASCADE;


--
-- Name: serverpod_auth_idp_passkey_account serverpod_auth_idp_passkey_account_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_auth_idp_passkey_account
    ADD CONSTRAINT serverpod_auth_idp_passkey_account_fk_0 FOREIGN KEY ("authUserId") REFERENCES public.serverpod_auth_core_user(id) ON DELETE CASCADE;


--
-- Name: serverpod_log serverpod_log_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_log
    ADD CONSTRAINT serverpod_log_fk_0 FOREIGN KEY ("sessionLogId") REFERENCES public.serverpod_session_log(id) ON DELETE CASCADE;


--
-- Name: serverpod_message_log serverpod_message_log_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_message_log
    ADD CONSTRAINT serverpod_message_log_fk_0 FOREIGN KEY ("sessionLogId") REFERENCES public.serverpod_session_log(id) ON DELETE CASCADE;


--
-- Name: serverpod_query_log serverpod_query_log_fk_0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.serverpod_query_log
    ADD CONSTRAINT serverpod_query_log_fk_0 FOREIGN KEY ("sessionLogId") REFERENCES public.serverpod_session_log(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict xgPhlFL4Saf69ogJHaqoDZaHQPKjunHmIA3nO5ACPfd1Am6jepODFgLDCjVKWaF

