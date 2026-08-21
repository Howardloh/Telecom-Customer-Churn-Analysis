options obs=100; /* cap input rows for the captured run */

/* Mock data standing in for updated_telecom_customer_churn.csv (PROC IMPORT
   source in the original FullCode.sas). Same 8 columns FullCode.sas keeps
   in data_selected, same SAS-sanitized names PROC IMPORT GETNAMES=YES would
   produce, and real category values (e.g. "Fiber Optic", "Month-to-Month")
   so the script's own WHERE filters still match. */
DATA data;
  INFILE DATALINES DSD DLM='|' TRUNCOVER;
  INPUT Phone_Service :$20. Internet_Service :$20. Internet_Type :$20.
        Streaming_TV :$20. Streaming_Movies :$20. Streaming_Music :$20.
        Contract :$20. Customer_Status :$20.;
DATALINES;
Yes|Yes|Cable|Yes|No|No|One Year|Stayed
Yes|Yes|Cable|No|Yes|Yes|Month-to-Month|Stayed
No|Yes|Fiber Optic|Yes|No|No|Month-to-Month|Churned
Yes|Yes|Fiber Optic|Yes|Yes|Yes|Month-to-Month|Churned
Yes|Yes|Cable|No|Yes|No|Two Year|Stayed
No|No|None|No|No|No|Month-to-Month|Joined
Yes|Yes|Fiber Optic|Yes|Yes|Yes|Two Year|Stayed
Yes|Yes|DSL|No|No|No|Month-to-Month|Churned
Yes|Yes|DSL|Yes|No|Yes|One Year|Stayed
No|Yes|Fiber Optic|No|Yes|No|Month-to-Month|Churned
Yes|Yes|Fiber Optic|Yes|Yes|No|Two Year|Stayed
Yes|No|None|No|No|No|Month-to-Month|Joined
Yes|Yes|Cable|No|No|No|One Year|Stayed
Yes|Yes|Fiber Optic|Yes|Yes|No|Month-to-Month|Churned
Yes|Yes|Fiber Optic|Yes|Yes|Yes|Two Year|Stayed
No|Yes|DSL|No|No|No|Month-to-Month|Churned
Yes|Yes|Cable|Yes|No|Yes|One Year|Stayed
Yes|No|None|No|No|No|Month-to-Month|Stayed
No|Yes|Fiber Optic|Yes|Yes|No|Month-to-Month|Churned
Yes|Yes|Fiber Optic|Yes|Yes|Yes|Two Year|Stayed
;
RUN;
