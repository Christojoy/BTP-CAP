namespace employees;

entity Departments {
  key code     : String(20);
  name         : String(50);
  location     : String(50);
  employees    : Association to many Departments on employees.dept = $self;
}

entity Details {
  key email    : String(100);
  firstname    : String(50);
  lastname     : String(50);
  department   : String(50);
  designation  : String(50);
  salary       : Decimal(12, 2);

  dept         : Association to Departments;
  projects     : Composition to many Projects on projects.employee = $self;
}

entity Projects {
  key ID       : UUID;
  projectName  : String(100);
  role         : String(50);
  employees    : Association to Details;
}

