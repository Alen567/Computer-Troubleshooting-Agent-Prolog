# Computer Troubleshooting Expert System – Prolog

This project implements a simple **Computer Troubleshooting Expert System** using **Prolog**. The system uses a knowledge base of facts and rules to analyze computer symptoms, identify possible problems, and provide suitable troubleshooting solutions.

## Objectives

- To understand the concept and working of an **Expert System**.
- To create a domain-specific knowledge base using **Prolog facts and rules**.
- To use logical inference to diagnose common computer problems and suggest solutions.

## Features

- Represents computer symptoms as facts.
- Uses logical rules to identify possible computer problems.
- Provides troubleshooting solutions for diagnosed problems.
- Demonstrates Prolog's logical inference and backtracking.
- Allows different symptoms to be tested using Prolog queries.

## Knowledge Domain

The specialized knowledge domain used in this project is **Computer Troubleshooting**.

The system considers common problems such as:

- Power supply failure
- RAM problems
- Graphics card problems
- Overheating
- Blue screen errors
- Sound problems
- Network problems
- Wi-Fi problems
- Slow computer performance

## Expert System Components

| Component | Description |
|---|---|
| **Knowledge Base** | Contains computer symptoms, problems, and troubleshooting solutions |
| **Inference Engine** | Applies Prolog rules to infer possible problems from symptoms |
| **User Interface** | Prolog queries used to provide symptoms and obtain diagnoses |


## Example Knowledge Base

Symptoms are represented as facts:

```prolog
has_symptom(no_display).
has_symptom(blue_screen).
```

## Output
![Output Screenshot](Output.png)
