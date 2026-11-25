import argparse
import signal
import sys
import time

parser = argparse.ArgumentParser()
parser.add_argument("--name", default="noma'lum")
args = parser.parse_args()


def graceful(signum, frame):
    print("GRACEFUL-SHUTDOWN: navbatdagi ish tugatildi, ulanishlar yopildi.", flush=True)
    sys.exit(0)


signal.signal(signal.SIGTERM, graceful)
print(f"Salom, {args.name}! Worker ishlayapti.", flush=True)
while True:
    time.sleep(1)
