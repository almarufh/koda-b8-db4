# DATABASE

## Authentication FLOW

```mermaid

erDiagram

USERS {
    string id PK
    string first_name
    string last_name
    int age
    date createdAt
}

AUTH_USERS {
    string id PK
    string id_user FK
    int hp
    string email
    string password
    date createdAt
}

CHANGE_USERS {
    string id PK
    string id_user FK
    string otp
    bool expired
    bool used
    date createdAt
}

CHANGE_LOGS {
    string id PK
    string id_user FK
    string id_change FK
    string type
    string before
    string after
    bool succes
    date createdAt
}

USERS ||--o{ CHANGE_USERS : "request"
USERS ||--o{ CHANGE_LOGS : "change"
USERS ||--o{ AUTH_USERS : "change"

```