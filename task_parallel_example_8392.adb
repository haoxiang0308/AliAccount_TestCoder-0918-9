with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Float_Random;
with Ada.Calendar;
with Ada.Task_Identification;

procedure Task_Parallel_Example is
   package Random_Generator is new Ada.Numerics.Float_Random;
   use Random_Generator;
   Gen : Random_Generator.Generator;

   task type Worker_Task;
   task body Worker_Task is
      Local_Id : Integer;
      Wait_Time : Duration;
   begin
      Local_Id := Integer(Ada.Task_Identification.Identity);
      for I in 1..3 loop
         -- Generate a random delay to make the parallelism more visible
         Wait_Time := Duration(Random(Gen) * 0.5);
         delay Wait_Time;
         Put_Line("Task " & Integer'Image(Local_Id) & " - Message " & Integer'Image(I) & 
                  " at " & Ada.Calendar.Image(Ada.Calendar.Clock));
      end loop;
   exception
      when others =>
         Put_Line("Error in Worker_Task");
   end Worker_Task;

   -- Create several tasks
   Task_1 : Worker_Task;
   Task_2 : Worker_Task;
   Task_3 : Worker_Task;
   Task_4 : Worker_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- Wait for all tasks to complete
   delay 3.0;
   
   Put_Line("All tasks completed.");
end Task_Parallel_Example;