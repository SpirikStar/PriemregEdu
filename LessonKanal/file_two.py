import os
def create_file(filename, size):
    with open(filename, 'w+b') as f:
        f.seek(size - 1)
        f.write(b'\x00')


create_file('swap.bin', 1024 * 1024 * 1024 * 1)  # Create a 1GB file

# ! Не рекомендуется использовать данный метод для создания файла, так как он может быть медленным и неэффективным.
def crate_real_file(filename, size):
    block = os.urandom(1024 * 1024)  # Generate 1MB of random data
    with open(filename, 'w+b') as f:
        written = 0
        while written < size:
            chunk = min(len(block), size - written)
            f.write(block[:chunk])
            written += chunk

crate_real_file('real_file.bin', 1024 * 1024 * 1024 * 1)  # Create a 1GB file with random data