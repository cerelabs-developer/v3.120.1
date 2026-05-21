# KillBill Installation and Setup

## Installation

To install Killbill on your machine, follow these three steps:

### Step 1 :
Install and set up Docker on your PC. Refer following. https://docs.google.com/document/d/13p0Ab0pNtKEkORMtz5TMr9ime7iMqRdrfhR-vMy9KnI/edit?usp=sharing

### Step 2 :
Save the following content as **docker-compose.yml** in your folder.
```text
version: '3.2'
volumes:
  db:
services:
  killbill:
    image: killbill/killbill:0.24.3
    ports:
      - "8080:8080"
    environment:
      - KILLBILL_DAO_URL=jdbc:mysql://db:3306/killbill
      - KILLBILL_DAO_USER=root
      - KILLBILL_DAO_PASSWORD=killbill
      - KILLBILL_CATALOG_URI=SpyCarAdvanced.xml
  kaui:
    image: killbill/kaui:2.0.11
    ports:
      - "9090:8080"
    environment:
      - KAUI_CONFIG_DAO_URL=jdbc:mysql://db:3306/kaui
      - KAUI_CONFIG_DAO_USER=root
      - KAUI_CONFIG_DAO_PASSWORD=killbill
      - KAUI_KILLBILL_URL=http://killbill:8080
  db:
    image: killbill/mariadb:0.24
    volumes:
      - type: volume
        source: db
        target: /var/lib/mysql
    ports:
      - 50102:3306
    environment:
      - MYSQL_ROOT_PASSWORD=killbill
    # volumes:
    #   - mysql:/var/lib/mysql

# volumes:
#   mysql:
#     driver: local-persist
#     driver_opts:
#       mountpoint: $HOME/.dtect_server_kill_bill/mysql_dtect_killbill
```
### Step 3 :
Open the terminal in the same folder and run the following command. 
```sh
docker-compose up
```
Once MariaDB, Kaui, and Killbill start, you will see the message "INFO: Server startup". You should now be able to log in to Kaui by visiting **http://<Your_IP>:9090**. \
Default credential to login in **kaui portal** is :\
Username : **admin**\
Password : **password**

## Setup

### 1. Create a Tenant
- Once you logged in to kaui portal the first thing you can see is create tenant.
- In Kill Bill, a "tenant" refers to an organization.
- For creating tenant give sample name as bob , sample api key as bob and sample secret key as laza (You can give any name to your name , api key and secret key as per your requirement )
- Click on save.

![Alt text](image.png)

- After you create a tenant, the active tenant name appears in the upper right corner of the Kaui screen

![Alt text](image-1.png)

### 2. Set Up a Simple Catalog and Plans
- In Kill Bill, a "catalog" refers to a structured representation of the product and pricing information  
- To create the simple catalog and its plans . At the bottom of the page, you'll see the a row of tabs
- Click the plus sign next to Existing Plans.

![Alt text](image-2.png)

- Kaui opens the Catalog Configuration screen. You can manullay fill in all details for creating plans .
- Otherwise you click on upload xml option to upload whole xml containing product and its associated plan details and its rules etc.
- Refer sample catlog here :

![Alt text](image-3.png)

- You can now created plans from here 

![Alt text](image-4.png)

### 3. Create an Account

- Click on "CREATE NEW" in navbar to create a new user account for that organization.
- But while creating the new user, assign INR to that user for easy subscription.

![Alt text](image-5.png)

- Click on save button and your account will be created.
- Kaui displays the customer name for the new account at the top left of the screen

![Alt text](image-6.png)

### 4. Set Up a Subscription for the Account
- On the customer Account page, click Subscriptions on the sub-menu

![Alt text](image-7.png)
- Next to Subscription Bundles, select the plus icon ( + ). Kill Bill opens the Add New Subscription screen.
- In the Plan field, select any plan you want to assign.

![Alt text](image-8.png)

- Click Save.
- The customer is now subscribed to the plan, and it is displayed on the Subscriptions page.

![Alt text](image-9.png)
