## Anamoly Analysis

Insert Anamoly:
 	It is the situation where we cannot insert data because some other required data is missing.
Example: In flat file column like customer_id can not be null and if you try to insert without it will result in failure

Update Anamoly:
	It is the situation where Same data is repeated in multiple rows, and updating it requires changes in multiple places.

Example: In flat file assume office address for sale rep needs to be updated but as there are multiple rows it requires changes in multiple places hence it results in update anamoly

Delete Anamoly:
	It is the situation where deleting one piece of data unintentionally removes other important data.

Example: In flat file consider you want to delete the customer named "Rohit Mehta" but it leads to deletion of details such as product purchased by customer, quantity and the details of person who sold it.

Note: To overcome the above problem we use concept called normalization


## Normalization Justification:

If we create one table and insert all data in it the following anamoly will cause problem:


Insert Anamoly:
 	It is the situation where we cannot insert data because some other required data is missing.
Example: In flat file column like customer_id can not be null and if you try to insert without it will result in failure

Update Anamoly:
	It is the situation where Same data is repeated in multiple rows, and updating it requires changes in multiple places.

Example: In flat file assume office address for sale rep needs to be updated but as there are multiple rows it requires changes in multiple places hence it results in update anamoly

Delete Anamoly:
	It is the situation where deleting one piece of data unintentionally removes other important data.

Example: In flat file consider you want to delete the customer named "Rohit Mehta" but it leads to deletion of details such as product purchased by customer, quantity and the details of person who sold it.

Hence, it is better to breakdown data into respective table using normalization for efficiently working with data

