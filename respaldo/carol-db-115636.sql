--
-- PostgreSQL database dump
--

\restrict WaLoToqCobii1MlCLQs88c1ezHhrMafpAf05mKqLHrO6LRgjr4ktBfVhi1A3CY3

-- Dumped from database version 18.7 (Debian 18.7-1.pgdg13+5)
-- Dumped by pg_dump version 18.7 (Debian 18.7-1.pgdg13+5)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: catalog_catalogs; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.catalog_catalogs (
    id character varying NOT NULL,
    foaf_home_page character varying,
    dct_conforms_to character varying,
    dct_creator character varying,
    dct_identifier character varying,
    dct_issued timestamp with time zone NOT NULL,
    dct_modified timestamp with time zone,
    dct_title character varying,
    dspace_participant_id character varying,
    dspace_main_catalog boolean DEFAULT false NOT NULL
);


ALTER TABLE public.catalog_catalogs OWNER TO eunomia_agent;

--
-- Name: catalog_data_services; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.catalog_data_services (
    id character varying NOT NULL,
    dcat_endpoint_description character varying,
    dcat_endpoint_url character varying NOT NULL,
    dct_conforms_to character varying,
    dct_creator character varying,
    dct_identifier character varying,
    dct_issued timestamp with time zone NOT NULL,
    dct_modified timestamp with time zone,
    dct_title character varying,
    dct_description character varying,
    catalog_id character varying NOT NULL,
    dspace_main_data_service boolean NOT NULL
);


ALTER TABLE public.catalog_data_services OWNER TO eunomia_agent;

--
-- Name: catalog_datasets; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.catalog_datasets (
    id character varying NOT NULL,
    dct_conforms_to character varying,
    dct_creator character varying,
    dct_identifier character varying,
    dct_issued timestamp with time zone NOT NULL,
    dct_modified timestamp with time zone,
    dct_title character varying,
    dct_description character varying,
    catalog_id character varying NOT NULL
);


ALTER TABLE public.catalog_datasets OWNER TO eunomia_agent;

--
-- Name: catalog_distributions; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.catalog_distributions (
    id character varying NOT NULL,
    dct_issued timestamp with time zone NOT NULL,
    dct_modified timestamp with time zone,
    dct_title character varying,
    dct_description character varying,
    dct_format character varying,
    dcat_access_service character varying NOT NULL,
    dataset_id character varying NOT NULL
);


ALTER TABLE public.catalog_distributions OWNER TO eunomia_agent;

--
-- Name: catalog_odrl_offers; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.catalog_odrl_offers (
    id character varying NOT NULL,
    odrl_offer jsonb DEFAULT '{}'::jsonb NOT NULL,
    entity character varying NOT NULL,
    entity_type character varying NOT NULL,
    created_at timestamp with time zone NOT NULL,
    source_template_id character varying,
    source_template_version character varying,
    instantiation_parameters jsonb,
    description text
);


ALTER TABLE public.catalog_odrl_offers OWNER TO eunomia_agent;

--
-- Name: connector_distro_relations; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.connector_distro_relations (
    distribution_id character varying NOT NULL,
    connector_instance_id character varying NOT NULL
);


ALTER TABLE public.connector_distro_relations OWNER TO eunomia_agent;

--
-- Name: connector_instances; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.connector_instances (
    id character varying NOT NULL,
    template_name character varying NOT NULL,
    template_version character varying NOT NULL,
    distribution_id character varying NOT NULL,
    created_at timestamp with time zone NOT NULL,
    metadata jsonb NOT NULL,
    configuration_parameters jsonb NOT NULL,
    authentication jsonb NOT NULL,
    interaction jsonb NOT NULL
);


ALTER TABLE public.connector_instances OWNER TO eunomia_agent;

--
-- Name: connector_templates; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.connector_templates (
    name character varying NOT NULL,
    version character varying NOT NULL,
    author character varying NOT NULL,
    created_at timestamp with time zone NOT NULL,
    spec jsonb NOT NULL
);


ALTER TABLE public.connector_templates OWNER TO eunomia_agent;

--
-- Name: dataplane_fields; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.dataplane_fields (
    id character varying NOT NULL,
    key character varying NOT NULL,
    value character varying,
    dataplane_process_id character varying NOT NULL
);


ALTER TABLE public.dataplane_fields OWNER TO eunomia_agent;

