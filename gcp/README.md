# Google Cloud setup

The project ran on a Hadoop/Spark cluster in Google Cloud (zone `us-central1-a`),
accessed through the browser SSH terminal on the master node.

1. Create a Hadoop/Spark cluster with Hive (for example, with Dataproc).
2. Upload `sales_records_cleaned.csv` to a Cloud Storage bucket.
3. SSH into the master node and clone this repository.
4. From the repository root, copy the file from the bucket to the node:
   `bash gcp/copy_from_bucket.sh <your-bucket>`
5. Load it into HDFS: `bash scripts/load_to_hdfs.sh`
6. Continue with the table and query steps in the main README.
7. Delete the cluster when finished to stop charges.
