# 🛡️ Cyber Threat Analysis Platform

[![Python Version](https://img.shields.io/badge/python-3.8+-blue.svg)](https://www.python.org/downloads/)
[![Database](https://img.shields.io/badge/Database-MySQL-orange.svg)](https://www.mysql.com/)

A Python-based toolkit designed for comprehensive cyber threat detection, log analysis, and automated reporting. This platform empowers security analysts to process large-scale threat data, visualize attack patterns, and generate actionable intelligence.

---

## ✨ Features

The platform is structured into four core modules, each addressing a critical aspect of threat intelligence:

### 1. 📊 Threat Data Processing

- **Recursive Scanning**: Efficiently processes multi-line threat entries from raw text files.
- **Database Integration**: Seamlessly maps threat data to a structured MySQL schema.
- **Blacklist Management**: Automatically updates investigation status based on known malicious IP blacklists.
- **Top Attacker Tracking**: Identifies and ranks the most active threat actors.

### 2. 📈 Intelligent Visualizations

- **Attack Type Distribution**: High-fidelity bar charts showing the prevalence of different attack vectors.
- **Geographic Insights**: Dynamic pie charts illustrating attack distribution by country.
- **Leak Impact Analysis**: Scatter plots correlating attack duration with data leak volume.

### 3. 🔍 Activity Log Analytics

- **Suspicious Pattern Recognition**: Automated scanning of system logs to identify anomalies.
- **IP Extraction**: Rapid extraction of suspicious source IPs for firewall blacklisting.
- **Automated Reporting**: Generates clean text reports for suspicious activities and IPs.

### 4. 🔬 Malware Research & Reporting

- **Multi-Level Analysis**: Evaluates malware severity across different organizations and types.
- **Excel Report Generation**: Produces comprehensive multi-sheet Excel workbooks using `pandas`.
- **Severity Mapping**: Visualizes average severity levels by malware category.

---

## 🛠️ Setup & Installation

### Prerequisites

- **Python 3.8+**
- **MySQL**

### Step 1: Clone and Install Dependencies

```bash
git clone <repository-url>
cd cyber-threat-analyzer
pip install -r requirements.txt
```

_Required Libraries:_ `pymysql`, `pandas`, `openpyxl`, `matplotlib`

### Step 2: Database Configuration

1. **Configure MySQL Database**:
   Log into your MySQL terminal and create the database:
   ```sql
   CREATE DATABASE cyber_threats;
   ```
2. **Import Schema**:
   Import the provided SQL file to set up tables and sample data:
   ```bash
   mysql -u root -p cyber_threats < 127_0_0_1.sql
   ```
3. **Update Credentials**:
   Modify the database connection parameters in `main.py` (lines 21-26) to match your local setup:
   ```python
   db_params = {
       'host': 'localhost',
       'db_name': 'cyber_threats',
       'username': 'your_username',
       'password': 'your_password'
   }
   ```

### Step 3: Prepare Input Files

Ensure the following files exist in the root directory:

- `threats.txt`: Raw threat data entries.
- `blacklist.txt`: List of blacklisted IPs.
- `activity_log.txt`: System logs for analysis.

### Step 4: Run the Application

Execute the main pipeline to process data and generate reports:

```bash
python main.py
```

---

## 📁 Project Structure

```text
cyber-threat-analyzer/
├── main.py                     # Application Entry Point
├── threat_data_processor.py     # Core data transformation logic
├── threat_analyzer.py           # Visualization engine (Matplotlib)
├── activity_log_analyzer.py     # Log pattern matching & extraction
├── malware_analyzer.py          # Excel reporting & malware stats
├── db_adaptor.py                # MySQL connection management
├── query_handler.py             # SQL execution abstraction
├── credentials_validator.py     # Input sanitation & validation
├── 127_0_0_1.sql                # Database schema & sample data
├── tests/                       # Comprehensive test suite
│   └── test_*.py                # Module-specific unit tests
└── requirements.txt             # Dependency list
```

---

## 🗄️ Database Schema

The platform utilizes a `cyber_threats` database with a core `attacks` table to store and analyze threat data.

### `attacks` Table Structure

| Column            | Type          | Description                                          |
| :---------------- | :------------ | :--------------------------------------------------- |
| `id`              | `INT`         | Primary Key (Auto Increment)                         |
| `attack_type`     | `VARCHAR(50)` | Type of attack (e.g., DDoS, Phishing, SQL Injection) |
| `date`            | `DATE`        | Date the attack occurred                             |
| `attacker_ip`     | `VARCHAR(15)` | Source IP address of the attacker                    |
| `country`         | `VARCHAR(50)` | Origin country of the attack                         |
| `duration_sec`    | `INT`         | Duration of the attack in seconds                    |
| `data_leaked_mb`  | `INT`         | Volume of data leaked in Megabytes                   |
| `is_investigated` | `BOOLEAN`     | Investigation status (0 = Pending, 1 = Completed)    |

---

## 📤 Generated Outputs

### 📊 Visualizations

- 📊 `attack_types.png` - Attack type distribution
- 🌍 `country_distribution.png` - Attacks by country
- 📉 `duration_vs_data_leaked.png` - Duration vs data leaked
- 🦠 `severity_by_type.png` - Malware severity by type

### 📋 Reports

- 📑 `malware_analysis.xlsx` - Multi-sheet Excel report
- 🔍 `suspicious_activity.txt` - Suspicious activities
- 🌐 `suspicious_ips.txt` - Suspicious IP addresses

---

## 🧪 Testing

The project maintains high code quality through a robust test suite. Run all tests using:

```bash
python -m unittest discover tests
```

---

## 📢 Disclaimer

> [!CAUTION]
> This tool is for educational and security research purposes only. The author is not responsible for any misuse or damage caused by this software. Always ensure you have authorization before analyzing logs or networks.

---

<p align="center">
  Developed with ❤️ for the Security Community
</p>
