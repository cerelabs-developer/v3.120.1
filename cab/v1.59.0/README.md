# commands

## notes

to run:

- external_dependencies==1.0.0
- platform==5.30.1
- model_server==1.2.0.1
- queryfic_platform==1.43.1-alpha
- segmenter_bot==1.8.0

to setup on BDS instance:
- Change the BATCH_PROCESSING_MODEL_FRIENDLY_NAME to bds-batch-gpt-4o

## build

```sh
docker-compose -f path/to/compose_files build --build-arg builddate=$(date +'%Y-%m-%dT%H:%M:%S') --build-arg PIP_INDEX_URL=http://10.10.1.59:3141/cerelabs/beta --build-arg PIP_TRUSTED_HOST=10.10.1.59 --build-arg PYTHONUNBUFFERED=true
```

## up

```sh
docker-compose -f path/to/compose_files up
```

## force recreate

```sh
docker compose -f path/to/compose_files up -d --no-deps --force-recreate {}
```

## down

```sh
docker-compose -f path/to/compose_files down -v
```

## Update configuration
```text
1. Change the IP for TASK_ADAPTER_API_URL in the env/cab_generate_on_demand_content.env to the machine's ip.
```
