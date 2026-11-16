from pynput import mouse
import mss
import mss.tools
import time
from rapidocr_onnxruntime import RapidOCR
from pathlib import Path
import sqlite3
import os

from dotenv import load_dotenv
from supabase import create_client, Client
import datetime

load_dotenv()


class MouseWindow:
    def __init__(self, mode: str = 'local', **kwargs):
        self.crop_size = 200
        self.sct = mss.mss()
        self.engine = RapidOCR()
        self.__db_path = None
        self.supabase = None

        self.mode = self.__select_mode(mode.lower(), kwargs.values())

        os.makedirs(self.format_path('tmp'), exist_ok=True)

    def __select_mode(self, mode: str, config):
        if mode in ['local']:
            self.__db_path = self.format_path('base.db')
            self.__create_table()
        elif mode in ['online']:
            self.supabase: Client = create_client(*config)

        return mode

    def __get_pwd(self) -> Path:
        return Path(__file__).resolve().parent

    def __connect_db(self):
        connect = sqlite3.connect(self.__db_path)
        return connect, connect.cursor()

    def __custom_execute(self, sql: str, parameters: tuple = ()):
        connect, cursor = self.__connect_db()
        cursor.execute(sql, parameters)
        if 'CREATE TABLE' not in sql:
            connect.commit()
        connect.close()

    def __create_table(self):
        self.__custom_execute('''
            CREATE TABLE IF NOT EXISTS screens (
                image BLOB NOT NULL,
                content TEXT NOT NULL,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
            )
        ''')

    def format_path(self, name) -> str:
        return self.__get_pwd() / name

    def recognize(self, path: str):
        result, _ = self.engine(path)
        if not result:
            return

        return '\n'.join([line[1] for line in result])

    def on_click(self, x, y, button, pressed):
        if not pressed or button != mouse.Button.left:
            return

        half = self.crop_size // 2
        region = {
            "left": x - half,
            "top": y - half,
            "width": self.crop_size,
            "height": self.crop_size
        }

        screenshot = self.sct.grab(region)

        url = self.format_path(f'tmp/{time.time()}-{x}-{y}.png')
        mss.tools.to_png(screenshot.rgb, screenshot.size, output=url)
        res_recognize = self.recognize(path=url)
        with open(url, 'rb') as file:
            image_byte = file.read()

        if self.mode in ['local']:
            self.__custom_execute(
                'INSERT INTO screens (image, content) VALUES (?, ?)',
                (sqlite3.Binary(image_byte), res_recognize)
            )
        elif self.mode in ['online']:
            self.supabase.table("test").insert({
                "image": image_byte,
                "content": res_recognize,
                "created_at": datetime.datetime.now()
            }).execute()


window = MouseWindow(
    'online',
    SUPABASE_URL=os.environ.get("SUPABASE_URL"),
    SUPABASE_PUBLISHABLE_KEY=os.environ.get(
        "SUPABASE_PUBLISHABLE_KEY"
    )
)
with mouse.Listener(on_click=window.on_click) as listener:
    listener.join()
