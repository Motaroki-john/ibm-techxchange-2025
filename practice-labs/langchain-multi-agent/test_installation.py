try:
    # Test basic LangChain imports
    from langchain.chains import LLMChain
    from langchain.prompts import PromptTemplate
    from langchain.llms.fake import FakeListLLM
    from langchain.memory import ConversationBufferMemory
    
    print("✅ All LangChain imports successful!")
    
    # Test creating a simple chain
    template = "Hello {name}, how are you?"
    prompt = PromptTemplate(input_variables=["name"], template=template)
    llm = FakeListLLM(responses=["I'm doing well, thank you!"])
    chain = LLMChain(llm=llm, prompt=prompt)
    
    result = chain.run("Alice")
    print(f"✅ Chain test successful: {result}")
    
except ImportError as e:
    print(f"❌ Import error: {e}")
    print("Please check your installation")
    
except Exception as e:
    print(f"❌ Other error: {e}")
