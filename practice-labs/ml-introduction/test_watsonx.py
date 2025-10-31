import os
from dotenv import load_dotenv
load_dotenv()

print("Testing Watsonx.ai access...")
print("API Key:", os.getenv("WATSONX_API_KEY")[:10] + "..." if os.getenv("WATSONX_API_KEY") else "NOT SET")
