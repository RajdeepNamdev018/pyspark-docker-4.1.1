# Base Python 3.11 image (latest)
FROM python:3.11

# Expose Jupyter and Spark UI ports
EXPOSE 8888 4040

# Use bash shell
SHELL ["/bin/bash", "-c"]

# Install Java 17 + system tools
RUN apt-get update && \
    apt-get install -y default-jdk curl wget git nano vim && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Set Java environment (persistent)
ENV JAVA_HOME=/usr/lib/jvm/default-java
ENV PATH=$JAVA_HOME/bin:$PATH

# Upgrade pip
RUN pip install --upgrade pip

# Install PySpark 4.1.1 + JupyterLab + common libraries
RUN pip install --no-cache-dir \
    pyspark==4.1.1 \
    jupyterlab \
    pandas \
    numpy \
    matplotlib \
    seaborn \
    kafka-python \
    delta-spark \
    boto3

# Spark Python interpreter
ENV PYSPARK_PYTHON=python3

# Working directory
WORKDIR /home/jupyter

# Clone your starter repo
RUN git clone https://github.com/subhamkharwal/ease-with-apache-spark.git

# Optional: fix Jupyter output logging
RUN ipython profile create && \
    echo "c.IPKernelApp.capture_fd_output = False" >> "/root/.ipython/profile_default/ipython_kernel_config.py"

# Default command: start JupyterLab
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]