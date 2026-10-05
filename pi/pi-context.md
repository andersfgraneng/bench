# Pi sandbox

This sandbox runs the pi coding agent inside a Docker Sandbox. Provider
credentials are proxy-managed: environment variables such as
`OPENCODE_API_KEY` hold placeholders that the sandbox proxy swaps for the
real key on outbound requests. Network egress is limited by the sandbox
policy.
