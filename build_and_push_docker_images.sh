#!/bin/bash
echo "Building and pushing docker images..."

cd Themus
# production branch
git checkout master
# Compile java service
cd backend
cp ../../prod.properties ./src/main/resources/application.properties
mvn clean package
cd ../..

cd themus-py
git checkout v2
cd ..

#docker build -t us-central1-docker.pkg.dev/maximal-plate-444121-g9/my-repo/themus-frontend:latest ./Themus
docker buildx build --platform linux/amd64 \
-t us-central1-docker.pkg.dev/maximal-plate-444121-g9/my-repo/themus-frontend:latest ./Themus \
--push

#docker build -t us-central1-docker.pkg.dev/maximal-plate-444121-g9/my-repo/themus-java:latest ./Themus/backend
docker buildx build --platform linux/amd64 \
-t us-central1-docker.pkg.dev/maximal-plate-444121-g9/my-repo/themus-java:latest ./Themus/backend \
--push

#docker build -t us-central1-docker.pkg.dev/maximal-plate-444121-g9/my-repo/themus-py:latest ./themus-py
docker buildx build --platform linux/amd64 \
-t us-central1-docker.pkg.dev/maximal-plate-444121-g9/my-repo/themus-py:latest ./themus-py \
--push

# echo "Pushing docker images..."
#docker push us-central1-docker.pkg.dev/maximal-plate-444121-g9/my-repo/themus-frontend:latest
#docker push us-central1-docker.pkg.dev/maximal-plate-444121-g9/my-repo/themus-java:latest
#docker push us-central1-docker.pkg.dev/maximal-plate-444121-g9/my-repo/themus-py:latest

echo "Docker images built and pushed successfully!"