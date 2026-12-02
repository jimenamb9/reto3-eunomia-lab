--
-- PostgreSQL database dump
--

\restrict GPm20xtjvbgwgJ4cnIVrfM3Dvjof9IcMbClYatpe55bU174zUlFcYrHI4w4BBUg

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
urn:catalog:db672698-a27d-44f6-816a-b682be35e095	\N	\N	\N	urn:catalog:db672698-a27d-44f6-816a-b682be35e095	2026-11-30 13:39:52.222973+00	\N	\N	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ	t
\.


--
-- Data for Name: catalog_data_services; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.catalog_data_services (id, dcat_endpoint_description, dcat_endpoint_url, dct_conforms_to, dct_creator, dct_identifier, dct_issued, dct_modified, dct_title, dct_description, catalog_id, dspace_main_data_service) FROM stdin;
urn:data-service:ea50c9f7-e8f2-4fa3-975f-c80fb2e5ca89	\N	http://172.22.0.6:30604/dsp/current	\N	\N	urn:data-service:ea50c9f7-e8f2-4fa3-975f-c80fb2e5ca89	2026-11-30 13:39:52.232245+00	\N	\N	\N	urn:catalog:db672698-a27d-44f6-816a-b682be35e095	t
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
urn:dataplane-process-log:5098fe04-6a6d-4c65-ac23-50e23511a67c	urn:dataplane-transfer:386942c1-d20c-46a1-9535-b2f15bb799be	\N	INIT	Creation	\N	2026-11-30 14:03:43.974068+00
urn:dataplane-process-log:e3586d4a-8545-4101-9171-4045419d7250	urn:dataplane-transfer:386942c1-d20c-46a1-9535-b2f15bb799be	INIT	CONFIGURING	Update	\N	2026-11-30 14:03:44.303797+00
urn:dataplane-process-log:60a29fdb-d82e-4834-bd0f-574be7ed2932	urn:dataplane-transfer:386942c1-d20c-46a1-9535-b2f15bb799be	CONFIGURING	AUTH	Update	\N	2026-11-30 14:03:44.312156+00
urn:dataplane-process-log:59070446-1902-4f93-84fb-aeec1e61ff69	urn:dataplane-transfer:386942c1-d20c-46a1-9535-b2f15bb799be	AUTH	READY	Update	\N	2026-11-30 14:03:44.318262+00
urn:dataplane-process-log:7eee010e-6fca-4a43-aad8-0da485266b77	urn:dataplane-transfer:386942c1-d20c-46a1-9535-b2f15bb799be	READY	STARTED	Update	\N	2026-11-30 14:03:44.322694+00
urn:dataplane-process-log:b19fc8e6-cd9a-408b-b86d-d31138b54f2a	urn:dataplane-transfer:386942c1-d20c-46a1-9535-b2f15bb799be	STARTED	STOPPED	Update	\N	2026-11-30 14:03:44.424817+00
urn:dataplane-process-log:c8d15463-d54b-41f9-9dee-e473707baf1b	urn:dataplane-transfer:386942c1-d20c-46a1-9535-b2f15bb799be	STOPPED	STARTED	Update	\N	2026-11-30 14:03:44.46502+00
urn:dataplane-process-log:48ae5174-f10b-4c62-80af-36a88c0282fd	urn:dataplane-transfer:386942c1-d20c-46a1-9535-b2f15bb799be	STARTED	STOPPED	Update	\N	2026-11-30 14:03:44.495671+00
urn:dataplane-process-log:d89cd8af-e9dd-47f5-9d32-306011dd52ae	urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7	\N	INIT	Creation	\N	2026-11-30 14:03:44.522457+00
urn:dataplane-process-log:90138c39-a1c0-424c-884a-b79990331652	urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7	INIT	CONFIGURING	Update	\N	2026-11-30 14:03:44.527961+00
urn:dataplane-process-log:52f6ddcd-fa34-4cd7-a7c1-7e242d730398	urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7	CONFIGURING	AUTH	Update	\N	2026-11-30 14:03:44.536098+00
urn:dataplane-process-log:b83cd0de-9ae4-4ed1-a50b-b50814dfe2de	urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7	AUTH	READY	Update	\N	2026-11-30 14:03:44.54763+00
urn:dataplane-process-log:7169a901-7da5-4dfb-bfec-655ba0cba9a1	urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7	READY	SUBSCRIBING	Update	\N	2026-11-30 14:03:44.714083+00
urn:dataplane-process-log:44cadeab-7a07-42d5-9abe-ed2dfd2cd861	urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7	SUBSCRIBING	STARTED	Update	\N	2026-11-30 14:03:44.721088+00
urn:dataplane-process-log:c987d295-4355-4d4a-ba07-6a27727c6e64	urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7	STARTED	UNSUBSCRIBING	Update	\N	2026-11-30 14:03:45.904341+00
urn:dataplane-process-log:35c91f53-1026-492c-885f-3cb3f500a9dc	urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7	UNSUBSCRIBING	STOPPED	Update	\N	2026-11-30 14:03:45.911517+00
\.


--
-- Data for Name: dataplane_transfers; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.dataplane_transfers (id, transfer_process_id, role, interaction_mode, state, connector_instance_id, ingress_config, egress_config, flow_control, created_at, updated_at) FROM stdin;
urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7	urn:transfer-process:dcaab309-75f2-4f97-8705-97e641c1f29a	Consumer	Push	STOPPED	\N	{"HttpListener": {"path": "/dataplane/proxy/urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7", "token": null, "token_type": null}}	{"HttpProxy": {"path": "http://host.docker.internal:1290/events", "token": null, "token_type": null}}	{"auth": {"type": "NO_AUTH"}, "subscription": null, "unsubscription": null}	2026-11-30 14:03:44.519979+00	2026-11-30 14:03:45.908147+00
urn:dataplane-transfer:386942c1-d20c-46a1-9535-b2f15bb799be	urn:transfer-process:4e967b4b-8532-46d1-8eea-3ff267847561	Consumer	Pull	STOPPED	\N	{"HttpListener": {"path": "/dataplane/proxy/urn:dataplane-transfer:386942c1-d20c-46a1-9535-b2f15bb799be", "token": null, "token_type": null}}	{"HttpProxy": {"path": "http://172.22.0.2:30601/dataplane/proxy/urn:dataplane-transfer:9c2253cd-1a7e-4193-90f3-a04e582e844b", "token": null, "token_type": null}}	{"auth": {"type": "NO_AUTH"}, "subscription": null, "unsubscription": null}	2026-11-30 14:03:43.966676+00	2026-11-30 14:03:44.494613+00
\.


