# Declare what image to use
# From username/image_name:tag
# From image_name:latest
FROM python:3.13.4-slim-bullseye

WORKDIR /app

# COPY local_folder container_folder

# RUN mkdir -p /static_folder
# COPY ./static_html /static_folder


COPY ./src .
# COPY ./static_html /app


# RUN echo "hello world" > index.html
# RUN echo "new Line" >> index.html
# docker build -f Dockerfile -t my-python .
# docker run -it my-python

# docker run -it -p 3000:8000 my-python

# -p machine_port:container_port

CMD ["python", "-m", "http.server", "8000"]


