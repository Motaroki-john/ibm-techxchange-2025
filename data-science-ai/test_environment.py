#!/usr/bin/env python3
"""
Test script to verify all required packages are installed correctly
"""

import importlib.util
import sys

def check_package(package_name):
    """Check if a package is installed"""
    if importlib.util.find_spec(package_name):
        print(f"✅ {package_name} is installed")
        return True
    else:
        print(f"❌ {package_name} is MISSING")
        return False

# List of required packages
required_packages = [
    'pandas',
    'numpy',
    'langchain',
    'langgraph',
    'crewai',
    'gradio',
    'ibm_watsonx_ai'
]

print("🧪 Testing Data Science & AI Environment Setup...")
print("=" * 50)

all_installed = True
for package in required_packages:
    if not check_package(package):
        all_installed = False

print("=" * 50)
if all_installed:
    print("🎉 All packages installed successfully!")
else:
    print("⚠️  Some packages are missing. Please check the installation.")
