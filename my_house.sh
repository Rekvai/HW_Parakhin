#!/bin/bash
mkdir -p House
mkdir -p House/Floor_1
mkdir -p House/Floor_2

mkdir -p House/Floor_1/Kitchen
mkdir -p House/Floor_1/Living_Room
mkdir -p House/Floor_1/Hallway
mkdir -p House/Floor_1/Bathroom

mkdir -p House/Floor_2/Badroom
mkdir -p House/Floor_2/Hall

mkdir -p House/Floor_1/Kitchen/Fridge
mkdir -p House/Floor_1/Kitchen/Table
mkdir -p House/Floor_1/Kitchen/Stove

mkdir -p House/Floor_1/Living_Room/Sofa
mkdir -p House/Floor_1/Living_Room/Tv

mkdir -p House/Floor_1/Hallway/Closet
mkdir -p House/Floor_1/Hallway/Hanger

mkdir -p House/Floor_1/Bathroom/Sink
mkdir -p House/Floor_1/Bathroom/Mirror

mkdir -p House/Floor_2/Badroom/Bad
mkdir -p House/Floor_2/Badroom/Nightstand

mkdir -p House/Floor_2/Hall/Table
mkdir -p House/Floor_2/Hall/Armchair

echo "milk, bread, cheese, butter tomatoes" > House/Floor_1/Kitchen/Fridge/products.txt
echo "teply pled" > House/Floor_1/Living_Room/Sofa/blanket.txt
echo "podkraduli" > House/Floor_1/Hallway/shoes.txt
echo "This objekt remaids you of something familiar" > House/Floor_2/Badroom/Nightstand/frame.txt
echo "Its You!!!" > House/Floor_1/Bathroom/Mirror/reflektion.txt

touch House/Floor_1/Living_Room/Sofa/remote.txt
touch House/Floor_1/Hallway/Hanger/cool_hat.txt
touch House/Floor_1/Kitchen/Fridge/paste.txt

