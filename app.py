from flask import Flask, render_template, request, redirect, session, url_for
import mysql.connector
import os

app = Flask(__name__)
app.secret_key = 'sitesafe2024'

def get_db():
    return mysql.connector.connect(
        host=os.environ.get('DB_HOST', 'localhost'),
        user=os.environ.get('DB_USER', 'root'),
        password=os.environ.get('DB_PASS', 'sitesafe123'),
        database=os.environ.get('DB_NAME', 'sitesafe')
    )

@app.route('/')
def home():
    if 'user' not in session:
        return redirect('/login')
    return redirect('/dashboard')

@app.route('/login', methods=['GET','POST'])
def login():
    error = None
    if request.method == 'POST':
        username = request.form['username']
        password = request.form['password']
        try:
            db = get_db()
            cur = db.cursor(dictionary=True)
            cur.execute("SELECT * FROM users WHERE username=%s AND password=%s", (username, password))
            user = cur.fetchone()
            if user:
                session['user'] = user['username']
                session['role'] = user['role']
                return redirect('/dashboard')
            else:
                error = 'Invalid credentials'
        except:
            error = 'Database connection error'
    return render_template('login.html', error=error)

@app.route('/dashboard')
def dashboard():
    if 'user' not in session:
        return redirect('/login')
    try:
        db = get_db()
        cur = db.cursor(dictionary=True)
        cur.execute("SELECT COUNT(*) as total FROM incidents")
        total = cur.fetchone()['total']
        cur.execute("SELECT COUNT(*) as open FROM incidents WHERE status='Open'")
        open_inc = cur.fetchone()['open']
        cur.execute("SELECT COUNT(*) as closed FROM incidents WHERE status='Closed'")
        closed_inc = cur.fetchone()['closed']
        cur.execute("SELECT * FROM incidents ORDER BY created_at DESC LIMIT 5")
        incidents = cur.fetchall()
    except:
        total = open_inc = closed_inc = 0
        incidents = []
    return render_template('dashboard.html',
        user=session['user'], role=session['role'],
        total=total, open_inc=open_inc,
        closed_inc=closed_inc, incidents=incidents)

@app.route('/incident/add', methods=['GET','POST'])
def add_incident():
    if 'user' not in session:
        return redirect('/login')
    if request.method == 'POST':
        db = get_db()
        cur = db.cursor()
        cur.execute("""INSERT INTO incidents 
            (title, location, severity, description, reported_by, status)
            VALUES (%s,%s,%s,%s,%s,'Open')""",
            (request.form['title'], request.form['location'],
             request.form['severity'], request.form['description'],
             session['user']))
        db.commit()
        return redirect('/dashboard')
    return render_template('add_incident.html')

@app.route('/incidents')
def incidents():
    if 'user' not in session:
        return redirect('/login')
    db = get_db()
    cur = db.cursor(dictionary=True)
    cur.execute("SELECT * FROM incidents ORDER BY created_at DESC")
    all_incidents = cur.fetchall()
    return render_template('incidents.html', incidents=all_incidents)

@app.route('/logout')
def logout():
    session.clear()
    return redirect('/login')

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
