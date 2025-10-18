with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Calendar;
with Ada.Delay;

procedure Parallel_Message is

   task type Message_Task (Id : Integer);
   
   task body Message_Task is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & Integer'Image(Id) & " - Message " & Integer'Image(I));
         Ada.Delay.Delay_For(Ada.Duration(0.5)); -- Delay for 0.5 seconds
      end loop;
   end Message_Task;

   Task1 : Message_Task (1);
   Task2 : Message_Task (2);
   Task3 : Message_Task (3);

begin
   Ada.Text_IO.Put_Line("Starting parallel tasks...");
   
   -- Tasks run concurrently
   null; -- Control returns here immediately after tasks are created
   
   Ada.Text_IO.Put_Line("Main program continues...");
   
   -- Wait for a bit to let tasks complete
   Ada.Delay.Delay_For(Ada.Duration(3.0));
   
   Ada.Text_IO.Put_Line("All tasks completed.");
end Parallel_Message;