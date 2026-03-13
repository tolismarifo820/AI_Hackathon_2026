from sqlalchemy import create_engine
import os
from dotenv import load_dotenv

# Load environment variables from .env
load_dotenv()

# Database URL configured for the Docker 'db' service
DB_URL = os.getenv("DATABASE_URL", "mysql+pymysql://root:root_pass@db:3306/biodatarace")
engine = create_engine(DB_URL)