---
name: monitor-test-output
description: A skill to monitor logs for tests that are running in a docker container in watch mode, and report any failing tests back to the main agent immediately when detected.
---


# Monitor Test Output
Use this skill to continuously monitor the output of tests running in watch mode within a Docker container. It detects test failures in real-time and reports them back to the main agent for immediate attention.

## Workflow
1. Find the test container name by running the [script](find-test-container.sh)
2. Remember the container name for log monitoring. The container will be running in watch mode, so it will automatically re-run tests on code changes.
3. Wait for code changes
4. Read from the test container's logs using the container name in this format `docker logs --tail 300 "$CONTAINER_NAME"` 
5. Respond with the [template](TEMPLATE.md) whenever a test failure is detected.

