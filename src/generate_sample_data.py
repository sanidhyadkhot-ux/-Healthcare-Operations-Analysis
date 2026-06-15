"""Generate a small sample hospital admissions dataset for local SQL testing.

The full project uses the HDHI Hospital Admissions dataset from Kaggle.
This script only creates a small demonstration dataset so reviewers can run the SQL logic quickly.
"""

from pathlib import Path
import pandas as pd

rows = [
    ['A001','P001','Sydney General Hospital','NSW',72,'Female','2025-01-02','2025-01-09','Emergency','Cardiac','Recovered'],
    ['A002','P002','Melbourne City Hospital','VIC',45,'Male','2025-01-03','2025-01-06','Elective','Orthopaedic','Recovered'],
    ['A003','P003','Brisbane Central Hospital','QLD',12,'Female','2025-01-04','2025-01-08','Emergency','Respiratory','Recovered'],
    ['A004','P004','Perth Metro Hospital','WA',81,'Male','2025-01-05','2025-01-15','Emergency','Cardiac','Deceased'],
    ['A005','P005','Adelaide Health Centre','SA',33,'Female','2025-01-06','2025-01-07','Elective','General','Recovered'],
    ['A006','P006','Sydney General Hospital','NSW',67,'Male','2025-01-07','2025-01-13','Emergency','Respiratory','Recovered'],
    ['A007','P007','Melbourne City Hospital','VIC',5,'Male','2025-01-08','2025-01-10','Emergency','Paediatric','Recovered'],
    ['A008','P008','Brisbane Central Hospital','QLD',76,'Female','2025-01-09','2025-01-18','Emergency','Cardiac','Deceased'],
    ['A009','P009','Perth Metro Hospital','WA',29,'Female','2025-01-10','2025-01-11','Elective','General','Recovered'],
    ['A010','P010','Adelaide Health Centre','SA',58,'Male','2025-01-11','2025-01-16','Emergency','Neurology','Recovered'],
    ['A011','P010','Adelaide Health Centre','SA',58,'Male','2025-01-11','2025-01-16','Emergency','Neurology','Recovered'],
]

columns = [
    'admission_id','patient_id','hospital_name','region','patient_age','gender',
    'admission_date','discharge_date','admission_type','diagnosis','outcome'
]

output_path = Path(__file__).resolve().parents[1] / 'data' / 'sample' / 'sample_hospital_admissions.csv'
output_path.parent.mkdir(parents=True, exist_ok=True)
pd.DataFrame(rows, columns=columns).to_csv(output_path, index=False)
print(f'Created {output_path}')
