# aws-saa-prac
aws solution architect associate cloud certification practice repo


# To build image 
docker build -t aws-saa-workspace .

# To start container
# it - interative terminal
# rm - Automatically removes the container when you exit.
# -v This is volume mounting. yourComputer: ~/.aws --- dockerContainer: /root/.aws
docker run -it --rm \
  -v ~/.aws:/root/.aws \
  aws-saa-workspace
