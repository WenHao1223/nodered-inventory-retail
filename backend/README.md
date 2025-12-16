Install Python packages with
```
cd backend
.venv\Scripts\activate
pip install -r requirements.txt
```

Create a .env File in Your Backend Directory
```
# Database Configuration
DB_HOST=127.0.0.1
DB_PORT=5432
DB_NAME=postgres
DB_USER=db_user
DB_PASS=db_pass

# Server Port
PORT_NUMBER=8000
```

Run the backend endpoint
```
python app.py
```