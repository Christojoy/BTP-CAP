using { employees } from '../db/schema';
service EmployeeService @(path: '/odata/v4/employee') {
   entity Details as projection on employees.Details;
}
