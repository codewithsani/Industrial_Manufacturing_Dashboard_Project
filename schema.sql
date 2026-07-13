DROP TABLE IF EXISTS production;

CREATE TABLE production (
    Record_ID TEXT PRIMARY KEY,
    Date DATE NOT NULL,
    Month TEXT NOT NULL,
    Plant TEXT NOT NULL,
    Machine_ID TEXT NOT NULL,
    Machine_Type TEXT NOT NULL,
    Shift TEXT NOT NULL,
    Product TEXT NOT NULL,
    Planned_Time_Min INTEGER NOT NULL,
    Downtime_Min INTEGER NOT NULL,
    Ideal_Cycle_Sec INTEGER NOT NULL,
    Total_Units INTEGER NOT NULL,
    Good_Units INTEGER NOT NULL,
    Defective_Units INTEGER NOT NULL,
    Energy_kWh DECIMAL(12,2) NOT NULL,
    Labor_Hours DECIMAL(12,2) NOT NULL,
    Material_Cost_EUR DECIMAL(14,2) NOT NULL,
    Labor_Cost_EUR DECIMAL(14,2) NOT NULL,
    Energy_Cost_EUR DECIMAL(14,2) NOT NULL,
    Total_Cost_EUR DECIMAL(14,2) NOT NULL,
    Availability DECIMAL(10,6) NOT NULL,
    Performance DECIMAL(10,6) NOT NULL,
    Quality DECIMAL(10,6) NOT NULL,
    OEE DECIMAL(10,6) NOT NULL,
    Status TEXT NOT NULL,
    CHECK (Good_Units + Defective_Units = Total_Units)
);

CREATE INDEX idx_production_month ON production (Month);
CREATE INDEX idx_production_machine ON production (Machine_ID);
CREATE INDEX idx_production_plant_shift ON production (Plant, Shift);