--
-- Name: dataplane_transfer_logs; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.dataplane_transfer_logs (
    id character varying NOT NULL,
    dataplane_process_id character varying NOT NULL,
    previous_state character varying,
    new_state character varying NOT NULL,
    trigger character varying NOT NULL,
    reason text,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE public.dataplane_transfer_logs OWNER TO eunomia_agent;

--
-- Name: dataplane_transfers; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.dataplane_transfers (
    id character varying NOT NULL,
    transfer_process_id character varying NOT NULL,
    role character varying NOT NULL,
    interaction_mode character varying NOT NULL,
    state character varying NOT NULL,
    connector_instance_id character varying,
    ingress_config jsonb NOT NULL,
    egress_config jsonb NOT NULL,
    flow_control jsonb,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public.dataplane_transfers OWNER TO eunomia_agent;

--
-- Name: dids; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.dids (
    id character varying NOT NULL,
    did character varying NOT NULL,
    alias character varying NOT NULL,
    "default" boolean NOT NULL,
    type character varying(32) NOT NULL,
    keys jsonb NOT NULL,
    default_key jsonb NOT NULL,
    did_document jsonb NOT NULL,
    service jsonb
);


ALTER TABLE public.dids OWNER TO eunomia_agent;

--
-- Name: keys; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.keys (
    id character varying NOT NULL,
    alias character varying NOT NULL,
    kty character varying(32) NOT NULL,
    crv character varying(32),
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE public.keys OWNER TO eunomia_agent;

--
-- Name: keystore_parameters; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.keystore_parameters (
    key character varying NOT NULL,
    value jsonb NOT NULL,
    version bigint DEFAULT 1 NOT NULL,
    description character varying,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    created_by character varying DEFAULT ''::character varying NOT NULL,
    updated_by character varying DEFAULT ''::character varying NOT NULL,
    deleted_at timestamp with time zone
);


ALTER TABLE public.keystore_parameters OWNER TO eunomia_agent;

--
-- Name: keystore_secrets; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.keystore_secrets (
    key character varying NOT NULL,
    value jsonb NOT NULL,
    version bigint DEFAULT 1 NOT NULL,
    description character varying,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    created_by character varying DEFAULT ''::character varying NOT NULL,
    updated_by character varying DEFAULT ''::character varying NOT NULL,
    deleted_at timestamp with time zone
);


ALTER TABLE public.keystore_secrets OWNER TO eunomia_agent;

--
-- Name: negotiation_agent_agreements; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.negotiation_agent_agreements (
    id character varying NOT NULL,
    negotiation_agent_process_id character varying CONSTRAINT negotiation_agent_agreement_negotiation_agent_process__not_null NOT NULL,
    negotiation_agent_message_id character varying CONSTRAINT negotiation_agent_agreement_negotiation_agent_message__not_null NOT NULL,
    consumer_participant_id character varying NOT NULL,
    provider_participant_id character varying NOT NULL,
    agreement_content jsonb NOT NULL,
    target character varying NOT NULL,
    state character varying NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public.negotiation_agent_agreements OWNER TO eunomia_agent;

--
-- Name: negotiation_agent_identifiers; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.negotiation_agent_identifiers (
    id character varying NOT NULL,
    negotiation_agent_process_id character varying CONSTRAINT negotiation_agent_identifie_negotiation_agent_process__not_null NOT NULL,
    id_key character varying NOT NULL,
    id_value character varying
);


ALTER TABLE public.negotiation_agent_identifiers OWNER TO eunomia_agent;

--
-- Name: negotiation_agent_messages; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.negotiation_agent_messages (
    id character varying NOT NULL,
    negotiation_agent_process_id character varying CONSTRAINT negotiation_agent_messages_negotiation_agent_process_i_not_null NOT NULL,
    created_at timestamp with time zone NOT NULL,
    direction character varying NOT NULL,
    protocol character varying NOT NULL,
    message_type character varying NOT NULL,
    state_transition_from character varying NOT NULL,
    state_transition_to character varying NOT NULL,
    payload jsonb NOT NULL
);


ALTER TABLE public.negotiation_agent_messages OWNER TO eunomia_agent;

--
-- Name: negotiation_agent_offers; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.negotiation_agent_offers (
    id character varying NOT NULL,
    negotiation_agent_process_id character varying NOT NULL,
    negotiation_agent_message_id character varying NOT NULL,
    offer_id character varying NOT NULL,
    offer_content jsonb NOT NULL,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE public.negotiation_agent_offers OWNER TO eunomia_agent;

--
-- Name: negotiation_agent_process; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.negotiation_agent_process (
    id character varying NOT NULL,
    state character varying NOT NULL,
    state_attribute character varying,
    associated_agent_peer character varying NOT NULL,
    protocol character varying NOT NULL,
    callback_address character varying,
    role character varying NOT NULL,
    properties jsonb NOT NULL,
    error_details jsonb,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public.negotiation_agent_process OWNER TO eunomia_agent;

--
-- Name: notifications; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.notifications (
    id character varying NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    category character varying NOT NULL,
    subcategory character varying NOT NULL,
    message_type character varying NOT NULL,
    message_content json NOT NULL,
    message_operation character varying NOT NULL,
    status character varying NOT NULL,
    subscription_id character varying NOT NULL
);


ALTER TABLE public.notifications OWNER TO eunomia_agent;

--
-- Name: participants; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.participants (
    participant_id character varying NOT NULL,
    participant_nick character varying NOT NULL,
    participant_type character varying(32) NOT NULL,
    base_url character varying NOT NULL,
    token character varying,
    saved_at timestamp with time zone NOT NULL,
    last_interaction timestamp with time zone NOT NULL,
    extra_fields jsonb NOT NULL,
    is_me boolean NOT NULL
);


ALTER TABLE public.participants OWNER TO eunomia_agent;

--
-- Name: policy_templates; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.policy_templates (
    id character varying NOT NULL,
    version character varying NOT NULL,
    date timestamp with time zone NOT NULL,
    author character varying NOT NULL,
    title jsonb,
    description jsonb,
    content jsonb NOT NULL,
    parameters jsonb NOT NULL
);


ALTER TABLE public.policy_templates OWNER TO eunomia_agent;

--
-- Name: recv_grants; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.recv_grants (
    id character varying NOT NULL,
    participant_nick character varying NOT NULL,
    kind character varying NOT NULL,
    token character varying,
    vc_type_config jsonb,
    status character varying NOT NULL,
    created_at timestamp with time zone NOT NULL,
    ended_at timestamp with time zone
);


ALTER TABLE public.recv_grants OWNER TO eunomia_agent;

--
-- Name: recv_interactions; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.recv_interactions (
    id character varying NOT NULL,
    start jsonb NOT NULL,
    method character varying(32) NOT NULL,
    callback_uri character varying NOT NULL,
    key_source jsonb NOT NULL,
    client_nonce character varying NOT NULL,
    hash_method character varying(32) NOT NULL,
    hints character varying,
    continue_endpoint character varying NOT NULL,
    continue_id character varying NOT NULL,
    continue_token character varying NOT NULL,
    continue_wait bigint,
    as_nonce character varying NOT NULL,
    interact_ref character varying NOT NULL,
    hash character varying NOT NULL
);


ALTER TABLE public.recv_interactions OWNER TO eunomia_agent;

--
-- Name: recv_verification; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.recv_verification (
    id character varying NOT NULL,
    state character varying NOT NULL,
    nonce character varying NOT NULL,
    vc_type jsonb NOT NULL,
    audience character varying NOT NULL,
    holder character varying,
    vpt character varying,
    vcs character varying[] NOT NULL,
    status character varying(32) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    ended_at timestamp with time zone
);


ALTER TABLE public.recv_verification OWNER TO eunomia_agent;

--
-- Name: resources_reqs; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.resources_reqs (
    id character varying NOT NULL,
    type character varying(32) NOT NULL,
    actions jsonb NOT NULL,
    locations character varying[],
    datatypes character varying[],
    identifier character varying,
    privileges character varying[],
    label character varying,
    flags jsonb
);


ALTER TABLE public.resources_reqs OWNER TO eunomia_agent;

--
-- Name: seaql_ds_agent_migrations; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.seaql_ds_agent_migrations (
    version character varying NOT NULL,
    applied_at bigint NOT NULL
);


ALTER TABLE public.seaql_ds_agent_migrations OWNER TO eunomia_agent;

--
-- Name: seaql_fafnir_wallet_migrations; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.seaql_fafnir_wallet_migrations (
    version character varying NOT NULL,
    applied_at bigint NOT NULL
);


ALTER TABLE public.seaql_fafnir_wallet_migrations OWNER TO eunomia_agent;

--
-- Name: sent_grants; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.sent_grants (
    id character varying NOT NULL,
    participant_id character varying NOT NULL,
    participant_nick character varying NOT NULL,
    grant_endpoint character varying NOT NULL,
    kind character varying(32) NOT NULL,
    status character varying(32) NOT NULL,
    token character varying,
    vc_type_config jsonb,
    vc_uri character varying,
    as_assigned_id character varying,
    auto boolean NOT NULL,
    created_at timestamp with time zone NOT NULL,
    ended_at timestamp with time zone
);


ALTER TABLE public.sent_grants OWNER TO eunomia_agent;

--
-- Name: sent_interactions; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.sent_interactions (
    id character varying NOT NULL,
    start jsonb NOT NULL,
    method character varying(32) NOT NULL,
    callback_uri character varying NOT NULL,
    client_nonce character varying NOT NULL,
    hash_method character varying(32) NOT NULL,
    hints character varying,
    continue_endpoint character varying,
    continue_token character varying,
    continue_wait bigint,
    as_nonce character varying,
    oidc_vp_uri character varying,
    interact_ref character varying,
    hash character varying
);


ALTER TABLE public.sent_interactions OWNER TO eunomia_agent;

--
-- Name: sent_verifications; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.sent_verifications (
    id character varying NOT NULL,
    uri character varying NOT NULL,
    scheme character varying NOT NULL,
    response_type character varying NOT NULL,
    client_id character varying NOT NULL,
    response_mode character varying NOT NULL,
    pd_uri character varying NOT NULL,
    client_id_scheme character varying NOT NULL,
    nonce character varying NOT NULL,
    response_uri character varying NOT NULL,
    status character varying(32) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    ended_at timestamp with time zone
);


ALTER TABLE public.sent_verifications OWNER TO eunomia_agent;

--
-- Name: subscriptions; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.subscriptions (
    id character varying NOT NULL,
    callback_address character varying NOT NULL,
    transfer_process boolean DEFAULT false,
    contract_negotiation_process boolean DEFAULT false,
    catalog boolean DEFAULT false,
    data_plane boolean DEFAULT false,
    active boolean DEFAULT true,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone,
    expiration_time timestamp without time zone
);


ALTER TABLE public.subscriptions OWNER TO eunomia_agent;

--
-- Name: transfer_agent_identifiers; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.transfer_agent_identifiers (
    id character varying NOT NULL,
    transfer_agent_process_id character varying NOT NULL,
    id_key character varying NOT NULL,
    id_value character varying
);


ALTER TABLE public.transfer_agent_identifiers OWNER TO eunomia_agent;

--
-- Name: transfer_agent_messages; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.transfer_agent_messages (
    id character varying NOT NULL,
    transfer_agent_process_id character varying NOT NULL,
    created_at timestamp with time zone NOT NULL,
    direction character varying NOT NULL,
    protocol character varying NOT NULL,
    message_type character varying NOT NULL,
    state_transition_from character varying NOT NULL,
    state_transition_to character varying NOT NULL,
    payload jsonb
);


ALTER TABLE public.transfer_agent_messages OWNER TO eunomia_agent;

--
-- Name: transfer_agent_process; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.transfer_agent_process (
    id character varying NOT NULL,
    state character varying NOT NULL,
    state_attribute character varying,
    associated_agent_peer character varying NOT NULL,
    protocol character varying NOT NULL,
    connector_instance_id character varying NOT NULL,
    transfer_direction character varying NOT NULL,
    agreement_id character varying NOT NULL,
    callback_address character varying,
    role character varying NOT NULL,
    properties jsonb NOT NULL,
    error_details jsonb,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public.transfer_agent_process OWNER TO eunomia_agent;

--
-- Name: transfer_events; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.transfer_events (
    id character varying NOT NULL,
    transfer_id character varying NOT NULL,
    level character varying NOT NULL,
    component character varying NOT NULL,
    message text NOT NULL,
    data jsonb,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE public.transfer_events OWNER TO eunomia_agent;

--
-- Name: vcs; Type: TABLE; Schema: public; Owner: eunomia_agent
--

CREATE TABLE public.vcs (
    id character varying NOT NULL,
    vc_body jsonb NOT NULL,
    vc_type jsonb NOT NULL,
    vc_format character varying(32) NOT NULL,
    holder_did character varying NOT NULL,
    issuer_did character varying NOT NULL,
    parsed_document jsonb NOT NULL,
    valid_until timestamp with time zone,
    added_on timestamp with time zone NOT NULL
);


ALTER TABLE public.vcs OWNER TO eunomia_agent;

--
-- Data for Name: catalog_catalogs; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.catalog_catalogs (id, foaf_home_page, dct_conforms_to, dct_creator, dct_identifier, dct_issued, dct_modified, dct_title, dspace_participant_id, dspace_main_catalog) FROM stdin;
urn:catalog:7af7b59e-9249-413a-bec3-6f9df58c992f	\N	\N	\N	urn:catalog:7af7b59e-9249-413a-bec3-6f9df58c992f	2026-11-30 13:28:11.061218+00	\N	\N	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ	t
\.


--
-- Data for Name: catalog_data_services; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.catalog_data_services (id, dcat_endpoint_description, dcat_endpoint_url, dct_conforms_to, dct_creator, dct_identifier, dct_issued, dct_modified, dct_title, dct_description, catalog_id, dspace_main_data_service) FROM stdin;
urn:data-service:e1c37a09-503e-4dac-b8f8-5ba929f21836	\N	http://172.22.0.5:30603/dsp/current	\N	\N	urn:data-service:e1c37a09-503e-4dac-b8f8-5ba929f21836	2026-11-30 13:28:11.075318+00	\N	\N	\N	urn:catalog:7af7b59e-9249-413a-bec3-6f9df58c992f	t
\.


--
-- Data for Name: catalog_datasets; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.catalog_datasets (id, dct_conforms_to, dct_creator, dct_identifier, dct_issued, dct_modified, dct_title, dct_description, catalog_id) FROM stdin;
\.


--
-- Data for Name: catalog_distributions; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.catalog_distributions (id, dct_issued, dct_modified, dct_title, dct_description, dct_format, dcat_access_service, dataset_id) FROM stdin;
\.


--
-- Data for Name: catalog_odrl_offers; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.catalog_odrl_offers (id, odrl_offer, entity, entity_type, created_at, source_template_id, source_template_version, instantiation_parameters, description) FROM stdin;
\.


--
-- Data for Name: connector_distro_relations; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.connector_distro_relations (distribution_id, connector_instance_id) FROM stdin;
\.


--
-- Data for Name: connector_instances; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.connector_instances (id, template_name, template_version, distribution_id, created_at, metadata, configuration_parameters, authentication, interaction) FROM stdin;
\.


--
-- Data for Name: connector_templates; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.connector_templates (name, version, author, created_at, spec) FROM stdin;
\.


--
-- Data for Name: dataplane_fields; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.dataplane_fields (id, key, value, dataplane_process_id) FROM stdin;
\.


--
-- Data for Name: dataplane_transfer_logs; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.dataplane_transfer_logs (id, dataplane_process_id, previous_state, new_state, trigger, reason, created_at) FROM stdin;
urn:dataplane-process-log:53f67b90-cd81-486a-973b-ac32e103040b	urn:dataplane-transfer:29766bf6-3438-4899-800b-b95dd8d060c7	\N	INIT	Creation	\N	2026-11-30 13:28:24.225496+00
urn:dataplane-process-log:d0cf2176-b887-41d6-948f-5eb9569ef112	urn:dataplane-transfer:29766bf6-3438-4899-800b-b95dd8d060c7	INIT	CONFIGURING	Update	\N	2026-11-30 13:28:24.46958+00
urn:dataplane-process-log:edc171ca-346a-4eeb-9a90-197878dbe9e9	urn:dataplane-transfer:29766bf6-3438-4899-800b-b95dd8d060c7	CONFIGURING	AUTH	Update	\N	2026-11-30 13:28:24.473263+00
urn:dataplane-process-log:a6d74806-ec9d-4761-a625-ba74fe5d6fc0	urn:dataplane-transfer:29766bf6-3438-4899-800b-b95dd8d060c7	AUTH	READY	Update	\N	2026-11-30 13:28:24.476293+00
urn:dataplane-process-log:51bc43a5-4714-4c19-8961-2424322442e3	urn:dataplane-transfer:29766bf6-3438-4899-800b-b95dd8d060c7	READY	STARTED	Update	\N	2026-11-30 13:28:24.479223+00
urn:dataplane-process-log:701d9810-5e71-4a51-9a36-4c752d91f3d2	urn:dataplane-transfer:29766bf6-3438-4899-800b-b95dd8d060c7	STARTED	STOPPED	Update	\N	2026-11-30 13:28:24.543964+00
urn:dataplane-process-log:9e77c637-e4e8-44ab-abc0-2f3747e93e27	urn:dataplane-transfer:29766bf6-3438-4899-800b-b95dd8d060c7	STOPPED	STARTED	Update	\N	2026-11-30 13:28:24.584201+00
urn:dataplane-process-log:59b8a952-cdd5-4110-b5c3-1c5863d1019e	urn:dataplane-transfer:29766bf6-3438-4899-800b-b95dd8d060c7	STARTED	STOPPED	Update	\N	2026-11-30 13:28:24.604384+00
urn:dataplane-process-log:3c3eff75-2810-4d7b-b78e-b895a4905e7a	urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356	\N	INIT	Creation	\N	2026-11-30 13:28:24.622318+00
urn:dataplane-process-log:73eadbcb-ce33-43bb-ad58-432fb21935b1	urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356	INIT	CONFIGURING	Update	\N	2026-11-30 13:28:24.626451+00
urn:dataplane-process-log:2eebe4a2-f630-4801-93a1-ff67c13c8464	urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356	CONFIGURING	AUTH	Update	\N	2026-11-30 13:28:24.629627+00
urn:dataplane-process-log:38013ba6-7cf1-415b-a5c1-085f0ed8d4f2	urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356	AUTH	READY	Update	\N	2026-11-30 13:28:24.632563+00
urn:dataplane-process-log:58da33c8-7d54-4098-aa7d-6dd81fd0e384	urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356	READY	SUBSCRIBING	Update	\N	2026-11-30 13:28:24.76831+00
urn:dataplane-process-log:2c10d647-5844-4194-a49c-5ea060ad4b32	urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356	SUBSCRIBING	STARTED	Update	\N	2026-11-30 13:28:24.77168+00
urn:dataplane-process-log:f92970cf-5d11-47e8-9756-76c935d93bbc	urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356	STARTED	UNSUBSCRIBING	Update	\N	2026-11-30 13:28:24.875955+00
urn:dataplane-process-log:2581fb6b-9155-4ed1-a61e-f616ba382675	urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356	UNSUBSCRIBING	STOPPED	Update	\N	2026-11-30 13:28:24.884166+00
\.


--
-- Data for Name: dataplane_transfers; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.dataplane_transfers (id, transfer_process_id, role, interaction_mode, state, connector_instance_id, ingress_config, egress_config, flow_control, created_at, updated_at) FROM stdin;
urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356	urn:transfer-process:23e2ce69-3fcb-469c-a8d4-87f3d27afe80	Consumer	Push	STOPPED	\N	{"HttpListener": {"path": "/dataplane/proxy/urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356", "token": null, "token_type": null}}	{"HttpProxy": {"path": "http://host.docker.internal:1290/events", "token": null, "token_type": null}}	{"auth": {"type": "NO_AUTH"}, "subscription": null, "unsubscription": null}	2026-11-30 13:28:24.621102+00	2026-11-30 13:28:24.882957+00
urn:dataplane-transfer:29766bf6-3438-4899-800b-b95dd8d060c7	urn:transfer-process:c3514ba8-6eef-4169-b55d-a5c7af91c086	Consumer	Pull	STOPPED	\N	{"HttpListener": {"path": "/dataplane/proxy/urn:dataplane-transfer:29766bf6-3438-4899-800b-b95dd8d060c7", "token": null, "token_type": null}}	{"HttpProxy": {"path": "http://172.22.0.2:30602/dataplane/proxy/urn:dataplane-transfer:369231b9-a395-4d17-b22d-1d729d63ad28", "token": null, "token_type": null}}	{"auth": {"type": "NO_AUTH"}, "subscription": null, "unsubscription": null}	2026-11-30 13:28:24.221597+00	2026-11-30 13:28:24.602547+00
\.


--
-- Data for Name: dids; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.dids (id, did, alias, "default", type, keys, default_key, did_document, service) FROM stdin;
c033685f-c2de-48aa-88e6-2895affeaa76	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ	base	t	jwk	[{"fragment": "0", "internal": "private_key.json.example"}]	{"fragment": "0", "internal": "private_key.json.example"}	{"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ", "service": [{"type": "AuthorizationServer", "serviceEndpoint": "http://172.22.0.5:30603/api/v1/gate/access"}], "@context": ["https://www.w3.org/ns/did/v1.1"], "verificationMethod": [{"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ#0", "type": "JsonWebKey", "controller": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ", "publicKeyJwk": {"e": "AQAB", "n": "xQ-dl_CnyRKk512Phd_NmR3Wy-qcTDXTfhfZ-c-xBed_j49b7nfpq5d1q5wujz0dfl3tsYnRy_ASfYmfXzgsXURCQJR81pKcc_Agz3GqjK0DMsz5gWB17ZfmNUhmxsSpSc64ZsPlTLsJSCkrlQOAkoq3hWphZMUyzZ8pDaXBgQOlRTt1c6HT6Ywh_PAbXFxbEEb4Q6q2rk1MbyOApouet-4RVZp9zkzHf-JuzjMUO7WJIuXJUjAbiMIHQQ0Icxov1ARXz8b0VGmdq2ABxBNudbZNiRWP8rdf5qhzvx3bvJH4xCOX-UIJnVWtqsazKjFKMkUH3qLY1XZkdd1SaOxp2Q", "kty": "RSA"}}]}	[{"type": "AuthorizationServer", "serviceEndpoint": "http://172.22.0.5:30603/api/v1/gate/access"}]
\.


--
-- Data for Name: keys; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.keys (id, alias, kty, crv, created_at) FROM stdin;
private_key.json.example	base	RSA	\N	2026-11-30 13:28:10.703068+00
\.


--
-- Data for Name: keystore_parameters; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.keystore_parameters (key, value, version, description, created_at, updated_at, created_by, updated_by, deleted_at) FROM stdin;
\.


--
-- Data for Name: keystore_secrets; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.keystore_secrets (key, value, version, description, created_at, updated_at, created_by, updated_by, deleted_at) FROM stdin;
\.


--
-- Data for Name: negotiation_agent_agreements; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.negotiation_agent_agreements (id, negotiation_agent_process_id, negotiation_agent_message_id, consumer_participant_id, provider_participant_id, agreement_content, target, state, created_at, updated_at) FROM stdin;
urn:agreement:7bb454a7-54ca-4451-9d84-ee578895cb52	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	urn:negotiation-message:4b7667e0-5a61-4aa3-9c3c-d1e87629cf43	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyMzZqWm1mUnRzVFFXa1BpV1ozUEJqUnlRVFlOazQ1a2NoMW5PZFJJYVQ5ejZtZ3ZBVVhUOE85a2E3TkNQMzFhUkZnVG5vb0JTUGhhcEJHQ2JtbTloVHZuWk9WaUlJYTVITGlGWEVBcVA0ZWFoUE1CVG9LcWFpMlRCLWVNdHZ2SFVFS3FoTmRsM0JrUm5fMnZqR01ycUN1QXJnTzl2OFdLRWZkUXpCc2FsSGtsaDczYWVyVEQ1S0VvWlRuLUJSNWl5YlVmMGJEcTFSUl9GMUhzTjhVOHBJcklyOXlqSXFzTGwtbF9OQlJZQjYxT0FPWUp1ZUZuWXRuWGJobF9qbTQyZkVuekdRQnF5aXVlTDNWQmZkVHdEdENwd0U5ODMyVkFxYlIyMlYyS0VHS2Uyc2liWEprUkRZTVBLN2lnQkxUeGU2cDlyOXdFYTRqZkNFc2ppakI1dncifQ	{"@id": "urn:agreement:7bb454a7-54ca-4451-9d84-ee578895cb52", "@type": "Agreement", "target": "urn:dataset:8c6bd80e-069f-46c8-8c4e-ce2cbc61978a", "assignee": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ", "assigner": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyMzZqWm1mUnRzVFFXa1BpV1ozUEJqUnlRVFlOazQ1a2NoMW5PZFJJYVQ5ejZtZ3ZBVVhUOE85a2E3TkNQMzFhUkZnVG5vb0JTUGhhcEJHQ2JtbTloVHZuWk9WaUlJYTVITGlGWEVBcVA0ZWFoUE1CVG9LcWFpMlRCLWVNdHZ2SFVFS3FoTmRsM0JrUm5fMnZqR01ycUN1QXJnTzl2OFdLRWZkUXpCc2FsSGtsaDczYWVyVEQ1S0VvWlRuLUJSNWl5YlVmMGJEcTFSUl9GMUhzTjhVOHBJcklyOXlqSXFzTGwtbF9OQlJZQjYxT0FPWUp1ZUZuWXRuWGJobF9qbTQyZkVuekdRQnF5aXVlTDNWQmZkVHdEdENwd0U5ODMyVkFxYlIyMlYyS0VHS2Uyc2liWEprUkRZTVBLN2lnQkxUeGU2cDlyOXdFYTRqZkNFc2ppakI1dncifQ", "timestamp": "1796045304", "obligation": [], "permission": [{"action": "read", "constraint": [{"operator": "gteq", "leftOperand": "dateTime", "rightOperand": "2026-01-01T00:00:00Z"}, {"operator": "lteq", "leftOperand": "dateTime", "rightOperand": "2028-12-31T23:59:59Z"}, {"operator": "isA", "leftOperand": "purpose", "rightOperand": "research"}, {"operator": "lteq", "leftOperand": "count", "rightOperand": "10000"}]}], "prohibition": [{"action": "distribute", "constraint": []}, {"action": "reproduce", "constraint": []}]}	urn:dataset:8c6bd80e-069f-46c8-8c4e-ce2cbc61978a	ACTIVE	2026-11-30 13:28:24.089274+00	2026-11-30 13:28:24.20298+00
\.


--
-- Data for Name: negotiation_agent_identifiers; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.negotiation_agent_identifiers (id, negotiation_agent_process_id, id_key, id_value) FROM stdin;
urn:negotiation-process-identifier:b953669d-1680-4a24-bed3-c4bbff2bf584	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	consumerPid	urn:consumer-pid:60e0f56f-e944-40c0-b3c2-e0042de8ff45
urn:negotiation-process-identifier:c0184e7b-b84e-4072-a1c0-542b7e01aca5	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	providerPid	urn:provider-pid:1a32da0a-9b34-46e5-984e-1ee4e5e6b545
\.


--
-- Data for Name: negotiation_agent_messages; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.negotiation_agent_messages (id, negotiation_agent_process_id, created_at, direction, protocol, message_type, state_transition_from, state_transition_to, payload) FROM stdin;
urn:negotiation-message:9b0e58de-b431-4e3a-928b-63137aa3aa75	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	2026-11-30 13:28:23.867486+00	OUTBOUND	DSP	ContractRequestMessage	-	REQUESTED	{"@type": "ContractRequestMessage", "offer": {"@id": "urn:odrl-policy:8c19cdb9-4a9c-4078-8059-8cfc986fc9f9", "@type": "Offer", "target": "urn:dataset:8c6bd80e-069f-46c8-8c4e-ce2cbc61978a", "obligation": [], "permission": [{"action": "read", "constraint": [{"operator": "gteq", "leftOperand": "dateTime", "rightOperand": "2026-01-01T00:00:00Z"}, {"operator": "lteq", "leftOperand": "dateTime", "rightOperand": "2028-12-31T23:59:59Z"}, {"operator": "isA", "leftOperand": "purpose", "rightOperand": "research"}, {"operator": "lteq", "leftOperand": "count", "rightOperand": "10000"}]}], "prohibition": [{"action": "distribute", "constraint": []}, {"action": "reproduce", "constraint": []}]}, "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "callbackAddress": "http://172.22.0.5:30603/dsp/current", "providerAddress": "http://172.22.0.2:30602/dsp/current", "associatedAgentPeer": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyMzZqWm1mUnRzVFFXa1BpV1ozUEJqUnlRVFlOazQ1a2NoMW5PZFJJYVQ5ejZtZ3ZBVVhUOE85a2E3TkNQMzFhUkZnVG5vb0JTUGhhcEJHQ2JtbTloVHZuWk9WaUlJYTVITGlGWEVBcVA0ZWFoUE1CVG9LcWFpMlRCLWVNdHZ2SFVFS3FoTmRsM0JrUm5fMnZqR01ycUN1QXJnTzl2OFdLRWZkUXpCc2FsSGtsaDczYWVyVEQ1S0VvWlRuLUJSNWl5YlVmMGJEcTFSUl9GMUhzTjhVOHBJcklyOXlqSXFzTGwtbF9OQlJZQjYxT0FPWUp1ZUZuWXRuWGJobF9qbTQyZkVuekdRQnF5aXVlTDNWQmZkVHdEdENwd0U5ODMyVkFxYlIyMlYyS0VHS2Uyc2liWEprUkRZTVBLN2lnQkxUeGU2cDlyOXdFYTRqZkNFc2ppakI1dncifQ"}
urn:negotiation-message:c90ea72f-8c1f-432f-9b0f-ae4aa2b855c9	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	2026-11-30 13:28:23.908765+00	INBOUND	DSP	ContractOfferMessage	REQUESTED	OFFERED	{"@type": "ContractOfferMessage", "offer": {"@id": "urn:odrl-policy:8c19cdb9-4a9c-4078-8059-8cfc986fc9f9", "@type": "Offer", "target": "urn:dataset:8c6bd80e-069f-46c8-8c4e-ce2cbc61978a", "obligation": [], "permission": [{"action": "read", "constraint": [{"operator": "gteq", "leftOperand": "dateTime", "rightOperand": "2026-01-01T00:00:00Z"}, {"operator": "lteq", "leftOperand": "dateTime", "rightOperand": "2028-12-31T23:59:59Z"}, {"operator": "isA", "leftOperand": "purpose", "rightOperand": "research"}, {"operator": "lteq", "leftOperand": "count", "rightOperand": "10000"}]}], "prohibition": [{"action": "distribute", "constraint": []}, {"action": "reproduce", "constraint": []}]}, "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:60e0f56f-e944-40c0-b3c2-e0042de8ff45", "providerPid": "urn:provider-pid:1a32da0a-9b34-46e5-984e-1ee4e5e6b545"}
urn:negotiation-message:70b808c9-cdc5-42d5-b198-790e2eb564db	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	2026-11-30 13:28:23.954204+00	OUTBOUND	DSP	ContractRequestMessage	OFFERED	REQUESTED	{"@type": "ContractRequestMessage", "offer": {"@id": "urn:odrl-policy:8c19cdb9-4a9c-4078-8059-8cfc986fc9f9", "@type": "Offer", "target": "urn:dataset:8c6bd80e-069f-46c8-8c4e-ce2cbc61978a", "obligation": [], "permission": [{"action": "read", "constraint": [{"operator": "gteq", "leftOperand": "dateTime", "rightOperand": "2026-01-01T00:00:00Z"}, {"operator": "lteq", "leftOperand": "dateTime", "rightOperand": "2028-12-31T23:59:59Z"}, {"operator": "isA", "leftOperand": "purpose", "rightOperand": "research"}, {"operator": "lteq", "leftOperand": "count", "rightOperand": "10000"}]}], "prohibition": [{"action": "distribute", "constraint": []}, {"action": "reproduce", "constraint": []}]}, "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:60e0f56f-e944-40c0-b3c2-e0042de8ff45", "providerPid": "urn:provider-pid:1a32da0a-9b34-46e5-984e-1ee4e5e6b545"}
urn:negotiation-message:507b061d-a534-41cc-ad83-3beb92f090e2	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	2026-11-30 13:28:23.98585+00	INBOUND	DSP	ContractOfferMessage	REQUESTED	OFFERED	{"@type": "ContractOfferMessage", "offer": {"@id": "urn:odrl-policy:8c19cdb9-4a9c-4078-8059-8cfc986fc9f9", "@type": "Offer", "target": "urn:dataset:8c6bd80e-069f-46c8-8c4e-ce2cbc61978a", "obligation": [], "permission": [{"action": "read", "constraint": [{"operator": "gteq", "leftOperand": "dateTime", "rightOperand": "2026-01-01T00:00:00Z"}, {"operator": "lteq", "leftOperand": "dateTime", "rightOperand": "2028-12-31T23:59:59Z"}, {"operator": "isA", "leftOperand": "purpose", "rightOperand": "research"}, {"operator": "lteq", "leftOperand": "count", "rightOperand": "10000"}]}], "prohibition": [{"action": "distribute", "constraint": []}, {"action": "reproduce", "constraint": []}]}, "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:60e0f56f-e944-40c0-b3c2-e0042de8ff45", "providerPid": "urn:provider-pid:1a32da0a-9b34-46e5-984e-1ee4e5e6b545"}
urn:negotiation-message:3f1560ff-d77e-4fe5-a875-8b31c3aa58b8	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	2026-11-30 13:28:24.037181+00	OUTBOUND	DSP	ContractNegotiationEventMessage	OFFERED	ACCEPTED	{"@type": "ContractNegotiationEventMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:60e0f56f-e944-40c0-b3c2-e0042de8ff45", "providerPid": "urn:provider-pid:1a32da0a-9b34-46e5-984e-1ee4e5e6b545"}
urn:negotiation-message:4b7667e0-5a61-4aa3-9c3c-d1e87629cf43	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	2026-11-30 13:28:24.08676+00	INBOUND	DSP	ContractAgreementMessage	ACCEPTED	AGREED	{"@type": "ContractAgreementMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "agreement": {"@id": "urn:agreement:7bb454a7-54ca-4451-9d84-ee578895cb52", "@type": "Agreement", "target": "urn:dataset:8c6bd80e-069f-46c8-8c4e-ce2cbc61978a", "assignee": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ", "assigner": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyMzZqWm1mUnRzVFFXa1BpV1ozUEJqUnlRVFlOazQ1a2NoMW5PZFJJYVQ5ejZtZ3ZBVVhUOE85a2E3TkNQMzFhUkZnVG5vb0JTUGhhcEJHQ2JtbTloVHZuWk9WaUlJYTVITGlGWEVBcVA0ZWFoUE1CVG9LcWFpMlRCLWVNdHZ2SFVFS3FoTmRsM0JrUm5fMnZqR01ycUN1QXJnTzl2OFdLRWZkUXpCc2FsSGtsaDczYWVyVEQ1S0VvWlRuLUJSNWl5YlVmMGJEcTFSUl9GMUhzTjhVOHBJcklyOXlqSXFzTGwtbF9OQlJZQjYxT0FPWUp1ZUZuWXRuWGJobF9qbTQyZkVuekdRQnF5aXVlTDNWQmZkVHdEdENwd0U5ODMyVkFxYlIyMlYyS0VHS2Uyc2liWEprUkRZTVBLN2lnQkxUeGU2cDlyOXdFYTRqZkNFc2ppakI1dncifQ", "timestamp": "1796045304", "obligation": [], "permission": [{"action": "read", "constraint": [{"operator": "gteq", "leftOperand": "dateTime", "rightOperand": "2026-01-01T00:00:00Z"}, {"operator": "lteq", "leftOperand": "dateTime", "rightOperand": "2028-12-31T23:59:59Z"}, {"operator": "isA", "leftOperand": "purpose", "rightOperand": "research"}, {"operator": "lteq", "leftOperand": "count", "rightOperand": "10000"}]}], "prohibition": [{"action": "distribute", "constraint": []}, {"action": "reproduce", "constraint": []}]}, "consumerPid": "urn:consumer-pid:60e0f56f-e944-40c0-b3c2-e0042de8ff45", "providerPid": "urn:provider-pid:1a32da0a-9b34-46e5-984e-1ee4e5e6b545"}
urn:negotiation-message:485bedca-3069-4551-89ba-5826e2c80f31	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	2026-11-30 13:28:24.161692+00	OUTBOUND	DSP	ContractAgreementVerificationMessage	AGREED	VERIFIED	{"@type": "ContractAgreementVerificationMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:60e0f56f-e944-40c0-b3c2-e0042de8ff45", "providerPid": "urn:provider-pid:1a32da0a-9b34-46e5-984e-1ee4e5e6b545"}
urn:negotiation-message:6794f1b9-e403-423e-bf0c-29e9bf0b9877	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	2026-11-30 13:28:24.193521+00	INBOUND	DSP	ContractNegotiationEventMessage	VERIFIED	FINALIZED	{"@type": "ContractNegotiationEventMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "eventType": "FINALIZED", "consumerPid": "urn:consumer-pid:60e0f56f-e944-40c0-b3c2-e0042de8ff45", "providerPid": "urn:provider-pid:1a32da0a-9b34-46e5-984e-1ee4e5e6b545"}
\.


--
-- Data for Name: negotiation_agent_offers; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.negotiation_agent_offers (id, negotiation_agent_process_id, negotiation_agent_message_id, offer_id, offer_content, created_at) FROM stdin;
urn:offer:f4252a6f-8973-445b-86d1-e9084a782a4b	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	urn:negotiation-message:9b0e58de-b431-4e3a-928b-63137aa3aa75	urn:odrl-policy:8c19cdb9-4a9c-4078-8059-8cfc986fc9f9	{"@id": "urn:odrl-policy:8c19cdb9-4a9c-4078-8059-8cfc986fc9f9", "@type": "Offer", "target": "urn:dataset:8c6bd80e-069f-46c8-8c4e-ce2cbc61978a", "obligation": [], "permission": [{"action": "read", "constraint": [{"operator": "gteq", "leftOperand": "dateTime", "rightOperand": "2026-01-01T00:00:00Z"}, {"operator": "lteq", "leftOperand": "dateTime", "rightOperand": "2028-12-31T23:59:59Z"}, {"operator": "isA", "leftOperand": "purpose", "rightOperand": "research"}, {"operator": "lteq", "leftOperand": "count", "rightOperand": "10000"}]}], "prohibition": [{"action": "distribute", "constraint": []}, {"action": "reproduce", "constraint": []}]}	2026-11-30 13:28:23.868786+00
urn:offer:71935196-bb31-4f71-88f3-20c891af7328	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	urn:negotiation-message:c90ea72f-8c1f-432f-9b0f-ae4aa2b855c9	urn:odrl-policy:8c19cdb9-4a9c-4078-8059-8cfc986fc9f9	{"@id": "urn:odrl-policy:8c19cdb9-4a9c-4078-8059-8cfc986fc9f9", "@type": "Offer", "target": "urn:dataset:8c6bd80e-069f-46c8-8c4e-ce2cbc61978a", "obligation": [], "permission": [{"action": "read", "constraint": [{"operator": "gteq", "leftOperand": "dateTime", "rightOperand": "2026-01-01T00:00:00Z"}, {"operator": "lteq", "leftOperand": "dateTime", "rightOperand": "2028-12-31T23:59:59Z"}, {"operator": "isA", "leftOperand": "purpose", "rightOperand": "research"}, {"operator": "lteq", "leftOperand": "count", "rightOperand": "10000"}]}], "prohibition": [{"action": "distribute", "constraint": []}, {"action": "reproduce", "constraint": []}]}	2026-11-30 13:28:23.910056+00
urn:offer:7de69b9b-3f2e-4140-a365-9822937c579f	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	urn:negotiation-message:70b808c9-cdc5-42d5-b198-790e2eb564db	urn:odrl-policy:8c19cdb9-4a9c-4078-8059-8cfc986fc9f9	{"@id": "urn:odrl-policy:8c19cdb9-4a9c-4078-8059-8cfc986fc9f9", "@type": "Offer", "target": "urn:dataset:8c6bd80e-069f-46c8-8c4e-ce2cbc61978a", "obligation": [], "permission": [{"action": "read", "constraint": [{"operator": "gteq", "leftOperand": "dateTime", "rightOperand": "2026-01-01T00:00:00Z"}, {"operator": "lteq", "leftOperand": "dateTime", "rightOperand": "2028-12-31T23:59:59Z"}, {"operator": "isA", "leftOperand": "purpose", "rightOperand": "research"}, {"operator": "lteq", "leftOperand": "count", "rightOperand": "10000"}]}], "prohibition": [{"action": "distribute", "constraint": []}, {"action": "reproduce", "constraint": []}]}	2026-11-30 13:28:23.958041+00
urn:offer:50b1d8fa-551b-46bf-8ff3-298e86fa8455	urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	urn:negotiation-message:507b061d-a534-41cc-ad83-3beb92f090e2	urn:odrl-policy:8c19cdb9-4a9c-4078-8059-8cfc986fc9f9	{"@id": "urn:odrl-policy:8c19cdb9-4a9c-4078-8059-8cfc986fc9f9", "@type": "Offer", "target": "urn:dataset:8c6bd80e-069f-46c8-8c4e-ce2cbc61978a", "obligation": [], "permission": [{"action": "read", "constraint": [{"operator": "gteq", "leftOperand": "dateTime", "rightOperand": "2026-01-01T00:00:00Z"}, {"operator": "lteq", "leftOperand": "dateTime", "rightOperand": "2028-12-31T23:59:59Z"}, {"operator": "isA", "leftOperand": "purpose", "rightOperand": "research"}, {"operator": "lteq", "leftOperand": "count", "rightOperand": "10000"}]}], "prohibition": [{"action": "distribute", "constraint": []}, {"action": "reproduce", "constraint": []}]}	2026-11-30 13:28:23.987953+00
\.


--
-- Data for Name: negotiation_agent_process; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.negotiation_agent_process (id, state, state_attribute, associated_agent_peer, protocol, callback_address, role, properties, error_details, created_at, updated_at) FROM stdin;
urn:negotiation-process:434e1cf5-cea5-4911-90ed-3c6423d01ecf	FINALIZED	\N	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyMzZqWm1mUnRzVFFXa1BpV1ozUEJqUnlRVFlOazQ1a2NoMW5PZFJJYVQ5ejZtZ3ZBVVhUOE85a2E3TkNQMzFhUkZnVG5vb0JTUGhhcEJHQ2JtbTloVHZuWk9WaUlJYTVITGlGWEVBcVA0ZWFoUE1CVG9LcWFpMlRCLWVNdHZ2SFVFS3FoTmRsM0JrUm5fMnZqR01ycUN1QXJnTzl2OFdLRWZkUXpCc2FsSGtsaDczYWVyVEQ1S0VvWlRuLUJSNWl5YlVmMGJEcTFSUl9GMUhzTjhVOHBJcklyOXlqSXFzTGwtbF9OQlJZQjYxT0FPWUp1ZUZuWXRuWGJobF9qbTQyZkVuekdRQnF5aXVlTDNWQmZkVHdEdENwd0U5ODMyVkFxYlIyMlYyS0VHS2Uyc2liWEprUkRZTVBLN2lnQkxUeGU2cDlyOXdFYTRqZkNFc2ppakI1dncifQ	DSP	http://172.22.0.2:30602/dsp/current	Consumer	{}	\N	2026-11-30 13:28:23.847159+00	2026-11-30 13:28:24.189642+00
\.


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.notifications (id, "timestamp", category, subcategory, message_type, message_content, message_operation, status, subscription_id) FROM stdin;
\.


--
-- Data for Name: participants; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.participants (participant_id, participant_nick, participant_type, base_url, token, saved_at, last_interaction, extra_fields, is_me) FROM stdin;
did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	authority	Authority	http://host.docker.internal:1600	\N	2026-11-30 13:28:16.018029+00	2026-11-30 13:28:20.496705+00	{}	f
did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyMzZqWm1mUnRzVFFXa1BpV1ozUEJqUnlRVFlOazQ1a2NoMW5PZFJJYVQ5ejZtZ3ZBVVhUOE85a2E3TkNQMzFhUkZnVG5vb0JTUGhhcEJHQ2JtbTloVHZuWk9WaUlJYTVITGlGWEVBcVA0ZWFoUE1CVG9LcWFpMlRCLWVNdHZ2SFVFS3FoTmRsM0JrUm5fMnZqR01ycUN1QXJnTzl2OFdLRWZkUXpCc2FsSGtsaDczYWVyVEQ1S0VvWlRuLUJSNWl5YlVmMGJEcTFSUl9GMUhzTjhVOHBJcklyOXlqSXFzTGwtbF9OQlJZQjYxT0FPWUp1ZUZuWXRuWGJobF9qbTQyZkVuekdRQnF5aXVlTDNWQmZkVHdEdENwd0U5ODMyVkFxYlIyMlYyS0VHS2Uyc2liWEprUkRZTVBLN2lnQkxUeGU2cDlyOXdFYTRqZkNFc2ppakI1dncifQ	bobk8s	Agent	http://172.22.0.2:30602	FCw4bBtEh6La14hMWka3P9ToC6dJugiULHCVSzt6AqI	2026-11-30 13:28:23.537623+00	2026-11-30 13:28:23.537623+00	{}	f
did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ	Myself	Agent	http://172.22.0.2:30603	\N	2026-11-30 13:28:10.714961+00	2026-12-02 11:37:16.320084+00	{}	t
\.


--
-- Data for Name: policy_templates; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.policy_templates (id, version, date, author, title, description, content, parameters) FROM stdin;
policy-1	1.0	2026-11-30 13:28:11.08997+00		"Mi example policy"	"Mi example super policy"	{"permission": [{"action": "use", "constraint": [{"operator": "eq", "leftOperand": "userId", "rightOperand": "$bla"}]}]}	{"$bla": {"ui": {"hidden": false}, "dataType": "string", "restrictions": {}}}
\.


--
-- Data for Name: recv_grants; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.recv_grants (id, participant_nick, kind, token, vc_type_config, status, created_at, ended_at) FROM stdin;
\.


--
-- Data for Name: recv_interactions; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.recv_interactions (id, start, method, callback_uri, key_source, client_nonce, hash_method, hints, continue_endpoint, continue_id, continue_token, continue_wait, as_nonce, interact_ref, hash) FROM stdin;
\.


--
-- Data for Name: recv_verification; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.recv_verification (id, state, nonce, vc_type, audience, holder, vpt, vcs, status, created_at, ended_at) FROM stdin;
\.


--
-- Data for Name: resources_reqs; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.resources_reqs (id, type, actions, locations, datatypes, identifier, privileges, label, flags) FROM stdin;
b80b9bab-924f-400b-bff7-b06f9c1ce94e	api-access	["talk"]	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: seaql_ds_agent_migrations; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.seaql_ds_agent_migrations (version, applied_at) FROM stdin;
m20241111_000001_catalog	1796045284
m20241111_000002_dataset	1796045284
m20241111_000002_distribution	1796045284
m20241111_000004_dataservice	1796045284
m20241111_000005_policy_templates	1796045284
m20241111_000006_policies	1796045284
m20250222_000007_odrl_offer_description	1796045284
m20251111_000001_connector_template	1796045284
m20251111_000002_connector_instance	1796045284
m20251111_000003_connector_distribution_relation	1796045284
m20251118_000001_negotiation_process	1796045284
m20251118_000002_negotiation_messages	1796045285
m20251118_000003_negotiation_process_identifiers	1796045285
m20251118_000004_offers	1796045285
m20251118_000005_agreements	1796045285
m20241123_0000001_subscriptions	1796045285
m20241123_0000002_notifications	1796045285
m20260622_120000_participant	1796045285
m20260622_120001_resource_req	1796045285
m20260622_120010_grant	1796045285
m20260622_120011_interaction	1796045285
m20260622_120012_verification	1796045285
m20260622_120020_grant	1796045285
m20260622_120021_interaction	1796045285
m20260622_120022_verification	1796045285
m20251128_0000001_dataplane_transfers	1796045285
m20251128_0000002_dataplane_fields	1796045285
m20251128_0000003_transfer_events	1796045285
m20251128_000004_dataplane_transfer_logs	1796045285
m20251118_000001_transfer_processes	1796045285
m20251118_000002_transfer_messages	1796045285
m20251118_000003_transfer_process_identifiers	1796045285
m20260519_000001_keystore_parameters	1796045285
m20260519_000002_keystore_secrets	1796045285
\.


--
-- Data for Name: seaql_fafnir_wallet_migrations; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.seaql_fafnir_wallet_migrations (version, applied_at) FROM stdin;
m20260622_120030_did	1796045269
m20260622_120031_key	1796045269
m20260622_120032_vc	1796045269
\.


--
-- Data for Name: sent_grants; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.sent_grants (id, participant_id, participant_nick, grant_endpoint, kind, status, token, vc_type_config, vc_uri, as_assigned_id, auto, created_at, ended_at) FROM stdin;
d07ee51c-4806-460f-b48f-007a93b169b8	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	authority	http://host.docker.internal:1600/api/v1/gate/access	CredentialRequest	Finalized	\N	["DataSpaceParticipant_jwt_vc_json"]	openid-credential-offer://?credential_offer=%7B%22credential_issuer%22%3A%22http%3A%2F%2Fhost.docker.internal%3A1600%22%2C%22credential_configuration_ids%22%3A%5B%22DataSpaceParticipant_jwt_vc_json%22%5D%2C%22grants%22%3A%7B%22urn%3Aietf%3Aparams%3Aoauth%3Agrant-type%3Apre-authorized_code%22%3A%7B%22pre-authorized_code%22%3A%22wqPVbgQP2H2mZZFNPr4wn2x65KWF1hfkjfg6VEZI7tw%22%7D%7D%7D	\N	t	2026-11-30 13:28:15.740203+00	2026-11-30 13:28:16.016518+00
902ffa9d-9c84-44ae-9597-a1854008495f	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	authority	http://host.docker.internal:1600/api/v1/gate/access	CredentialRequest	Finalized	\N	["gx_LabelCredential_jwt_vc_json"]	openid-credential-offer://?credential_offer=%7B%22credential_issuer%22%3A%22http%3A%2F%2Fhost.docker.internal%3A1600%22%2C%22credential_configuration_ids%22%3A%5B%22gx_LabelCredential_jwt_vc_json%22%5D%2C%22grants%22%3A%7B%22urn%3Aietf%3Aparams%3Aoauth%3Agrant-type%3Apre-authorized_code%22%3A%7B%22pre-authorized_code%22%3A%22fXAGBFF3MgxM5Ex3FNWSHJ0mEUtEIWKR4p6JeEz1Ptg%22%7D%7D%7D	174dce42-df02-4420-8008-9a4608bc7c35	t	2026-11-30 13:28:20.343984+00	2026-11-30 13:28:20.495066+00
0fe1c1d9-d217-4557-9944-b99fcef0f6a9	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	authority	http://host.docker.internal:1600/api/v1/gate/access	CredentialRequest	Finalized	\N	["gx_VatId_jwt_vc_json"]	openid-credential-offer://?credential_offer=%7B%22credential_issuer%22%3A%22http%3A%2F%2Fhost.docker.internal%3A1600%22%2C%22credential_configuration_ids%22%3A%5B%22gx_VatId_jwt_vc_json%22%5D%2C%22grants%22%3A%7B%22urn%3Aietf%3Aparams%3Aoauth%3Agrant-type%3Apre-authorized_code%22%3A%7B%22pre-authorized_code%22%3A%22C1gnX6AUHIAcmeHEQ2fNURzTb4uIDWqOF-h4ktRsSN0%22%7D%7D%7D	\N	t	2026-11-30 13:28:18.089065+00	2026-11-30 13:28:18.142537+00
b80b9bab-924f-400b-bff7-b06f9c1ce94e	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyMzZqWm1mUnRzVFFXa1BpV1ozUEJqUnlRVFlOazQ1a2NoMW5PZFJJYVQ5ejZtZ3ZBVVhUOE85a2E3TkNQMzFhUkZnVG5vb0JTUGhhcEJHQ2JtbTloVHZuWk9WaUlJYTVITGlGWEVBcVA0ZWFoUE1CVG9LcWFpMlRCLWVNdHZ2SFVFS3FoTmRsM0JrUm5fMnZqR01ycUN1QXJnTzl2OFdLRWZkUXpCc2FsSGtsaDczYWVyVEQ1S0VvWlRuLUJSNWl5YlVmMGJEcTFSUl9GMUhzTjhVOHBJcklyOXlqSXFzTGwtbF9OQlJZQjYxT0FPWUp1ZUZuWXRuWGJobF9qbTQyZkVuekdRQnF5aXVlTDNWQmZkVHdEdENwd0U5ODMyVkFxYlIyMlYyS0VHS2Uyc2liWEprUkRZTVBLN2lnQkxUeGU2cDlyOXdFYTRqZkNFc2ppakI1dncifQ	bobk8s	http://172.22.0.2:30602/api/v1/gate/access	AccessToken	Approved	FCw4bBtEh6La14hMWka3P9ToC6dJugiULHCVSzt6AqI	\N	\N	b199a579-054b-4cc9-b1fc-944094a15bad	t	2026-11-30 13:28:23.370766+00	\N
\.


--
-- Data for Name: sent_interactions; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.sent_interactions (id, start, method, callback_uri, client_nonce, hash_method, hints, continue_endpoint, continue_token, continue_wait, as_nonce, oidc_vp_uri, interact_ref, hash) FROM stdin;
d07ee51c-4806-460f-b48f-007a93b169b8	[""]	push	http://172.22.0.5:30603/api/v1/vc-request/callback/d07ee51c-4806-460f-b48f-007a93b169b8	jYGe14iJOJ6nVC7bA6EfOX8S4rKsSaOP1v8h	sha-256	\N	\N	\N	\N	\N	\N	\N	\N
0fe1c1d9-d217-4557-9944-b99fcef0f6a9	[""]	push	http://172.22.0.5:30603/api/v1/vc-request/callback/0fe1c1d9-d217-4557-9944-b99fcef0f6a9	X4NOTFTMDrvYQHMKlDmkYjIq3I9eJ5dTKHLL	sha-256	\N	\N	\N	\N	\N	\N	\N	\N
902ffa9d-9c84-44ae-9597-a1854008495f	["oid4vp"]	push	http://172.22.0.5:30603/api/v1/vc-request/callback/902ffa9d-9c84-44ae-9597-a1854008495f	eBh76M4dP29CHNpGnczqzzrrmQ8UJenBi3eX	sha-256	\N	http://host.docker.internal:1600/api/v1/gate/continue/7WaQu9yGnH12	p67Rg6uNgwPwvJ-G8j5utL7c2IzDniPkgRqj42ZGU18	\N	gdiN23ZaKUnJ7kg3vsoBhU09HmhtTSfFw2w0	openid4vp://authorize?response_type=vp_token&client_id=http%3A%2F%2Fhost.docker.internal%3A1600%2Fapi%2Fv1%2Fverifier%2Fverify%2FkygWH1YIgWXp&response_mode=direct_post&presentation_definition_uri=http%3A%2F%2Fhost.docker.internal%3A1600%2Fapi%2Fv1%2Fverifier%2Fpd%2FkygWH1YIgWXp&client_id_scheme=redirect_uri&nonce=TH8hybR1yMwu&response_uri=http%3A%2F%2Fhost.docker.internal%3A1600%2Fapi%2Fv1%2Fverifier%2Fverify%2FkygWH1YIgWXp	0hR9gjbCmSZdgpyu	bo_vwJi6eA_mHZxgbjQgBhvDKgXGQxBq5DLKsr0Keao
b80b9bab-924f-400b-bff7-b06f9c1ce94e	["oid4vp"]	push	http://172.22.0.5:30603/api/v1/peer-connection/callback/b80b9bab-924f-400b-bff7-b06f9c1ce94e	knqn8UlTCKFcaOYM1RuzAl7OAqI1mIMf7cQm	sha-256	\N	http://172.22.0.2:30602/api/v1/gate/continue/ivInmnoinBu9	jy-veCDiYlclkHdacVm39PSwIJvYs6V870dbYzUDouI	\N	LPSpFmbWQaFY1VA46P2tQrxS3fzSzFZqHW5r	openid4vp://authorize?response_type=vp_token&client_id=http%3A%2F%2F172.22.0.2%3A30602%2Fapi%2Fv1%2Fverifier%2Fverify%2FtBed9MGhKXRq&response_mode=direct_post&presentation_definition_uri=http%3A%2F%2F172.22.0.2%3A30602%2Fapi%2Fv1%2Fverifier%2Fpd%2FtBed9MGhKXRq&client_id_scheme=redirect_uri&nonce=Ik3PWzcInCUu&response_uri=http%3A%2F%2F172.22.0.2%3A30602%2Fapi%2Fv1%2Fverifier%2Fverify%2FtBed9MGhKXRq	w9IgmpkvuzLFhrQz	ZeKf3MJ8eoz0hLcOM3irVnBlI4Tdt4Gt5anC2M4mO7U
\.


--
-- Data for Name: sent_verifications; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.sent_verifications (id, uri, scheme, response_type, client_id, response_mode, pd_uri, client_id_scheme, nonce, response_uri, status, created_at, ended_at) FROM stdin;
902ffa9d-9c84-44ae-9597-a1854008495f	openid4vp://authorize?response_type=vp_token&client_id=http%3A%2F%2Fhost.docker.internal%3A1600%2Fapi%2Fv1%2Fverifier%2Fverify%2FkygWH1YIgWXp&response_mode=direct_post&presentation_definition_uri=http%3A%2F%2Fhost.docker.internal%3A1600%2Fapi%2Fv1%2Fverifier%2Fpd%2FkygWH1YIgWXp&client_id_scheme=redirect_uri&nonce=TH8hybR1yMwu&response_uri=http%3A%2F%2Fhost.docker.internal%3A1600%2Fapi%2Fv1%2Fverifier%2Fverify%2FkygWH1YIgWXp	openid4vp	vp_token	http://host.docker.internal:1600/api/v1/verifier/verify/kygWH1YIgWXp	direct_post	http://host.docker.internal:1600/api/v1/verifier/pd/kygWH1YIgWXp	redirect_uri	TH8hybR1yMwu	http://host.docker.internal:1600/api/v1/verifier/verify/kygWH1YIgWXp	Verified	2026-11-30 13:28:20.362332+00	2026-11-30 13:28:20.49945+00
b80b9bab-924f-400b-bff7-b06f9c1ce94e	openid4vp://authorize?response_type=vp_token&client_id=http%3A%2F%2F172.22.0.2%3A30602%2Fapi%2Fv1%2Fverifier%2Fverify%2FtBed9MGhKXRq&response_mode=direct_post&presentation_definition_uri=http%3A%2F%2F172.22.0.2%3A30602%2Fapi%2Fv1%2Fverifier%2Fpd%2FtBed9MGhKXRq&client_id_scheme=redirect_uri&nonce=Ik3PWzcInCUu&response_uri=http%3A%2F%2F172.22.0.2%3A30602%2Fapi%2Fv1%2Fverifier%2Fverify%2FtBed9MGhKXRq	openid4vp	vp_token	http://172.22.0.2:30602/api/v1/verifier/verify/tBed9MGhKXRq	direct_post	http://172.22.0.2:30602/api/v1/verifier/pd/tBed9MGhKXRq	redirect_uri	Ik3PWzcInCUu	http://172.22.0.2:30602/api/v1/verifier/verify/tBed9MGhKXRq	Verified	2026-11-30 13:28:23.481961+00	2026-11-30 13:28:23.541942+00
\.


--
-- Data for Name: subscriptions; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.subscriptions (id, callback_address, transfer_process, contract_negotiation_process, catalog, data_plane, active, created_at, updated_at, expiration_time) FROM stdin;
\.


--
-- Data for Name: transfer_agent_identifiers; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.transfer_agent_identifiers (id, transfer_agent_process_id, id_key, id_value) FROM stdin;
urn:uuid:bca388b9-0212-43f3-ae3d-c1899125a262	urn:transfer-process:c3514ba8-6eef-4169-b55d-a5c7af91c086	consumerPid	urn:consumer-pid:2d94ea55-4a07-4ed6-8601-60cbeee66fd7
urn:uuid:90dfc156-1550-449e-a4d7-2ab13a47d0f3	urn:transfer-process:c3514ba8-6eef-4169-b55d-a5c7af91c086	providerPid	urn:provider-pid:a9a94cc5-77c3-412c-9fdf-9f626248e68b
urn:uuid:f0f51114-cdb6-4cd1-9d35-90c4cc29118c	urn:transfer-process:23e2ce69-3fcb-469c-a8d4-87f3d27afe80	providerPid	urn:provider-pid:8da04023-cd4d-4fbc-81cf-fa108755e9d0
urn:uuid:b4a73987-5f1c-489d-bb96-ccbb604fe411	urn:transfer-process:23e2ce69-3fcb-469c-a8d4-87f3d27afe80	consumerPid	urn:consumer-pid:e23b9a4e-25b4-43cf-9360-724f2249ccf7
\.


--
-- Data for Name: transfer_agent_messages; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.transfer_agent_messages (id, transfer_agent_process_id, created_at, direction, protocol, message_type, state_transition_from, state_transition_to, payload) FROM stdin;
urn:uuid:6ae9424b-65e2-4d3c-98e3-bbb1e53641b0	urn:transfer-process:c3514ba8-6eef-4169-b55d-a5c7af91c086	2026-11-30 13:28:24.434797+00	OUTBOUND	DSP	TransferRequestMessage	-	REQUESTED	{"@type": "TransferRequestMessage", "format": "HTTP_PULL", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "agreementId": "urn:agreement:7bb454a7-54ca-4451-9d84-ee578895cb52", "consumerPid": "urn:consumer-pid:2d94ea55-4a07-4ed6-8601-60cbeee66fd7", "callbackAddress": "http://172.22.0.5:30603/dsp/current"}
urn:uuid:5528412d-3710-47e6-b95e-9958d4cf9b61	urn:transfer-process:c3514ba8-6eef-4169-b55d-a5c7af91c086	2026-11-30 13:28:24.460483+00	INBOUND	DSP	TransferStartMessage	REQUESTED	STARTED	{"@type": "TransferStartMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:2d94ea55-4a07-4ed6-8601-60cbeee66fd7", "dataAddress": {"endpoint": "http://172.22.0.2:30602/dataplane/proxy/urn:dataplane-transfer:369231b9-a395-4d17-b22d-1d729d63ad28", "endpointType": "HTTP", "endpointProperties": null}, "providerPid": "urn:provider-pid:a9a94cc5-77c3-412c-9fdf-9f626248e68b"}
urn:uuid:0c80b54b-8fb4-4677-a705-4b659d794778	urn:transfer-process:c3514ba8-6eef-4169-b55d-a5c7af91c086	2026-11-30 13:28:24.524763+00	OUTBOUND	DSP	TransferSuspensionMessage	STARTED	SUSPENDED	{"code": "SUSPEND", "@type": "TransferSuspensionMessage", "reason": ["eunomia suspension"], "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:2d94ea55-4a07-4ed6-8601-60cbeee66fd7", "providerPid": "urn:provider-pid:a9a94cc5-77c3-412c-9fdf-9f626248e68b"}
urn:uuid:2a38ad57-875f-4835-ab55-5e187c218690	urn:transfer-process:c3514ba8-6eef-4169-b55d-a5c7af91c086	2026-11-30 13:28:24.580228+00	OUTBOUND	DSP	TransferStartMessage	SUSPENDED	STARTED	{"@type": "TransferStartMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:2d94ea55-4a07-4ed6-8601-60cbeee66fd7", "providerPid": "urn:provider-pid:a9a94cc5-77c3-412c-9fdf-9f626248e68b"}
urn:uuid:918d86db-e49c-4d5e-bfd0-d9b0987e9b24	urn:transfer-process:c3514ba8-6eef-4169-b55d-a5c7af91c086	2026-11-30 13:28:24.597637+00	INBOUND	DSP	TransferCompletionMessage	STARTED	COMPLETED	{"@type": "TransferCompletionMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:2d94ea55-4a07-4ed6-8601-60cbeee66fd7", "providerPid": "urn:provider-pid:a9a94cc5-77c3-412c-9fdf-9f626248e68b"}
urn:uuid:be2d4dd9-ee64-44f8-9b47-cf3764f970e0	urn:transfer-process:23e2ce69-3fcb-469c-a8d4-87f3d27afe80	2026-11-30 13:28:24.753699+00	OUTBOUND	DSP	TransferRequestMessage	-	REQUESTED	{"@type": "TransferRequestMessage", "format": "HTTP_PUSH", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "agreementId": "urn:agreement:7bb454a7-54ca-4451-9d84-ee578895cb52", "consumerPid": "urn:consumer-pid:e23b9a4e-25b4-43cf-9360-724f2249ccf7", "dataAddress": {"endpoint": "http://172.22.0.5:30603/dataplane/proxy/urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356", "endpointType": "HTTP", "endpointProperties": null}, "callbackAddress": "http://172.22.0.5:30603/dsp/current"}
urn:uuid:11eaf7b0-26a8-4349-801f-1a02efc0123e	urn:transfer-process:23e2ce69-3fcb-469c-a8d4-87f3d27afe80	2026-11-30 13:28:24.764877+00	INBOUND	DSP	TransferStartMessage	REQUESTED	STARTED	{"@type": "TransferStartMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:e23b9a4e-25b4-43cf-9360-724f2249ccf7", "providerPid": "urn:provider-pid:8da04023-cd4d-4fbc-81cf-fa108755e9d0"}
urn:uuid:ea49df2a-a1b4-4654-adaf-4a2365a0f36f	urn:transfer-process:23e2ce69-3fcb-469c-a8d4-87f3d27afe80	2026-11-30 13:28:24.871515+00	INBOUND	DSP	TransferCompletionMessage	STARTED	COMPLETED	{"@type": "TransferCompletionMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:e23b9a4e-25b4-43cf-9360-724f2249ccf7", "providerPid": "urn:provider-pid:8da04023-cd4d-4fbc-81cf-fa108755e9d0"}
\.


--
-- Data for Name: transfer_agent_process; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.transfer_agent_process (id, state, state_attribute, associated_agent_peer, protocol, connector_instance_id, transfer_direction, agreement_id, callback_address, role, properties, error_details, created_at, updated_at) FROM stdin;
urn:transfer-process:c3514ba8-6eef-4169-b55d-a5c7af91c086	COMPLETED	ByProvider	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyMzZqWm1mUnRzVFFXa1BpV1ozUEJqUnlRVFlOazQ1a2NoMW5PZFJJYVQ5ejZtZ3ZBVVhUOE85a2E3TkNQMzFhUkZnVG5vb0JTUGhhcEJHQ2JtbTloVHZuWk9WaUlJYTVITGlGWEVBcVA0ZWFoUE1CVG9LcWFpMlRCLWVNdHZ2SFVFS3FoTmRsM0JrUm5fMnZqR01ycUN1QXJnTzl2OFdLRWZkUXpCc2FsSGtsaDczYWVyVEQ1S0VvWlRuLUJSNWl5YlVmMGJEcTFSUl9GMUhzTjhVOHBJcklyOXlqSXFzTGwtbF9OQlJZQjYxT0FPWUp1ZUZuWXRuWGJobF9qbTQyZkVuekdRQnF5aXVlTDNWQmZkVHdEdENwd0U5ODMyVkFxYlIyMlYyS0VHS2Uyc2liWEprUkRZTVBLN2lnQkxUeGU2cDlyOXdFYTRqZkNFc2ppakI1dncifQ	DSP	HTTP_PULL	Pull	urn:agreement:7bb454a7-54ca-4451-9d84-ee578895cb52	http://172.22.0.2:30602/dsp/current	Consumer	{}	\N	2026-11-30 13:28:24.422173+00	2026-11-30 13:28:24.59585+00
urn:transfer-process:23e2ce69-3fcb-469c-a8d4-87f3d27afe80	COMPLETED	ByProvider	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyMzZqWm1mUnRzVFFXa1BpV1ozUEJqUnlRVFlOazQ1a2NoMW5PZFJJYVQ5ejZtZ3ZBVVhUOE85a2E3TkNQMzFhUkZnVG5vb0JTUGhhcEJHQ2JtbTloVHZuWk9WaUlJYTVITGlGWEVBcVA0ZWFoUE1CVG9LcWFpMlRCLWVNdHZ2SFVFS3FoTmRsM0JrUm5fMnZqR01ycUN1QXJnTzl2OFdLRWZkUXpCc2FsSGtsaDczYWVyVEQ1S0VvWlRuLUJSNWl5YlVmMGJEcTFSUl9GMUhzTjhVOHBJcklyOXlqSXFzTGwtbF9OQlJZQjYxT0FPWUp1ZUZuWXRuWGJobF9qbTQyZkVuekdRQnF5aXVlTDNWQmZkVHdEdENwd0U5ODMyVkFxYlIyMlYyS0VHS2Uyc2liWEprUkRZTVBLN2lnQkxUeGU2cDlyOXdFYTRqZkNFc2ppakI1dncifQ	DSP	HTTP_PUSH	Push	urn:agreement:7bb454a7-54ca-4451-9d84-ee578895cb52	http://172.22.0.2:30602/dsp/current	Consumer	{}	\N	2026-11-30 13:28:24.748608+00	2026-11-30 13:28:24.869057+00
\.


--
-- Data for Name: transfer_events; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.transfer_events (id, transfer_id, level, component, message, data, created_at) FROM stdin;
urn:transfer-event:5b743e8a-adc0-4acb-9a97-03dbe5e33e57	urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356	INFO	DataProxy	Transfer [Consumer|Push] from urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356 to http://host.docker.internal:1290/events | Ingress: HttpListener | Egress: HttpProxy	{"mode": "Push", "role": "Consumer", "egress": "HttpProxy", "method": "POST", "status": 200, "target": "http://host.docker.internal:1290/events", "ingress": "HttpListener", "origin_path": null}	2026-11-30 13:28:24.850738+00
urn:transfer-event:0a49eb95-7713-48c2-a215-e58c143ceb13	urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356	INFO	DataProxy	Transfer [Consumer|Push] from urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356 to http://host.docker.internal:1290/events | Ingress: HttpListener | Egress: HttpProxy	{"mode": "Push", "role": "Consumer", "egress": "HttpProxy", "method": "POST", "status": 200, "target": "http://host.docker.internal:1290/events", "ingress": "HttpListener", "origin_path": null}	2026-11-30 13:28:24.851294+00
urn:transfer-event:b576e729-d869-485f-90bf-d3de5e35fb49	urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356	INFO	DataProxy	Transfer [Consumer|Push] from urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356 to http://host.docker.internal:1290/events | Ingress: HttpListener | Egress: HttpProxy	{"mode": "Push", "role": "Consumer", "egress": "HttpProxy", "method": "POST", "status": 200, "target": "http://host.docker.internal:1290/events", "ingress": "HttpListener", "origin_path": null}	2026-11-30 13:28:24.860827+00
urn:transfer-event:4374031f-4c87-4977-afcb-a31855238684	urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356	INFO	DataProxy	Transfer [Consumer|Push] from urn:dataplane-transfer:d1df045f-7bec-4c8a-b832-45ed75b0c356 to http://host.docker.internal:1290/events | Ingress: HttpListener | Egress: HttpProxy	{"mode": "Push", "role": "Consumer", "egress": "HttpProxy", "method": "POST", "status": 200, "target": "http://host.docker.internal:1290/events", "ingress": "HttpListener", "origin_path": null}	2026-11-30 13:28:24.861527+00
\.


--
-- Data for Name: vcs; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.vcs (id, vc_body, vc_type, vc_format, holder_did, issuer_did, parsed_document, valid_until, added_on) FROM stdin;
urn:uuid:f447fd85-13af-4545-a4db-d8343e47ef15	"eyJhbGciOiJSUzI1NiIsInR5cCI6InZjK2xkK2pzb24rand0IiwiY3R5IjoidmMrbGQranNvbiIsImtpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lJeVRsWnZjMUpMUlUxWlJGRTRVVmxuWDNOMFIxODFSVXh3V0dOR1ZtRlNiMGMzVW5abE9GcEpjMkZFTVZOUFpqUkhObEZoTmt4MVJUTnZWSFZPZVdaMk1WWm5iVTFYVlZKeVNuWkZURzV3WTJ4S1RFTnNTMnhEZEhJd1FuTm9XWGxNZDFaZldFWXpOREpqZWtsTVpHVmFNbTA0WmxwV2FqVlFTazB3YkRsMVV6Uk5abFpXVm1WbWJFSXlSR3RFWTFNdGFtWldRWGhWVFRrMVgydHBOelJ5TW14YWJXRnNZbWd5YjNRMlQzRjRTRmxzTWsxRGIwZ3labVI0T0d3elFWUnhhWEZXZEhJdGNWSktXV2R1WkVkaVEyUlNlV1ptVUdFeWFURm5lbnA0YzFoRVNETnRibmN4YUhSWFdESlhRamxGTXpJdGJYSTJUUzFrWVZoWWIzaExjRTR3TVZGbGVtWnpTVFYzTlRscFNHZDJjMnRyVlc1M1lYcHlUSGhrVlhWbFYwTjNhRFphVmt4UFFsazVNVVZoV0dabVZGVkllREZMZWtaS1RtaEVXVlpSVVROU2VIUnZkV2hYZFZZdGEzUTJWVzVLVFZFaWZRIzAifQ.eyJAY29udGV4dCI6WyJodHRwczovL3d3dy53My5vcmcvbnMvY3JlZGVudGlhbHMvdjIiXSwiY3JlZGVudGlhbFN1YmplY3QiOnsiaWQiOiJkaWQ6andrOmV5SmxJam9pUVZGQlFpSXNJbXQwZVNJNklsSlRRU0lzSW00aU9pSjRVUzFrYkY5RGJubFNTMnMxTVRKUWFHUmZUbTFTTTFkNUxYRmpWRVJZVkdab1psb3RZeTE0UW1Wa1gybzBPV0kzYm1ad2NUVmtNWEUxZDNWcWVqQmtabXd6ZEhOWmJsSjVYMEZUWmxsdFpsaDZaM05ZVlZKRFVVcFNPREZ3UzJOalgwRm5lak5IY1dwTE1FUk5jM28xWjFkQ01UZGFabTFPVldodGVITlRjRk5qTmpSYWMxQnNWRXh6U2xORGEzSnNVVTlCYTI5eE0yaFhjR2hhVFZWNWVsbzRjRVJoV0VKblVVOXNVbFIwTVdNMlNGUTJXWGRvWDFCQllsaEdlR0pGUldJMFVUWnhNbkpyTVUxaWVVOUJjRzkxWlhRdE5GSldXbkE1ZW10NlNHWXRTblY2YWsxVlR6ZFhTa2wxV0VwVmFrRmlhVTFKU0ZGUk1FbGplRzkyTVVGU1dIbzRZakJXUjIxa2NUSkJRbmhDVG5Wa1lscE9hVkpYVURoeVpHWTFjV2g2ZG5nelluWktTRFI0UTA5WUxWVkpTbTVXVjNSeGMyRjZTMnBHUzAxclZVZ3pjVXhaTVZoYWEyUmtNVk5oVDNod01sRWlmUSIsIm5pY2tuYW1lIjoiY2Fyb2wifSwiZXhwIjoxODI3NTgxMjk2LCJpYXQiOjE3OTYwNDUyOTYsImlkIjoidXJuOnV1aWQ6ZjQ0N2ZkODUtMTNhZi00NTQ1LWE0ZGItZDgzNDNlNDdlZjE1IiwiaXNzIjoiZGlkOmp3azpleUpsSWpvaVFWRkJRaUlzSW10MGVTSTZJbEpUUVNJc0ltNGlPaUl5VGxadmMxSkxSVTFaUkZFNFVWbG5YM04wUjE4MVJVeHdXR05HVm1GU2IwYzNVblpsT0ZwSmMyRkVNVk5QWmpSSE5sRmhOa3gxUlROdlZIVk9lV1oyTVZabmJVMVhWVkp5U25aRlRHNXdZMnhLVEVOc1MyeERkSEl3UW5Ob1dYbE1kMVpmV0VZek5ESmpla2xNWkdWYU1tMDRabHBXYWpWUVNrMHdiRGwxVXpSTlpsWldWbVZtYkVJeVJHdEVZMU10YW1aV1FYaFZUVGsxWDJ0cE56UnlNbXhhYldGc1ltZ3liM1EyVDNGNFNGbHNNazFEYjBneVptUjRPR3d6UVZSeGFYRldkSEl0Y1ZKS1dXZHVaRWRpUTJSU2VXWm1VR0V5YVRGbmVucDRjMWhFU0ROdGJuY3hhSFJYV0RKWFFqbEZNekl0YlhJMlRTMWtZVmhZYjNoTGNFNHdNVkZsZW1aelNUVjNOVGxwU0dkMmMydHJWVzUzWVhweVRIaGtWWFZsVjBOM2FEWmFWa3hQUWxrNU1VVmhXR1ptVkZWSWVERkxla1pLVG1oRVdWWlJVVE5TZUhSdmRXaFhkVll0YTNRMlZXNUtUVkVpZlEiLCJpc3N1ZXIiOnsiaWQiOiJkaWQ6andrOmV5SmxJam9pUVZGQlFpSXNJbXQwZVNJNklsSlRRU0lzSW00aU9pSXlUbFp2YzFKTFJVMVpSRkU0VVZsblgzTjBSMTgxUlV4d1dHTkdWbUZTYjBjM1VuWmxPRnBKYzJGRU1WTlBaalJITmxGaE5reDFSVE52VkhWT2VXWjJNVlpuYlUxWFZWSnlTblpGVEc1d1kyeEtURU5zUzJ4RGRISXdRbk5vV1hsTWQxWmZXRVl6TkRKamVrbE1aR1ZhTW0wNFpscFdhalZRU2swd2JEbDFVelJOWmxaV1ZtVm1iRUl5Ukd0RVkxTXRhbVpXUVhoVlRUazFYMnRwTnpSeU1teGFiV0ZzWW1neWIzUTJUM0Y0U0Zsc01rMURiMGd5Wm1SNE9Hd3pRVlJ4YVhGV2RISXRjVkpLV1dkdVpFZGlRMlJTZVdabVVHRXlhVEZuZW5wNGMxaEVTRE50Ym5jeGFIUlhXREpYUWpsRk16SXRiWEkyVFMxa1lWaFliM2hMY0U0d01WRmxlbVp6U1RWM05UbHBTR2QyYzJ0clZXNTNZWHB5VEhoa1ZYVmxWME4zYURaYVZreFBRbGs1TVVWaFdHWm1WRlZJZURGTGVrWktUbWhFV1ZaUlVUTlNlSFJ2ZFdoWGRWWXRhM1EyVlc1S1RWRWlmUSIsIm5hbWUiOiJIZWltZGFsbEF1dGhvcml0eSJ9LCJqdGkiOiJ1cm46dXVpZDpmNDQ3ZmQ4NS0xM2FmLTQ1NDUtYTRkYi1kODM0M2U0N2VmMTUiLCJzdWIiOiJkaWQ6andrOmV5SmxJam9pUVZGQlFpSXNJbXQwZVNJNklsSlRRU0lzSW00aU9pSjRVUzFrYkY5RGJubFNTMnMxTVRKUWFHUmZUbTFTTTFkNUxYRmpWRVJZVkdab1psb3RZeTE0UW1Wa1gybzBPV0kzYm1ad2NUVmtNWEUxZDNWcWVqQmtabXd6ZEhOWmJsSjVYMEZUWmxsdFpsaDZaM05ZVlZKRFVVcFNPREZ3UzJOalgwRm5lak5IY1dwTE1FUk5jM28xWjFkQ01UZGFabTFPVldodGVITlRjRk5qTmpSYWMxQnNWRXh6U2xORGEzSnNVVTlCYTI5eE0yaFhjR2hhVFZWNWVsbzRjRVJoV0VKblVVOXNVbFIwTVdNMlNGUTJXWGRvWDFCQllsaEdlR0pGUldJMFVUWnhNbkpyTVUxaWVVOUJjRzkxWlhRdE5GSldXbkE1ZW10NlNHWXRTblY2YWsxVlR6ZFhTa2wxV0VwVmFrRmlhVTFKU0ZGUk1FbGplRzkyTVVGU1dIbzRZakJXUjIxa2NUSkJRbmhDVG5Wa1lscE9hVkpYVURoeVpHWTFjV2g2ZG5nelluWktTRFI0UTA5WUxWVkpTbTVXVjNSeGMyRjZTMnBHUzAxclZVZ3pjVXhaTVZoYWEyUmtNVk5oVDNod01sRWlmUSIsInR5cGUiOlsiVmVyaWZpYWJsZUNyZWRlbnRpYWwiLCJEYXRhU3BhY2VQYXJ0aWNpcGFudCJdLCJ2YWxpZEZyb20iOiIyMDI2LTExLTMwVDEzOjI4OjE2LjAwNDIxMjg0OVoiLCJ2YWxpZFVudGlsIjoiMjAyNy0xMS0zMFQxMzoyODoxNi4wMDQyMTI4NDlaIn0.dU_S-Ce_cj2lVUCarQssbXSeQSCaUEd-dw08bfPU-yP6EnFVwGJWXL2pyuuuGkJeBP2a6xBbwMdYDu56fxD3DU8Fjzt-dz9xGwcnbWM9GSoGBuPBY4b-pGDemlEgW9hRB1XpK5Ggksu_9iBHNmG_jdMrRs9MeNv5BEy-NqKECPCaJ3Ouy5lxnocZi-TZ7R1G3Mbcjb1jykXxf0sYoYLEGggDzDi5Z7R2WFeM_-U7KVcema6rFbW5388hbTIrqpAotDBDJ0tdMXqbq4Inj0cbgzsK9S2bjyNPC2iMBMskJRzbRCkMhoohcj7jEslYqMtlT0_rNNjHATfYKElOkHtlVA"	"DataSpaceParticipant"	jwt_vc_json	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	{"id": "urn:uuid:f447fd85-13af-4545-a4db-d8343e47ef15", "type": ["VerifiableCredential", "DataSpaceParticipant"], "issuer": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ", "name": "HeimdallAuthority"}, "@context": ["https://www.w3.org/ns/credentials/v2"], "validFrom": "2026-11-30T13:28:16.004212849Z", "validUntil": "2027-11-30T13:28:16.004212849Z", "credentialSubject": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ", "nickname": "carol"}}	2027-11-30 13:28:16.004212+00	2026-11-30 13:28:16.013651+00
urn:uuid:61e88436-5b64-4564-9f57-4aa11c5a822a	"eyJhbGciOiJSUzI1NiIsInR5cCI6InZjK2xkK2pzb24rand0IiwiY3R5IjoidmMrbGQranNvbiIsImtpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lJeVRsWnZjMUpMUlUxWlJGRTRVVmxuWDNOMFIxODFSVXh3V0dOR1ZtRlNiMGMzVW5abE9GcEpjMkZFTVZOUFpqUkhObEZoTmt4MVJUTnZWSFZPZVdaMk1WWm5iVTFYVlZKeVNuWkZURzV3WTJ4S1RFTnNTMnhEZEhJd1FuTm9XWGxNZDFaZldFWXpOREpqZWtsTVpHVmFNbTA0WmxwV2FqVlFTazB3YkRsMVV6Uk5abFpXVm1WbWJFSXlSR3RFWTFNdGFtWldRWGhWVFRrMVgydHBOelJ5TW14YWJXRnNZbWd5YjNRMlQzRjRTRmxzTWsxRGIwZ3labVI0T0d3elFWUnhhWEZXZEhJdGNWSktXV2R1WkVkaVEyUlNlV1ptVUdFeWFURm5lbnA0YzFoRVNETnRibmN4YUhSWFdESlhRamxGTXpJdGJYSTJUUzFrWVZoWWIzaExjRTR3TVZGbGVtWnpTVFYzTlRscFNHZDJjMnRyVlc1M1lYcHlUSGhrVlhWbFYwTjNhRFphVmt4UFFsazVNVVZoV0dabVZGVkllREZMZWtaS1RtaEVXVlpSVVROU2VIUnZkV2hYZFZZdGEzUTJWVzVLVFZFaWZRIzAifQ.eyJAY29udGV4dCI6WyJodHRwczovL3d3dy53My5vcmcvbnMvY3JlZGVudGlhbHMvdjIiXSwiY3JlZGVudGlhbFN1YmplY3QiOnsiZ3g6Y291bnRyeUNvZGUiOiJFUyIsImd4OnZhdElEIjoiRVM5Nzc2MTQyMjQiLCJpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lKNFVTMWtiRjlEYm5sU1MyczFNVEpRYUdSZlRtMVNNMWQ1TFhGalZFUllWR1pvWmxvdFl5MTRRbVZrWDJvME9XSTNibVp3Y1RWa01YRTFkM1ZxZWpCa1ptd3pkSE5aYmxKNVgwRlRabGx0WmxoNlozTllWVkpEVVVwU09ERndTMk5qWDBGbmVqTkhjV3BMTUVSTmMzbzFaMWRDTVRkYVptMU9WV2h0ZUhOVGNGTmpOalJhYzFCc1ZFeHpTbE5EYTNKc1VVOUJhMjl4TTJoWGNHaGFUVlY1ZWxvNGNFUmhXRUpuVVU5c1VsUjBNV00yU0ZRMldYZG9YMUJCWWxoR2VHSkZSV0kwVVRaeE1uSnJNVTFpZVU5QmNHOTFaWFF0TkZKV1duQTVlbXQ2U0dZdFNuVjZhazFWVHpkWFNrbDFXRXBWYWtGaWFVMUpTRkZSTUVsamVHOTJNVUZTV0hvNFlqQldSMjFrY1RKQlFuaENUblZrWWxwT2FWSlhVRGh5WkdZMWNXaDZkbmd6WW5aS1NEUjRRMDlZTFZWSlNtNVdWM1J4YzJGNlMycEdTMDFyVlVnemNVeFpNVmhhYTJSa01WTmhUM2h3TWxFaWZRIn0sImV4cCI6MTgyNzU4MTI5OCwiaWF0IjoxNzk2MDQ1Mjk4LCJpZCI6InVybjp1dWlkOjYxZTg4NDM2LTViNjQtNDU2NC05ZjU3LTRhYTExYzVhODIyYSIsImlzcyI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lJeVRsWnZjMUpMUlUxWlJGRTRVVmxuWDNOMFIxODFSVXh3V0dOR1ZtRlNiMGMzVW5abE9GcEpjMkZFTVZOUFpqUkhObEZoTmt4MVJUTnZWSFZPZVdaMk1WWm5iVTFYVlZKeVNuWkZURzV3WTJ4S1RFTnNTMnhEZEhJd1FuTm9XWGxNZDFaZldFWXpOREpqZWtsTVpHVmFNbTA0WmxwV2FqVlFTazB3YkRsMVV6Uk5abFpXVm1WbWJFSXlSR3RFWTFNdGFtWldRWGhWVFRrMVgydHBOelJ5TW14YWJXRnNZbWd5YjNRMlQzRjRTRmxzTWsxRGIwZ3labVI0T0d3elFWUnhhWEZXZEhJdGNWSktXV2R1WkVkaVEyUlNlV1ptVUdFeWFURm5lbnA0YzFoRVNETnRibmN4YUhSWFdESlhRamxGTXpJdGJYSTJUUzFrWVZoWWIzaExjRTR3TVZGbGVtWnpTVFYzTlRscFNHZDJjMnRyVlc1M1lYcHlUSGhrVlhWbFYwTjNhRFphVmt4UFFsazVNVVZoV0dabVZGVkllREZMZWtaS1RtaEVXVlpSVVROU2VIUnZkV2hYZFZZdGEzUTJWVzVLVFZFaWZRIiwiaXNzdWVyIjp7ImlkIjoiZGlkOmp3azpleUpsSWpvaVFWRkJRaUlzSW10MGVTSTZJbEpUUVNJc0ltNGlPaUl5VGxadmMxSkxSVTFaUkZFNFVWbG5YM04wUjE4MVJVeHdXR05HVm1GU2IwYzNVblpsT0ZwSmMyRkVNVk5QWmpSSE5sRmhOa3gxUlROdlZIVk9lV1oyTVZabmJVMVhWVkp5U25aRlRHNXdZMnhLVEVOc1MyeERkSEl3UW5Ob1dYbE1kMVpmV0VZek5ESmpla2xNWkdWYU1tMDRabHBXYWpWUVNrMHdiRGwxVXpSTlpsWldWbVZtYkVJeVJHdEVZMU10YW1aV1FYaFZUVGsxWDJ0cE56UnlNbXhhYldGc1ltZ3liM1EyVDNGNFNGbHNNazFEYjBneVptUjRPR3d6UVZSeGFYRldkSEl0Y1ZKS1dXZHVaRWRpUTJSU2VXWm1VR0V5YVRGbmVucDRjMWhFU0ROdGJuY3hhSFJYV0RKWFFqbEZNekl0YlhJMlRTMWtZVmhZYjNoTGNFNHdNVkZsZW1aelNUVjNOVGxwU0dkMmMydHJWVzUzWVhweVRIaGtWWFZsVjBOM2FEWmFWa3hQUWxrNU1VVmhXR1ptVkZWSWVERkxla1pLVG1oRVdWWlJVVE5TZUhSdmRXaFhkVll0YTNRMlZXNUtUVkVpZlEiLCJuYW1lIjoiSGVpbWRhbGxBdXRob3JpdHkifSwianRpIjoidXJuOnV1aWQ6NjFlODg0MzYtNWI2NC00NTY0LTlmNTctNGFhMTFjNWE4MjJhIiwic3ViIjoiZGlkOmp3azpleUpsSWpvaVFWRkJRaUlzSW10MGVTSTZJbEpUUVNJc0ltNGlPaUo0VVMxa2JGOURibmxTUzJzMU1USlFhR1JmVG0xU00xZDVMWEZqVkVSWVZHWm9abG90WXkxNFFtVmtYMm8wT1dJM2JtWndjVFZrTVhFMWQzVnFlakJrWm13emRITlpibEo1WDBGVFpsbHRabGg2WjNOWVZWSkRVVXBTT0RGd1MyTmpYMEZuZWpOSGNXcExNRVJOYzNvMVoxZENNVGRhWm0xT1ZXaHRlSE5UY0ZOak5qUmFjMUJzVkV4elNsTkRhM0pzVVU5QmEyOXhNMmhYY0doYVRWVjVlbG80Y0VSaFdFSm5VVTlzVWxSME1XTTJTRlEyV1hkb1gxQkJZbGhHZUdKRlJXSTBVVFp4TW5Kck1VMWllVTlCY0c5MVpYUXRORkpXV25BNWVtdDZTR1l0U25WNmFrMVZUemRYU2tsMVdFcFZha0ZpYVUxSlNGRlJNRWxqZUc5Mk1VRlNXSG80WWpCV1IyMWtjVEpCUW5oQ1RuVmtZbHBPYVZKWFVEaHlaR1kxY1doNmRuZ3pZblpLU0RSNFEwOVlMVlZKU201V1YzUnhjMkY2UzJwR1MwMXJWVWd6Y1V4Wk1WaGFhMlJrTVZOaFQzaHdNbEVpZlEiLCJ0eXBlIjpbIlZlcmlmaWFibGVDcmVkZW50aWFsIiwiZ3g6VmF0SWQiXSwidmFsaWRGcm9tIjoiMjAyNi0xMS0zMFQxMzoyODoxOC4xMTY3MjU0MThaIiwidmFsaWRVbnRpbCI6IjIwMjctMTEtMzBUMTM6Mjg6MTguMTE2NzI1NDE4WiJ9.wadD9HdIyvNQLNi2JrZ8s1-uVikMMLIZaM204a4RsV3fizy0m7u1maX3DnwTHPiGhEZiBqH6VRn2MY9FLrX5Qd4wpWIuN_2M6Tj4mkFTpEjSnBKjk44GcYTWhPZ8UC-tOQQijkxLQUJnuJYvYJPhzDKqVUuXKB0gUlOjfdaHJcXP7rDpR0e6DMZn2OoHb9IYoOJZVG8X96rgKwxHvIUnJg9IL8Kp5f4e757rr0-vwJEMA-lP80b8idhlVR7k4zd1HeY4eq3_3bGcE_UbsSiEhPm1KW_tFNZJJ9xylp6tuKOgEV7CtuKUz_ZYXJ6eCDH9XRhz1tYVZZZ4yrqvGxG99A"	"gx:VatId"	jwt_vc_json	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	{"id": "urn:uuid:61e88436-5b64-4564-9f57-4aa11c5a822a", "type": ["VerifiableCredential", "gx:VatId"], "issuer": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ", "name": "HeimdallAuthority"}, "@context": ["https://www.w3.org/ns/credentials/v2"], "validFrom": "2026-11-30T13:28:18.116725418Z", "validUntil": "2027-11-30T13:28:18.116725418Z", "credentialSubject": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ", "gx:vatID": "ES977614224", "gx:countryCode": "ES"}}	2027-11-30 13:28:18.116725+00	2026-11-30 13:28:18.137291+00
urn:uuid:60d2dc71-b331-4be6-ae7d-27be48f5a1f9	"eyJhbGciOiJSUzI1NiIsInR5cCI6InZjK2xkK2pzb24rand0IiwiY3R5IjoidmMrbGQranNvbiIsImtpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lKNFVTMWtiRjlEYm5sU1MyczFNVEpRYUdSZlRtMVNNMWQ1TFhGalZFUllWR1pvWmxvdFl5MTRRbVZrWDJvME9XSTNibVp3Y1RWa01YRTFkM1ZxZWpCa1ptd3pkSE5aYmxKNVgwRlRabGx0WmxoNlozTllWVkpEVVVwU09ERndTMk5qWDBGbmVqTkhjV3BMTUVSTmMzbzFaMWRDTVRkYVptMU9WV2h0ZUhOVGNGTmpOalJhYzFCc1ZFeHpTbE5EYTNKc1VVOUJhMjl4TTJoWGNHaGFUVlY1ZWxvNGNFUmhXRUpuVVU5c1VsUjBNV00yU0ZRMldYZG9YMUJCWWxoR2VHSkZSV0kwVVRaeE1uSnJNVTFpZVU5QmNHOTFaWFF0TkZKV1duQTVlbXQ2U0dZdFNuVjZhazFWVHpkWFNrbDFXRXBWYWtGaWFVMUpTRkZSTUVsamVHOTJNVUZTV0hvNFlqQldSMjFrY1RKQlFuaENUblZrWWxwT2FWSlhVRGh5WkdZMWNXaDZkbmd6WW5aS1NEUjRRMDlZTFZWSlNtNVdWM1J4YzJGNlMycEdTMDFyVlVnemNVeFpNVmhhYTJSa01WTmhUM2h3TWxFaWZRIzAifQ.eyJAY29udGV4dCI6WyJodHRwczovL3d3dy53My5vcmcvbnMvY3JlZGVudGlhbHMvdjIiXSwiY3JlZGVudGlhbFN1YmplY3QiOnsiZ3g6aGVhZHF1YXJ0ZXJzQWRkcmVzcyI6eyJAdHlwZSI6Imd4OkFkZHJlc3MiLCJneDpjb3VudHJ5Q29kZSI6IkVTIiwiZ3g6Y291bnRyeU5hbWUiOiJTcGFpbiIsInZjYXJkOmxvY2FsaXR5IjoiTWFkcmlkIiwidmNhcmQ6cG9zdGFsLWNvZGUiOiIyODA0MCIsInZjYXJkOnN0cmVldC1hZGRyZXNzIjoiQXYuIENvbXBsdXRlbnNlLCAzMCwgTW9uY2xvYSAtIEFyYXZhY2EifSwiZ3g6bGVnYWxBZGRyZXNzIjp7IkB0eXBlIjoiZ3g6QWRkcmVzcyIsImd4OmNvdW50cnlDb2RlIjoiRVMiLCJneDpjb3VudHJ5TmFtZSI6IlNwYWluIiwidmNhcmQ6bG9jYWxpdHkiOiJNYWRyaWQiLCJ2Y2FyZDpwb3N0YWwtY29kZSI6IjI4MDQwIiwidmNhcmQ6c3RyZWV0LWFkZHJlc3MiOiJBdi4gQ29tcGx1dGVuc2UsIDMwLCBNb25jbG9hIC0gQXJhdmFjYSJ9LCJneDpyZWdpc3RyYXRpb25OdW1iZXIiOnsiZ3g6cmVnaXN0cmF0aW9uTnVtYmVyVHlwZSI6InZhdGlkIiwiZ3g6cmVnaXN0cmF0aW9uTnVtYmVyVmFsdWUiOiJWQVRFUy0zMDAwMDg1NTUifSwiaWQiOiJkaWQ6andrOmV5SmxJam9pUVZGQlFpSXNJbXQwZVNJNklsSlRRU0lzSW00aU9pSjRVUzFrYkY5RGJubFNTMnMxTVRKUWFHUmZUbTFTTTFkNUxYRmpWRVJZVkdab1psb3RZeTE0UW1Wa1gybzBPV0kzYm1ad2NUVmtNWEUxZDNWcWVqQmtabXd6ZEhOWmJsSjVYMEZUWmxsdFpsaDZaM05ZVlZKRFVVcFNPREZ3UzJOalgwRm5lak5IY1dwTE1FUk5jM28xWjFkQ01UZGFabTFPVldodGVITlRjRk5qTmpSYWMxQnNWRXh6U2xORGEzSnNVVTlCYTI5eE0yaFhjR2hhVFZWNWVsbzRjRVJoV0VKblVVOXNVbFIwTVdNMlNGUTJXWGRvWDFCQllsaEdlR0pGUldJMFVUWnhNbkpyTVUxaWVVOUJjRzkxWlhRdE5GSldXbkE1ZW10NlNHWXRTblY2YWsxVlR6ZFhTa2wxV0VwVmFrRmlhVTFKU0ZGUk1FbGplRzkyTVVGU1dIbzRZakJXUjIxa2NUSkJRbmhDVG5Wa1lscE9hVkpYVURoeVpHWTFjV2g2ZG5nelluWktTRFI0UTA5WUxWVkpTbTVXVjNSeGMyRjZTMnBHUzAxclZVZ3pjVXhaTVZoYWEyUmtNVk5oVDNod01sRWlmUSIsInNjaGVtYTpkZXNjcmlwdGlvbiI6ImNhcm9sLCBhbiBhZ2VudCBvZiB0aGUgRVVOT01JQSBkYXRhIHNwYWNlIiwic2NoZW1hOm5hbWUiOiJDYXJvbCJ9LCJleHAiOjE4Mjc1ODEzMDAsImlhdCI6MTc5NjA0NTMwMCwiaWQiOiJ1cm46dXVpZDo2MGQyZGM3MS1iMzMxLTRiZTYtYWU3ZC0yN2JlNDhmNWExZjkiLCJpc3MiOiJkaWQ6andrOmV5SmxJam9pUVZGQlFpSXNJbXQwZVNJNklsSlRRU0lzSW00aU9pSjRVUzFrYkY5RGJubFNTMnMxTVRKUWFHUmZUbTFTTTFkNUxYRmpWRVJZVkdab1psb3RZeTE0UW1Wa1gybzBPV0kzYm1ad2NUVmtNWEUxZDNWcWVqQmtabXd6ZEhOWmJsSjVYMEZUWmxsdFpsaDZaM05ZVlZKRFVVcFNPREZ3UzJOalgwRm5lak5IY1dwTE1FUk5jM28xWjFkQ01UZGFabTFPVldodGVITlRjRk5qTmpSYWMxQnNWRXh6U2xORGEzSnNVVTlCYTI5eE0yaFhjR2hhVFZWNWVsbzRjRVJoV0VKblVVOXNVbFIwTVdNMlNGUTJXWGRvWDFCQllsaEdlR0pGUldJMFVUWnhNbkpyTVUxaWVVOUJjRzkxWlhRdE5GSldXbkE1ZW10NlNHWXRTblY2YWsxVlR6ZFhTa2wxV0VwVmFrRmlhVTFKU0ZGUk1FbGplRzkyTVVGU1dIbzRZakJXUjIxa2NUSkJRbmhDVG5Wa1lscE9hVkpYVURoeVpHWTFjV2g2ZG5nelluWktTRFI0UTA5WUxWVkpTbTVXVjNSeGMyRjZTMnBHUzAxclZVZ3pjVXhaTVZoYWEyUmtNVk5oVDNod01sRWlmUSIsImlzc3VlciI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lKNFVTMWtiRjlEYm5sU1MyczFNVEpRYUdSZlRtMVNNMWQ1TFhGalZFUllWR1pvWmxvdFl5MTRRbVZrWDJvME9XSTNibVp3Y1RWa01YRTFkM1ZxZWpCa1ptd3pkSE5aYmxKNVgwRlRabGx0WmxoNlozTllWVkpEVVVwU09ERndTMk5qWDBGbmVqTkhjV3BMTUVSTmMzbzFaMWRDTVRkYVptMU9WV2h0ZUhOVGNGTmpOalJhYzFCc1ZFeHpTbE5EYTNKc1VVOUJhMjl4TTJoWGNHaGFUVlY1ZWxvNGNFUmhXRUpuVVU5c1VsUjBNV00yU0ZRMldYZG9YMUJCWWxoR2VHSkZSV0kwVVRaeE1uSnJNVTFpZVU5QmNHOTFaWFF0TkZKV1duQTVlbXQ2U0dZdFNuVjZhazFWVHpkWFNrbDFXRXBWYWtGaWFVMUpTRkZSTUVsamVHOTJNVUZTV0hvNFlqQldSMjFrY1RKQlFuaENUblZrWWxwT2FWSlhVRGh5WkdZMWNXaDZkbmd6WW5aS1NEUjRRMDlZTFZWSlNtNVdWM1J4YzJGNlMycEdTMDFyVlVnemNVeFpNVmhhYTJSa01WTmhUM2h3TWxFaWZRIiwianRpIjoidXJuOnV1aWQ6NjBkMmRjNzEtYjMzMS00YmU2LWFlN2QtMjdiZTQ4ZjVhMWY5Iiwic3ViIjoiZGlkOmp3azpleUpsSWpvaVFWRkJRaUlzSW10MGVTSTZJbEpUUVNJc0ltNGlPaUo0VVMxa2JGOURibmxTUzJzMU1USlFhR1JmVG0xU00xZDVMWEZqVkVSWVZHWm9abG90WXkxNFFtVmtYMm8wT1dJM2JtWndjVFZrTVhFMWQzVnFlakJrWm13emRITlpibEo1WDBGVFpsbHRabGg2WjNOWVZWSkRVVXBTT0RGd1MyTmpYMEZuZWpOSGNXcExNRVJOYzNvMVoxZENNVGRhWm0xT1ZXaHRlSE5UY0ZOak5qUmFjMUJzVkV4elNsTkRhM0pzVVU5QmEyOXhNMmhYY0doYVRWVjVlbG80Y0VSaFdFSm5VVTlzVWxSME1XTTJTRlEyV1hkb1gxQkJZbGhHZUdKRlJXSTBVVFp4TW5Kck1VMWllVTlCY0c5MVpYUXRORkpXV25BNWVtdDZTR1l0U25WNmFrMVZUemRYU2tsMVdFcFZha0ZpYVUxSlNGRlJNRWxqZUc5Mk1VRlNXSG80WWpCV1IyMWtjVEpCUW5oQ1RuVmtZbHBPYVZKWFVEaHlaR1kxY1doNmRuZ3pZblpLU0RSNFEwOVlMVlZKU201V1YzUnhjMkY2UzJwR1MwMXJWVWd6Y1V4Wk1WaGFhMlJrTVZOaFQzaHdNbEVpZlEiLCJ0eXBlIjpbIlZlcmlmaWFibGVDcmVkZW50aWFsIiwiZ3g6TGVnYWxQZXJzb24iXSwidmFsaWRGcm9tIjoiMjAyNi0xMS0zMFQxMzoyODoyMC4yODQxNjUxODlaIiwidmFsaWRVbnRpbCI6IjIwMjctMTEtMzBUMTM6Mjg6MjAuMjg0MTY1MTg5WiJ9.okauq7JTGkuAJ4hgnGNaNsNNFnA8l6us85m5LZxp8r_RzQI24KQg22-2q6xw1tUshlt2yQGbTjOFFNZkai7RBsK27TkqC32enUhYdiBrmfd8gLBQPWJFjkKvKeT7EePkLllYs4VyBeNkncYauVS61oc3rkZTO6OUZif3tS1PfwTY4Jr3Rf7aOXry-X3VXQMEGainXjHTjbQzNNBNkTgIaWAtHvECwT9SFEYtJllbjQ2u22BB2N8N5Wt2uOFvyvnTMp_uiOiBC-X8_0kvKvLCxeYjw1SxN_rbKCMsFb3dI_A7I6liE5aj08HUofTtIuyJwO5bnKtKQy5u1vYgqXP3Rg"	"gx:LegalPerson"	jwt_vc_json	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ	{"id": "urn:uuid:60d2dc71-b331-4be6-ae7d-27be48f5a1f9", "type": ["VerifiableCredential", "gx:LegalPerson"], "issuer": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ", "@context": ["https://www.w3.org/ns/credentials/v2"], "validFrom": "2026-11-30T13:28:20.284165189Z", "validUntil": "2027-11-30T13:28:20.284165189Z", "credentialSubject": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ", "schema:name": "Carol", "gx:legalAddress": {"@type": "gx:Address", "gx:countryCode": "ES", "gx:countryName": "Spain", "vcard:locality": "Madrid", "vcard:postal-code": "28040", "vcard:street-address": "Av. Complutense, 30, Moncloa - Aravaca"}, "schema:description": "carol, an agent of the EUNOMIA data space", "gx:registrationNumber": {"gx:registrationNumberType": "vatid", "gx:registrationNumberValue": "VATES-300008555"}, "gx:headquartersAddress": {"@type": "gx:Address", "gx:countryCode": "ES", "gx:countryName": "Spain", "vcard:locality": "Madrid", "vcard:postal-code": "28040", "vcard:street-address": "Av. Complutense, 30, Moncloa - Aravaca"}}}	2027-11-30 13:28:20.284165+00	2026-11-30 13:28:20.291381+00
urn:uuid:7384b738-cecf-4df2-981f-20d4f59d2a37	"eyJhbGciOiJSUzI1NiIsInR5cCI6InZjK2xkK2pzb24rand0IiwiY3R5IjoidmMrbGQranNvbiIsImtpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lKNFVTMWtiRjlEYm5sU1MyczFNVEpRYUdSZlRtMVNNMWQ1TFhGalZFUllWR1pvWmxvdFl5MTRRbVZrWDJvME9XSTNibVp3Y1RWa01YRTFkM1ZxZWpCa1ptd3pkSE5aYmxKNVgwRlRabGx0WmxoNlozTllWVkpEVVVwU09ERndTMk5qWDBGbmVqTkhjV3BMTUVSTmMzbzFaMWRDTVRkYVptMU9WV2h0ZUhOVGNGTmpOalJhYzFCc1ZFeHpTbE5EYTNKc1VVOUJhMjl4TTJoWGNHaGFUVlY1ZWxvNGNFUmhXRUpuVVU5c1VsUjBNV00yU0ZRMldYZG9YMUJCWWxoR2VHSkZSV0kwVVRaeE1uSnJNVTFpZVU5QmNHOTFaWFF0TkZKV1duQTVlbXQ2U0dZdFNuVjZhazFWVHpkWFNrbDFXRXBWYWtGaWFVMUpTRkZSTUVsamVHOTJNVUZTV0hvNFlqQldSMjFrY1RKQlFuaENUblZrWWxwT2FWSlhVRGh5WkdZMWNXaDZkbmd6WW5aS1NEUjRRMDlZTFZWSlNtNVdWM1J4YzJGNlMycEdTMDFyVlVnemNVeFpNVmhhYTJSa01WTmhUM2h3TWxFaWZRIzAifQ.eyJAY29udGV4dCI6WyJodHRwczovL3d3dy53My5vcmcvbnMvY3JlZGVudGlhbHMvdjIiXSwiY3JlZGVudGlhbFN1YmplY3QiOnsiZ3g6aGFzaCI6IjRiZDc1NTQwOTc0NDRjOTYwMjkyYjQ3MjZjMmVmYTEzNzM0ODVlOGE1NTY1ZDk0ZDQxMTk1MjE0YzVlMGNlYjMiLCJneDp1cmwiOiJodHRwczovL2dhaWEteC5ldS8ud2VsbC1rbm93bi90ZXJtcy1hbmQtY29uZGl0aW9ucy5qc29uI2NzIiwiaWQiOiJkaWQ6andrOmV5SmxJam9pUVZGQlFpSXNJbXQwZVNJNklsSlRRU0lzSW00aU9pSjRVUzFrYkY5RGJubFNTMnMxTVRKUWFHUmZUbTFTTTFkNUxYRmpWRVJZVkdab1psb3RZeTE0UW1Wa1gybzBPV0kzYm1ad2NUVmtNWEUxZDNWcWVqQmtabXd6ZEhOWmJsSjVYMEZUWmxsdFpsaDZaM05ZVlZKRFVVcFNPREZ3UzJOalgwRm5lak5IY1dwTE1FUk5jM28xWjFkQ01UZGFabTFPVldodGVITlRjRk5qTmpSYWMxQnNWRXh6U2xORGEzSnNVVTlCYTI5eE0yaFhjR2hhVFZWNWVsbzRjRVJoV0VKblVVOXNVbFIwTVdNMlNGUTJXWGRvWDFCQllsaEdlR0pGUldJMFVUWnhNbkpyTVUxaWVVOUJjRzkxWlhRdE5GSldXbkE1ZW10NlNHWXRTblY2YWsxVlR6ZFhTa2wxV0VwVmFrRmlhVTFKU0ZGUk1FbGplRzkyTVVGU1dIbzRZakJXUjIxa2NUSkJRbmhDVG5Wa1lscE9hVkpYVURoeVpHWTFjV2g2ZG5nelluWktTRFI0UTA5WUxWVkpTbTVXVjNSeGMyRjZTMnBHUzAxclZVZ3pjVXhaTVZoYWEyUmtNVk5oVDNod01sRWlmUSJ9LCJleHAiOjE4Mjc1ODEzMDAsImlhdCI6MTc5NjA0NTMwMCwiaWQiOiJ1cm46dXVpZDo3Mzg0YjczOC1jZWNmLTRkZjItOTgxZi0yMGQ0ZjU5ZDJhMzciLCJpc3MiOiJkaWQ6andrOmV5SmxJam9pUVZGQlFpSXNJbXQwZVNJNklsSlRRU0lzSW00aU9pSjRVUzFrYkY5RGJubFNTMnMxTVRKUWFHUmZUbTFTTTFkNUxYRmpWRVJZVkdab1psb3RZeTE0UW1Wa1gybzBPV0kzYm1ad2NUVmtNWEUxZDNWcWVqQmtabXd6ZEhOWmJsSjVYMEZUWmxsdFpsaDZaM05ZVlZKRFVVcFNPREZ3UzJOalgwRm5lak5IY1dwTE1FUk5jM28xWjFkQ01UZGFabTFPVldodGVITlRjRk5qTmpSYWMxQnNWRXh6U2xORGEzSnNVVTlCYTI5eE0yaFhjR2hhVFZWNWVsbzRjRVJoV0VKblVVOXNVbFIwTVdNMlNGUTJXWGRvWDFCQllsaEdlR0pGUldJMFVUWnhNbkpyTVUxaWVVOUJjRzkxWlhRdE5GSldXbkE1ZW10NlNHWXRTblY2YWsxVlR6ZFhTa2wxV0VwVmFrRmlhVTFKU0ZGUk1FbGplRzkyTVVGU1dIbzRZakJXUjIxa2NUSkJRbmhDVG5Wa1lscE9hVkpYVURoeVpHWTFjV2g2ZG5nelluWktTRFI0UTA5WUxWVkpTbTVXVjNSeGMyRjZTMnBHUzAxclZVZ3pjVXhaTVZoYWEyUmtNVk5oVDNod01sRWlmUSIsImlzc3VlciI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lKNFVTMWtiRjlEYm5sU1MyczFNVEpRYUdSZlRtMVNNMWQ1TFhGalZFUllWR1pvWmxvdFl5MTRRbVZrWDJvME9XSTNibVp3Y1RWa01YRTFkM1ZxZWpCa1ptd3pkSE5aYmxKNVgwRlRabGx0WmxoNlozTllWVkpEVVVwU09ERndTMk5qWDBGbmVqTkhjV3BMTUVSTmMzbzFaMWRDTVRkYVptMU9WV2h0ZUhOVGNGTmpOalJhYzFCc1ZFeHpTbE5EYTNKc1VVOUJhMjl4TTJoWGNHaGFUVlY1ZWxvNGNFUmhXRUpuVVU5c1VsUjBNV00yU0ZRMldYZG9YMUJCWWxoR2VHSkZSV0kwVVRaeE1uSnJNVTFpZVU5QmNHOTFaWFF0TkZKV1duQTVlbXQ2U0dZdFNuVjZhazFWVHpkWFNrbDFXRXBWYWtGaWFVMUpTRkZSTUVsamVHOTJNVUZTV0hvNFlqQldSMjFrY1RKQlFuaENUblZrWWxwT2FWSlhVRGh5WkdZMWNXaDZkbmd6WW5aS1NEUjRRMDlZTFZWSlNtNVdWM1J4YzJGNlMycEdTMDFyVlVnemNVeFpNVmhhYTJSa01WTmhUM2h3TWxFaWZRIiwianRpIjoidXJuOnV1aWQ6NzM4NGI3MzgtY2VjZi00ZGYyLTk4MWYtMjBkNGY1OWQyYTM3Iiwic3ViIjoiZGlkOmp3azpleUpsSWpvaVFWRkJRaUlzSW10MGVTSTZJbEpUUVNJc0ltNGlPaUo0VVMxa2JGOURibmxTUzJzMU1USlFhR1JmVG0xU00xZDVMWEZqVkVSWVZHWm9abG90WXkxNFFtVmtYMm8wT1dJM2JtWndjVFZrTVhFMWQzVnFlakJrWm13emRITlpibEo1WDBGVFpsbHRabGg2WjNOWVZWSkRVVXBTT0RGd1MyTmpYMEZuZWpOSGNXcExNRVJOYzNvMVoxZENNVGRhWm0xT1ZXaHRlSE5UY0ZOak5qUmFjMUJzVkV4elNsTkRhM0pzVVU5QmEyOXhNMmhYY0doYVRWVjVlbG80Y0VSaFdFSm5VVTlzVWxSME1XTTJTRlEyV1hkb1gxQkJZbGhHZUdKRlJXSTBVVFp4TW5Kck1VMWllVTlCY0c5MVpYUXRORkpXV25BNWVtdDZTR1l0U25WNmFrMVZUemRYU2tsMVdFcFZha0ZpYVUxSlNGRlJNRWxqZUc5Mk1VRlNXSG80WWpCV1IyMWtjVEpCUW5oQ1RuVmtZbHBPYVZKWFVEaHlaR1kxY1doNmRuZ3pZblpLU0RSNFEwOVlMVlZKU201V1YzUnhjMkY2UzJwR1MwMXJWVWd6Y1V4Wk1WaGFhMlJrTVZOaFQzaHdNbEVpZlEiLCJ0eXBlIjpbIlZlcmlmaWFibGVDcmVkZW50aWFsIiwiZ3g6VGVybXNBbmRDb25kaXRpb25zIl0sInZhbGlkRnJvbSI6IjIwMjYtMTEtMzBUMTM6Mjg6MjAuMjg0MTc0Mzk2WiIsInZhbGlkVW50aWwiOiIyMDI3LTExLTMwVDEzOjI4OjIwLjI4NDE3NDM5NloifQ.tRFT3QzMmJQHf0lQBdqUi5iyB3zGlKOKk77D8Urgv6iHhYSA1xG7vBLiuWpmcnXE6_0UdP8Op4I7Ipo0vBQK6XqJquyyeU4ML27TWf1OAG4k2JnqaeJA8WtwC9mbPtO_sTL_XC9NJWY7IEG6WwJRBnaxv7zBQ9plgxxQBVzTfMgUeSjjKec6ojqfd7ZWXoJMZPApuebTfnVZx8jguuUcmrAVa7QKjjQXJ7j0o7TNDHsA164qRMGYfhIOlykYwX1LDQST9YPmDLoFpSKEPZJk_BpiqlAZQs3qjkMCVa5M7uvJcgEkco3-nUsuLzX-6Xb4Jk8i6PlpR9mrig5XcyuG8Q"	"gx:TermsAndConditions"	jwt_vc_json	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ	{"id": "urn:uuid:7384b738-cecf-4df2-981f-20d4f59d2a37", "type": ["VerifiableCredential", "gx:TermsAndConditions"], "issuer": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ", "@context": ["https://www.w3.org/ns/credentials/v2"], "validFrom": "2026-11-30T13:28:20.284174396Z", "validUntil": "2027-11-30T13:28:20.284174396Z", "credentialSubject": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ", "gx:url": "https://gaia-x.eu/.well-known/terms-and-conditions.json#cs", "gx:hash": "4bd7554097444c960292b4726c2efa1373485e8a5565d94d41195214c5e0ceb3"}}	2027-11-30 13:28:20.284174+00	2026-11-30 13:28:20.294314+00
urn:uuid:96f92a34-c653-40ce-aadd-a3d18bac3772	"eyJhbGciOiJSUzI1NiIsInR5cCI6InZjK2xkK2pzb24rand0IiwiY3R5IjoidmMrbGQranNvbiIsImtpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lJeVRsWnZjMUpMUlUxWlJGRTRVVmxuWDNOMFIxODFSVXh3V0dOR1ZtRlNiMGMzVW5abE9GcEpjMkZFTVZOUFpqUkhObEZoTmt4MVJUTnZWSFZPZVdaMk1WWm5iVTFYVlZKeVNuWkZURzV3WTJ4S1RFTnNTMnhEZEhJd1FuTm9XWGxNZDFaZldFWXpOREpqZWtsTVpHVmFNbTA0WmxwV2FqVlFTazB3YkRsMVV6Uk5abFpXVm1WbWJFSXlSR3RFWTFNdGFtWldRWGhWVFRrMVgydHBOelJ5TW14YWJXRnNZbWd5YjNRMlQzRjRTRmxzTWsxRGIwZ3labVI0T0d3elFWUnhhWEZXZEhJdGNWSktXV2R1WkVkaVEyUlNlV1ptVUdFeWFURm5lbnA0YzFoRVNETnRibmN4YUhSWFdESlhRamxGTXpJdGJYSTJUUzFrWVZoWWIzaExjRTR3TVZGbGVtWnpTVFYzTlRscFNHZDJjMnRyVlc1M1lYcHlUSGhrVlhWbFYwTjNhRFphVmt4UFFsazVNVVZoV0dabVZGVkllREZMZWtaS1RtaEVXVlpSVVROU2VIUnZkV2hYZFZZdGEzUTJWVzVLVFZFaWZRIzAifQ.eyJAY29udGV4dCI6WyJodHRwczovL3d3dy53My5vcmcvbnMvY3JlZGVudGlhbHMvdjIiXSwiY3JlZGVudGlhbFN1YmplY3QiOnsiZ3g6Y29tcGxpYW50Q3JlZGVudGlhbHMiOlt7ImRpZ2VzdFNSSSI6InNoYTI1Ni0rT1N5SS9aeG4xMzgxcEZna2tRUytrWkxpdU90aG03eGFPRzg2bExSYTlrPSIsImd4OmNyZWRlbnRpYWxUeXBlIjoiZ3g6VmF0SWQifSx7ImRpZ2VzdFNSSSI6InNoYTI1Ni15VlpnellxYUwvTWdhWEVzdUN1WnA3VjhUMktIKzZ0S0Z4UlhycjZRclpRPSIsImd4OmNyZWRlbnRpYWxUeXBlIjoiZ3g6TGVnYWxQZXJzb24ifSx7ImRpZ2VzdFNSSSI6InNoYTI1Ni13V3doWUJxc05wLzduSmdSb0FrSjY4S21pL0pnbDFoWVAyNTdnTU51OEdzPSIsImd4OmNyZWRlbnRpYWxUeXBlIjoiZ3g6VGVybXNBbmRDb25kaXRpb25zIn1dLCJneDplbmdpbmVWZXJzaW9uIjoiMi4xMS4wIiwiZ3g6bGFiZWxMZXZlbCI6IlNDIiwiZ3g6cnVsZXNWZXJzaW9uIjoiQ0QyNS4xMCIsImd4OnZhbGlkYXRlZENyaXRlcmlhIjpbImh0dHBzOi8vZG9jcy5nYWlhLXguZXUvcG9saWN5LXJ1bGVzLWNvbW1pdHRlZS9jb21wbGlhbmNlLWRvY3VtZW50LzI1LjEwL2NyaXRlcmlhX3BhcnRpY2lwYW50LyNQQTEuMSJdLCJpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lKNFVTMWtiRjlEYm5sU1MyczFNVEpRYUdSZlRtMVNNMWQ1TFhGalZFUllWR1pvWmxvdFl5MTRRbVZrWDJvME9XSTNibVp3Y1RWa01YRTFkM1ZxZWpCa1ptd3pkSE5aYmxKNVgwRlRabGx0WmxoNlozTllWVkpEVVVwU09ERndTMk5qWDBGbmVqTkhjV3BMTUVSTmMzbzFaMWRDTVRkYVptMU9WV2h0ZUhOVGNGTmpOalJhYzFCc1ZFeHpTbE5EYTNKc1VVOUJhMjl4TTJoWGNHaGFUVlY1ZWxvNGNFUmhXRUpuVVU5c1VsUjBNV00yU0ZRMldYZG9YMUJCWWxoR2VHSkZSV0kwVVRaeE1uSnJNVTFpZVU5QmNHOTFaWFF0TkZKV1duQTVlbXQ2U0dZdFNuVjZhazFWVHpkWFNrbDFXRXBWYWtGaWFVMUpTRkZSTUVsamVHOTJNVUZTV0hvNFlqQldSMjFrY1RKQlFuaENUblZrWWxwT2FWSlhVRGh5WkdZMWNXaDZkbmd6WW5aS1NEUjRRMDlZTFZWSlNtNVdWM1J4YzJGNlMycEdTMDFyVlVnemNVeFpNVmhhYTJSa01WTmhUM2h3TWxFaWZRIn0sImV4cCI6MTgyNzU4MTMwMCwiaWF0IjoxNzk2MDQ1MzAwLCJpZCI6InVybjp1dWlkOjk2ZjkyYTM0LWM2NTMtNDBjZS1hYWRkLWEzZDE4YmFjMzc3MiIsImlzcyI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lJeVRsWnZjMUpMUlUxWlJGRTRVVmxuWDNOMFIxODFSVXh3V0dOR1ZtRlNiMGMzVW5abE9GcEpjMkZFTVZOUFpqUkhObEZoTmt4MVJUTnZWSFZPZVdaMk1WWm5iVTFYVlZKeVNuWkZURzV3WTJ4S1RFTnNTMnhEZEhJd1FuTm9XWGxNZDFaZldFWXpOREpqZWtsTVpHVmFNbTA0WmxwV2FqVlFTazB3YkRsMVV6Uk5abFpXVm1WbWJFSXlSR3RFWTFNdGFtWldRWGhWVFRrMVgydHBOelJ5TW14YWJXRnNZbWd5YjNRMlQzRjRTRmxzTWsxRGIwZ3labVI0T0d3elFWUnhhWEZXZEhJdGNWSktXV2R1WkVkaVEyUlNlV1ptVUdFeWFURm5lbnA0YzFoRVNETnRibmN4YUhSWFdESlhRamxGTXpJdGJYSTJUUzFrWVZoWWIzaExjRTR3TVZGbGVtWnpTVFYzTlRscFNHZDJjMnRyVlc1M1lYcHlUSGhrVlhWbFYwTjNhRFphVmt4UFFsazVNVVZoV0dabVZGVkllREZMZWtaS1RtaEVXVlpSVVROU2VIUnZkV2hYZFZZdGEzUTJWVzVLVFZFaWZRIiwiaXNzdWVyIjp7ImlkIjoiZGlkOmp3azpleUpsSWpvaVFWRkJRaUlzSW10MGVTSTZJbEpUUVNJc0ltNGlPaUl5VGxadmMxSkxSVTFaUkZFNFVWbG5YM04wUjE4MVJVeHdXR05HVm1GU2IwYzNVblpsT0ZwSmMyRkVNVk5QWmpSSE5sRmhOa3gxUlROdlZIVk9lV1oyTVZabmJVMVhWVkp5U25aRlRHNXdZMnhLVEVOc1MyeERkSEl3UW5Ob1dYbE1kMVpmV0VZek5ESmpla2xNWkdWYU1tMDRabHBXYWpWUVNrMHdiRGwxVXpSTlpsWldWbVZtYkVJeVJHdEVZMU10YW1aV1FYaFZUVGsxWDJ0cE56UnlNbXhhYldGc1ltZ3liM1EyVDNGNFNGbHNNazFEYjBneVptUjRPR3d6UVZSeGFYRldkSEl0Y1ZKS1dXZHVaRWRpUTJSU2VXWm1VR0V5YVRGbmVucDRjMWhFU0ROdGJuY3hhSFJYV0RKWFFqbEZNekl0YlhJMlRTMWtZVmhZYjNoTGNFNHdNVkZsZW1aelNUVjNOVGxwU0dkMmMydHJWVzUzWVhweVRIaGtWWFZsVjBOM2FEWmFWa3hQUWxrNU1VVmhXR1ptVkZWSWVERkxla1pLVG1oRVdWWlJVVE5TZUhSdmRXaFhkVll0YTNRMlZXNUtUVkVpZlEiLCJuYW1lIjoiSGVpbWRhbGxBdXRob3JpdHkifSwianRpIjoidXJuOnV1aWQ6OTZmOTJhMzQtYzY1My00MGNlLWFhZGQtYTNkMThiYWMzNzcyIiwic3ViIjoiZGlkOmp3azpleUpsSWpvaVFWRkJRaUlzSW10MGVTSTZJbEpUUVNJc0ltNGlPaUo0VVMxa2JGOURibmxTUzJzMU1USlFhR1JmVG0xU00xZDVMWEZqVkVSWVZHWm9abG90WXkxNFFtVmtYMm8wT1dJM2JtWndjVFZrTVhFMWQzVnFlakJrWm13emRITlpibEo1WDBGVFpsbHRabGg2WjNOWVZWSkRVVXBTT0RGd1MyTmpYMEZuZWpOSGNXcExNRVJOYzNvMVoxZENNVGRhWm0xT1ZXaHRlSE5UY0ZOak5qUmFjMUJzVkV4elNsTkRhM0pzVVU5QmEyOXhNMmhYY0doYVRWVjVlbG80Y0VSaFdFSm5VVTlzVWxSME1XTTJTRlEyV1hkb1gxQkJZbGhHZUdKRlJXSTBVVFp4TW5Kck1VMWllVTlCY0c5MVpYUXRORkpXV25BNWVtdDZTR1l0U25WNmFrMVZUemRYU2tsMVdFcFZha0ZpYVUxSlNGRlJNRWxqZUc5Mk1VRlNXSG80WWpCV1IyMWtjVEpCUW5oQ1RuVmtZbHBPYVZKWFVEaHlaR1kxY1doNmRuZ3pZblpLU0RSNFEwOVlMVlZKU201V1YzUnhjMkY2UzJwR1MwMXJWVWd6Y1V4Wk1WaGFhMlJrTVZOaFQzaHdNbEVpZlEiLCJ0eXBlIjpbIlZlcmlmaWFibGVDcmVkZW50aWFsIiwiZ3g6TGFiZWxDcmVkZW50aWFsIl0sInZhbGlkRnJvbSI6IjIwMjYtMTEtMzBUMTM6Mjg6MjAuNDc1ODgwNDcwWiIsInZhbGlkVW50aWwiOiIyMDI3LTExLTMwVDEzOjI4OjIwLjQ3NTg4MDQ3MFoifQ.nsIoMX_rUBkCcBGLKKRIxHl3JI8E8v5sNV-AcIaeFyyfdGLkLh1d6sJ2TlouY4tRnY5hrT_8aOupB6IMZsqjhBFfTJk40sD2SWQU-JrGfWCExveB3sZMFKOv-f8zGIg9M10ZctmL6raZ80bSCq8mRoa1Ui97bu3RYiuCWMN0HgbG9XldEfEoOOvhcg_hfi4MK66X80hMVwAPR8_FqgEaZtF3iiXs1o3iQCd8gt_07RVk4ULfglr9bya92j5fd-mNsQ3TtOwR05Y6yPkmKY12bjuMq-t-Y2mhzbqP1LqcfQGKN2OyZdvg6v5oBD7LB9LC3MyvbY48zex7WbhMsPR9sA"	"gx:LabelCredential"	jwt_vc_json	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	{"id": "urn:uuid:96f92a34-c653-40ce-aadd-a3d18bac3772", "type": ["VerifiableCredential", "gx:LabelCredential"], "issuer": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ", "name": "HeimdallAuthority"}, "@context": ["https://www.w3.org/ns/credentials/v2"], "validFrom": "2026-11-30T13:28:20.475880470Z", "validUntil": "2027-11-30T13:28:20.475880470Z", "credentialSubject": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ4US1kbF9DbnlSS2s1MTJQaGRfTm1SM1d5LXFjVERYVGZoZlotYy14QmVkX2o0OWI3bmZwcTVkMXE1d3VqejBkZmwzdHNZblJ5X0FTZlltZlh6Z3NYVVJDUUpSODFwS2NjX0FnejNHcWpLMERNc3o1Z1dCMTdaZm1OVWhteHNTcFNjNjRac1BsVExzSlNDa3JsUU9Ba29xM2hXcGhaTVV5elo4cERhWEJnUU9sUlR0MWM2SFQ2WXdoX1BBYlhGeGJFRWI0UTZxMnJrMU1ieU9BcG91ZXQtNFJWWnA5emt6SGYtSnV6ak1VTzdXSkl1WEpVakFiaU1JSFFRMEljeG92MUFSWHo4YjBWR21kcTJBQnhCTnVkYlpOaVJXUDhyZGY1cWh6dngzYnZKSDR4Q09YLVVJSm5WV3Rxc2F6S2pGS01rVUgzcUxZMVhaa2RkMVNhT3hwMlEifQ", "gx:labelLevel": "SC", "gx:rulesVersion": "CD25.10", "gx:engineVersion": "2.11.0", "gx:validatedCriteria": ["https://docs.gaia-x.eu/policy-rules-committee/compliance-document/25.10/criteria_participant/#PA1.1"], "gx:compliantCredentials": [{"digestSRI": "sha256-+OSyI/Zxn1381pFgkkQS+kZLiuOthm7xaOG86lLRa9k=", "gx:credentialType": "gx:VatId"}, {"digestSRI": "sha256-yVZgzYqaL/MgaXEsuCuZp7V8T2KH+6tKFxRXrr6QrZQ=", "gx:credentialType": "gx:LegalPerson"}, {"digestSRI": "sha256-wWwhYBqsNp/7nJgRoAkJ68Kmi/Jgl1hYP257gMNu8Gs=", "gx:credentialType": "gx:TermsAndConditions"}]}}	2027-11-30 13:28:20.47588+00	2026-11-30 13:28:20.490353+00
\.


--
-- Name: catalog_catalogs catalog_catalogs_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.catalog_catalogs
    ADD CONSTRAINT catalog_catalogs_pkey PRIMARY KEY (id);


--
-- Name: catalog_data_services catalog_data_services_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.catalog_data_services
    ADD CONSTRAINT catalog_data_services_pkey PRIMARY KEY (id);


--
-- Name: catalog_datasets catalog_datasets_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.catalog_datasets
    ADD CONSTRAINT catalog_datasets_pkey PRIMARY KEY (id);


--
-- Name: catalog_distributions catalog_distributions_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.catalog_distributions
    ADD CONSTRAINT catalog_distributions_pkey PRIMARY KEY (id);


--
-- Name: catalog_odrl_offers catalog_odrl_offers_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.catalog_odrl_offers
    ADD CONSTRAINT catalog_odrl_offers_pkey PRIMARY KEY (id);


--
-- Name: connector_distro_relations connector_distro_relations_connector_instance_id_key; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.connector_distro_relations
    ADD CONSTRAINT connector_distro_relations_connector_instance_id_key UNIQUE (connector_instance_id);


--
-- Name: connector_distro_relations connector_distro_relations_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.connector_distro_relations
    ADD CONSTRAINT connector_distro_relations_pkey PRIMARY KEY (distribution_id);


--
-- Name: connector_instances connector_instances_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.connector_instances
    ADD CONSTRAINT connector_instances_pkey PRIMARY KEY (id);


--
-- Name: dataplane_fields dataplane_fields_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.dataplane_fields
    ADD CONSTRAINT dataplane_fields_pkey PRIMARY KEY (id);


--
-- Name: dataplane_transfer_logs dataplane_transfer_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.dataplane_transfer_logs
    ADD CONSTRAINT dataplane_transfer_logs_pkey PRIMARY KEY (id);


--
-- Name: dataplane_transfers dataplane_transfers_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.dataplane_transfers
    ADD CONSTRAINT dataplane_transfers_pkey PRIMARY KEY (id);


--
-- Name: dataplane_transfers dataplane_transfers_transfer_process_id_key; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.dataplane_transfers
    ADD CONSTRAINT dataplane_transfers_transfer_process_id_key UNIQUE (transfer_process_id);


--
-- Name: dids dids_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.dids
    ADD CONSTRAINT dids_pkey PRIMARY KEY (id);


--
-- Name: keys keys_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.keys
    ADD CONSTRAINT keys_pkey PRIMARY KEY (id);


--
-- Name: keystore_parameters keystore_parameters_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.keystore_parameters
    ADD CONSTRAINT keystore_parameters_pkey PRIMARY KEY (key);


--
-- Name: keystore_secrets keystore_secrets_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.keystore_secrets
    ADD CONSTRAINT keystore_secrets_pkey PRIMARY KEY (key);


--
-- Name: negotiation_agent_agreements negotiation_agent_agreements_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.negotiation_agent_agreements
    ADD CONSTRAINT negotiation_agent_agreements_pkey PRIMARY KEY (id);


--
-- Name: negotiation_agent_identifiers negotiation_agent_identifiers_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.negotiation_agent_identifiers
    ADD CONSTRAINT negotiation_agent_identifiers_pkey PRIMARY KEY (id);


--
-- Name: negotiation_agent_messages negotiation_agent_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.negotiation_agent_messages
    ADD CONSTRAINT negotiation_agent_messages_pkey PRIMARY KEY (id);


--
-- Name: negotiation_agent_offers negotiation_agent_offers_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.negotiation_agent_offers
    ADD CONSTRAINT negotiation_agent_offers_pkey PRIMARY KEY (id);


--
-- Name: negotiation_agent_process negotiation_agent_process_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.negotiation_agent_process
    ADD CONSTRAINT negotiation_agent_process_pkey PRIMARY KEY (id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: participants participants_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.participants
    ADD CONSTRAINT participants_pkey PRIMARY KEY (participant_id);


--
-- Name: policy_templates pk_policy_templates; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.policy_templates
    ADD CONSTRAINT pk_policy_templates PRIMARY KEY (id, version);


--
-- Name: recv_grants recv_grants_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.recv_grants
    ADD CONSTRAINT recv_grants_pkey PRIMARY KEY (id);


--
-- Name: recv_interactions recv_interactions_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.recv_interactions
    ADD CONSTRAINT recv_interactions_pkey PRIMARY KEY (id);


--
-- Name: recv_verification recv_verification_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.recv_verification
    ADD CONSTRAINT recv_verification_pkey PRIMARY KEY (id);


--
-- Name: resources_reqs resources_reqs_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.resources_reqs
    ADD CONSTRAINT resources_reqs_pkey PRIMARY KEY (id);


--
-- Name: seaql_ds_agent_migrations seaql_ds_agent_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.seaql_ds_agent_migrations
    ADD CONSTRAINT seaql_ds_agent_migrations_pkey PRIMARY KEY (version);


--
-- Name: seaql_fafnir_wallet_migrations seaql_fafnir_wallet_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.seaql_fafnir_wallet_migrations
    ADD CONSTRAINT seaql_fafnir_wallet_migrations_pkey PRIMARY KEY (version);


--
-- Name: sent_grants sent_grants_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.sent_grants
    ADD CONSTRAINT sent_grants_pkey PRIMARY KEY (id);


--
-- Name: sent_interactions sent_interactions_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.sent_interactions
    ADD CONSTRAINT sent_interactions_pkey PRIMARY KEY (id);


--
-- Name: sent_verifications sent_verifications_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.sent_verifications
    ADD CONSTRAINT sent_verifications_pkey PRIMARY KEY (id);


--
-- Name: subscriptions subscriptions_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.subscriptions
    ADD CONSTRAINT subscriptions_pkey PRIMARY KEY (id);


--
-- Name: transfer_agent_identifiers transfer_agent_identifiers_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.transfer_agent_identifiers
    ADD CONSTRAINT transfer_agent_identifiers_pkey PRIMARY KEY (id);


--
-- Name: transfer_agent_messages transfer_agent_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.transfer_agent_messages
    ADD CONSTRAINT transfer_agent_messages_pkey PRIMARY KEY (id);


--
-- Name: transfer_agent_process transfer_agent_process_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.transfer_agent_process
    ADD CONSTRAINT transfer_agent_process_pkey PRIMARY KEY (id);


--
-- Name: transfer_events transfer_events_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.transfer_events
    ADD CONSTRAINT transfer_events_pkey PRIMARY KEY (id);


--
-- Name: vcs vcs_pkey; Type: CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.vcs
    ADD CONSTRAINT vcs_pkey PRIMARY KEY (id);


--
-- Name: idx-negotiation_agent_process-properties_gin; Type: INDEX; Schema: public; Owner: eunomia_agent
--

CREATE INDEX "idx-negotiation_agent_process-properties_gin" ON public.negotiation_agent_process USING gin (properties);


--
-- Name: idx-transfer_agent_process-properties_gin; Type: INDEX; Schema: public; Owner: eunomia_agent
--

CREATE INDEX "idx-transfer_agent_process-properties_gin" ON public.transfer_agent_process USING gin (properties);


--
-- Name: idx_connector_template_name_version; Type: INDEX; Schema: public; Owner: eunomia_agent
--

CREATE UNIQUE INDEX idx_connector_template_name_version ON public.connector_templates USING btree (name, version);


--
-- Name: negotiation_agent_agreements fk-negotiation_agreement-message_id; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.negotiation_agent_agreements
    ADD CONSTRAINT "fk-negotiation_agreement-message_id" FOREIGN KEY (negotiation_agent_message_id) REFERENCES public.negotiation_agent_messages(id) ON DELETE CASCADE;


--
-- Name: negotiation_agent_agreements fk-negotiation_agreement-process_id; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.negotiation_agent_agreements
    ADD CONSTRAINT "fk-negotiation_agreement-process_id" FOREIGN KEY (negotiation_agent_process_id) REFERENCES public.negotiation_agent_process(id) ON DELETE CASCADE;


--
-- Name: negotiation_agent_identifiers fk-negotiation_identifiers-process_id; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.negotiation_agent_identifiers
    ADD CONSTRAINT "fk-negotiation_identifiers-process_id" FOREIGN KEY (negotiation_agent_process_id) REFERENCES public.negotiation_agent_process(id) ON DELETE CASCADE;


--
-- Name: negotiation_agent_messages fk-negotiation_messages-process_id; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.negotiation_agent_messages
    ADD CONSTRAINT "fk-negotiation_messages-process_id" FOREIGN KEY (negotiation_agent_process_id) REFERENCES public.negotiation_agent_process(id) ON DELETE CASCADE;


--
-- Name: negotiation_agent_offers fk-negotiation_offer-message_id; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.negotiation_agent_offers
    ADD CONSTRAINT "fk-negotiation_offer-message_id" FOREIGN KEY (negotiation_agent_message_id) REFERENCES public.negotiation_agent_messages(id) ON DELETE CASCADE;


--
-- Name: negotiation_agent_offers fk-negotiation_offer-process_id; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.negotiation_agent_offers
    ADD CONSTRAINT "fk-negotiation_offer-process_id" FOREIGN KEY (negotiation_agent_process_id) REFERENCES public.negotiation_agent_process(id) ON DELETE CASCADE;


--
-- Name: transfer_agent_identifiers fk-transfer_identifiers-process_id; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.transfer_agent_identifiers
    ADD CONSTRAINT "fk-transfer_identifiers-process_id" FOREIGN KEY (transfer_agent_process_id) REFERENCES public.transfer_agent_process(id) ON DELETE CASCADE;


--
-- Name: transfer_agent_messages fk-transfer_messages-process_id; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.transfer_agent_messages
    ADD CONSTRAINT "fk-transfer_messages-process_id" FOREIGN KEY (transfer_agent_process_id) REFERENCES public.transfer_agent_process(id) ON DELETE CASCADE;


--
-- Name: dataplane_fields fk_dataplane_fields_dataplane_process; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.dataplane_fields
    ADD CONSTRAINT fk_dataplane_fields_dataplane_process FOREIGN KEY (dataplane_process_id) REFERENCES public.dataplane_transfers(id) ON DELETE CASCADE;


--
-- Name: catalog_data_services fk_dataservice_catalog; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.catalog_data_services
    ADD CONSTRAINT fk_dataservice_catalog FOREIGN KEY (catalog_id) REFERENCES public.catalog_catalogs(id) ON DELETE CASCADE;


--
-- Name: catalog_datasets fk_dataset_catalog; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.catalog_datasets
    ADD CONSTRAINT fk_dataset_catalog FOREIGN KEY (catalog_id) REFERENCES public.catalog_catalogs(id) ON DELETE CASCADE;


--
-- Name: catalog_distributions fk_distribution_dataset; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.catalog_distributions
    ADD CONSTRAINT fk_distribution_dataset FOREIGN KEY (dataset_id) REFERENCES public.catalog_datasets(id) ON DELETE CASCADE;


--
-- Name: connector_distro_relations fk_instance_template; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.connector_distro_relations
    ADD CONSTRAINT fk_instance_template FOREIGN KEY (connector_instance_id) REFERENCES public.connector_instances(id) ON DELETE RESTRICT;


--
-- Name: connector_instances fk_instance_template; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.connector_instances
    ADD CONSTRAINT fk_instance_template FOREIGN KEY (template_name, template_version) REFERENCES public.connector_templates(name, version) ON DELETE RESTRICT;


--
-- Name: dataplane_transfer_logs fk_logs_transfer_id; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.dataplane_transfer_logs
    ADD CONSTRAINT fk_logs_transfer_id FOREIGN KEY (dataplane_process_id) REFERENCES public.dataplane_transfers(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: notifications fk_notifications_subscriptions; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT fk_notifications_subscriptions FOREIGN KEY (subscription_id) REFERENCES public.subscriptions(id) ON DELETE CASCADE;


--
-- Name: catalog_odrl_offers fk_odrl_offers_template_source; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.catalog_odrl_offers
    ADD CONSTRAINT fk_odrl_offers_template_source FOREIGN KEY (source_template_id, source_template_version) REFERENCES public.policy_templates(id, version) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: transfer_events fk_transfer_events_dataplane_transfer; Type: FK CONSTRAINT; Schema: public; Owner: eunomia_agent
--

ALTER TABLE ONLY public.transfer_events
    ADD CONSTRAINT fk_transfer_events_dataplane_transfer FOREIGN KEY (transfer_id) REFERENCES public.dataplane_transfers(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict WaLoToqCobii1MlCLQs88c1ezHhrMafpAf05mKqLHrO6LRgjr4ktBfVhi1A3CY3

