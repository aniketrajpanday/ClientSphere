# Security and limitations
- No production login, JWT refresh/revocation, RBAC, field restrictions or tenant isolation.
- Use synthetic data only; do not import real customer data.
- Email, calendar, telephony and lead-capture integrations are not connected.
- AI, embeddings, retrieval and agentic workflows are not implemented.
- Redis is provisioned but not used for durable queue processing.
- Cloud deployment, HTTPS, backups, monitoring and incident evidence are not included.
- Do not claim production readiness before security and operational review.
