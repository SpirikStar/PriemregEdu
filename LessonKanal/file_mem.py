import time

data = bytearray(500 * 1024 * 1024)

for index in range(0, len(data), 4096):
    data[index] = 1  

print("Память выделена и заполнена.")
time.sleep(10)

del data
print("Память освобождена.")