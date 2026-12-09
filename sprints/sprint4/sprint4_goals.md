# Car Maintenance Tracker — Sprint 4 Goals

## Overview

Throughout the previous three sprints, I developed a database capable of managing vehicles, maintenance history, appointments, technicians, inventory, maintenance costs, and upcoming service requirements.

If I were to continue this project for another semester, I would like to develop it into something that could realistically be used by an automotive repair shop or individual vehicle owners. Rather than continuing to focus solely on the database, I would like to explore how the database could be integrated into a larger software application. The following goals are hypothetical and have not been implemented.

## Goal 1 — Develop a Web-Based Application

**Current limitation:** The Car Maintenance Tracker currently requires users to interact with the database by manually executing SQL queries. This would not be practical for someone who does not have experience with SQL.

**Planned improvement:** I would like to develop a website that connects to the existing database and provides a simple interface for interacting with it.

Some of the features I would like to include are:

- A dashboard displaying upcoming maintenance, appointments, and inventory levels.
- The ability to add vehicles and view their maintenance history.
- An interface for booking and managing service appointments.
- The ability to create work orders and record completed maintenance.
- An inventory management page that displays available parts and identifies low-stock items.
- A customer portal where vehicle owners can view their maintenance history and upcoming service requirements.

I would also like to expand on the database security implemented in Sprint 3 by creating different types of accounts. For example, customers, mechanics, and receptionists would have access to different information and functionality.

I have limited experience developing complete web applications, so a significant part of this goal would involve learning how a website communicates with a database and how the different components of an application work together.

**Success criteria:**

- Develop at least five functional web pages connected to the existing MySQL database.
- Allow users to add vehicles, book appointments, record maintenance, and view inventory without writing SQL.
- Implement three different account types: customers, mechanics, and receptionists.
- Test at least two permitted and two restricted operations for each account type.
- Have at least three people without SQL experience test the application and provide feedback.
- Verify that changes made through the website are correctly reflected in the database.

## Goal 2 — Automate the Maintenance Process

**Current limitation:** The database contains separate tables and queries for appointments, work orders, technicians, inventory, and maintenance costs. However, many of these operations still need to be performed manually.

**Planned improvement:** I would like to connect these different components to create a more automated system that reflects how an automotive repair shop operates.

Ideally, the system would allow a customer to book an appointment, which could then be converted into a work order. A technician could be assigned to the work order and record the maintenance performed and the parts used.

Once the maintenance is completed, the system could automatically:

- Update the available parts inventory.
- Calculate the total cost of maintenance.
- Generate an invoice for the customer.
- Update the vehicle's maintenance history.
- Recalculate upcoming maintenance requirements.

This would build on the transactions developed in Sprint 3. I would like to further explore how transactions could be used to ensure that related changes are completed together, particularly when something goes wrong.

I would also like to investigate how the system would handle multiple employees using the database at the same time and how it could recover from unexpected failures.

**Success criteria:**

- Demonstrate a complete maintenance process from booking an appointment to generating an invoice.
- Automatically update inventory, maintenance costs, vehicle service history, and upcoming maintenance requirements.
- Test at least three scenarios: successful maintenance completion, insufficient inventory, and a failed database operation.
- Simulate two employees attempting to use the same inventory simultaneously.
- Verify that failed transactions do not leave incomplete or inconsistent records.
- Test whether committed maintenance records are preserved following a simulated database failure and recovery in a separate test environment.

## Goal 3 — Predict Upcoming Maintenance and Inventory Requirements

**Current limitation:** The maintenance evaluation implemented in Sprint 3 determines whether maintenance is currently due. However, it does not predict when maintenance will become due.

**Planned improvement:** I would like to develop a system that uses previous maintenance records, odometer readings, and driving habits to predict when a vehicle will require maintenance in the future.

For example, if a vehicle travels approximately 1,500 kilometres per month and has 4,500 kilometres remaining before its next oil change, the system could estimate that an oil change will be required within three months, assuming its time-based maintenance interval is not reached first.

Some potential features could include:

- Estimated dates for upcoming maintenance.
- Maintenance reminders for vehicle owners.
- Predictions of future maintenance expenses.
- Recommendations for scheduling service appointments.
- Predictions of future replacement part requirements.

I would also like to explore how historical inventory usage could be used to predict which parts a repair shop will need in the future. This could help the business prepare for upcoming maintenance and avoid running out of commonly used parts.

Initially, I would use historical averages and existing SQL functionality to make these predictions. As I gain more experience with artificial intelligence, statistics, and machine learning, I would be interested in exploring more advanced forecasting techniques.

With a larger amount of historical data, I would also like to apply the indexing and query optimization concepts learned in CSC 370 to improve the performance of these predictions.

**Success criteria:**

- Generate estimated maintenance dates for at least ten vehicles using historical odometer readings and maintenance records.
- Predict future inventory requirements for at least five commonly used replacement parts.
- Compare predictions against historical records that were not used to generate the predictions.
- Calculate the average absolute prediction error in days for maintenance dates and in units for parts demand.
- Compare the execution plans and execution times of at least two forecasting queries before and after indexing.
- Explain the limitations of the forecasting methods and identify opportunities for improvement.
