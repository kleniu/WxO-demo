from flask import Flask, send_file

app = Flask(__name__)

@app.route('/')
def serve_html():
    return send_file('testapp.html')  # Ensure the HTML file is in the same directory

@app.route('/qr.png')
def serve_png():
    return send_file('qr.png')  # Ensure the PNG file is in the same directory

if __name__ == '__main__':
    app.run(debug=True, port=5000)

