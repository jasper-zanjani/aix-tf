# AIX deployment using Terraform

This is a simple Terraform configuration that will deploy the cheapest possible AIX deployment on IBM Cloud.
If you're not familiar with [AIX](https://en.wikipedia.org/wiki/IBM_AIX "IBM AIX on Wikipedia"), it is [IBM's flavor of Unix](https://www.ibm.com/products/aix "IBM product page") and one of the last surviving Unixes still maintained by a commercial entity.
It is available exclusively on IBM servers based on the [Power architecture](https://en.wikipedia.org/wiki/Power_ISA) and among sysadmin circles it is revered for its arcane and unique commands mastered only by an enigmatic cohort of AIX specialists.

It is most certainly _not_ Linux.


## Installation

First, you must [create an account](https://cloud.ibm.com/registration) on IBM Cloud (your Google account will work) and provide billing details, without which you will not be able to provision any cloud infrastructure.

There are a few resources you need to create before running this Terraform config:

-   **API key** required by Terraform to work but [easy enough to create](https://cloud.ibm.com/iam/apikeys "IBM Cloud: API keys") by providing a name.

-   **Public SSH key** required for SSH access.
    In the off chance you don't know how to create an SSH key, here are some tutorials: [1](https://www.youtube.com/watch?v=33dEcCKGBO4) [2](https://www.youtube.com/watch?v=5Fcf-8LPvws) [3](https://www.youtube.com/watch?v=X40b9x9BFGo)

Next, [install Terraform](https://developer.hashicorp.com/terraform/tutorials/aws-get-started/install-cli).

Next, clone this repo to your machine.

```sh
git clone https://github.com/jasper-zanjani/aix-tf
```

You will have to provide several variable values manually before running this config.
There are actually [various ways](https://developer.hashicorp.com/terraform/language/values/variables "Terraform docs: Input Variables") of doing this in Terraform but I recommend using the **terraform.tfvars** file I provided replacing the placeholders with your information.
If you forget to provide these the configuration will error, but by deleting the lines entirely you will be prompted for the values and you can provide them interactively (not recommended).

-   `ibmcloud_api_key` is the API key you remembered to create through the IBM Cloud console above
-   `region` is the [IBM region](https://www.ibm.com/docs/en/power-virtual-server?topic=locations-cloud-regions "IBM Power Virtual Server docs: IBM Cloud regions"): i.e. "us-east" etc.
-   `zone` is the Power Virtual Server zone: i.e. "wdc06" etc.
-   `ssh_pubkey` takes the **full contents** of your SSH *public* key (probably **$HOME/.ssh/id_rsa.pub**).

Now we finally run the make file.
Mind that this will begin provisioning resources on your IBM Cloud account and you will start accruing charges!

```sh
make
```

In less than 20 minutes your AIX box will be spun up! 
(Yes, it does actually take about that long)
The makefile will create a .env file in the current directory with the machine's IP address.
If you correctly set the SSH key you should be able to access the box like so:

```sh
source .env
ssh root@$AIX_IP
```

That's it!

**Don't forget to tear down your infrastructure once you're done so you don't get a surprise bill from IBM!**

```sh
make down
```
