select email as Email
from Person_Emails
group by email
having count(email) > 1;