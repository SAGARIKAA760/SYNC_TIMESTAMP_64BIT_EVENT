
data = bytes.fromhex("""
AA 00 00 00 01 00 00 00 13
AA 00 00 00 02 00 00 00 28
""")

i = 0
event_count = 0

while i < len(data):

    if data[i] == 0xAA:

        if i + 8 >= len(data):
            break

        sync_number = int.from_bytes(data[i+1:i+5], "big")
        timestamp = int.from_bytes(data[i+5:i+9], "big")

        event_count += 1

        print("Event:", event_count)
        print("Sync Number:", sync_number)
        print("Timestamp:", timestamp)
        print("Event Data:", data[i+1:i+9].hex().upper())
        print("---------------------")

        i += 9

    else:
        i += 1

print("Total Events Decoded:", event_count)
