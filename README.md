# DATABASE

## Authentication FLOW 

```mermaid

erDiagram

USERS {
    varchar id PK
    varchar email UK
    varchar password
    varchar pin
    timestamp_with_tz created_at
    timestamp_with_tz updated_at
    timestamp_with_tz deleted_at
}

USERS_PROFILES {
    bigint id PK
    varchar id_user FK
    varchar first_name
    varchar last_name
    date date_of_birth
    text address
    varchar mother
    timestamp_with_tz created_at
    timestamp_with_tz updated_at
}

CHANGE_USERS {
    bigint id PK
    varchar id_user FK
    varchar code
    boolean used
    timestamp_with_tz created_at
    timestamp_with_tz expired_at
}

CHANGE_LOGS {
    bigint id PK
    varchar id_user FK
    bigint id_otp FK
    varchar change_type
    text old_value
    text new_value
    varchar ip_address
    text user_agent
    timestamp_with_tz created_at
}

USERS ||--o{ CHANGE_USERS : "request"
USERS ||--o{ CHANGE_LOGS : "change"
USERS ||--o{ USERS_PROFILES : "change"

```