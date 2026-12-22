FROM public.ecr.aws/docker/library/python:3.15-slim
WORKDIR /app
COPY orchestrator ./orchestrator
COPY demo.py .
USER nobody
CMD ["python", "demo.py"]
