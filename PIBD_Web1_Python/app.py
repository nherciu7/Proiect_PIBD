from flask import Flask, render_template, request, redirect, url_for
import mysql.connector

app = Flask(__name__)

def get_db_connection():
    conn = mysql.connector.connect(
        host='127.0.0.1',
        user='nichi',
        passwd='Celmaijmek1!', 
        database='pibd_herciu_172'
    )
    return conn

@app.route('/')
def index():
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    
    # 1. Luam membrii
    cursor.execute('SELECT * FROM Members')
    membri = cursor.fetchall()

    # 2. Luam listele (pentru meniul de abonare)
    cursor.execute('SELECT * FROM MailingLists')
    liste = cursor.fetchall()

    # 3. Luam abonamentele existente (Cine la ce e abonat - M:N)
    # Facem un JOIN ca sa vedem Numele Membrului si Numele Listei, nu doar ID-uri
    query_abonamente = """
        SELECT s.subscription_id, m.full_name, l.list_name 
        FROM Member_List_Subscriptions s
        JOIN Members m ON s.member_id = m.member_id
        JOIN MailingLists l ON s.list_id = l.list_id
    """
    cursor.execute(query_abonamente)
    abonamente = cursor.fetchall()
    
    cursor.close()
    conn.close()
    return render_template('index.html', lista_membri=membri, liste_disponibile=liste, abonamente=abonamente)

# --- CRUD MEMBRI ---
@app.route('/add', methods=['POST'])
def add_member():
    nume = request.form['nume']
    email = request.form['email']
    conn = get_db_connection()
    cursor = conn.cursor()
    try:
        cursor.execute('INSERT INTO Members (full_name, email) VALUES (%s, %s)', (nume, email))
        conn.commit()
    except Exception as e:
        print(f"Eroare SQL: {e}") # Asta afiseaza eroarea in terminal
    finally:
        cursor.close()
        conn.close()
    return redirect(url_for('index'))

@app.route('/delete/<int:id>')
def delete_member(id):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute('DELETE FROM Members WHERE member_id = %s', (id,))
    conn.commit()
    cursor.close()
    conn.close()
    return redirect(url_for('index'))

@app.route('/edit/<int:id>', methods=['GET', 'POST'])
def edit_member(id):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    
    if request.method == 'POST':
        nume = request.form['nume']
        email = request.form['email']
        cursor.execute('UPDATE Members SET full_name = %s, email = %s WHERE member_id = %s', (nume, email, id))
        conn.commit()
        cursor.close()
        conn.close()
        return redirect(url_for('index'))
    
    cursor.execute('SELECT * FROM Members WHERE member_id = %s', (id,))
    membru = cursor.fetchone()
    cursor.close()
    conn.close()
    return render_template('edit.html', membru=membru)

# --- OPERATII PE TABELA DE LEGATURA (M:N) ---
@app.route('/subscribe', methods=['POST'])
def subscribe_member():
    member_id = request.form['member_id']
    list_id = request.form['list_id']
    
    conn = get_db_connection()
    cursor = conn.cursor()
    # Adaugam legatura in tabela Member_List_Subscriptions
    cursor.execute('INSERT INTO Member_List_Subscriptions (member_id, list_id) VALUES (%s, %s)', (member_id, list_id))
    conn.commit()
    cursor.close()
    conn.close()
    return redirect(url_for('index'))

@app.route('/unsubscribe/<int:id>')
def unsubscribe(id):
    conn = get_db_connection()
    cursor = conn.cursor()
    # Stergem legatura
    cursor.execute('DELETE FROM Member_List_Subscriptions WHERE subscription_id = %s', (id,))
    conn.commit()
    cursor.close()
    conn.close()
    return redirect(url_for('index'))

if __name__ == '__main__':
    app.run(debug=True)