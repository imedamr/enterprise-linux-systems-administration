# Systemd Service Troubleshooting

## 1. Overview

This exercise demonstrates how to diagnose and recover a failed systemd service on Ubuntu Server 24.04.

The test service was named `lab-failure.service`.

## 2. Incident Summary

**Incident:** Service failed to start.

**Observed status:** `failed (Result: exit-code)`

**Error code:** `203/EXEC`

**Root cause:** The executable configured in `ExecStart` did not exist.

## 3. Diagnostic Commands

Check service status:

```bash
sudo systemctl status lab-failure.service --no-pager -l
```

Inspect the unit configuration:

```bash
sudo systemctl cat lab-failure.service
```

Review service logs:

```bash
sudo journalctl -u lab-failure.service --no-pager -n 20
```

## 4. Root Cause

The original configuration contained:

```ini
ExecStart=/usr/bin/nonexistent-program
```

Systemd could not execute the configured program and reported:

```text
status=203/EXEC
```

## 5. Resolution

The invalid executable path was replaced with:

```ini
ExecStart=/usr/bin/sleep infinity
```

Systemd was instructed to reload its configuration:

```bash
sudo systemctl daemon-reload
```

The service was then started:

```bash
sudo systemctl start lab-failure.service
```

## 6. Recovery Verification

The final status confirmed:

```text
Active: active (running)
Main PID: 2558 (sleep)
```

The service recovered successfully.

## 7. Troubleshooting Workflow

1. Check the service status.
2. Identify the reported error code.
3. Inspect the service unit configuration.
4. Review journal logs.
5. Identify the root cause.
6. Correct the configuration.
7. Reload systemd.
8. Restart the service.
9. Verify recovery.

## 8. Lessons Learned

- `systemctl status` provides service state and initial diagnostic information.
- `journalctl` provides historical service logs.
- Error `203/EXEC` indicates that systemd could not execute the configured program.
- `daemon-reload` reloads unit definitions but does not replace an already-running process.
- Recovery must be verified after corrective action.
