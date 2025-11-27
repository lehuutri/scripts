folder=`pwd`
counter=1

find . -type f -print0 | sort -z | while IFS= read -r -d '' file
do 
    name1=$(printf "%06d" $counter)
    name2=$(basename -- "$file")
    filename="$name1 $name2"
    let "counter++"
    mv "$file" "$filename"
done


echo $files