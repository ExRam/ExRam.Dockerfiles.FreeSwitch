#!/bin/sh

# Start fail2ban in the background. "-x" removes a stale socket left over from a
# previous run: on a container restart the container filesystem (and with it
# /var/run/fail2ban/fail2ban.sock) is kept, and a plain "fail2ban-server &" then
# silently refuses to start, leaving SIP scanners unbanned.
fail2ban-client -x start || echo "WARNING: fail2ban start reported an error (check fail2ban-client status)" >&2

# exec replaces this shell, so FreeSWITCH runs as PID 1 and receives the SIGTERM
# of "docker stop" / an ECS task stop directly. A shell as PID 1 ignores SIGTERM:
# the container would sit out the whole stop timeout and then be SIGKILLed,
# dropping all calls without a BYE.
exec freeswitch -nonat
