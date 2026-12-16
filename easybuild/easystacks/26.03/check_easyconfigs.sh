# Check if all EasyConfigs of 26.03 are included in one of these files.
for file in $(find ../../easyconfigs -maxdepth 3 -name "*-26.03*.eb" | grep -v noGit)
do
    file="${file##*/}"
    ! grep -q $file partition-C-26.03.yaml && ! grep -q $file partition-G-26.03.yaml && echo "$file not found in easystacks."
done