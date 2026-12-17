import cds from @sap/cds

export default cds.services.imply(async function () {
  const { Details } = this.entities;

 this.before(['CREATE', 'UPDATE'], Details, (req) => {
   const { email, salary } = req.data;

   if (salary !== undefined && salary <= 0) {
     req.error(400, 'Salary must be greater than 0.');
   }

  if (email !== undefined && !email.includes('@')) {
    req.error(400, 'Please provide a valid email address.');
    }
  }) ;
});
                                  
