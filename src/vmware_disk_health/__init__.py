"""SMART and SSD health monitoring for VMware ESXi hosts."""

import os

# Set by the image build from the release tag (CalVer YYYY.M.N); "dev" from source.
__version__ = os.environ.get("APP_VERSION", "dev")
