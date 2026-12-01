-- M1 skeleton: minimal staging model. Cleaning, typing and the
-- sv_inpatient_admissions mart are added in M2.
select
    encounter_id,
    age,
    time_in_hospital
from raw_encounters
