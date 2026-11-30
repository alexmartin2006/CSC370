USE car_maintenance;

-- =========================================================
-- SPRINT 3: GOAL 1 - QUERY PERFORMANCE
-- =========================================================

-- Analyse how indexes affect query execution using EXPLAIN.

-- =========================================================
-- 1. QUERY 1 BEFORE INDEXING
-- =========================================================

-- Total parts cost per service job
EXPLAIN
SELECT
    ServiceJob.service_job_id,
    SUM(JobPart.quantity * JobPart.unit_cost) AS parts_cost
FROM ServiceJob
JOIN JobPart
    ON ServiceJob.service_job_id = JobPart.service_job_id
GROUP BY ServiceJob.service_job_id;


-- =========================================================
-- 2. QUERY 2 BEFORE INDEXING
-- =========================================================

-- Find the most recent oil change for Vehicle 1
EXPLAIN
SELECT
    Vehicle.vehicle_id,
    ServiceType.service_name,
    WorkOrder.service_date,
    Vehicle.current_odometer - WorkOrder.odometer AS km_since_service,
    ScheduleService.kilometre_interval,
    ScheduleService.month_interval
FROM Vehicle
JOIN WorkOrder
    ON Vehicle.vehicle_id = WorkOrder.vehicle_id
JOIN ServiceJob
    ON WorkOrder.work_order_id = ServiceJob.work_order_id
JOIN ServiceType
    ON ServiceJob.service_type_id = ServiceType.service_type_id
JOIN MaintenanceSchedule
    ON Vehicle.model_id = MaintenanceSchedule.model_id
JOIN ScheduleService
    ON MaintenanceSchedule.maintenance_schedule_id =
       ScheduleService.maintenance_schedule_id
    AND ServiceType.service_type_id = ScheduleService.service_type_id
WHERE Vehicle.vehicle_id = 1
    AND ServiceType.service_type_id = 2
    AND MaintenanceSchedule.maintenance_schedule_id = 1
ORDER BY WorkOrder.service_date DESC
LIMIT 1;


-- =========================================================
-- 3. CREATE INDEXES
-- =========================================================

-- Cover the attributes required for the parts cost calculation
CREATE INDEX idx_jobpart_cost
ON JobPart(service_job_id, quantity, unit_cost);

-- Improve retrieval of service records by vehicle and date
CREATE INDEX idx_workorder_vehicle_date
ON WorkOrder(vehicle_id, service_date);


-- =========================================================
-- 4. QUERY 1 AFTER INDEXING
-- =========================================================

EXPLAIN
SELECT
    ServiceJob.service_job_id,
    SUM(JobPart.quantity * JobPart.unit_cost) AS parts_cost
FROM ServiceJob
JOIN JobPart
    ON ServiceJob.service_job_id = JobPart.service_job_id
GROUP BY ServiceJob.service_job_id;


-- =========================================================
-- 5. QUERY 2 AFTER INDEXING
-- =========================================================

EXPLAIN
SELECT
    Vehicle.vehicle_id,
    ServiceType.service_name,
    WorkOrder.service_date,
    Vehicle.current_odometer - WorkOrder.odometer AS km_since_service,
    ScheduleService.kilometre_interval,
    ScheduleService.month_interval
FROM Vehicle
JOIN WorkOrder
    ON Vehicle.vehicle_id = WorkOrder.vehicle_id
JOIN ServiceJob
    ON WorkOrder.work_order_id = ServiceJob.work_order_id
JOIN ServiceType
    ON ServiceJob.service_type_id = ServiceType.service_type_id
JOIN MaintenanceSchedule
    ON Vehicle.model_id = MaintenanceSchedule.model_id
JOIN ScheduleService
    ON MaintenanceSchedule.maintenance_schedule_id =
       ScheduleService.maintenance_schedule_id
    AND ServiceType.service_type_id = ScheduleService.service_type_id
WHERE Vehicle.vehicle_id = 1
    AND ServiceType.service_type_id = 2
    AND MaintenanceSchedule.maintenance_schedule_id = 1
ORDER BY WorkOrder.service_date DESC
LIMIT 1;