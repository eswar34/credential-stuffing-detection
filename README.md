🔐 Credential Stuffing Detection
📌 Use Case

This detection identifies credential stuffing attacks, where a single source IP
attempts authentication against multiple different user accounts.

This attack pattern differs from brute-force attacks and is commonly observed in
large-scale automated campaigns.

⚙️ Detection Logic

Extract all source IPs involved in failed authentication attempts

For each IP:

Identify unique usernames targeted

Count number of unique usernames

Flag IPs targeting more than a defined threshold of usernames

📄 Script

credential_stuffing.sh

🔧 Configuration

Adjust the username threshold inside the script:

attempts=3

▶️ Usage
chmod +x credential_stuffing.sh
./credential_stuffing.sh

🛡️ SOC Relevance

This detection demonstrates:

Credential stuffing identification

One-to-many attack correlation

Differentiation between brute-force and stuffing attacks

Tier-2 SOC detection logic
