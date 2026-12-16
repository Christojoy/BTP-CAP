namespace employees;
entity Details {
  key email    : String(100);
  firstname    : String(50);
  lastname     : String(50);
  department   : String(50);
  designation  : String(50);
  salary       : Decimal(12, 2);
}

