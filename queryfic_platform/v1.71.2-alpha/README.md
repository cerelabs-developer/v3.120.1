# Changes to be made after deployment

## Knowledge

```text
Change link to public ip or DNS, in files
	-knowledge/VIB/config/homeConfig.json
```

## Environment

```text
Change link to public ip or DNS, in files
	-env/Collator
	-env/DocumentBrowser.env
	-env/FolderBrowser.env
   -env/CustomFunctionConfiguration.env
   -env/ProjectBench.env
   -env/queryfic_dashboard.env
   -dockerfiles/issue_tracker/src/config.js
   -dockerfiles/queryfic_2o/src/data/config.js
```

## Build
```text
1. Build service dtect-queryfic_2o.
   - Uncomment build and context path of dtect-queryfic_2o service in docke compose yml.
   - Change image name of dtect-queryfic_2o service (Example : concat _build/_build1).
   - Build dtect-queryfic_2o service.
```

## Database

```text
1. Drop the existing database of CustomFunction and import fresh structure and data.
```

## Organization Configuration

```text
smb://10.10.1.11/cereteam/Data/Queryfic%20Platform/Create%20Collection/create_collections.sh

Note - This is to be ran only for the fresh setup and not on the existing setup. Also, the external port of the qdrant service present in external-dependency should be exposed.

1. Make the script executable.
   1. Right click on the .sh file.
   2. Click on Properties.
   3. Select Permissions tab.
   4. Click on "Allow executing file as program".
2. Run the script using ./create_collections.sh
```

# commands

## notes

to run:

- external_dependencies==1.0.0
- platform==5.30.1

create programmable search api:

- https://docs.google.com/document/d/14r4IubJ2bjcPGq-RPDZjfgmIYLM32e0WmrSiI4PBzW4/edit#heading=h.p5d38o1uqv7n

## build

```sh
docker-compose -f path/to/external_dependencies_compose -f path/to/platform_compose -f path/to/queryfic_platform_compose build --build-arg builddate=$(date +'%Y-%m-%dT%H:%M:%S') --build-arg PIP_INDEX_URL=http://10.10.1.59:3141/cerelabs/beta --build-arg PIP_TRUSTED_HOST=10.10.1.59 --build-arg PYTHONUNBUFFERED=true
```

## up

```sh
docker-compose -f path/to/external_dependencies_compose -f path/to/platform_compose -f path/to/queryfic_platform_compose up
```

## force recreate

```sh
docker compose -f path/to/external_dependencies_compose -f path/to/platform_compose up -d --no-deps --force-recreate {}
```

## down

```sh
docker-compose -f path/to/external_dependencies_compose -f path/to/platform_compose down -v
```
