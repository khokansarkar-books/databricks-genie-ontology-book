# Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
# Section 12.1, "Evaluating Genie and the agents built on it"
# As printed in the book. Corrections, if any, are listed in ERRATA.md.

import mlflow
from mlflow.genai.scorers import Correctness, RetrievalGroundedness, Guidelines

mlflow.genai.evaluate(
    data=eval_set,                         # competency questions + past investigator verdicts
    predict_fn=lambda q: investigate(q, user_token=TEST_USER_TOKEN),
    scorers=[
        Correctness(),                     # matches the expected facts?
        RetrievalGroundedness(),           # grounded in what the tools returned?
        Guidelines(name="numbers_from_genie",
                   guidelines="Every count or cost is taken from a Claims Genie Agent call."),
        Guidelines(name="cites_sources",
                   guidelines="The answer names the Pages, claims or documents it relies on."),
    ],
)
