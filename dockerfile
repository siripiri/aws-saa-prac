# Use lightweight official image
FROM amazonlinux:2

# Install dependencies
RUN yum update -y && \
    yum install -y unzip curl less groff tar vim git && \
    yum clean all

# Install AWS CLI v2
RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip" && \
    unzip awscliv2.zip && \
    ./aws/install && \
    rm -rf aws awscliv2.zip

# Set working directory
WORKDIR /workspace

# Default shell
CMD ["/bin/bash"]