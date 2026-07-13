# Industrial Manufacturing Dashboard

Ein vollständiges Data-Analyst-Portfolio-Projekt mit Excel, Python, SQL und Power BI.

## Projektziel

Die Produktionsleistung von sechs Maschinen in drei Werken und drei Schichten wird für Januar bis Juni 2025 untersucht. Im Mittelpunkt stehen Output, Stillstand, Qualität, Kosten und Overall Equipment Effectiveness (OEE).

## Dateien

- `Industrial_Manufacturing_Dashboard.xlsx`: formelbasiertes Excel-Dashboard, Rohdaten, Datenwörterbuch und Power-BI-Anleitung
- `manufacturing_production_data.csv`: bereinigte, Power-BI-fertige Daten
- `analysis.py`: Datenprüfung, monatliche KPI-Auswertung und Aufbau einer SQLite-Datenbank
- `schema.sql`: relationales Tabellenschema
- `analysis_queries.sql`: fünf typische Business-Abfragen
- `requirements.txt`: Python-Abhängigkeiten

## Schritt 1 – Umgebung vorbereiten

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

## Schritt 2 – Daten mit Python prüfen

```powershell
python analysis.py
```

Das Skript entfernt Duplikate, prüft Datentypen und Mengenlogik, erzeugt `monthly_kpi_summary.csv` und erstellt `manufacturing.db`.

## Schritt 3 – SQL-Analyse durchführen

Öffne `manufacturing.db` beispielsweise mit DB Browser for SQLite. Führe anschließend die Abfragen aus `analysis_queries.sql` aus.

## Schritt 4 – Excel-Dashboard verstehen

Öffne `Industrial_Manufacturing_Dashboard.xlsx`. Das Blatt `Dashboard` zeigt KPI-Karten, OEE-Komponenten, den Monatstrend und den Maschinenvergleich. Das Blatt `Production Data` enthält die formelbasierten Detaildaten.

## Schritt 5 – Power BI erstellen

1. Power BI Desktop öffnen.
2. **Daten abrufen → Excel-Arbeitsmappe** wählen.
3. `Industrial_Manufacturing_Dashboard.xlsx` auswählen.
4. Die Tabelle `ProductionData` laden.
5. Die Anweisungen und DAX-Measures aus dem Blatt `Power BI Guide` übernehmen.
6. Slicer für Monat, Werk, Maschine, Schicht und Produkt hinzufügen.
7. Vier Seiten erstellen: Overview, Operations, Quality und Cost.

## KPI-Definitionen

- Availability = (Planned Time − Downtime) / Planned Time
- Performance = (Ideal Cycle Time × Total Units) / Operating Time
- Quality = Good Units / Total Units
- OEE = Availability × Performance × Quality
- Defect Rate = Defective Units / Total Units
- Cost per Good Unit = Total Cost / Good Units

## Portfolio-Beschreibung

> Developed an end-to-end industrial manufacturing analytics solution using Python, SQL, Excel and Power BI. Cleaned and modeled production data, calculated OEE and operational KPIs, identified machine and shift performance gaps, and designed an interactive management dashboard.
