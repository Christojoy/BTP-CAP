using { employees } from '../db/schema';
service EmployeeService @(path: '/odata/v4/employee') {
   entity Details      as projection on employees.Details;
   entity Departments  as projection on employees.Departments;
   entity Projects     as projection on employees.Projects;
}
