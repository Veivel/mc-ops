# Pre-requisites: gcloud cli, existing GCS setup

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
GCS_BUCKET="gs://sizzle-mc-data/backups/server/" # TODO: try writing to pre-set file name instead of folder
DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit # Location of backup.sh file
echo "GSC_BUCKET=${GCS_BUCKET}, DIR=${DIR}, TIMESTAMP=${TIMESTAMP}"

echo "Creating backup..."
tar -czvf ${DIR}/backups/${TIMESTAMP}_backup.tar.gz ${DIR}/src/
echo "Backup file created!"
ls -lh ${DIR}/backups/${TIMESTAMP}_backup.tar.gz

echo "Uploading backup file to cloud... (wait until completion)..."
gcloud storage cp ${DIR}/backups/${TIMESTAMP}_backup.tar.gz ${GCS_BUCKET}
echo "Backup complete!"
