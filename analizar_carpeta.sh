echo "Directorio:"
read dir

echo "Archivos:"
ls "$dir"

echo "Cantidad:"
ls "$dir" | wc -l