import streamlit as st
import requests

# Page configuration
st.set_page_config(
    page_title="MoneyBall AI",
    page_icon="⚽️",
    layout="wide",
    initial_sidebar_state="expanded"
)

# Custom CSS
st.markdown("""
    <style>
    .main { background-color: #0e1117; }
    .stChatMessage { border-radius: 15px; margin-bottom: 10px; }
    .stMetric { background-color: #161b22; padding: 15px; border-radius: 10px; border: 1px solid #30363d; }
    </style>
    """, unsafe_allow_html=True)

# Sidebar configuration
with st.sidebar:
    st.title("🛡️ Control Panel")
    
    if st.button("Clear Conversation History", use_container_width=True):
        st.session_state.messages = []
        st.rerun()
    
    st.divider()
    
    # File uploader
    st.header("📂 Clinical Data")
    uploaded_file = st.file_uploader(
        "Upload Medical Reports (PDF) or Scans (PNG/JPG)", 
        type=["pdf", "png", "jpg", "jpeg"]
    )
    if uploaded_file:
        st.success(f"Loaded: {uploaded_file.name}")
        st.info("Agent is now cross-referencing this file with SQL data.")

    st.divider()
    
    st.header("📈 Risk Dashboard")
    # Dynamic visual representing squad health
    st.bar_chart({"Others": 25, "Usain Bolt": 85})
    
    st.divider()
    st.caption("Engine: GPT-4.1 Hybrid (SQL + Wikipedia)")
    st.write("● Connected to `biodatarace` DB")

# Main UI header & metrics
st.title("⚽️ MoneyBall AI: Google Boy")

# Top-level metrics
m1, m2, m3 = st.columns(3)
with m1:
    st.metric(label="Squad Readiness", value="92%", delta="2%")
with m2:
    st.metric(label="High Risk Athletes", value="1", delta="0", delta_color="inverse")
with m3:
    st.metric(label="Active Recoveries", value="4", delta="-1")

st.write("---")

# Chat history initialization
if "messages" not in st.session_state:
    st.session_state.messages = []

# Display messages
for msg in st.session_state.messages:
    # Handle different message formats (LangChain objects or simple dicts)
    role = "user" if (isinstance(msg, dict) and msg.get("role") == "user") or "HumanMessage" in str(type(msg)) else "assistant"
    content = msg.get("content") if isinstance(msg, dict) else msg.content
    with st.chat_message(role):
        st.markdown(content)

# Quick Audit Button (One-Click Demo)
suggestion = "Analyze the current biometrics of athletes and check their professional history on Wikipedia."
if st.button(f"🚀 Quick Audit: {suggestion[:55]}..."):
    user_input = suggestion
else:
    user_input = st.chat_input("Ask Google Boy about athlete health or injury risks...")

# Logic for handling input
if user_input:
    # Add user message to state and UI
    st.session_state.messages.append({"role": "user", "content": user_input})
    with st.chat_message("user"):
        st.markdown(user_input)
    
    # Call FastAPI backend
    with st.chat_message("assistant"):
        with st.spinner("Processing hybrid biometric and historical data streams..."):
            try:
                # IMPORTANT: 'app' is the service name in docker-compose
                response = requests.post(
                    "http://app:8000/v1/ask", 
                    json={"prompt": user_input},
                    timeout=60
                )
                
                if response.status_code == 200:
                    answer = response.json().get("answer")
                    st.markdown(answer)
                    st.session_state.messages.append({"role": "assistant", "content": answer})
                else:
                    st.error(f"Backend Error ({response.status_code}): {response.text}")
            except Exception as e:
                st.error(f"Connection Error: {e}. Ensure the backend container 'app' is running.")