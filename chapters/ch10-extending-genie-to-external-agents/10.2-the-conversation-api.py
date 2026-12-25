# Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
# Section 10.2, "The Conversation API"
# As printed in the book. Corrections, if any, are listed in ERRATA.md.

import time

def ask_genie(client, agent_id: str, question: str, timeout_s: int = 600):
    """Ask a Genie Agent a question and wait for a final answer."""
    msg = client.start_conversation(agent_id, question)   # thin wrapper over the REST call
    delay, waited = 1, 0
    while waited < timeout_s:
        result = client.get_message(agent_id, msg.conversation_id, msg.message_id)
        if result.status in ("COMPLETED", "FAILED", "CANCELLED"):
            return result
        time.sleep(delay)
        waited += delay
        delay = min(delay * 2, 60)                          # exponential backoff, capped
    raise TimeoutError("Genie did not answer in time; ask the user to check later")
