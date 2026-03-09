from flask import Flask, render_template
app = Flask(__name__)

@app.route('/')
def hello_world():
    return 'Ini data analisa Yusri'

@app.route('/analisa-yusri', methods=['GET'])
def analisa():
    return 'Ini Data analisa Yusri yang berhasil dilakukan oleh Python'
    # data = {
    #     "status": "success",
    #     "message": "Data berhasil dianalisa oleh Python",
    #     "result": 42
    # }
    # return jsonify(data)

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5001)