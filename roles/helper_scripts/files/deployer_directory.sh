# deployer_directory.sh <group> <directory>
# deployer_directory.sh v2a /home/lab/dsa-elm/

for dir in /home/jupyter-$1*; do
  owner=$(stat -c '%U' "$dir")
  group=$(stat -c '%G' "$dir")
  #install -o "$owner" -g "$group" -m $2 $3 "$dir/"
  rsync -a --chown="$owner":"$group" "$2" "$dir"
done
