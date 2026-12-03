"""Quick UDP test for the Trac Testnet Challenge.
Run: python3 udp-test.py
If UDP send fails with 'Operation not permitted', this machine cannot run the Challenge missions.
"""
import socket
for target in [('127.0.0.1', 49737), ('116.202.214.149', 10001), ('157.180.12.214', 10001)]:
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.settimeout(2)
    try:
        s.sendto(b'udp-test', target)
        print(f"UDP send to {target}: OK")
    except Exception as e:
        print(f"UDP send to {target}: FAILED: {e}")
    finally:
        s.close()
