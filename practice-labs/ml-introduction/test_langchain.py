from langchain.llms import OpenAI
from langchain.prompts import PromptTemplate
import os

print("Testing LangChain installation...")
print("✅ LangChain imported successfully!")

# Simple template test
prompt = PromptTemplate(
    input_variables=["topic"],
    template="Tell me a fact about {topic}?"
)
print("Prompt template created:", prompt.format(topic="AI"))