--
-- Data for Name: dids; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.dids (id, did, alias, "default", type, keys, default_key, did_document, service) FROM stdin;
1024021c-25e1-473c-8ebe-aaafefb3addf	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ	base	t	jwk	[{"fragment": "0", "internal": "private_key.json.example"}]	{"fragment": "0", "internal": "private_key.json.example"}	{"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ", "service": [{"type": "AuthorizationServer", "serviceEndpoint": "http://172.22.0.6:30604/api/v1/gate/access"}], "@context": ["https://www.w3.org/ns/did/v1.1"], "verificationMethod": [{"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ#0", "type": "JsonWebKey", "controller": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ", "publicKeyJwk": {"e": "AQAB", "n": "zwi3htyFLwG_4Fr2MYs8YJpAi9KzeAX5OOKdU3W0U-QFQZaUQrsY3u0AlynFhf2EiHLkmkB6-W9Mk-jmmFci9uhNhF_TJ7tGX_b-XxbtZLt_aDbFfHGQN3TtfAKRW1Ard_7YXQVAn-fGxRotvHhPUjfiv49meAsBgOxBFLusdjfTXsGyCxlh0t05-Ly2EZE-UX_HBD3noWw-iiO6cIBVf-9b8xxkBGZg3KC49EeeL5pjgEHZw3suLVmupusV03gI2l8MXEvWn8zwnlwzDnvqIX0qJNm3_IibW3naVvdWAJOsnMM0NbBUEKniHiz-LfeEIxb_NbJTsQZLs6o0qGWGiQ", "kty": "RSA"}}]}	[{"type": "AuthorizationServer", "serviceEndpoint": "http://172.22.0.6:30604/api/v1/gate/access"}]
\.


--
-- Data for Name: keys; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.keys (id, alias, kty, crv, created_at) FROM stdin;
private_key.json.example	base	RSA	\N	2026-11-30 13:39:51.873112+00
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
urn:agreement:d36df61c-a346-499d-97d6-b28201c5f496	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	urn:negotiation-message:2e054b7b-2cb7-4368-8931-071f22301856	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJyYTdoOWx3UVg5OVJKWU9oZkdfY09FcDlFNHkxN2hxdlhHZnJ5aFV2b3RldExWRzF0NHpRX3JBUnNsNG1vRjlmODIyb2VMMlVwbDZQS2dxQ3pyTXd3Y0Yzc2FuUkxfekJNUkVMZDEyS0ZPdjlGNU8tR05BSXJ4TXdPcG9DSlNfTV9Pa1BRWkpZWVQzc1E3RzBSZ1lkQnBCMjFnZ1VsTDVkNVVMV2hwTmhTRkI0ZzJPUV9wbXVPNjFHZVAtWXJZT2NvdzFHWEk2TEdEVUFwN01yN0pNM3UxLUxYeUwyaEZLZUxQTk93LVliQ3F1WnpDYW0xUlNDbllsMnlwNGphcG1BUDc2UzFGNldqdlNhcDJicFA5MzdRRWpiYkpmNzc5ODdaQ1UwT043OW9ncGh0MjA4eDUzZmZ4U0VNMnB2MXJJZGg3MlJRZGhDS1RTeHBsU3Y2Nkd3UXcifQ	{"@id": "urn:agreement:d36df61c-a346-499d-97d6-b28201c5f496", "@type": "Agreement", "target": "urn:dataset:da8ab40d-9aeb-4e3e-a18b-c5d6e7af6120", "assignee": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ", "assigner": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJyYTdoOWx3UVg5OVJKWU9oZkdfY09FcDlFNHkxN2hxdlhHZnJ5aFV2b3RldExWRzF0NHpRX3JBUnNsNG1vRjlmODIyb2VMMlVwbDZQS2dxQ3pyTXd3Y0Yzc2FuUkxfekJNUkVMZDEyS0ZPdjlGNU8tR05BSXJ4TXdPcG9DSlNfTV9Pa1BRWkpZWVQzc1E3RzBSZ1lkQnBCMjFnZ1VsTDVkNVVMV2hwTmhTRkI0ZzJPUV9wbXVPNjFHZVAtWXJZT2NvdzFHWEk2TEdEVUFwN01yN0pNM3UxLUxYeUwyaEZLZUxQTk93LVliQ3F1WnpDYW0xUlNDbllsMnlwNGphcG1BUDc2UzFGNldqdlNhcDJicFA5MzdRRWpiYkpmNzc5ODdaQ1UwT043OW9ncGh0MjA4eDUzZmZ4U0VNMnB2MXJJZGg3MlJRZGhDS1RTeHBsU3Y2Nkd3UXcifQ", "timestamp": "1796047423", "obligation": [], "permission": [{"action": "use", "constraint": [{"operator": "eq", "leftOperand": "userId", "rightOperand": "did:web:university.upm.es"}]}], "prohibition": []}	urn:dataset:da8ab40d-9aeb-4e3e-a18b-c5d6e7af6120	ACTIVE	2026-11-30 14:03:43.844371+00	2026-11-30 14:03:43.953907+00
\.


--
-- Data for Name: negotiation_agent_identifiers; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.negotiation_agent_identifiers (id, negotiation_agent_process_id, id_key, id_value) FROM stdin;
urn:negotiation-process-identifier:e8a25131-388f-4d4c-a821-aa56c0523a61	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	consumerPid	urn:consumer-pid:d077b96c-d757-441e-b511-34878d13ed9f
urn:negotiation-process-identifier:f8c71970-c1d9-4000-a6a5-de00027acbbc	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	providerPid	urn:provider-pid:cc4fe200-520b-45d6-881a-b696bcde1b61
\.


--
-- Data for Name: negotiation_agent_messages; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.negotiation_agent_messages (id, negotiation_agent_process_id, created_at, direction, protocol, message_type, state_transition_from, state_transition_to, payload) FROM stdin;
urn:negotiation-message:30314d4a-d35b-4b36-a1d7-661c944c11c6	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	2026-11-30 14:03:43.65957+00	OUTBOUND	DSP	ContractRequestMessage	-	REQUESTED	{"@type": "ContractRequestMessage", "offer": {"@id": "urn:odrl-policy:3d04d4ad-acd4-4489-8b95-bf609d1fe299", "@type": "Offer", "target": "urn:dataset:da8ab40d-9aeb-4e3e-a18b-c5d6e7af6120", "obligation": [], "permission": [{"action": "use", "constraint": [{"operator": "eq", "leftOperand": "userId", "rightOperand": "did:web:university.upm.es"}]}], "prohibition": []}, "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "callbackAddress": "http://172.22.0.6:30604/dsp/current", "providerAddress": "http://172.22.0.2:30601/dsp/current", "associatedAgentPeer": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJyYTdoOWx3UVg5OVJKWU9oZkdfY09FcDlFNHkxN2hxdlhHZnJ5aFV2b3RldExWRzF0NHpRX3JBUnNsNG1vRjlmODIyb2VMMlVwbDZQS2dxQ3pyTXd3Y0Yzc2FuUkxfekJNUkVMZDEyS0ZPdjlGNU8tR05BSXJ4TXdPcG9DSlNfTV9Pa1BRWkpZWVQzc1E3RzBSZ1lkQnBCMjFnZ1VsTDVkNVVMV2hwTmhTRkI0ZzJPUV9wbXVPNjFHZVAtWXJZT2NvdzFHWEk2TEdEVUFwN01yN0pNM3UxLUxYeUwyaEZLZUxQTk93LVliQ3F1WnpDYW0xUlNDbllsMnlwNGphcG1BUDc2UzFGNldqdlNhcDJicFA5MzdRRWpiYkpmNzc5ODdaQ1UwT043OW9ncGh0MjA4eDUzZmZ4U0VNMnB2MXJJZGg3MlJRZGhDS1RTeHBsU3Y2Nkd3UXcifQ"}
urn:negotiation-message:3ca50e29-5e73-4147-8443-5c217d699755	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	2026-11-30 14:03:43.691755+00	INBOUND	DSP	ContractOfferMessage	REQUESTED	OFFERED	{"@type": "ContractOfferMessage", "offer": {"@id": "urn:odrl-policy:3d04d4ad-acd4-4489-8b95-bf609d1fe299", "@type": "Offer", "target": "urn:dataset:da8ab40d-9aeb-4e3e-a18b-c5d6e7af6120", "obligation": [], "permission": [{"action": "use", "constraint": [{"operator": "eq", "leftOperand": "userId", "rightOperand": "did:web:university.upm.es"}]}], "prohibition": []}, "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:d077b96c-d757-441e-b511-34878d13ed9f", "providerPid": "urn:provider-pid:cc4fe200-520b-45d6-881a-b696bcde1b61"}
urn:negotiation-message:d71422db-ea2e-4ebc-bb21-8674a7c51705	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	2026-11-30 14:03:43.744664+00	OUTBOUND	DSP	ContractRequestMessage	OFFERED	REQUESTED	{"@type": "ContractRequestMessage", "offer": {"@id": "urn:odrl-policy:3d04d4ad-acd4-4489-8b95-bf609d1fe299", "@type": "Offer", "target": "urn:dataset:da8ab40d-9aeb-4e3e-a18b-c5d6e7af6120", "obligation": [], "permission": [{"action": "use", "constraint": [{"operator": "eq", "leftOperand": "userId", "rightOperand": "did:web:university.upm.es"}]}], "prohibition": []}, "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:d077b96c-d757-441e-b511-34878d13ed9f", "providerPid": "urn:provider-pid:cc4fe200-520b-45d6-881a-b696bcde1b61"}
urn:negotiation-message:d52e57be-e841-4ddf-8dda-e2b9fa335e8d	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	2026-11-30 14:03:43.777495+00	INBOUND	DSP	ContractOfferMessage	REQUESTED	OFFERED	{"@type": "ContractOfferMessage", "offer": {"@id": "urn:odrl-policy:3d04d4ad-acd4-4489-8b95-bf609d1fe299", "@type": "Offer", "target": "urn:dataset:da8ab40d-9aeb-4e3e-a18b-c5d6e7af6120", "obligation": [], "permission": [{"action": "use", "constraint": [{"operator": "eq", "leftOperand": "userId", "rightOperand": "did:web:university.upm.es"}]}], "prohibition": []}, "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:d077b96c-d757-441e-b511-34878d13ed9f", "providerPid": "urn:provider-pid:cc4fe200-520b-45d6-881a-b696bcde1b61"}
urn:negotiation-message:2f6afbe0-9f13-43a7-a110-f2489dbff17d	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	2026-11-30 14:03:43.81875+00	OUTBOUND	DSP	ContractNegotiationEventMessage	OFFERED	ACCEPTED	{"@type": "ContractNegotiationEventMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:d077b96c-d757-441e-b511-34878d13ed9f", "providerPid": "urn:provider-pid:cc4fe200-520b-45d6-881a-b696bcde1b61"}
urn:negotiation-message:2e054b7b-2cb7-4368-8931-071f22301856	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	2026-11-30 14:03:43.842813+00	INBOUND	DSP	ContractAgreementMessage	ACCEPTED	AGREED	{"@type": "ContractAgreementMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "agreement": {"@id": "urn:agreement:d36df61c-a346-499d-97d6-b28201c5f496", "@type": "Agreement", "target": "urn:dataset:da8ab40d-9aeb-4e3e-a18b-c5d6e7af6120", "assignee": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ", "assigner": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJyYTdoOWx3UVg5OVJKWU9oZkdfY09FcDlFNHkxN2hxdlhHZnJ5aFV2b3RldExWRzF0NHpRX3JBUnNsNG1vRjlmODIyb2VMMlVwbDZQS2dxQ3pyTXd3Y0Yzc2FuUkxfekJNUkVMZDEyS0ZPdjlGNU8tR05BSXJ4TXdPcG9DSlNfTV9Pa1BRWkpZWVQzc1E3RzBSZ1lkQnBCMjFnZ1VsTDVkNVVMV2hwTmhTRkI0ZzJPUV9wbXVPNjFHZVAtWXJZT2NvdzFHWEk2TEdEVUFwN01yN0pNM3UxLUxYeUwyaEZLZUxQTk93LVliQ3F1WnpDYW0xUlNDbllsMnlwNGphcG1BUDc2UzFGNldqdlNhcDJicFA5MzdRRWpiYkpmNzc5ODdaQ1UwT043OW9ncGh0MjA4eDUzZmZ4U0VNMnB2MXJJZGg3MlJRZGhDS1RTeHBsU3Y2Nkd3UXcifQ", "timestamp": "1796047423", "obligation": [], "permission": [{"action": "use", "constraint": [{"operator": "eq", "leftOperand": "userId", "rightOperand": "did:web:university.upm.es"}]}], "prohibition": []}, "consumerPid": "urn:consumer-pid:d077b96c-d757-441e-b511-34878d13ed9f", "providerPid": "urn:provider-pid:cc4fe200-520b-45d6-881a-b696bcde1b61"}
urn:negotiation-message:37ecd5de-fff4-4ca4-9efe-1b160a82c09d	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	2026-11-30 14:03:43.919677+00	OUTBOUND	DSP	ContractAgreementVerificationMessage	AGREED	VERIFIED	{"@type": "ContractAgreementVerificationMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:d077b96c-d757-441e-b511-34878d13ed9f", "providerPid": "urn:provider-pid:cc4fe200-520b-45d6-881a-b696bcde1b61"}
urn:negotiation-message:2d017935-67f7-4a2a-b03f-0ee165699041	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	2026-11-30 14:03:43.950301+00	INBOUND	DSP	ContractNegotiationEventMessage	VERIFIED	FINALIZED	{"@type": "ContractNegotiationEventMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "eventType": "FINALIZED", "consumerPid": "urn:consumer-pid:d077b96c-d757-441e-b511-34878d13ed9f", "providerPid": "urn:provider-pid:cc4fe200-520b-45d6-881a-b696bcde1b61"}
\.


--
-- Data for Name: negotiation_agent_offers; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.negotiation_agent_offers (id, negotiation_agent_process_id, negotiation_agent_message_id, offer_id, offer_content, created_at) FROM stdin;
urn:offer:2845a4f0-ea91-49af-81ee-06c68de3f802	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	urn:negotiation-message:30314d4a-d35b-4b36-a1d7-661c944c11c6	urn:odrl-policy:3d04d4ad-acd4-4489-8b95-bf609d1fe299	{"@id": "urn:odrl-policy:3d04d4ad-acd4-4489-8b95-bf609d1fe299", "@type": "Offer", "target": "urn:dataset:da8ab40d-9aeb-4e3e-a18b-c5d6e7af6120", "obligation": [], "permission": [{"action": "use", "constraint": [{"operator": "eq", "leftOperand": "userId", "rightOperand": "did:web:university.upm.es"}]}], "prohibition": []}	2026-11-30 14:03:43.66119+00
urn:offer:54d13892-4593-428d-bbad-81d84d1d932f	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	urn:negotiation-message:3ca50e29-5e73-4147-8443-5c217d699755	urn:odrl-policy:3d04d4ad-acd4-4489-8b95-bf609d1fe299	{"@id": "urn:odrl-policy:3d04d4ad-acd4-4489-8b95-bf609d1fe299", "@type": "Offer", "target": "urn:dataset:da8ab40d-9aeb-4e3e-a18b-c5d6e7af6120", "obligation": [], "permission": [{"action": "use", "constraint": [{"operator": "eq", "leftOperand": "userId", "rightOperand": "did:web:university.upm.es"}]}], "prohibition": []}	2026-11-30 14:03:43.693824+00
urn:offer:9b878365-ab9b-4d59-b93d-94ba58dfc42c	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	urn:negotiation-message:d71422db-ea2e-4ebc-bb21-8674a7c51705	urn:odrl-policy:3d04d4ad-acd4-4489-8b95-bf609d1fe299	{"@id": "urn:odrl-policy:3d04d4ad-acd4-4489-8b95-bf609d1fe299", "@type": "Offer", "target": "urn:dataset:da8ab40d-9aeb-4e3e-a18b-c5d6e7af6120", "obligation": [], "permission": [{"action": "use", "constraint": [{"operator": "eq", "leftOperand": "userId", "rightOperand": "did:web:university.upm.es"}]}], "prohibition": []}	2026-11-30 14:03:43.746355+00
urn:offer:37f855f6-3c74-4b3c-bc59-86b67aef0929	urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	urn:negotiation-message:d52e57be-e841-4ddf-8dda-e2b9fa335e8d	urn:odrl-policy:3d04d4ad-acd4-4489-8b95-bf609d1fe299	{"@id": "urn:odrl-policy:3d04d4ad-acd4-4489-8b95-bf609d1fe299", "@type": "Offer", "target": "urn:dataset:da8ab40d-9aeb-4e3e-a18b-c5d6e7af6120", "obligation": [], "permission": [{"action": "use", "constraint": [{"operator": "eq", "leftOperand": "userId", "rightOperand": "did:web:university.upm.es"}]}], "prohibition": []}	2026-11-30 14:03:43.778589+00
\.


--
-- Data for Name: negotiation_agent_process; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.negotiation_agent_process (id, state, state_attribute, associated_agent_peer, protocol, callback_address, role, properties, error_details, created_at, updated_at) FROM stdin;
urn:negotiation-process:04b6adf0-2ff1-47f7-b14b-f0c90dbab9c1	FINALIZED	\N	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJyYTdoOWx3UVg5OVJKWU9oZkdfY09FcDlFNHkxN2hxdlhHZnJ5aFV2b3RldExWRzF0NHpRX3JBUnNsNG1vRjlmODIyb2VMMlVwbDZQS2dxQ3pyTXd3Y0Yzc2FuUkxfekJNUkVMZDEyS0ZPdjlGNU8tR05BSXJ4TXdPcG9DSlNfTV9Pa1BRWkpZWVQzc1E3RzBSZ1lkQnBCMjFnZ1VsTDVkNVVMV2hwTmhTRkI0ZzJPUV9wbXVPNjFHZVAtWXJZT2NvdzFHWEk2TEdEVUFwN01yN0pNM3UxLUxYeUwyaEZLZUxQTk93LVliQ3F1WnpDYW0xUlNDbllsMnlwNGphcG1BUDc2UzFGNldqdlNhcDJicFA5MzdRRWpiYkpmNzc5ODdaQ1UwT043OW9ncGh0MjA4eDUzZmZ4U0VNMnB2MXJJZGg3MlJRZGhDS1RTeHBsU3Y2Nkd3UXcifQ	DSP	http://172.22.0.2:30601/dsp/current	Consumer	{}	\N	2026-11-30 14:03:43.630088+00	2026-11-30 14:03:43.946376+00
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
did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	authority	Authority	http://host.docker.internal:1600	\N	2026-11-30 13:39:57.185907+00	2026-11-30 13:40:02.116821+00	{}	f
did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJyYTdoOWx3UVg5OVJKWU9oZkdfY09FcDlFNHkxN2hxdlhHZnJ5aFV2b3RldExWRzF0NHpRX3JBUnNsNG1vRjlmODIyb2VMMlVwbDZQS2dxQ3pyTXd3Y0Yzc2FuUkxfekJNUkVMZDEyS0ZPdjlGNU8tR05BSXJ4TXdPcG9DSlNfTV9Pa1BRWkpZWVQzc1E3RzBSZ1lkQnBCMjFnZ1VsTDVkNVVMV2hwTmhTRkI0ZzJPUV9wbXVPNjFHZVAtWXJZT2NvdzFHWEk2TEdEVUFwN01yN0pNM3UxLUxYeUwyaEZLZUxQTk93LVliQ3F1WnpDYW0xUlNDbllsMnlwNGphcG1BUDc2UzFGNldqdlNhcDJicFA5MzdRRWpiYkpmNzc5ODdaQ1UwT043OW9ncGh0MjA4eDUzZmZ4U0VNMnB2MXJJZGg3MlJRZGhDS1RTeHBsU3Y2Nkd3UXcifQ	alicek8s	Agent	http://172.22.0.2:30601	lWauu6qY3vxZ6TaN0T5d6_yHCA9MOIJGMfNMygeH4aA	2026-11-30 13:57:54.456615+00	2026-11-30 13:57:54.456616+00	{}	f
did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ	Myself	Agent	http://172.22.0.4:30604	\N	2026-11-30 13:39:51.883629+00	2026-12-02 11:42:16.113372+00	{}	t
\.


--
-- Data for Name: policy_templates; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.policy_templates (id, version, date, author, title, description, content, parameters) FROM stdin;
policy-1	1.0	2026-11-30 13:39:52.249434+00		"Mi example policy"	"Mi example super policy"	{"permission": [{"action": "use", "constraint": [{"operator": "eq", "leftOperand": "userId", "rightOperand": "$bla"}]}]}	{"$bla": {"ui": {"hidden": false}, "dataType": "string", "restrictions": {}}}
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
b289097d-fb61-45fa-bcaf-36ca56b146d6	api-access	["talk"]	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: seaql_ds_agent_migrations; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.seaql_ds_agent_migrations (version, applied_at) FROM stdin;
m20241111_000001_catalog	1796045985
m20241111_000002_dataset	1796045985
m20241111_000002_distribution	1796045985
m20241111_000004_dataservice	1796045985
m20241111_000005_policy_templates	1796045985
m20241111_000006_policies	1796045985
m20250222_000007_odrl_offer_description	1796045985
m20251111_000001_connector_template	1796045985
m20251111_000002_connector_instance	1796045985
m20251111_000003_connector_distribution_relation	1796045985
m20251118_000001_negotiation_process	1796045985
m20251118_000002_negotiation_messages	1796045985
m20251118_000003_negotiation_process_identifiers	1796045985
m20251118_000004_offers	1796045985
m20251118_000005_agreements	1796045985
m20241123_0000001_subscriptions	1796045985
m20241123_0000002_notifications	1796045985
m20260622_120000_participant	1796045985
m20260622_120001_resource_req	1796045985
m20260622_120010_grant	1796045985
m20260622_120011_interaction	1796045985
m20260622_120012_verification	1796045985
m20260622_120020_grant	1796045985
m20260622_120021_interaction	1796045985
m20260622_120022_verification	1796045985
m20251128_0000001_dataplane_transfers	1796045985
m20251128_0000002_dataplane_fields	1796045985
m20251128_0000003_transfer_events	1796045985
m20251128_000004_dataplane_transfer_logs	1796045985
m20251118_000001_transfer_processes	1796045985
m20251118_000002_transfer_messages	1796045985
m20251118_000003_transfer_process_identifiers	1796045985
m20260519_000001_keystore_parameters	1796045985
m20260519_000002_keystore_secrets	1796045985
\.


--
-- Data for Name: seaql_fafnir_wallet_migrations; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.seaql_fafnir_wallet_migrations (version, applied_at) FROM stdin;
m20260622_120030_did	1796045976
m20260622_120031_key	1796045976
m20260622_120032_vc	1796045976
\.


--
-- Data for Name: sent_grants; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.sent_grants (id, participant_id, participant_nick, grant_endpoint, kind, status, token, vc_type_config, vc_uri, as_assigned_id, auto, created_at, ended_at) FROM stdin;
8550bfea-6762-43e9-89c2-4fdf21fa1ead	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	authority	http://host.docker.internal:1600/api/v1/gate/access	CredentialRequest	Finalized	\N	["DataSpaceParticipant_jwt_vc_json"]	openid-credential-offer://?credential_offer=%7B%22credential_issuer%22%3A%22http%3A%2F%2Fhost.docker.internal%3A1600%22%2C%22credential_configuration_ids%22%3A%5B%22DataSpaceParticipant_jwt_vc_json%22%5D%2C%22grants%22%3A%7B%22urn%3Aietf%3Aparams%3Aoauth%3Agrant-type%3Apre-authorized_code%22%3A%7B%22pre-authorized_code%22%3A%22DmED80Ol_NnIs50YeTAn_c9rjWlq7nvmqQ4i69HNyhM%22%7D%7D%7D	\N	t	2026-11-30 13:39:57.075618+00	2026-11-30 13:39:57.184741+00
510b080b-10a0-4654-8c9f-dac122920f8f	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	authority	http://host.docker.internal:1600/api/v1/gate/access	CredentialRequest	Finalized	\N	["gx_LabelCredential_jwt_vc_json"]	openid-credential-offer://?credential_offer=%7B%22credential_issuer%22%3A%22http%3A%2F%2Fhost.docker.internal%3A1600%22%2C%22credential_configuration_ids%22%3A%5B%22gx_LabelCredential_jwt_vc_json%22%5D%2C%22grants%22%3A%7B%22urn%3Aietf%3Aparams%3Aoauth%3Agrant-type%3Apre-authorized_code%22%3A%7B%22pre-authorized_code%22%3A%22i8uwBWUA07dKKiDeDPl4XILl7G4eDsqvYbBkBmYGmKA%22%7D%7D%7D	373265c0-a423-49a9-b769-430d7a1f67e3	t	2026-11-30 13:40:01.689404+00	2026-11-30 13:40:02.115553+00
0a2db607-4f43-434e-92d1-9990a9d7ab35	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	authority	http://host.docker.internal:1600/api/v1/gate/access	CredentialRequest	Finalized	\N	["gx_VatId_jwt_vc_json"]	openid-credential-offer://?credential_offer=%7B%22credential_issuer%22%3A%22http%3A%2F%2Fhost.docker.internal%3A1600%22%2C%22credential_configuration_ids%22%3A%5B%22gx_VatId_jwt_vc_json%22%5D%2C%22grants%22%3A%7B%22urn%3Aietf%3Aparams%3Aoauth%3Agrant-type%3Apre-authorized_code%22%3A%7B%22pre-authorized_code%22%3A%224IebH3VN_5n1k29G6LSBd8OF_Es-MobXrQiY0oBlXxw%22%7D%7D%7D	\N	t	2026-11-30 13:39:59.257445+00	2026-11-30 13:39:59.301345+00
b289097d-fb61-45fa-bcaf-36ca56b146d6	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJyYTdoOWx3UVg5OVJKWU9oZkdfY09FcDlFNHkxN2hxdlhHZnJ5aFV2b3RldExWRzF0NHpRX3JBUnNsNG1vRjlmODIyb2VMMlVwbDZQS2dxQ3pyTXd3Y0Yzc2FuUkxfekJNUkVMZDEyS0ZPdjlGNU8tR05BSXJ4TXdPcG9DSlNfTV9Pa1BRWkpZWVQzc1E3RzBSZ1lkQnBCMjFnZ1VsTDVkNVVMV2hwTmhTRkI0ZzJPUV9wbXVPNjFHZVAtWXJZT2NvdzFHWEk2TEdEVUFwN01yN0pNM3UxLUxYeUwyaEZLZUxQTk93LVliQ3F1WnpDYW0xUlNDbllsMnlwNGphcG1BUDc2UzFGNldqdlNhcDJicFA5MzdRRWpiYkpmNzc5ODdaQ1UwT043OW9ncGh0MjA4eDUzZmZ4U0VNMnB2MXJJZGg3MlJRZGhDS1RTeHBsU3Y2Nkd3UXcifQ	alicek8s	http://172.22.0.2:30601/api/v1/gate/access	AccessToken	Approved	lWauu6qY3vxZ6TaN0T5d6_yHCA9MOIJGMfNMygeH4aA	\N	\N	cb6c8c93-548f-47ae-876b-04fa8db7a4bd	t	2026-11-30 13:57:54.372969+00	\N
\.


--
-- Data for Name: sent_interactions; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.sent_interactions (id, start, method, callback_uri, client_nonce, hash_method, hints, continue_endpoint, continue_token, continue_wait, as_nonce, oidc_vp_uri, interact_ref, hash) FROM stdin;
8550bfea-6762-43e9-89c2-4fdf21fa1ead	[""]	push	http://172.22.0.6:30604/api/v1/vc-request/callback/8550bfea-6762-43e9-89c2-4fdf21fa1ead	pM97ch3afAM77IgEAHmhYmQ1YlOnLClpM9gy	sha-256	\N	\N	\N	\N	\N	\N	\N	\N
0a2db607-4f43-434e-92d1-9990a9d7ab35	[""]	push	http://172.22.0.6:30604/api/v1/vc-request/callback/0a2db607-4f43-434e-92d1-9990a9d7ab35	Mb9ltyyBwwsyYmqgPvhKgTbpz3HQ7sfQtuaZ	sha-256	\N	\N	\N	\N	\N	\N	\N	\N
510b080b-10a0-4654-8c9f-dac122920f8f	["oid4vp"]	push	http://172.22.0.6:30604/api/v1/vc-request/callback/510b080b-10a0-4654-8c9f-dac122920f8f	jj5nXBWCINAJXFeiG1pNSYB85O7mzS7UH69j	sha-256	\N	http://host.docker.internal:1600/api/v1/gate/continue/71VmRKEwmT4m	lYUfbLaSf_Tc5MHonveH0K-_rO1Lg62UNlZ2Gb4QJbc	\N	TIqIGDVS5rqwFPh55unBZUBn9DiTC51CPcne	openid4vp://authorize?response_type=vp_token&client_id=http%3A%2F%2Fhost.docker.internal%3A1600%2Fapi%2Fv1%2Fverifier%2Fverify%2FS32nXnBOPCRh&response_mode=direct_post&presentation_definition_uri=http%3A%2F%2Fhost.docker.internal%3A1600%2Fapi%2Fv1%2Fverifier%2Fpd%2FS32nXnBOPCRh&client_id_scheme=redirect_uri&nonce=6pim4z5OOybv&response_uri=http%3A%2F%2Fhost.docker.internal%3A1600%2Fapi%2Fv1%2Fverifier%2Fverify%2FS32nXnBOPCRh	qt3qCTtXymviUaqB	NiNKIZ9fTTJrO67z8YwDUPgFDx9tN4m2yOrJUaYsNAQ
b289097d-fb61-45fa-bcaf-36ca56b146d6	["oid4vp"]	push	http://172.22.0.6:30604/api/v1/peer-connection/callback/b289097d-fb61-45fa-bcaf-36ca56b146d6	EqY6YBNGvRNYswpEoETIjgG4HMqyQvD1K3a7	sha-256	\N	http://172.22.0.2:30601/api/v1/gate/continue/QcJvjLt9BeOD	p8onzXZepa3ybr8MfxudylyytwjI5ZIMkzlnmg2VShg	\N	GZrF9bzvplWuFIIniAM8Pxg9xKBeOOelFEM4	openid4vp://authorize?response_type=vp_token&client_id=http%3A%2F%2F172.22.0.2%3A30601%2Fapi%2Fv1%2Fverifier%2Fverify%2FrO1X8eMKMhxv&response_mode=direct_post&presentation_definition_uri=http%3A%2F%2F172.22.0.2%3A30601%2Fapi%2Fv1%2Fverifier%2Fpd%2FrO1X8eMKMhxv&client_id_scheme=redirect_uri&nonce=QUWaifDreWOp&response_uri=http%3A%2F%2F172.22.0.2%3A30601%2Fapi%2Fv1%2Fverifier%2Fverify%2FrO1X8eMKMhxv	HO8yIyEvL4PELiTt	9-EzrOX5CPK43ODYlKftjVaHQsTwM4v4ckL-VZStT6Y
\.


--
-- Data for Name: sent_verifications; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.sent_verifications (id, uri, scheme, response_type, client_id, response_mode, pd_uri, client_id_scheme, nonce, response_uri, status, created_at, ended_at) FROM stdin;
510b080b-10a0-4654-8c9f-dac122920f8f	openid4vp://authorize?response_type=vp_token&client_id=http%3A%2F%2Fhost.docker.internal%3A1600%2Fapi%2Fv1%2Fverifier%2Fverify%2FS32nXnBOPCRh&response_mode=direct_post&presentation_definition_uri=http%3A%2F%2Fhost.docker.internal%3A1600%2Fapi%2Fv1%2Fverifier%2Fpd%2FS32nXnBOPCRh&client_id_scheme=redirect_uri&nonce=6pim4z5OOybv&response_uri=http%3A%2F%2Fhost.docker.internal%3A1600%2Fapi%2Fv1%2Fverifier%2Fverify%2FS32nXnBOPCRh	openid4vp	vp_token	http://host.docker.internal:1600/api/v1/verifier/verify/S32nXnBOPCRh	direct_post	http://host.docker.internal:1600/api/v1/verifier/pd/S32nXnBOPCRh	redirect_uri	6pim4z5OOybv	http://host.docker.internal:1600/api/v1/verifier/verify/S32nXnBOPCRh	Verified	2026-11-30 13:40:01.874742+00	2026-11-30 13:40:02.119519+00
b289097d-fb61-45fa-bcaf-36ca56b146d6	openid4vp://authorize?response_type=vp_token&client_id=http%3A%2F%2F172.22.0.2%3A30601%2Fapi%2Fv1%2Fverifier%2Fverify%2FrO1X8eMKMhxv&response_mode=direct_post&presentation_definition_uri=http%3A%2F%2F172.22.0.2%3A30601%2Fapi%2Fv1%2Fverifier%2Fpd%2FrO1X8eMKMhxv&client_id_scheme=redirect_uri&nonce=QUWaifDreWOp&response_uri=http%3A%2F%2F172.22.0.2%3A30601%2Fapi%2Fv1%2Fverifier%2Fverify%2FrO1X8eMKMhxv	openid4vp	vp_token	http://172.22.0.2:30601/api/v1/verifier/verify/rO1X8eMKMhxv	direct_post	http://172.22.0.2:30601/api/v1/verifier/pd/rO1X8eMKMhxv	redirect_uri	QUWaifDreWOp	http://172.22.0.2:30601/api/v1/verifier/verify/rO1X8eMKMhxv	Verified	2026-11-30 13:57:54.408136+00	2026-11-30 13:57:54.458332+00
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
urn:uuid:a488a03f-0d48-4778-85a0-f88015a8096d	urn:transfer-process:4e967b4b-8532-46d1-8eea-3ff267847561	providerPid	urn:provider-pid:fd0d672f-2c35-4990-8b64-0c2aabb26fb3
urn:uuid:f91ddee1-c849-49bb-9569-c45b4fba5f8b	urn:transfer-process:4e967b4b-8532-46d1-8eea-3ff267847561	consumerPid	urn:consumer-pid:d4372285-256e-47f5-8d50-f880ed36d63a
urn:uuid:0825dbc9-bcee-48fe-92d0-ad9c0a5c9972	urn:transfer-process:dcaab309-75f2-4f97-8705-97e641c1f29a	providerPid	urn:provider-pid:3098b1fe-ce87-4805-b44a-c395dad26385
urn:uuid:2df33c1c-3343-405c-a36b-32db1db1ce2f	urn:transfer-process:dcaab309-75f2-4f97-8705-97e641c1f29a	consumerPid	urn:consumer-pid:31928553-1c19-4662-bd7d-ca3fde89acc1
\.


--
-- Data for Name: transfer_agent_messages; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.transfer_agent_messages (id, transfer_agent_process_id, created_at, direction, protocol, message_type, state_transition_from, state_transition_to, payload) FROM stdin;
urn:uuid:bab41745-a221-4a9c-8c01-0a90a8b7be55	urn:transfer-process:4e967b4b-8532-46d1-8eea-3ff267847561	2026-11-30 14:03:44.200943+00	OUTBOUND	DSP	TransferRequestMessage	-	REQUESTED	{"@type": "TransferRequestMessage", "format": "HTTP_PULL", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "agreementId": "urn:agreement:d36df61c-a346-499d-97d6-b28201c5f496", "consumerPid": "urn:consumer-pid:d4372285-256e-47f5-8d50-f880ed36d63a", "callbackAddress": "http://172.22.0.6:30604/dsp/current"}
urn:uuid:14fa4787-2894-488c-b160-b62c86792444	urn:transfer-process:4e967b4b-8532-46d1-8eea-3ff267847561	2026-11-30 14:03:44.27896+00	INBOUND	DSP	TransferStartMessage	REQUESTED	STARTED	{"@type": "TransferStartMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:d4372285-256e-47f5-8d50-f880ed36d63a", "dataAddress": {"endpoint": "http://172.22.0.2:30601/dataplane/proxy/urn:dataplane-transfer:9c2253cd-1a7e-4193-90f3-a04e582e844b", "endpointType": "HTTP", "endpointProperties": null}, "providerPid": "urn:provider-pid:fd0d672f-2c35-4990-8b64-0c2aabb26fb3"}
urn:uuid:b8324f1a-dc45-4507-9b84-e7415b4f06b6	urn:transfer-process:4e967b4b-8532-46d1-8eea-3ff267847561	2026-11-30 14:03:44.421133+00	OUTBOUND	DSP	TransferSuspensionMessage	STARTED	SUSPENDED	{"code": "SUSPEND", "@type": "TransferSuspensionMessage", "reason": ["eunomia suspension"], "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:d4372285-256e-47f5-8d50-f880ed36d63a", "providerPid": "urn:provider-pid:fd0d672f-2c35-4990-8b64-0c2aabb26fb3"}
urn:uuid:469dd771-cbca-4e29-86d1-ea3444277ebf	urn:transfer-process:4e967b4b-8532-46d1-8eea-3ff267847561	2026-11-30 14:03:44.460696+00	OUTBOUND	DSP	TransferStartMessage	SUSPENDED	STARTED	{"@type": "TransferStartMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:d4372285-256e-47f5-8d50-f880ed36d63a", "providerPid": "urn:provider-pid:fd0d672f-2c35-4990-8b64-0c2aabb26fb3"}
urn:uuid:2b0d9dbd-5ef6-4c34-a3ee-7f4b7a6492d8	urn:transfer-process:4e967b4b-8532-46d1-8eea-3ff267847561	2026-11-30 14:03:44.489712+00	INBOUND	DSP	TransferCompletionMessage	STARTED	COMPLETED	{"@type": "TransferCompletionMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:d4372285-256e-47f5-8d50-f880ed36d63a", "providerPid": "urn:provider-pid:fd0d672f-2c35-4990-8b64-0c2aabb26fb3"}
urn:uuid:26bc94a9-ade4-4cdd-9896-a8acf203e908	urn:transfer-process:dcaab309-75f2-4f97-8705-97e641c1f29a	2026-11-30 14:03:44.692683+00	OUTBOUND	DSP	TransferRequestMessage	-	REQUESTED	{"@type": "TransferRequestMessage", "format": "HTTP_PUSH", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "agreementId": "urn:agreement:d36df61c-a346-499d-97d6-b28201c5f496", "consumerPid": "urn:consumer-pid:31928553-1c19-4662-bd7d-ca3fde89acc1", "dataAddress": {"endpoint": "http://172.22.0.6:30604/dataplane/proxy/urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7", "endpointType": "HTTP", "endpointProperties": null}, "callbackAddress": "http://172.22.0.6:30604/dsp/current"}
urn:uuid:d0c836d4-c3e3-47e8-95d4-9fe23f85bc6c	urn:transfer-process:dcaab309-75f2-4f97-8705-97e641c1f29a	2026-11-30 14:03:44.709142+00	INBOUND	DSP	TransferStartMessage	REQUESTED	STARTED	{"@type": "TransferStartMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:31928553-1c19-4662-bd7d-ca3fde89acc1", "providerPid": "urn:provider-pid:3098b1fe-ce87-4805-b44a-c395dad26385"}
urn:uuid:60431630-ce27-41a9-8698-e390a65b57eb	urn:transfer-process:dcaab309-75f2-4f97-8705-97e641c1f29a	2026-11-30 14:03:45.894283+00	INBOUND	DSP	TransferCompletionMessage	STARTED	COMPLETED	{"@type": "TransferCompletionMessage", "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"], "consumerPid": "urn:consumer-pid:31928553-1c19-4662-bd7d-ca3fde89acc1", "providerPid": "urn:provider-pid:3098b1fe-ce87-4805-b44a-c395dad26385"}
\.


--
-- Data for Name: transfer_agent_process; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.transfer_agent_process (id, state, state_attribute, associated_agent_peer, protocol, connector_instance_id, transfer_direction, agreement_id, callback_address, role, properties, error_details, created_at, updated_at) FROM stdin;
urn:transfer-process:4e967b4b-8532-46d1-8eea-3ff267847561	COMPLETED	ByProvider	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJyYTdoOWx3UVg5OVJKWU9oZkdfY09FcDlFNHkxN2hxdlhHZnJ5aFV2b3RldExWRzF0NHpRX3JBUnNsNG1vRjlmODIyb2VMMlVwbDZQS2dxQ3pyTXd3Y0Yzc2FuUkxfekJNUkVMZDEyS0ZPdjlGNU8tR05BSXJ4TXdPcG9DSlNfTV9Pa1BRWkpZWVQzc1E3RzBSZ1lkQnBCMjFnZ1VsTDVkNVVMV2hwTmhTRkI0ZzJPUV9wbXVPNjFHZVAtWXJZT2NvdzFHWEk2TEdEVUFwN01yN0pNM3UxLUxYeUwyaEZLZUxQTk93LVliQ3F1WnpDYW0xUlNDbllsMnlwNGphcG1BUDc2UzFGNldqdlNhcDJicFA5MzdRRWpiYkpmNzc5ODdaQ1UwT043OW9ncGh0MjA4eDUzZmZ4U0VNMnB2MXJJZGg3MlJRZGhDS1RTeHBsU3Y2Nkd3UXcifQ	DSP	HTTP_PULL	Pull	urn:agreement:d36df61c-a346-499d-97d6-b28201c5f496	http://172.22.0.2:30601/dsp/current	Consumer	{}	\N	2026-11-30 14:03:44.177445+00	2026-11-30 14:03:44.487222+00
urn:transfer-process:dcaab309-75f2-4f97-8705-97e641c1f29a	COMPLETED	ByProvider	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJyYTdoOWx3UVg5OVJKWU9oZkdfY09FcDlFNHkxN2hxdlhHZnJ5aFV2b3RldExWRzF0NHpRX3JBUnNsNG1vRjlmODIyb2VMMlVwbDZQS2dxQ3pyTXd3Y0Yzc2FuUkxfekJNUkVMZDEyS0ZPdjlGNU8tR05BSXJ4TXdPcG9DSlNfTV9Pa1BRWkpZWVQzc1E3RzBSZ1lkQnBCMjFnZ1VsTDVkNVVMV2hwTmhTRkI0ZzJPUV9wbXVPNjFHZVAtWXJZT2NvdzFHWEk2TEdEVUFwN01yN0pNM3UxLUxYeUwyaEZLZUxQTk93LVliQ3F1WnpDYW0xUlNDbllsMnlwNGphcG1BUDc2UzFGNldqdlNhcDJicFA5MzdRRWpiYkpmNzc5ODdaQ1UwT043OW9ncGh0MjA4eDUzZmZ4U0VNMnB2MXJJZGg3MlJRZGhDS1RTeHBsU3Y2Nkd3UXcifQ	DSP	HTTP_PUSH	Push	urn:agreement:d36df61c-a346-499d-97d6-b28201c5f496	http://172.22.0.2:30601/dsp/current	Consumer	{}	\N	2026-11-30 14:03:44.687546+00	2026-11-30 14:03:45.891945+00
\.


--
-- Data for Name: transfer_events; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.transfer_events (id, transfer_id, level, component, message, data, created_at) FROM stdin;
urn:transfer-event:3a208650-8d15-4b96-bc1b-b2f7a8377bd6	urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7	INFO	DataProxy	Transfer [Consumer|Push] from urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7 to http://host.docker.internal:1290/events | Ingress: HttpListener | Egress: HttpProxy	{"mode": "Push", "role": "Consumer", "egress": "HttpProxy", "method": "POST", "status": 200, "target": "http://host.docker.internal:1290/events", "ingress": "HttpListener", "origin_path": null}	2026-11-30 14:03:45.858356+00
urn:transfer-event:e0ed5fcf-f5fc-4b16-b60c-615397bddd9a	urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7	INFO	DataProxy	Transfer [Consumer|Push] from urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7 to http://host.docker.internal:1290/events | Ingress: HttpListener | Egress: HttpProxy	{"mode": "Push", "role": "Consumer", "egress": "HttpProxy", "method": "POST", "status": 200, "target": "http://host.docker.internal:1290/events", "ingress": "HttpListener", "origin_path": null}	2026-11-30 14:03:45.856613+00
urn:transfer-event:b21d244d-37c4-46fb-a8df-d7ad28f467e4	urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7	INFO	DataProxy	Transfer [Consumer|Push] from urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7 to http://host.docker.internal:1290/events | Ingress: HttpListener | Egress: HttpProxy	{"mode": "Push", "role": "Consumer", "egress": "HttpProxy", "method": "POST", "status": 200, "target": "http://host.docker.internal:1290/events", "ingress": "HttpListener", "origin_path": null}	2026-11-30 14:03:45.862245+00
urn:transfer-event:2861f198-044f-4172-aaaa-0becffa0eb39	urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7	INFO	DataProxy	Transfer [Consumer|Push] from urn:dataplane-transfer:4d153151-8689-4a53-b8be-5ecac17aadd7 to http://host.docker.internal:1290/events | Ingress: HttpListener | Egress: HttpProxy	{"mode": "Push", "role": "Consumer", "egress": "HttpProxy", "method": "POST", "status": 200, "target": "http://host.docker.internal:1290/events", "ingress": "HttpListener", "origin_path": null}	2026-11-30 14:03:45.876174+00
\.


--
-- Data for Name: vcs; Type: TABLE DATA; Schema: public; Owner: eunomia_agent
--

COPY public.vcs (id, vc_body, vc_type, vc_format, holder_did, issuer_did, parsed_document, valid_until, added_on) FROM stdin;
urn:uuid:6d9325cf-3e56-4abf-a973-540df5a58a1f	"eyJhbGciOiJSUzI1NiIsInR5cCI6InZjK2xkK2pzb24rand0IiwiY3R5IjoidmMrbGQranNvbiIsImtpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lJeVRsWnZjMUpMUlUxWlJGRTRVVmxuWDNOMFIxODFSVXh3V0dOR1ZtRlNiMGMzVW5abE9GcEpjMkZFTVZOUFpqUkhObEZoTmt4MVJUTnZWSFZPZVdaMk1WWm5iVTFYVlZKeVNuWkZURzV3WTJ4S1RFTnNTMnhEZEhJd1FuTm9XWGxNZDFaZldFWXpOREpqZWtsTVpHVmFNbTA0WmxwV2FqVlFTazB3YkRsMVV6Uk5abFpXVm1WbWJFSXlSR3RFWTFNdGFtWldRWGhWVFRrMVgydHBOelJ5TW14YWJXRnNZbWd5YjNRMlQzRjRTRmxzTWsxRGIwZ3labVI0T0d3elFWUnhhWEZXZEhJdGNWSktXV2R1WkVkaVEyUlNlV1ptVUdFeWFURm5lbnA0YzFoRVNETnRibmN4YUhSWFdESlhRamxGTXpJdGJYSTJUUzFrWVZoWWIzaExjRTR3TVZGbGVtWnpTVFYzTlRscFNHZDJjMnRyVlc1M1lYcHlUSGhrVlhWbFYwTjNhRFphVmt4UFFsazVNVVZoV0dabVZGVkllREZMZWtaS1RtaEVXVlpSVVROU2VIUnZkV2hYZFZZdGEzUTJWVzVLVFZFaWZRIzAifQ.eyJAY29udGV4dCI6WyJodHRwczovL3d3dy53My5vcmcvbnMvY3JlZGVudGlhbHMvdjIiXSwiY3JlZGVudGlhbFN1YmplY3QiOnsiaWQiOiJkaWQ6andrOmV5SmxJam9pUVZGQlFpSXNJbXQwZVNJNklsSlRRU0lzSW00aU9pSjZkMmt6YUhSNVJreDNSMTgwUm5JeVRWbHpPRmxLY0VGcE9VdDZaVUZZTlU5UFMyUlZNMWN3VlMxUlJsRmFZVlZSY25OWk0zVXdRV3g1Ymtab1pqSkZhVWhNYTIxclFqWXRWemxOYXkxcWJXMUdZMms1ZFdoT2FFWmZWRW8zZEVkWVgySXRXSGhpZEZwTWRGOWhSR0pHWmtoSFVVNHpWSFJtUVV0U1Z6RkJjbVJmTjFsWVVWWkJiaTFtUjNoU2IzUjJTR2hRVldwbWFYWTBPVzFsUVhOQ1owOTRRa1pNZFhOa2FtWlVXSE5IZVVONGJHZ3dkREExTFV4NU1rVmFSUzFWV0Y5SVFrUXpibTlYZHkxcGFVODJZMGxDVm1ZdE9XSTRlSGhyUWtkYVp6TkxRelE1UldWbFREVndhbWRGU0ZwM00zTjFURlp0ZFhCMWMxWXdNMmRKTW13NFRWaEZkbGR1T0hwM2JteDNla1J1ZG5GSldEQnhTazV0TTE5SmFXSlhNMjVoVm5aa1YwRktUM051VFUwd1RtSkNWVVZMYm1sSWFYb3RUR1psUlVsNFlsOU9Za3BVYzFGYVRITTJiekJ4UjFkSGFWRWlmUSIsIm5pY2tuYW1lIjoiZGF2ZSJ9LCJleHAiOjE4Mjc1ODE5OTcsImlhdCI6MTc5NjA0NTk5NywiaWQiOiJ1cm46dXVpZDo2ZDkzMjVjZi0zZTU2LTRhYmYtYTk3My01NDBkZjVhNThhMWYiLCJpc3MiOiJkaWQ6andrOmV5SmxJam9pUVZGQlFpSXNJbXQwZVNJNklsSlRRU0lzSW00aU9pSXlUbFp2YzFKTFJVMVpSRkU0VVZsblgzTjBSMTgxUlV4d1dHTkdWbUZTYjBjM1VuWmxPRnBKYzJGRU1WTlBaalJITmxGaE5reDFSVE52VkhWT2VXWjJNVlpuYlUxWFZWSnlTblpGVEc1d1kyeEtURU5zUzJ4RGRISXdRbk5vV1hsTWQxWmZXRVl6TkRKamVrbE1aR1ZhTW0wNFpscFdhalZRU2swd2JEbDFVelJOWmxaV1ZtVm1iRUl5Ukd0RVkxTXRhbVpXUVhoVlRUazFYMnRwTnpSeU1teGFiV0ZzWW1neWIzUTJUM0Y0U0Zsc01rMURiMGd5Wm1SNE9Hd3pRVlJ4YVhGV2RISXRjVkpLV1dkdVpFZGlRMlJTZVdabVVHRXlhVEZuZW5wNGMxaEVTRE50Ym5jeGFIUlhXREpYUWpsRk16SXRiWEkyVFMxa1lWaFliM2hMY0U0d01WRmxlbVp6U1RWM05UbHBTR2QyYzJ0clZXNTNZWHB5VEhoa1ZYVmxWME4zYURaYVZreFBRbGs1TVVWaFdHWm1WRlZJZURGTGVrWktUbWhFV1ZaUlVUTlNlSFJ2ZFdoWGRWWXRhM1EyVlc1S1RWRWlmUSIsImlzc3VlciI6eyJpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lJeVRsWnZjMUpMUlUxWlJGRTRVVmxuWDNOMFIxODFSVXh3V0dOR1ZtRlNiMGMzVW5abE9GcEpjMkZFTVZOUFpqUkhObEZoTmt4MVJUTnZWSFZPZVdaMk1WWm5iVTFYVlZKeVNuWkZURzV3WTJ4S1RFTnNTMnhEZEhJd1FuTm9XWGxNZDFaZldFWXpOREpqZWtsTVpHVmFNbTA0WmxwV2FqVlFTazB3YkRsMVV6Uk5abFpXVm1WbWJFSXlSR3RFWTFNdGFtWldRWGhWVFRrMVgydHBOelJ5TW14YWJXRnNZbWd5YjNRMlQzRjRTRmxzTWsxRGIwZ3labVI0T0d3elFWUnhhWEZXZEhJdGNWSktXV2R1WkVkaVEyUlNlV1ptVUdFeWFURm5lbnA0YzFoRVNETnRibmN4YUhSWFdESlhRamxGTXpJdGJYSTJUUzFrWVZoWWIzaExjRTR3TVZGbGVtWnpTVFYzTlRscFNHZDJjMnRyVlc1M1lYcHlUSGhrVlhWbFYwTjNhRFphVmt4UFFsazVNVVZoV0dabVZGVkllREZMZWtaS1RtaEVXVlpSVVROU2VIUnZkV2hYZFZZdGEzUTJWVzVLVFZFaWZRIiwibmFtZSI6IkhlaW1kYWxsQXV0aG9yaXR5In0sImp0aSI6InVybjp1dWlkOjZkOTMyNWNmLTNlNTYtNGFiZi1hOTczLTU0MGRmNWE1OGExZiIsInN1YiI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lKNmQya3phSFI1Umt4M1IxODBSbkl5VFZsek9GbEtjRUZwT1V0NlpVRllOVTlQUzJSVk0xY3dWUzFSUmxGYVlWVlJjbk5aTTNVd1FXeDVia1pvWmpKRmFVaE1hMjFyUWpZdFZ6bE5heTFxYlcxR1kyazVkV2hPYUVaZlZFbzNkRWRZWDJJdFdIaGlkRnBNZEY5aFJHSkdaa2hIVVU0elZIUm1RVXRTVnpGQmNtUmZOMWxZVVZaQmJpMW1SM2hTYjNSMlNHaFFWV3BtYVhZME9XMWxRWE5DWjA5NFFrWk1kWE5rYW1aVVdITkhlVU40Ykdnd2REQTFMVXg1TWtWYVJTMVZXRjlJUWtRemJtOVhkeTFwYVU4MlkwbENWbVl0T1dJNGVIaHJRa2RhWnpOTFF6UTVSV1ZsVERWd2FtZEZTRnAzTTNOMVRGWnRkWEIxYzFZd00yZEpNbXc0VFZoRmRsZHVPSHAzYm14M2VrUnVkbkZKV0RCeFNrNXRNMTlKYVdKWE0yNWhWblprVjBGS1QzTnVUVTB3VG1KQ1ZVVkxibWxJYVhvdFRHWmxSVWw0WWw5T1lrcFVjMUZhVEhNMmJ6QnhSMWRIYVZFaWZRIiwidHlwZSI6WyJWZXJpZmlhYmxlQ3JlZGVudGlhbCIsIkRhdGFTcGFjZVBhcnRpY2lwYW50Il0sInZhbGlkRnJvbSI6IjIwMjYtMTEtMzBUMTM6Mzk6NTcuMTc0NTM4NDE5WiIsInZhbGlkVW50aWwiOiIyMDI3LTExLTMwVDEzOjM5OjU3LjE3NDUzODQxOVoifQ.jylF9TcEhDuOUkEep1cCEgx0phk3nBhkCc0mPh3H7rD_ZINrtM5yif6Eh4JdBiwV-nkAawdCJRZiHvR_i4Af1tcnnU7KhVlJP20m7ABJXk81dvGl1e1fWApkcjKsjQ0EcXKOAhKfJ616xNT6qB-UYz0Zh3-oVUD-ZYxVFANVuzZ_5LTPL8as9orDgBya6VaFElo45fGqgEFDuaYtFAYoSmDNssKYPdAEbNK9UBGI1bvBc3bynxRBg7UciS1eEF4MPxWdLQD3HdOdysDhlT6iqoodJIkz6gENLBBrUXYRIn58Aim1UcYEdyISTWscCmuRqQ91qq1J34HSaVdiCqrnzQ"	"DataSpaceParticipant"	jwt_vc_json	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	{"id": "urn:uuid:6d9325cf-3e56-4abf-a973-540df5a58a1f", "type": ["VerifiableCredential", "DataSpaceParticipant"], "issuer": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ", "name": "HeimdallAuthority"}, "@context": ["https://www.w3.org/ns/credentials/v2"], "validFrom": "2026-11-30T13:39:57.174538419Z", "validUntil": "2027-11-30T13:39:57.174538419Z", "credentialSubject": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ", "nickname": "dave"}}	2027-11-30 13:39:57.174538+00	2026-11-30 13:39:57.18228+00
urn:uuid:5b530d5f-600c-4b97-b0b5-29d05efd37d3	"eyJhbGciOiJSUzI1NiIsInR5cCI6InZjK2xkK2pzb24rand0IiwiY3R5IjoidmMrbGQranNvbiIsImtpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lJeVRsWnZjMUpMUlUxWlJGRTRVVmxuWDNOMFIxODFSVXh3V0dOR1ZtRlNiMGMzVW5abE9GcEpjMkZFTVZOUFpqUkhObEZoTmt4MVJUTnZWSFZPZVdaMk1WWm5iVTFYVlZKeVNuWkZURzV3WTJ4S1RFTnNTMnhEZEhJd1FuTm9XWGxNZDFaZldFWXpOREpqZWtsTVpHVmFNbTA0WmxwV2FqVlFTazB3YkRsMVV6Uk5abFpXVm1WbWJFSXlSR3RFWTFNdGFtWldRWGhWVFRrMVgydHBOelJ5TW14YWJXRnNZbWd5YjNRMlQzRjRTRmxzTWsxRGIwZ3labVI0T0d3elFWUnhhWEZXZEhJdGNWSktXV2R1WkVkaVEyUlNlV1ptVUdFeWFURm5lbnA0YzFoRVNETnRibmN4YUhSWFdESlhRamxGTXpJdGJYSTJUUzFrWVZoWWIzaExjRTR3TVZGbGVtWnpTVFYzTlRscFNHZDJjMnRyVlc1M1lYcHlUSGhrVlhWbFYwTjNhRFphVmt4UFFsazVNVVZoV0dabVZGVkllREZMZWtaS1RtaEVXVlpSVVROU2VIUnZkV2hYZFZZdGEzUTJWVzVLVFZFaWZRIzAifQ.eyJAY29udGV4dCI6WyJodHRwczovL3d3dy53My5vcmcvbnMvY3JlZGVudGlhbHMvdjIiXSwiY3JlZGVudGlhbFN1YmplY3QiOnsiZ3g6Y291bnRyeUNvZGUiOiJFUyIsImd4OnZhdElEIjoiRVM5Nzc2MzA2MDQiLCJpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lKNmQya3phSFI1Umt4M1IxODBSbkl5VFZsek9GbEtjRUZwT1V0NlpVRllOVTlQUzJSVk0xY3dWUzFSUmxGYVlWVlJjbk5aTTNVd1FXeDVia1pvWmpKRmFVaE1hMjFyUWpZdFZ6bE5heTFxYlcxR1kyazVkV2hPYUVaZlZFbzNkRWRZWDJJdFdIaGlkRnBNZEY5aFJHSkdaa2hIVVU0elZIUm1RVXRTVnpGQmNtUmZOMWxZVVZaQmJpMW1SM2hTYjNSMlNHaFFWV3BtYVhZME9XMWxRWE5DWjA5NFFrWk1kWE5rYW1aVVdITkhlVU40Ykdnd2REQTFMVXg1TWtWYVJTMVZXRjlJUWtRemJtOVhkeTFwYVU4MlkwbENWbVl0T1dJNGVIaHJRa2RhWnpOTFF6UTVSV1ZsVERWd2FtZEZTRnAzTTNOMVRGWnRkWEIxYzFZd00yZEpNbXc0VFZoRmRsZHVPSHAzYm14M2VrUnVkbkZKV0RCeFNrNXRNMTlKYVdKWE0yNWhWblprVjBGS1QzTnVUVTB3VG1KQ1ZVVkxibWxJYVhvdFRHWmxSVWw0WWw5T1lrcFVjMUZhVEhNMmJ6QnhSMWRIYVZFaWZRIn0sImV4cCI6MTgyNzU4MTk5OSwiaWF0IjoxNzk2MDQ1OTk5LCJpZCI6InVybjp1dWlkOjViNTMwZDVmLTYwMGMtNGI5Ny1iMGI1LTI5ZDA1ZWZkMzdkMyIsImlzcyI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lJeVRsWnZjMUpMUlUxWlJGRTRVVmxuWDNOMFIxODFSVXh3V0dOR1ZtRlNiMGMzVW5abE9GcEpjMkZFTVZOUFpqUkhObEZoTmt4MVJUTnZWSFZPZVdaMk1WWm5iVTFYVlZKeVNuWkZURzV3WTJ4S1RFTnNTMnhEZEhJd1FuTm9XWGxNZDFaZldFWXpOREpqZWtsTVpHVmFNbTA0WmxwV2FqVlFTazB3YkRsMVV6Uk5abFpXVm1WbWJFSXlSR3RFWTFNdGFtWldRWGhWVFRrMVgydHBOelJ5TW14YWJXRnNZbWd5YjNRMlQzRjRTRmxzTWsxRGIwZ3labVI0T0d3elFWUnhhWEZXZEhJdGNWSktXV2R1WkVkaVEyUlNlV1ptVUdFeWFURm5lbnA0YzFoRVNETnRibmN4YUhSWFdESlhRamxGTXpJdGJYSTJUUzFrWVZoWWIzaExjRTR3TVZGbGVtWnpTVFYzTlRscFNHZDJjMnRyVlc1M1lYcHlUSGhrVlhWbFYwTjNhRFphVmt4UFFsazVNVVZoV0dabVZGVkllREZMZWtaS1RtaEVXVlpSVVROU2VIUnZkV2hYZFZZdGEzUTJWVzVLVFZFaWZRIiwiaXNzdWVyIjp7ImlkIjoiZGlkOmp3azpleUpsSWpvaVFWRkJRaUlzSW10MGVTSTZJbEpUUVNJc0ltNGlPaUl5VGxadmMxSkxSVTFaUkZFNFVWbG5YM04wUjE4MVJVeHdXR05HVm1GU2IwYzNVblpsT0ZwSmMyRkVNVk5QWmpSSE5sRmhOa3gxUlROdlZIVk9lV1oyTVZabmJVMVhWVkp5U25aRlRHNXdZMnhLVEVOc1MyeERkSEl3UW5Ob1dYbE1kMVpmV0VZek5ESmpla2xNWkdWYU1tMDRabHBXYWpWUVNrMHdiRGwxVXpSTlpsWldWbVZtYkVJeVJHdEVZMU10YW1aV1FYaFZUVGsxWDJ0cE56UnlNbXhhYldGc1ltZ3liM1EyVDNGNFNGbHNNazFEYjBneVptUjRPR3d6UVZSeGFYRldkSEl0Y1ZKS1dXZHVaRWRpUTJSU2VXWm1VR0V5YVRGbmVucDRjMWhFU0ROdGJuY3hhSFJYV0RKWFFqbEZNekl0YlhJMlRTMWtZVmhZYjNoTGNFNHdNVkZsZW1aelNUVjNOVGxwU0dkMmMydHJWVzUzWVhweVRIaGtWWFZsVjBOM2FEWmFWa3hQUWxrNU1VVmhXR1ptVkZWSWVERkxla1pLVG1oRVdWWlJVVE5TZUhSdmRXaFhkVll0YTNRMlZXNUtUVkVpZlEiLCJuYW1lIjoiSGVpbWRhbGxBdXRob3JpdHkifSwianRpIjoidXJuOnV1aWQ6NWI1MzBkNWYtNjAwYy00Yjk3LWIwYjUtMjlkMDVlZmQzN2QzIiwic3ViIjoiZGlkOmp3azpleUpsSWpvaVFWRkJRaUlzSW10MGVTSTZJbEpUUVNJc0ltNGlPaUo2ZDJremFIUjVSa3gzUjE4MFJuSXlUVmx6T0ZsS2NFRnBPVXQ2WlVGWU5VOVBTMlJWTTFjd1ZTMVJSbEZhWVZWUmNuTlpNM1V3UVd4NWJrWm9aakpGYVVoTWEyMXJRall0VnpsTmF5MXFiVzFHWTJrNWRXaE9hRVpmVkVvM2RFZFlYMkl0V0hoaWRGcE1kRjloUkdKR1praEhVVTR6VkhSbVFVdFNWekZCY21SZk4xbFlVVlpCYmkxbVIzaFNiM1IyU0doUVZXcG1hWFkwT1cxbFFYTkNaMDk0UWtaTWRYTmthbVpVV0hOSGVVTjRiR2d3ZERBMUxVeDVNa1ZhUlMxVldGOUlRa1F6Ym05WGR5MXBhVTgyWTBsQ1ZtWXRPV0k0ZUhoclFrZGFaek5MUXpRNVJXVmxURFZ3YW1kRlNGcDNNM04xVEZadGRYQjFjMVl3TTJkSk1tdzRUVmhGZGxkdU9IcDNibXgzZWtSdWRuRkpXREJ4U2s1dE0xOUphV0pYTTI1aFZuWmtWMEZLVDNOdVRVMHdUbUpDVlVWTGJtbElhWG90VEdabFJVbDRZbDlPWWtwVWMxRmFUSE0yYnpCeFIxZEhhVkVpZlEiLCJ0eXBlIjpbIlZlcmlmaWFibGVDcmVkZW50aWFsIiwiZ3g6VmF0SWQiXSwidmFsaWRGcm9tIjoiMjAyNi0xMS0zMFQxMzozOTo1OS4yODE2OTQwMTdaIiwidmFsaWRVbnRpbCI6IjIwMjctMTEtMzBUMTM6Mzk6NTkuMjgxNjk0MDE3WiJ9.YCT13fad-tuqTieJ9zb0lTutRVfaGITH_9JwKto3Eoj1osfTMFhXfHeEc7B38gFqLYoSk-_2NgemWR7EEEc6iaC2SPTqpJ9FdF2uhU2AeBPZl-Srj97bmCjD8mxUzEGzS3m9pNjpyDembOtsjRZ-c7Wnxhwhadf9yw6At8REPnEieJubrkwl0QSOzhP7CAaWiou1toIi8XiczhaJH_Mpm9a1i2AG__blx7et4G6jJnDSqYLNhiRHpTUUlowSrsoKIJu5CTIoWW5SOqUXh5b4UTEnniOSyBFuUCqsHrXk3jAOfVMcBa4_6pZzbo4TmQtTKtIu3ETSrKIvXKpaIcCPsw"	"gx:VatId"	jwt_vc_json	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	{"id": "urn:uuid:5b530d5f-600c-4b97-b0b5-29d05efd37d3", "type": ["VerifiableCredential", "gx:VatId"], "issuer": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ", "name": "HeimdallAuthority"}, "@context": ["https://www.w3.org/ns/credentials/v2"], "validFrom": "2026-11-30T13:39:59.281694017Z", "validUntil": "2027-11-30T13:39:59.281694017Z", "credentialSubject": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ", "gx:vatID": "ES977630604", "gx:countryCode": "ES"}}	2027-11-30 13:39:59.281694+00	2026-11-30 13:39:59.293467+00
urn:uuid:64a6addf-b890-4d2d-ab9f-0935aafca4d6	"eyJhbGciOiJSUzI1NiIsInR5cCI6InZjK2xkK2pzb24rand0IiwiY3R5IjoidmMrbGQranNvbiIsImtpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lKNmQya3phSFI1Umt4M1IxODBSbkl5VFZsek9GbEtjRUZwT1V0NlpVRllOVTlQUzJSVk0xY3dWUzFSUmxGYVlWVlJjbk5aTTNVd1FXeDVia1pvWmpKRmFVaE1hMjFyUWpZdFZ6bE5heTFxYlcxR1kyazVkV2hPYUVaZlZFbzNkRWRZWDJJdFdIaGlkRnBNZEY5aFJHSkdaa2hIVVU0elZIUm1RVXRTVnpGQmNtUmZOMWxZVVZaQmJpMW1SM2hTYjNSMlNHaFFWV3BtYVhZME9XMWxRWE5DWjA5NFFrWk1kWE5rYW1aVVdITkhlVU40Ykdnd2REQTFMVXg1TWtWYVJTMVZXRjlJUWtRemJtOVhkeTFwYVU4MlkwbENWbVl0T1dJNGVIaHJRa2RhWnpOTFF6UTVSV1ZsVERWd2FtZEZTRnAzTTNOMVRGWnRkWEIxYzFZd00yZEpNbXc0VFZoRmRsZHVPSHAzYm14M2VrUnVkbkZKV0RCeFNrNXRNMTlKYVdKWE0yNWhWblprVjBGS1QzTnVUVTB3VG1KQ1ZVVkxibWxJYVhvdFRHWmxSVWw0WWw5T1lrcFVjMUZhVEhNMmJ6QnhSMWRIYVZFaWZRIzAifQ.eyJAY29udGV4dCI6WyJodHRwczovL3d3dy53My5vcmcvbnMvY3JlZGVudGlhbHMvdjIiXSwiY3JlZGVudGlhbFN1YmplY3QiOnsiZ3g6aGVhZHF1YXJ0ZXJzQWRkcmVzcyI6eyJAdHlwZSI6Imd4OkFkZHJlc3MiLCJneDpjb3VudHJ5Q29kZSI6IkVTIiwiZ3g6Y291bnRyeU5hbWUiOiJTcGFpbiIsInZjYXJkOmxvY2FsaXR5IjoiTWFkcmlkIiwidmNhcmQ6cG9zdGFsLWNvZGUiOiIyODA0MCIsInZjYXJkOnN0cmVldC1hZGRyZXNzIjoiQXYuIENvbXBsdXRlbnNlLCAzMCwgTW9uY2xvYSAtIEFyYXZhY2EifSwiZ3g6bGVnYWxBZGRyZXNzIjp7IkB0eXBlIjoiZ3g6QWRkcmVzcyIsImd4OmNvdW50cnlDb2RlIjoiRVMiLCJneDpjb3VudHJ5TmFtZSI6IlNwYWluIiwidmNhcmQ6bG9jYWxpdHkiOiJNYWRyaWQiLCJ2Y2FyZDpwb3N0YWwtY29kZSI6IjI4MDQwIiwidmNhcmQ6c3RyZWV0LWFkZHJlc3MiOiJBdi4gQ29tcGx1dGVuc2UsIDMwLCBNb25jbG9hIC0gQXJhdmFjYSJ9LCJneDpyZWdpc3RyYXRpb25OdW1iZXIiOnsiZ3g6cmVnaXN0cmF0aW9uTnVtYmVyVHlwZSI6InZhdGlkIiwiZ3g6cmVnaXN0cmF0aW9uTnVtYmVyVmFsdWUiOiJWQVRFUy0wMDgwNDQyNDgifSwiaWQiOiJkaWQ6andrOmV5SmxJam9pUVZGQlFpSXNJbXQwZVNJNklsSlRRU0lzSW00aU9pSjZkMmt6YUhSNVJreDNSMTgwUm5JeVRWbHpPRmxLY0VGcE9VdDZaVUZZTlU5UFMyUlZNMWN3VlMxUlJsRmFZVlZSY25OWk0zVXdRV3g1Ymtab1pqSkZhVWhNYTIxclFqWXRWemxOYXkxcWJXMUdZMms1ZFdoT2FFWmZWRW8zZEVkWVgySXRXSGhpZEZwTWRGOWhSR0pHWmtoSFVVNHpWSFJtUVV0U1Z6RkJjbVJmTjFsWVVWWkJiaTFtUjNoU2IzUjJTR2hRVldwbWFYWTBPVzFsUVhOQ1owOTRRa1pNZFhOa2FtWlVXSE5IZVVONGJHZ3dkREExTFV4NU1rVmFSUzFWV0Y5SVFrUXpibTlYZHkxcGFVODJZMGxDVm1ZdE9XSTRlSGhyUWtkYVp6TkxRelE1UldWbFREVndhbWRGU0ZwM00zTjFURlp0ZFhCMWMxWXdNMmRKTW13NFRWaEZkbGR1T0hwM2JteDNla1J1ZG5GSldEQnhTazV0TTE5SmFXSlhNMjVoVm5aa1YwRktUM051VFUwd1RtSkNWVVZMYm1sSWFYb3RUR1psUlVsNFlsOU9Za3BVYzFGYVRITTJiekJ4UjFkSGFWRWlmUSIsInNjaGVtYTpkZXNjcmlwdGlvbiI6ImRhdmUsIGFuIGFnZW50IG9mIHRoZSBFVU5PTUlBIGRhdGEgc3BhY2UiLCJzY2hlbWE6bmFtZSI6IkRhdmUifSwiZXhwIjoxODI3NTgyMDAxLCJpYXQiOjE3OTYwNDYwMDEsImlkIjoidXJuOnV1aWQ6NjRhNmFkZGYtYjg5MC00ZDJkLWFiOWYtMDkzNWFhZmNhNGQ2IiwiaXNzIjoiZGlkOmp3azpleUpsSWpvaVFWRkJRaUlzSW10MGVTSTZJbEpUUVNJc0ltNGlPaUo2ZDJremFIUjVSa3gzUjE4MFJuSXlUVmx6T0ZsS2NFRnBPVXQ2WlVGWU5VOVBTMlJWTTFjd1ZTMVJSbEZhWVZWUmNuTlpNM1V3UVd4NWJrWm9aakpGYVVoTWEyMXJRall0VnpsTmF5MXFiVzFHWTJrNWRXaE9hRVpmVkVvM2RFZFlYMkl0V0hoaWRGcE1kRjloUkdKR1praEhVVTR6VkhSbVFVdFNWekZCY21SZk4xbFlVVlpCYmkxbVIzaFNiM1IyU0doUVZXcG1hWFkwT1cxbFFYTkNaMDk0UWtaTWRYTmthbVpVV0hOSGVVTjRiR2d3ZERBMUxVeDVNa1ZhUlMxVldGOUlRa1F6Ym05WGR5MXBhVTgyWTBsQ1ZtWXRPV0k0ZUhoclFrZGFaek5MUXpRNVJXVmxURFZ3YW1kRlNGcDNNM04xVEZadGRYQjFjMVl3TTJkSk1tdzRUVmhGZGxkdU9IcDNibXgzZWtSdWRuRkpXREJ4U2s1dE0xOUphV0pYTTI1aFZuWmtWMEZLVDNOdVRVMHdUbUpDVlVWTGJtbElhWG90VEdabFJVbDRZbDlPWWtwVWMxRmFUSE0yYnpCeFIxZEhhVkVpZlEiLCJpc3N1ZXIiOiJkaWQ6andrOmV5SmxJam9pUVZGQlFpSXNJbXQwZVNJNklsSlRRU0lzSW00aU9pSjZkMmt6YUhSNVJreDNSMTgwUm5JeVRWbHpPRmxLY0VGcE9VdDZaVUZZTlU5UFMyUlZNMWN3VlMxUlJsRmFZVlZSY25OWk0zVXdRV3g1Ymtab1pqSkZhVWhNYTIxclFqWXRWemxOYXkxcWJXMUdZMms1ZFdoT2FFWmZWRW8zZEVkWVgySXRXSGhpZEZwTWRGOWhSR0pHWmtoSFVVNHpWSFJtUVV0U1Z6RkJjbVJmTjFsWVVWWkJiaTFtUjNoU2IzUjJTR2hRVldwbWFYWTBPVzFsUVhOQ1owOTRRa1pNZFhOa2FtWlVXSE5IZVVONGJHZ3dkREExTFV4NU1rVmFSUzFWV0Y5SVFrUXpibTlYZHkxcGFVODJZMGxDVm1ZdE9XSTRlSGhyUWtkYVp6TkxRelE1UldWbFREVndhbWRGU0ZwM00zTjFURlp0ZFhCMWMxWXdNMmRKTW13NFRWaEZkbGR1T0hwM2JteDNla1J1ZG5GSldEQnhTazV0TTE5SmFXSlhNMjVoVm5aa1YwRktUM051VFUwd1RtSkNWVVZMYm1sSWFYb3RUR1psUlVsNFlsOU9Za3BVYzFGYVRITTJiekJ4UjFkSGFWRWlmUSIsImp0aSI6InVybjp1dWlkOjY0YTZhZGRmLWI4OTAtNGQyZC1hYjlmLTA5MzVhYWZjYTRkNiIsInN1YiI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lKNmQya3phSFI1Umt4M1IxODBSbkl5VFZsek9GbEtjRUZwT1V0NlpVRllOVTlQUzJSVk0xY3dWUzFSUmxGYVlWVlJjbk5aTTNVd1FXeDVia1pvWmpKRmFVaE1hMjFyUWpZdFZ6bE5heTFxYlcxR1kyazVkV2hPYUVaZlZFbzNkRWRZWDJJdFdIaGlkRnBNZEY5aFJHSkdaa2hIVVU0elZIUm1RVXRTVnpGQmNtUmZOMWxZVVZaQmJpMW1SM2hTYjNSMlNHaFFWV3BtYVhZME9XMWxRWE5DWjA5NFFrWk1kWE5rYW1aVVdITkhlVU40Ykdnd2REQTFMVXg1TWtWYVJTMVZXRjlJUWtRemJtOVhkeTFwYVU4MlkwbENWbVl0T1dJNGVIaHJRa2RhWnpOTFF6UTVSV1ZsVERWd2FtZEZTRnAzTTNOMVRGWnRkWEIxYzFZd00yZEpNbXc0VFZoRmRsZHVPSHAzYm14M2VrUnVkbkZKV0RCeFNrNXRNMTlKYVdKWE0yNWhWblprVjBGS1QzTnVUVTB3VG1KQ1ZVVkxibWxJYVhvdFRHWmxSVWw0WWw5T1lrcFVjMUZhVEhNMmJ6QnhSMWRIYVZFaWZRIiwidHlwZSI6WyJWZXJpZmlhYmxlQ3JlZGVudGlhbCIsImd4OkxlZ2FsUGVyc29uIl0sInZhbGlkRnJvbSI6IjIwMjYtMTEtMzBUMTM6NDA6MDEuNDc0MzkyOTk1WiIsInZhbGlkVW50aWwiOiIyMDI3LTExLTMwVDEzOjQwOjAxLjQ3NDM5Mjk5NVoifQ.F5846V760Lkan8l0UjeEJpqPS8fuqwEVIsiXZpPZTZSzHZs7v9OGPeWYpCAUu3oLdEpL01_40zapyAAquNPNdYs6G2SXme9Ih-3f0b8XVfx2sO1ZfYNvxFbRmlCj3I2nZJ40rsovpcV-aOYi5PnmQrthDNjR71I8d8HKya1UyZbwyj7kcxH3ub410nwAW_SuSqie0zHPy6s-_-HR_9--wrRYwIGD_YtFssB68u5jhOstgwP46vXmZ3YT3JXGoie4ZSYPYHCioaxnd8YpMq7iSslmOcWBnOwsgVAO26ahETVuEbHhuUIgX5G0rM-1qNmu8xo4Es-FHIRLAOZk8KbTuQ"	"gx:LegalPerson"	jwt_vc_json	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ	{"id": "urn:uuid:64a6addf-b890-4d2d-ab9f-0935aafca4d6", "type": ["VerifiableCredential", "gx:LegalPerson"], "issuer": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ", "@context": ["https://www.w3.org/ns/credentials/v2"], "validFrom": "2026-11-30T13:40:01.474392995Z", "validUntil": "2027-11-30T13:40:01.474392995Z", "credentialSubject": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ", "schema:name": "Dave", "gx:legalAddress": {"@type": "gx:Address", "gx:countryCode": "ES", "gx:countryName": "Spain", "vcard:locality": "Madrid", "vcard:postal-code": "28040", "vcard:street-address": "Av. Complutense, 30, Moncloa - Aravaca"}, "schema:description": "dave, an agent of the EUNOMIA data space", "gx:registrationNumber": {"gx:registrationNumberType": "vatid", "gx:registrationNumberValue": "VATES-008044248"}, "gx:headquartersAddress": {"@type": "gx:Address", "gx:countryCode": "ES", "gx:countryName": "Spain", "vcard:locality": "Madrid", "vcard:postal-code": "28040", "vcard:street-address": "Av. Complutense, 30, Moncloa - Aravaca"}}}	2027-11-30 13:40:01.474392+00	2026-11-30 13:40:01.491719+00
urn:uuid:80072482-dee6-464c-8c68-c5af3cf3774d	"eyJhbGciOiJSUzI1NiIsInR5cCI6InZjK2xkK2pzb24rand0IiwiY3R5IjoidmMrbGQranNvbiIsImtpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lKNmQya3phSFI1Umt4M1IxODBSbkl5VFZsek9GbEtjRUZwT1V0NlpVRllOVTlQUzJSVk0xY3dWUzFSUmxGYVlWVlJjbk5aTTNVd1FXeDVia1pvWmpKRmFVaE1hMjFyUWpZdFZ6bE5heTFxYlcxR1kyazVkV2hPYUVaZlZFbzNkRWRZWDJJdFdIaGlkRnBNZEY5aFJHSkdaa2hIVVU0elZIUm1RVXRTVnpGQmNtUmZOMWxZVVZaQmJpMW1SM2hTYjNSMlNHaFFWV3BtYVhZME9XMWxRWE5DWjA5NFFrWk1kWE5rYW1aVVdITkhlVU40Ykdnd2REQTFMVXg1TWtWYVJTMVZXRjlJUWtRemJtOVhkeTFwYVU4MlkwbENWbVl0T1dJNGVIaHJRa2RhWnpOTFF6UTVSV1ZsVERWd2FtZEZTRnAzTTNOMVRGWnRkWEIxYzFZd00yZEpNbXc0VFZoRmRsZHVPSHAzYm14M2VrUnVkbkZKV0RCeFNrNXRNMTlKYVdKWE0yNWhWblprVjBGS1QzTnVUVTB3VG1KQ1ZVVkxibWxJYVhvdFRHWmxSVWw0WWw5T1lrcFVjMUZhVEhNMmJ6QnhSMWRIYVZFaWZRIzAifQ.eyJAY29udGV4dCI6WyJodHRwczovL3d3dy53My5vcmcvbnMvY3JlZGVudGlhbHMvdjIiXSwiY3JlZGVudGlhbFN1YmplY3QiOnsiZ3g6aGFzaCI6IjRiZDc1NTQwOTc0NDRjOTYwMjkyYjQ3MjZjMmVmYTEzNzM0ODVlOGE1NTY1ZDk0ZDQxMTk1MjE0YzVlMGNlYjMiLCJneDp1cmwiOiJodHRwczovL2dhaWEteC5ldS8ud2VsbC1rbm93bi90ZXJtcy1hbmQtY29uZGl0aW9ucy5qc29uI2NzIiwiaWQiOiJkaWQ6andrOmV5SmxJam9pUVZGQlFpSXNJbXQwZVNJNklsSlRRU0lzSW00aU9pSjZkMmt6YUhSNVJreDNSMTgwUm5JeVRWbHpPRmxLY0VGcE9VdDZaVUZZTlU5UFMyUlZNMWN3VlMxUlJsRmFZVlZSY25OWk0zVXdRV3g1Ymtab1pqSkZhVWhNYTIxclFqWXRWemxOYXkxcWJXMUdZMms1ZFdoT2FFWmZWRW8zZEVkWVgySXRXSGhpZEZwTWRGOWhSR0pHWmtoSFVVNHpWSFJtUVV0U1Z6RkJjbVJmTjFsWVVWWkJiaTFtUjNoU2IzUjJTR2hRVldwbWFYWTBPVzFsUVhOQ1owOTRRa1pNZFhOa2FtWlVXSE5IZVVONGJHZ3dkREExTFV4NU1rVmFSUzFWV0Y5SVFrUXpibTlYZHkxcGFVODJZMGxDVm1ZdE9XSTRlSGhyUWtkYVp6TkxRelE1UldWbFREVndhbWRGU0ZwM00zTjFURlp0ZFhCMWMxWXdNMmRKTW13NFRWaEZkbGR1T0hwM2JteDNla1J1ZG5GSldEQnhTazV0TTE5SmFXSlhNMjVoVm5aa1YwRktUM051VFUwd1RtSkNWVVZMYm1sSWFYb3RUR1psUlVsNFlsOU9Za3BVYzFGYVRITTJiekJ4UjFkSGFWRWlmUSJ9LCJleHAiOjE4Mjc1ODIwMDEsImlhdCI6MTc5NjA0NjAwMSwiaWQiOiJ1cm46dXVpZDo4MDA3MjQ4Mi1kZWU2LTQ2NGMtOGM2OC1jNWFmM2NmMzc3NGQiLCJpc3MiOiJkaWQ6andrOmV5SmxJam9pUVZGQlFpSXNJbXQwZVNJNklsSlRRU0lzSW00aU9pSjZkMmt6YUhSNVJreDNSMTgwUm5JeVRWbHpPRmxLY0VGcE9VdDZaVUZZTlU5UFMyUlZNMWN3VlMxUlJsRmFZVlZSY25OWk0zVXdRV3g1Ymtab1pqSkZhVWhNYTIxclFqWXRWemxOYXkxcWJXMUdZMms1ZFdoT2FFWmZWRW8zZEVkWVgySXRXSGhpZEZwTWRGOWhSR0pHWmtoSFVVNHpWSFJtUVV0U1Z6RkJjbVJmTjFsWVVWWkJiaTFtUjNoU2IzUjJTR2hRVldwbWFYWTBPVzFsUVhOQ1owOTRRa1pNZFhOa2FtWlVXSE5IZVVONGJHZ3dkREExTFV4NU1rVmFSUzFWV0Y5SVFrUXpibTlYZHkxcGFVODJZMGxDVm1ZdE9XSTRlSGhyUWtkYVp6TkxRelE1UldWbFREVndhbWRGU0ZwM00zTjFURlp0ZFhCMWMxWXdNMmRKTW13NFRWaEZkbGR1T0hwM2JteDNla1J1ZG5GSldEQnhTazV0TTE5SmFXSlhNMjVoVm5aa1YwRktUM051VFUwd1RtSkNWVVZMYm1sSWFYb3RUR1psUlVsNFlsOU9Za3BVYzFGYVRITTJiekJ4UjFkSGFWRWlmUSIsImlzc3VlciI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lKNmQya3phSFI1Umt4M1IxODBSbkl5VFZsek9GbEtjRUZwT1V0NlpVRllOVTlQUzJSVk0xY3dWUzFSUmxGYVlWVlJjbk5aTTNVd1FXeDVia1pvWmpKRmFVaE1hMjFyUWpZdFZ6bE5heTFxYlcxR1kyazVkV2hPYUVaZlZFbzNkRWRZWDJJdFdIaGlkRnBNZEY5aFJHSkdaa2hIVVU0elZIUm1RVXRTVnpGQmNtUmZOMWxZVVZaQmJpMW1SM2hTYjNSMlNHaFFWV3BtYVhZME9XMWxRWE5DWjA5NFFrWk1kWE5rYW1aVVdITkhlVU40Ykdnd2REQTFMVXg1TWtWYVJTMVZXRjlJUWtRemJtOVhkeTFwYVU4MlkwbENWbVl0T1dJNGVIaHJRa2RhWnpOTFF6UTVSV1ZsVERWd2FtZEZTRnAzTTNOMVRGWnRkWEIxYzFZd00yZEpNbXc0VFZoRmRsZHVPSHAzYm14M2VrUnVkbkZKV0RCeFNrNXRNMTlKYVdKWE0yNWhWblprVjBGS1QzTnVUVTB3VG1KQ1ZVVkxibWxJYVhvdFRHWmxSVWw0WWw5T1lrcFVjMUZhVEhNMmJ6QnhSMWRIYVZFaWZRIiwianRpIjoidXJuOnV1aWQ6ODAwNzI0ODItZGVlNi00NjRjLThjNjgtYzVhZjNjZjM3NzRkIiwic3ViIjoiZGlkOmp3azpleUpsSWpvaVFWRkJRaUlzSW10MGVTSTZJbEpUUVNJc0ltNGlPaUo2ZDJremFIUjVSa3gzUjE4MFJuSXlUVmx6T0ZsS2NFRnBPVXQ2WlVGWU5VOVBTMlJWTTFjd1ZTMVJSbEZhWVZWUmNuTlpNM1V3UVd4NWJrWm9aakpGYVVoTWEyMXJRall0VnpsTmF5MXFiVzFHWTJrNWRXaE9hRVpmVkVvM2RFZFlYMkl0V0hoaWRGcE1kRjloUkdKR1praEhVVTR6VkhSbVFVdFNWekZCY21SZk4xbFlVVlpCYmkxbVIzaFNiM1IyU0doUVZXcG1hWFkwT1cxbFFYTkNaMDk0UWtaTWRYTmthbVpVV0hOSGVVTjRiR2d3ZERBMUxVeDVNa1ZhUlMxVldGOUlRa1F6Ym05WGR5MXBhVTgyWTBsQ1ZtWXRPV0k0ZUhoclFrZGFaek5MUXpRNVJXVmxURFZ3YW1kRlNGcDNNM04xVEZadGRYQjFjMVl3TTJkSk1tdzRUVmhGZGxkdU9IcDNibXgzZWtSdWRuRkpXREJ4U2s1dE0xOUphV0pYTTI1aFZuWmtWMEZLVDNOdVRVMHdUbUpDVlVWTGJtbElhWG90VEdabFJVbDRZbDlPWWtwVWMxRmFUSE0yYnpCeFIxZEhhVkVpZlEiLCJ0eXBlIjpbIlZlcmlmaWFibGVDcmVkZW50aWFsIiwiZ3g6VGVybXNBbmRDb25kaXRpb25zIl0sInZhbGlkRnJvbSI6IjIwMjYtMTEtMzBUMTM6NDA6MDEuNDc0NDAzMzM0WiIsInZhbGlkVW50aWwiOiIyMDI3LTExLTMwVDEzOjQwOjAxLjQ3NDQwMzMzNFoifQ.rPQ8opu7rv8nXU9LWQPsi0wECmq5U9kaKLR3lJHHfIvFbnCJSJTcZsXXlgHJ9xpjTq4xcVU9GKuSUjFfDJaiJ2nbzQ9-ZEGfpq7e_0i2nH_E-HzCjT4HR6PH8wQ7wWXHcdqsMQ7E9_QdcKQwe6h9IZNFOCZUZ88_K-AkA03h_ggHeq0qJecLIm5ttqnhG8WRzDgJpyCdCNSQPsDyCLVE3yAyvyCUUGnYbCCPiUzHW2a3yQiJ-FSehDTCw1vFpikX8oX-XU3yDU_rOwdE8_6r9MEihbbvuNylb2ysHS9TrHLu76nRtx7okFjoue78sMlsuBAoq4Jyr44iYhybEhBAMQ"	"gx:TermsAndConditions"	jwt_vc_json	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ	{"id": "urn:uuid:80072482-dee6-464c-8c68-c5af3cf3774d", "type": ["VerifiableCredential", "gx:TermsAndConditions"], "issuer": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ", "@context": ["https://www.w3.org/ns/credentials/v2"], "validFrom": "2026-11-30T13:40:01.474403334Z", "validUntil": "2027-11-30T13:40:01.474403334Z", "credentialSubject": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ", "gx:url": "https://gaia-x.eu/.well-known/terms-and-conditions.json#cs", "gx:hash": "4bd7554097444c960292b4726c2efa1373485e8a5565d94d41195214c5e0ceb3"}}	2027-11-30 13:40:01.474403+00	2026-11-30 13:40:01.502004+00
urn:uuid:1bf48af6-d336-4a1c-995b-ecfa7a1b6369	"eyJhbGciOiJSUzI1NiIsInR5cCI6InZjK2xkK2pzb24rand0IiwiY3R5IjoidmMrbGQranNvbiIsImtpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lJeVRsWnZjMUpMUlUxWlJGRTRVVmxuWDNOMFIxODFSVXh3V0dOR1ZtRlNiMGMzVW5abE9GcEpjMkZFTVZOUFpqUkhObEZoTmt4MVJUTnZWSFZPZVdaMk1WWm5iVTFYVlZKeVNuWkZURzV3WTJ4S1RFTnNTMnhEZEhJd1FuTm9XWGxNZDFaZldFWXpOREpqZWtsTVpHVmFNbTA0WmxwV2FqVlFTazB3YkRsMVV6Uk5abFpXVm1WbWJFSXlSR3RFWTFNdGFtWldRWGhWVFRrMVgydHBOelJ5TW14YWJXRnNZbWd5YjNRMlQzRjRTRmxzTWsxRGIwZ3labVI0T0d3elFWUnhhWEZXZEhJdGNWSktXV2R1WkVkaVEyUlNlV1ptVUdFeWFURm5lbnA0YzFoRVNETnRibmN4YUhSWFdESlhRamxGTXpJdGJYSTJUUzFrWVZoWWIzaExjRTR3TVZGbGVtWnpTVFYzTlRscFNHZDJjMnRyVlc1M1lYcHlUSGhrVlhWbFYwTjNhRFphVmt4UFFsazVNVVZoV0dabVZGVkllREZMZWtaS1RtaEVXVlpSVVROU2VIUnZkV2hYZFZZdGEzUTJWVzVLVFZFaWZRIzAifQ.eyJAY29udGV4dCI6WyJodHRwczovL3d3dy53My5vcmcvbnMvY3JlZGVudGlhbHMvdjIiXSwiY3JlZGVudGlhbFN1YmplY3QiOnsiZ3g6Y29tcGxpYW50Q3JlZGVudGlhbHMiOlt7ImRpZ2VzdFNSSSI6InNoYTI1Ni14MVUrVGYyV3VVeWV2TERvNENWc1RmOVdNYkZ1S1E5QjF4OVl0ZFk4VWxVPSIsImd4OmNyZWRlbnRpYWxUeXBlIjoiZ3g6VmF0SWQifSx7ImRpZ2VzdFNSSSI6InNoYTI1Ni1NamFWU3ZIRDY0TkdXV2tMeTlFblFCV3RUbVNqNXlwV1FIK1E3MERGaWY0PSIsImd4OmNyZWRlbnRpYWxUeXBlIjoiZ3g6TGVnYWxQZXJzb24ifSx7ImRpZ2VzdFNSSSI6InNoYTI1Ni1DOUsrRTZaeWxYbHdrdGRJbmtWU1RZUExSZ0hVOG9qMGtsd0ZxN3NKL2lJPSIsImd4OmNyZWRlbnRpYWxUeXBlIjoiZ3g6VGVybXNBbmRDb25kaXRpb25zIn1dLCJneDplbmdpbmVWZXJzaW9uIjoiMi4xMS4wIiwiZ3g6bGFiZWxMZXZlbCI6IlNDIiwiZ3g6cnVsZXNWZXJzaW9uIjoiQ0QyNS4xMCIsImd4OnZhbGlkYXRlZENyaXRlcmlhIjpbImh0dHBzOi8vZG9jcy5nYWlhLXguZXUvcG9saWN5LXJ1bGVzLWNvbW1pdHRlZS9jb21wbGlhbmNlLWRvY3VtZW50LzI1LjEwL2NyaXRlcmlhX3BhcnRpY2lwYW50LyNQQTEuMSJdLCJpZCI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lKNmQya3phSFI1Umt4M1IxODBSbkl5VFZsek9GbEtjRUZwT1V0NlpVRllOVTlQUzJSVk0xY3dWUzFSUmxGYVlWVlJjbk5aTTNVd1FXeDVia1pvWmpKRmFVaE1hMjFyUWpZdFZ6bE5heTFxYlcxR1kyazVkV2hPYUVaZlZFbzNkRWRZWDJJdFdIaGlkRnBNZEY5aFJHSkdaa2hIVVU0elZIUm1RVXRTVnpGQmNtUmZOMWxZVVZaQmJpMW1SM2hTYjNSMlNHaFFWV3BtYVhZME9XMWxRWE5DWjA5NFFrWk1kWE5rYW1aVVdITkhlVU40Ykdnd2REQTFMVXg1TWtWYVJTMVZXRjlJUWtRemJtOVhkeTFwYVU4MlkwbENWbVl0T1dJNGVIaHJRa2RhWnpOTFF6UTVSV1ZsVERWd2FtZEZTRnAzTTNOMVRGWnRkWEIxYzFZd00yZEpNbXc0VFZoRmRsZHVPSHAzYm14M2VrUnVkbkZKV0RCeFNrNXRNMTlKYVdKWE0yNWhWblprVjBGS1QzTnVUVTB3VG1KQ1ZVVkxibWxJYVhvdFRHWmxSVWw0WWw5T1lrcFVjMUZhVEhNMmJ6QnhSMWRIYVZFaWZRIn0sImV4cCI6MTgyNzU4MjAwMiwiaWF0IjoxNzk2MDQ2MDAyLCJpZCI6InVybjp1dWlkOjFiZjQ4YWY2LWQzMzYtNGExYy05OTViLWVjZmE3YTFiNjM2OSIsImlzcyI6ImRpZDpqd2s6ZXlKbElqb2lRVkZCUWlJc0ltdDBlU0k2SWxKVFFTSXNJbTRpT2lJeVRsWnZjMUpMUlUxWlJGRTRVVmxuWDNOMFIxODFSVXh3V0dOR1ZtRlNiMGMzVW5abE9GcEpjMkZFTVZOUFpqUkhObEZoTmt4MVJUTnZWSFZPZVdaMk1WWm5iVTFYVlZKeVNuWkZURzV3WTJ4S1RFTnNTMnhEZEhJd1FuTm9XWGxNZDFaZldFWXpOREpqZWtsTVpHVmFNbTA0WmxwV2FqVlFTazB3YkRsMVV6Uk5abFpXVm1WbWJFSXlSR3RFWTFNdGFtWldRWGhWVFRrMVgydHBOelJ5TW14YWJXRnNZbWd5YjNRMlQzRjRTRmxzTWsxRGIwZ3labVI0T0d3elFWUnhhWEZXZEhJdGNWSktXV2R1WkVkaVEyUlNlV1ptVUdFeWFURm5lbnA0YzFoRVNETnRibmN4YUhSWFdESlhRamxGTXpJdGJYSTJUUzFrWVZoWWIzaExjRTR3TVZGbGVtWnpTVFYzTlRscFNHZDJjMnRyVlc1M1lYcHlUSGhrVlhWbFYwTjNhRFphVmt4UFFsazVNVVZoV0dabVZGVkllREZMZWtaS1RtaEVXVlpSVVROU2VIUnZkV2hYZFZZdGEzUTJWVzVLVFZFaWZRIiwiaXNzdWVyIjp7ImlkIjoiZGlkOmp3azpleUpsSWpvaVFWRkJRaUlzSW10MGVTSTZJbEpUUVNJc0ltNGlPaUl5VGxadmMxSkxSVTFaUkZFNFVWbG5YM04wUjE4MVJVeHdXR05HVm1GU2IwYzNVblpsT0ZwSmMyRkVNVk5QWmpSSE5sRmhOa3gxUlROdlZIVk9lV1oyTVZabmJVMVhWVkp5U25aRlRHNXdZMnhLVEVOc1MyeERkSEl3UW5Ob1dYbE1kMVpmV0VZek5ESmpla2xNWkdWYU1tMDRabHBXYWpWUVNrMHdiRGwxVXpSTlpsWldWbVZtYkVJeVJHdEVZMU10YW1aV1FYaFZUVGsxWDJ0cE56UnlNbXhhYldGc1ltZ3liM1EyVDNGNFNGbHNNazFEYjBneVptUjRPR3d6UVZSeGFYRldkSEl0Y1ZKS1dXZHVaRWRpUTJSU2VXWm1VR0V5YVRGbmVucDRjMWhFU0ROdGJuY3hhSFJYV0RKWFFqbEZNekl0YlhJMlRTMWtZVmhZYjNoTGNFNHdNVkZsZW1aelNUVjNOVGxwU0dkMmMydHJWVzUzWVhweVRIaGtWWFZsVjBOM2FEWmFWa3hQUWxrNU1VVmhXR1ptVkZWSWVERkxla1pLVG1oRVdWWlJVVE5TZUhSdmRXaFhkVll0YTNRMlZXNUtUVkVpZlEiLCJuYW1lIjoiSGVpbWRhbGxBdXRob3JpdHkifSwianRpIjoidXJuOnV1aWQ6MWJmNDhhZjYtZDMzNi00YTFjLTk5NWItZWNmYTdhMWI2MzY5Iiwic3ViIjoiZGlkOmp3azpleUpsSWpvaVFWRkJRaUlzSW10MGVTSTZJbEpUUVNJc0ltNGlPaUo2ZDJremFIUjVSa3gzUjE4MFJuSXlUVmx6T0ZsS2NFRnBPVXQ2WlVGWU5VOVBTMlJWTTFjd1ZTMVJSbEZhWVZWUmNuTlpNM1V3UVd4NWJrWm9aakpGYVVoTWEyMXJRall0VnpsTmF5MXFiVzFHWTJrNWRXaE9hRVpmVkVvM2RFZFlYMkl0V0hoaWRGcE1kRjloUkdKR1praEhVVTR6VkhSbVFVdFNWekZCY21SZk4xbFlVVlpCYmkxbVIzaFNiM1IyU0doUVZXcG1hWFkwT1cxbFFYTkNaMDk0UWtaTWRYTmthbVpVV0hOSGVVTjRiR2d3ZERBMUxVeDVNa1ZhUlMxVldGOUlRa1F6Ym05WGR5MXBhVTgyWTBsQ1ZtWXRPV0k0ZUhoclFrZGFaek5MUXpRNVJXVmxURFZ3YW1kRlNGcDNNM04xVEZadGRYQjFjMVl3TTJkSk1tdzRUVmhGZGxkdU9IcDNibXgzZWtSdWRuRkpXREJ4U2s1dE0xOUphV0pYTTI1aFZuWmtWMEZLVDNOdVRVMHdUbUpDVlVWTGJtbElhWG90VEdabFJVbDRZbDlPWWtwVWMxRmFUSE0yYnpCeFIxZEhhVkVpZlEiLCJ0eXBlIjpbIlZlcmlmaWFibGVDcmVkZW50aWFsIiwiZ3g6TGFiZWxDcmVkZW50aWFsIl0sInZhbGlkRnJvbSI6IjIwMjYtMTEtMzBUMTM6NDA6MDIuMDk5NTg5NDM0WiIsInZhbGlkVW50aWwiOiIyMDI3LTExLTMwVDEzOjQwOjAyLjA5OTU4OTQzNFoifQ.y5Knyly9OcgxNkUX5rWlfbu_L0qV9eDf0Le5f7STx1o62mq-W3aORdv1YMxnG3aXBL1YS6DK4pDyCD1c2skpFfjz0dUhyu0jj-jJeiNqkGxriosC4EI3voxs1am4cZ8tOaWvhlzFiFVaXM49Biz38CcoIYx6Ep1CIItCe86soq_ZPR6BF1MVaUnTAYa_Wxj6WUOhtti5zIKIRiWw8xH_MKLJ7Pry-IfS3Ywq-4dy0T-ikXtTgt_o6_1Kxm0ct3YcW-fxB8qZEOQT5__YecQ_oXOVb4tS8W_TkLKIqzGzOI25AstiMCsOEhb-TaY10YS9jd-OH0jfgJ5ol7onBMvDgw"	"gx:LabelCredential"	jwt_vc_json	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ	did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ	{"id": "urn:uuid:1bf48af6-d336-4a1c-995b-ecfa7a1b6369", "type": ["VerifiableCredential", "gx:LabelCredential"], "issuer": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiIyTlZvc1JLRU1ZRFE4UVlnX3N0R181RUxwWGNGVmFSb0c3UnZlOFpJc2FEMVNPZjRHNlFhNkx1RTNvVHVOeWZ2MVZnbU1XVVJySnZFTG5wY2xKTENsS2xDdHIwQnNoWXlMd1ZfWEYzNDJjeklMZGVaMm04ZlpWajVQSk0wbDl1UzRNZlZWVmVmbEIyRGtEY1MtamZWQXhVTTk1X2tpNzRyMmxabWFsYmgyb3Q2T3F4SFlsMk1Db0gyZmR4OGwzQVRxaXFWdHItcVJKWWduZEdiQ2RSeWZmUGEyaTFnenp4c1hESDNtbncxaHRXWDJXQjlFMzItbXI2TS1kYVhYb3hLcE4wMVFlemZzSTV3NTlpSGd2c2trVW53YXpyTHhkVXVlV0N3aDZaVkxPQlk5MUVhWGZmVFVIeDFLekZKTmhEWVZRUTNSeHRvdWhXdVYta3Q2VW5KTVEifQ", "name": "HeimdallAuthority"}, "@context": ["https://www.w3.org/ns/credentials/v2"], "validFrom": "2026-11-30T13:40:02.099589434Z", "validUntil": "2027-11-30T13:40:02.099589434Z", "credentialSubject": {"id": "did:jwk:eyJlIjoiQVFBQiIsImt0eSI6IlJTQSIsIm4iOiJ6d2kzaHR5Rkx3R180RnIyTVlzOFlKcEFpOUt6ZUFYNU9PS2RVM1cwVS1RRlFaYVVRcnNZM3UwQWx5bkZoZjJFaUhMa21rQjYtVzlNay1qbW1GY2k5dWhOaEZfVEo3dEdYX2ItWHhidFpMdF9hRGJGZkhHUU4zVHRmQUtSVzFBcmRfN1lYUVZBbi1mR3hSb3R2SGhQVWpmaXY0OW1lQXNCZ094QkZMdXNkamZUWHNHeUN4bGgwdDA1LUx5MkVaRS1VWF9IQkQzbm9Xdy1paU82Y0lCVmYtOWI4eHhrQkdaZzNLQzQ5RWVlTDVwamdFSFp3M3N1TFZtdXB1c1YwM2dJMmw4TVhFdlduOHp3bmx3ekRudnFJWDBxSk5tM19JaWJXM25hVnZkV0FKT3NuTU0wTmJCVUVLbmlIaXotTGZlRUl4Yl9OYkpUc1FaTHM2bzBxR1dHaVEifQ", "gx:labelLevel": "SC", "gx:rulesVersion": "CD25.10", "gx:engineVersion": "2.11.0", "gx:validatedCriteria": ["https://docs.gaia-x.eu/policy-rules-committee/compliance-document/25.10/criteria_participant/#PA1.1"], "gx:compliantCredentials": [{"digestSRI": "sha256-x1U+Tf2WuUyevLDo4CVsTf9WMbFuKQ9B1x9YtdY8UlU=", "gx:credentialType": "gx:VatId"}, {"digestSRI": "sha256-MjaVSvHD64NGWWkLy9EnQBWtTmSj5ypWQH+Q70DFif4=", "gx:credentialType": "gx:LegalPerson"}, {"digestSRI": "sha256-C9K+E6ZylXlwktdInkVSTYPLRgHU8oj0klwFq7sJ/iI=", "gx:credentialType": "gx:TermsAndConditions"}]}}	2027-11-30 13:40:02.099589+00	2026-11-30 13:40:02.110975+00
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

\unrestrict GPm20xtjvbgwgJ4cnIVrfM3Dvjof9IcMbClYatpe55bU174zUlFcYrHI4w4BBUg

