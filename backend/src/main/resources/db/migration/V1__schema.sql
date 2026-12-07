create table accounts (
  id varchar(36) primary key,
  email varchar(320) not null unique,
  password_hash varchar(100) not null,
  created_at timestamp(6) not null
);

create table refresh_tokens (
  id varchar(36) primary key,
  account_id varchar(36) not null,
  token_hash varchar(64) not null unique,
  expires_at timestamp(6) not null,
  revoked boolean not null,
  constraint fk_refresh_account foreign key (account_id) references accounts (id)
);

create table audit_events (
  id varchar(36) primary key,
  account_id varchar(36) not null,
  entity_type varchar(40) not null,
  entity_id varchar(36) not null,
  action varchar(40) not null,
  created_at timestamp(6) not null
);

create table user_profiles (
  id varchar(36) primary key,
  account_id varchar(36) not null,
  display_name varchar(200),
  locale_code varchar(8) not null,
  theme varchar(16) not null,
  glucose_unit varchar(16) not null,
  insulin_dose_unit varchar(32) not null,
  version integer not null,
  created_at timestamp(6) not null,
  updated_at timestamp(6) not null,
  deleted boolean not null,
  constraint fk_user_profile_account foreign key (account_id) references accounts (id)
);

create table diabetes_profiles (
  id varchar(36) primary key,
  account_id varchar(36) not null,
  profile_id varchar(36) not null,
  mode varchar(32) not null,
  start_date timestamp(6),
  version integer not null,
  created_at timestamp(6) not null,
  updated_at timestamp(6) not null,
  deleted boolean not null,
  constraint fk_diabetes_profile_account foreign key (account_id) references accounts (id)
);

create table pregnancy_profiles (
  id varchar(36) primary key,
  account_id varchar(36) not null,
  profile_id varchar(36) not null,
  due_date timestamp(6),
  post_meal_interval_minutes integer not null,
  notes varchar(4000),
  version integer not null,
  created_at timestamp(6) not null,
  updated_at timestamp(6) not null,
  deleted boolean not null,
  constraint fk_pregnancy_account foreign key (account_id) references accounts (id)
);

create table measurement_slots (
  id varchar(36) primary key,
  account_id varchar(36) not null,
  profile_id varchar(36) not null,
  label varchar(200) not null,
  context varchar(32) not null,
  sort_order integer not null,
  enabled boolean not null,
  version integer not null,
  created_at timestamp(6) not null,
  updated_at timestamp(6) not null,
  deleted boolean not null,
  constraint fk_slot_account foreign key (account_id) references accounts (id)
);

create table glucose_readings (
  id varchar(36) primary key,
  account_id varchar(36) not null,
  profile_id varchar(36) not null,
  value double precision not null,
  unit varchar(16) not null,
  recorded_at timestamp(6) not null,
  context varchar(32) not null,
  custom_context varchar(200),
  notes varchar(4000),
  meal_id varchar(36),
  slot_id varchar(36),
  version integer not null,
  created_at timestamp(6) not null,
  updated_at timestamp(6) not null,
  deleted boolean not null,
  constraint fk_glucose_account foreign key (account_id) references accounts (id)
);

create table insulin_types (
  id varchar(36) primary key,
  account_id varchar(36) not null,
  profile_id varchar(36) not null,
  name varchar(200) not null,
  category varchar(64),
  notes varchar(4000),
  version integer not null,
  created_at timestamp(6) not null,
  updated_at timestamp(6) not null,
  deleted boolean not null,
  constraint fk_insulin_type_account foreign key (account_id) references accounts (id)
);

create table insulin_events (
  id varchar(36) primary key,
  account_id varchar(36) not null,
  profile_id varchar(36) not null,
  insulin_type_id varchar(36) not null,
  dose double precision not null,
  unit varchar(32) not null,
  recorded_at timestamp(6) not null,
  site varchar(64),
  notes varchar(4000),
  version integer not null,
  created_at timestamp(6) not null,
  updated_at timestamp(6) not null,
  deleted boolean not null,
  constraint fk_insulin_event_account foreign key (account_id) references accounts (id)
);

create table meals (
  id varchar(36) primary key,
  account_id varchar(36) not null,
  profile_id varchar(36) not null,
  recorded_at timestamp(6) not null,
  label varchar(200) not null,
  foods varchar(4000),
  carbohydrate_grams double precision,
  notes varchar(4000),
  version integer not null,
  created_at timestamp(6) not null,
  updated_at timestamp(6) not null,
  deleted boolean not null,
  constraint fk_meal_account foreign key (account_id) references accounts (id)
);

create table ketone_readings (
  id varchar(36) primary key,
  account_id varchar(36) not null,
  profile_id varchar(36) not null,
  value double precision not null,
  unit varchar(16) not null,
  recorded_at timestamp(6) not null,
  notes varchar(4000),
  version integer not null,
  created_at timestamp(6) not null,
  updated_at timestamp(6) not null,
  deleted boolean not null,
  constraint fk_ketone_account foreign key (account_id) references accounts (id)
);

create table reminders (
  id varchar(36) primary key,
  account_id varchar(36) not null,
  profile_id varchar(36) not null,
  kind varchar(32) not null,
  title varchar(200) not null,
  minutes_from_midnight integer not null,
  days_mask integer not null,
  enabled boolean not null,
  paused boolean not null,
  acknowledged_on varchar(10),
  version integer not null,
  created_at timestamp(6) not null,
  updated_at timestamp(6) not null,
  deleted boolean not null,
  constraint fk_reminder_account foreign key (account_id) references accounts (id)
);

create table target_sets (
  id varchar(36) primary key,
  account_id varchar(36) not null,
  profile_id varchar(36) not null,
  context varchar(32),
  low double precision not null,
  high double precision not null,
  unit varchar(16) not null,
  effective_from timestamp(6) not null,
  effective_to timestamp(6),
  source_note varchar(2000) not null,
  version integer not null,
  created_at timestamp(6) not null,
  updated_at timestamp(6) not null,
  deleted boolean not null,
  constraint fk_target_account foreign key (account_id) references accounts (id)
);

create index idx_glucose_account_updated on glucose_readings (account_id, updated_at);
create index idx_insulin_event_account_updated on insulin_events (account_id, updated_at);
create index idx_meal_account_updated on meals (account_id, updated_at);
create index idx_ketone_account_updated on ketone_readings (account_id, updated_at);
create index idx_reminder_account_updated on reminders (account_id, updated_at);
create index idx_target_account_updated on target_sets (account_id, updated_at);
