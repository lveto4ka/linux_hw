#!/bin/bash
#!/bin/bash

mkdir -p logs

for i in {1..10}
do
    if [ $i -lt 10 ]
    then
        filename="log_0$i.txt"
    else
        filename="log_$i.txt"
    fi

    echo "Это лог номер $i" > logs/$filename
done

for file in logs/*.txt
do
    cat "$file"
done

for i in {1..10}
do
    if [ $((i % 2)) -eq 0 ]
    then
        if [ $i -lt 10 ]
        then
            filename="log_0$i.txt"
        else
            filename="log_$i.txt"
        fi

        rm logs/$filename
    fi
done
