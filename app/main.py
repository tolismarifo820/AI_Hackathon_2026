from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from .llm_engine import agent_executor, memory

app = FastAPI(title="MoneyBall AI API", version="1.1")

class Query(BaseModel):
    prompt: str

@app.post("/v1/ask")
async def ask_ai(query: Query):
    try:
        # Chat history
        chat_history = memory.messages
        
        response = agent_executor.invoke({
            "input": query.prompt, 
            "chat_history": chat_history
        })
        
        # Memory
        memory.add_user_message(query.prompt)
        memory.add_ai_message(response["output"])
        
        return {"answer": response["output"], "status": "success"}
    except Exception as e:
        print(f"Server Error: {e}")
        raise HTTPException(status_code=500, detail=str(e))