import os


def main():
    read, write = os.pipe()

    pid = os.fork()
    if pid == 0:
        os.close(write)
        data = os.read(read, 1024)
        print(data.decode())
    else:
        os.close(read)
        os.write(write, bytes('Процесс родителя отправил данные в дочерний процесс', 'utf-8'))
        os.close(write)

        os.waitpid(pid, 0)

if __name__ == '__main__':
    main()
