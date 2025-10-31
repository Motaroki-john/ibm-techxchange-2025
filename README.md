# IBM TechXchange 2025 - Data Science & AI Track

## Project Structure

\\\
ibm-techxchange-2025/
├── data-science-ai/          # Main Data Science & AI workspace
│   ├── multi-agent-crewai/   # Workshop 1: Multi-Agent Apps
│   ├── langgraph-orchestration/ # Workshop 2: Multi-Agent Systems
│   ├── llm-guardrails/       # Workshop 3: LLM Safety & Guardrails
│   ├── experiments/          # Testing and experimentation
│   └── test_environment.py   # Environment verification
├── software-engineering/     # Full-stack development track
├── practice-labs/           # Prerequisite practice exercises
├── datasets/               # Project datasets
├── documentation/          # Notes and documentation
├── requirements.txt        # Python dependencies
├── .env                   # Environment variables (SECRET)
└── .gitignore            # Git ignore rules
\\\

## Setup Instructions

1. **Virtual Environment**:
   \\\ash
   python -m venv venv
   venv\Scripts\activate
   \\\

2. **Install Dependencies**:
   \\\ash
   pip install -r requirements.txt
   \\\

3. **Configure Environment**:
   - Update \.env\ with your API keys
   - Test setup: \python data-science-ai\test_environment.py\

## Workshops Schedule

- **Oct 29-31**: Main workshops
- **Pre-requisites**: Complete practice labs by Oct 28

## Practice Labs to Complete

- [ ] Introduction to Machine Learning with Python
- [ ] Watsonx.ai Model Evaluation and Prompt Engineering
- [ ] LangChain and Multi-Agent Basics
- [ ] Introduction to AI Ethics and Responsible AI
