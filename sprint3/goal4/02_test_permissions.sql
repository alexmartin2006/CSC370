USE car_maintenance;

-- =========================================================
-- SPRINT 3: GOAL 4 - AUTOMATED MAINTENANCE EVALUATION
-- =========================================================

-- Use a fixed evaluation date for reproducible test results.
-- Replace @evaluation_date with CURDATE() for live evaluation.

SET @evaluation_date = '2026-12-04';

SELECT
    Vehicle.vehicle_id,
    ServiceType.service_name,
    WorkOrder.service_date AS last_service_date,

    Vehicle.current_odometer - WorkOrder.odometer
        AS km_since_service,

    TIMESTAMPDIFF(
        MONTH,
        WorkOrder.service_date,
        @evaluation_date
    ) AS months_since_service,

    ScheduleService.kilometre_interval,
    ScheduleService.month_interval,

    CASE
        WHEN WorkOrder.work_order_id IS NULL
            THEN 'No Service History'

        WHEN Vehicle.current_odometer - WorkOrder.odometer
            >= ScheduleService.kilometre_interval
            THEN 'Due'

        WHEN TIMESTAMPDIFF(
            MONTH,
            WorkOrder.service_date,
            @evaluation_date
        ) >= ScheduleService.month_interval
            THEN 'Due'

        ELSE 'Not Due'
    END AS maintenance_status

FROM Vehicle

JOIN MaintenanceSchedule
    ON Vehicle.model_id = MaintenanceSchedule.model_id

JOIN ScheduleService
    ON MaintenanceSchedule.maintenance_schedule_id =
       ScheduleService.maintenance_schedule_id

JOIN ServiceType
    ON ScheduleService.service_type_id =
       ServiceType.service_type_id

-- Retrieve the most recent matching service record.
LEFT JOIN WorkOrder
    ON WorkOrder.work_order_id = (
        SELECT WO.work_order_id
        FROM WorkOrder AS WO
        JOIN ServiceJob AS SJ
            ON WO.work_order_id = SJ.work_order_id
        WHERE WO.vehicle_id = Vehicle.vehicle_id
            AND SJ.service_type_id = ServiceType.service_type_id
            AND WO.service_date <= @evaluation_date
        ORDER BY WO.service_date DESC, WO.work_order_id DESC
        LIMIT 1
    )

-- Original four Sprint 2 test cases.
WHERE
    (Vehicle.vehicle_id = 1
        AND ServiceType.service_type_id = 2
        AND MaintenanceSchedule.maintenance_schedule_id = 1)

    OR

    (Vehicle.vehicle_id = 2
        AND ServiceType.service_type_id = 2
        AND MaintenanceSchedule.maintenance_schedule_id = 3)

    OR

    (Vehicle.vehicle_id = 3
        AND ServiceType.service_type_id = 1
        AND MaintenanceSchedule.maintenance_schedule_id = 4)

    OR

    (Vehicle.vehicle_id = 3
        AND ServiceType.service_type_id = 2
        AND MaintenanceSchedule.maintenance_schedule_id = 4)

ORDER BY Vehicle.vehicle_id, ServiceType.service_type_id;