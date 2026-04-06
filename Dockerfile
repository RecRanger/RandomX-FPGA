# Build the image (no source code baked into the image).
# docker build -t randomx-fpga .
#
# Run with your local repo mounted. Spawns a fish shell in the `tests/` directory.
# docker run -it -u $(id -u):$(id -g) -v $(pwd):/RandomX-FPGA randomx-fpga
#
# Inside the container, run `make` to build and run the tests.

# Important: Must use the gcc or mcode backend. LLVM crashes during the execution phase.
# FROM ghdl/ghdl:7.0.0-dev-gcc-ubuntu-24.04
FROM ghdl/ghdl:7.0.0-dev-mcode-ubuntu-24.04

ENV DEBIAN_FRONTEND=noninteractive

# Install required packages
RUN apt-get update && \
    apt-get install -y \
        ca-certificates \
        make \
        cmake \
        build-essential \
        git \
        fish && \
    rm -rf /var/lib/apt/lists/*

# Set working directory (your mounted repo will appear here)
WORKDIR /RandomX-FPGA/tests

# Start in fish shell
CMD ["fish"]
