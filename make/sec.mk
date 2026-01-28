## Security related tasks.

#IMAGE_NAME ?= 

trivy: ## Scan the Docker image for vulnerabilities using Trivy.
	@if [ -z "$$IMAGE_NAME" ]; then \
		echo "env-varenv IMAGE_NAME is not set. Skipping trivy scan."; \
	else \
		docker run --rm -v /var/run/docker.sock:/var/run/docker.sock \
			-v $(PWD)/.trivyignore:/.trivyignore \
			aquasec/trivy image \
			--scanners vuln --exit-on-eol 1 --detection-priority comprehensive --disable-telemetry --skip-version-check --severity HIGH,CRITICAL "$$IMAGE_NAME"; \
	fi