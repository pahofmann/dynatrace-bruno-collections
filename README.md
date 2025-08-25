# Bruno Collections for Dynatrace APIs
This is a summary of [bruno](https://www.usebruno.com/) collections for all dynatrace APIs.  
I've added variables to make them  easy to use with multiple dynatrace clusters, environments and tenants by utilizing [bruno environments](https://docs.usebruno.com/variables/environment-variables)

The master branch includes the latest version, older versions are available in the releases.

# How to

## Import collections
Import (`... -> Import Collection`) the [collection](https://learning.postman.com/docs/sending-requests/intro-to-collections/) .json file for the APIs you want:  
![Dynatrace API Bruno Collections](pictures/import.png)
* [Environment API v1](https://raw.githubusercontent.com/pahofmann/dynatrace-bruno-collections/master/specs/environment-v1.json)
* [Environment API v2](https://raw.githubusercontent.com/pahofmann/dynatrace-bruno-collections/master/specs/environment-v2.json)
* [Configuration API](https://raw.githubusercontent.com/pahofmann/dynatrace-bruno-collections/master/specs/configuration.json)
* [Cluster API v1](https://raw.githubusercontent.com/pahofmann/dynatrace-bruno-collections/master/specs/cluster-v1.json)
* [Cluster API v2](https://raw.githubusercontent.com/pahofmann/dynatrace-bruno-collections/master/specs/cluster-v2.json)

A separate collection will be created for each API:
![Dynatrace API Bruno Collections](pictures/collections.png)


## Create environments
For each of your dynatrace environments you want to use, add a bruno GLOBAL environment via `GLOBE -> Configure`:  
![Dynatrace API Bruno Collections](pictures/manage-environments.png)

The environment needs two variables:
* DT_HOST
  * URL to the environment
    * For managed: `your-dt-domain.com/e/Environment-ID`
      * e.g.: `example.com/e/b80b158e-ev23-4330-30fcc-c4391bbx6ce2`
    * For managed (Cluster API): `your-dt-domain.com`
      * e.g.:  `example.com`
    * For SaaS: `Env-ID.live.dynatrace.com`
      * `abc133769.live.dynatrace.com`
* DT_TOKEN
  * An API token for the environment

![Dynatrace API Postman Collections](pictures/new-environment.png)

## Request away!

Now you can open any request and easily execute it against different dynatrace environments by selecting the environment on the top right.  
If necessary you can add parameters for the reqeust in the `Params` tab.  
![Dynatrace API Postman Collections](pictures/send-request.png)


# Create update for new API version

### Prerequisites
To make conversion easier I'm using the [OpenAPI to Bruno converter](https://docs.usebruno.com/converters/openapi-to-bruno):  


### Conversion
I try to be as up to date as possible with the releases, but if you need a new version urgently you can create it yourself:  
* Download new spec files from API explorers and copy to `openapi-spec` folder   
* Run `convert.sh`
* ???
* Profit
	* Files from the `specs` folder can be imported in bruno
