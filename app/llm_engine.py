import os
import time
from langchain_openai import ChatOpenAI
from langchain_community.utilities import SQLDatabase, WikipediaAPIWrapper
from langchain_community.agent_toolkits import create_sql_agent
from langchain.agents import Tool
from langchain_community.chat_message_histories import ChatMessageHistory
from sqlalchemy import create_engine

db_url = os.getenv("DATABASE_URL")
engine = create_engine(db_url, pool_pre_ping=True)

# Just to be sure
db = None
for i in range(15):
    try:
        db = SQLDatabase(engine)
        with engine.connect() as conn:
            pass
        print("✅ [SUCCESS] Connected to MoneyBall DB!")
        break
    except Exception as e:
        print(f"⚠️ Attempt {i+1}/15: Database is initializing... ({str(e)[:50]})")
        time.sleep(5)

if not db:
    raise Exception("❌ [CRITICAL] Could not connect to database after 15 attempts.")

# Wikipedia
wikipedia = WikipediaAPIWrapper()
wiki_tool = Tool(
    name="Wikipedia_Search",
    func=wikipedia.run,
    description="Look up athlete career history, professional stats, or medical definitions."
)

# GPT-4.1 Setup
llm = ChatOpenAI(
    model="gpt-4.1", 
    api_key=os.getenv("OPENAI_API_KEY"),
    temperature=0.1
)

memory = ChatMessageHistory()

# Advanced Prompting for Chief Medical Officer
system_message = """You are the MoneyBall AI Chief Medical Officer.
Combine SQL biometrics with Wikipedia athlete history to provide risk assessments.
Always output an 'Injury Risk Table' when detecting high stress or heart rate."""

agent_executor = create_sql_agent(
    llm=llm,
    db=db,
    agent_type="openai-tools",
    verbose=True,
    extra_tools=[wiki_tool],
    extra_prompt_messages=[("placeholder", "{chat_history}")],
)