# Changes to be made after deployment

## Environment

```sh
Change link to public ip or DNS, in files
    -env/auth_server.env
```

# commands

## build

```sh
docker-compose -f path/to/external_dependencies_compose -f path/to/platform_compose build --build-arg builddate=$(date +'%Y-%m-%dT%H:%M:%S') --build-arg PIP_INDEX_URL=http://10.10.1.59:3141/cerelabs/beta --build-arg PIP_TRUSTED_HOST=10.10.1.59 --build-arg PYTHONUNBUFFERED=true
```

## up

```sh
docker-compose -f path/to/external_dependencies_compose -f path/to/platform_compose up
```

## force recreate

```sh
docker compose -f path/to/external_dependencies_compose -f path/to/platform_compose up -d --no-deps --force-recreate {}
```

## down

```sh
docker-compose down -v
```

## Task adapter configuration

```text
1. Select Adapter schema.
2. Go to AdapterConfigurationVariable table.
3. Search for TASK_ADAPTER_API_URL under ACV_Variable_Name and update the IP to the machine's IP.
For example, if your machine IP is 100.21.31.6 then change http://10.10.1.62:51117 to http://100.21.31.6:51117
```

## Folder listener adapter configuration

```text
1. This configuration is needed so that it can upload the file to a project that is created in Queryfic.
2. This configuration will be done after you have created a project in project bench through Queryfic.
3. Go to Queryfic and login.
    1. Click on Configure Project Type.
    2. Click on '+ Create'.
    3. Create a new project. Provide a appropriate Project type, and Project type code.
    4. Give access to Admin and Demo user roles.
    5. Create a folder named 'Documents'.
    6. Select the following custom actions
        1. Upload file
        2. SOP hygiene check
    7. Go to Knowledge Repository.
    8. Create a new folder of type 'Project', and select the Project Type as the one you created above.
    9. Go to MySQL workbench, select Queryfic schema.
    10. Inside Queryfic schema, select QFolderStructure table. Search for the folder name you created in the above Step 8.
    11. Copy the QFS_Hashed_Path you will need this to be updated in the knowledge.
4. Navigate to /home/cerelabs/cerescope_dtect/knowledge/FLA
    1. Open QFM_ProjectConfiguration.json.
    2. Replace the value of FolderUUID and folder_uuid with the QFS_Hashed_Path.
    3. Enter the Folder_Path same as the folder you created above for project.
```