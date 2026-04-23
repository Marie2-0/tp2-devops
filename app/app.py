from flask import Flask
from prometheus_client import Counter, Histogram, generate_latest, CONTENT_TYPE_LATEST
import time

app = Flask(__name__)

REQUEST_COUNT = Counter('app_requests_total', 'Nombre total de requêtes', ['method', 'endpoint'])
REQUEST_LATENCY = Histogram('app_request_latency_seconds', 'Latence des requêtes', ['endpoint'])

@app.route('/')
def index():
    start = time.time()
    REQUEST_COUNT.labels(method='GET', endpoint='/').inc()
    REQUEST_LATENCY.labels(endpoint='/').observe(time.time() - start)
    return {'message': 'API INPTIC - Gestion étudiants', 'status': 'ok'}

@app.route('/etudiants')
def etudiants():
    REQUEST_COUNT.labels(method='GET', endpoint='/etudiants').inc()
    return {'etudiants': ['Alice', 'Bob', 'Carlos']}

@app.route('/metrics')
def metrics():
    return generate_latest(), 200, {'Content-Type': CONTENT_TYPE_LATEST}

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=False)
