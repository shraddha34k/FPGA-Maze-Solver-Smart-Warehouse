import serial
import time
import requests
from flask import Flask, jsonify, Response
import cv2

# ================= SERIAL (FPGA CONNECTION) =================
ser = serial.Serial('/dev/ttyUSB0', 9600, timeout=1)

# ================= FLASK SERVER =================
app = Flask(__name__)

# ================= CAMERA =================
camera = cv2.VideoCapture(0)

# ================= GLOBAL DATA =================
sensor_data = {
    "temperature": 0,
    "gas": 0,
    "soil": 0,
    "status": "Running"
}

# ================= READ DATA FROM FPGA =================
def read_fpga():
    global sensor_data

    while True:
        try:
            if ser.in_waiting:
                line = ser.readline().decode().strip()
                print("FPGA:", line)

                # Example expected format:
                # TEMP:30,GAS:200,SOIL:500,STATUS:OK

                parts = line.split(",")

                for p in parts:
                    if "TEMP" in p:
                        sensor_data["temperature"] = p.split(":")[1]
                    elif "GAS" in p:
                        sensor_data["gas"] = p.split(":")[1]
                    elif "SOIL" in p:
                        sensor_data["soil"] = p.split(":")[1]
                    elif "STATUS" in p:
                        sensor_data["status"] = p.split(":")[1]

        except:
            pass

# ================= CAMERA STREAM =================
def generate_frames():
    while True:
        success, frame = camera.read()
        if not success:
            break
        else:
            ret, buffer = cv2.imencode('.jpg', frame)
            frame = buffer.tobytes()

            yield (b'--frame\r\n'
                   b'Content-Type: image/jpeg\r\n\r\n' + frame + b'\r\n')

# ================= CAPTURE IMAGE AT DEAD END =================
def capture_image():
    ret, frame = camera.read()
    if ret:
        filename = f"deadend_{int(time.time())}.jpg"
        cv2.imwrite(filename, frame)
        print("Image Captured:", filename)

# ================= WEB ROUTES =================
@app.route('/')
def home():
    return jsonify(sensor_data)

@app.route('/video')
def video():
    return Response(generate_frames(),
                    mimetype='multipart/x-mixed-replace; boundary=frame')

# ================= MAIN =================
if __name__ == "__main__":
    import threading

    # Thread for FPGA reading
    t1 = threading.Thread(target=read_fpga)
    t1.daemon = True
    t1.start()

    # Run web server
    app.run(host='0.0.0.0', port=5000)