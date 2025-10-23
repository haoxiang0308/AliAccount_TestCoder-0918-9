with Ada.Text_IO;
with Ada.Calendar;
with Ada.Delay;
with Ada.Task_Identification;

procedure Parallel_Tasks is
   task type Printer_Task (ID : Integer);
   
   task body Printer_Task is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & Integer'Image(ID) & " printing message " & Integer'Image(I));
         delay 0.5;
      end loop;
   exception
      when others =>
         Ada.Text_IO.Put_Line("Error in task " & Integer'Image(ID));
   end Printer_Task;

   -- 创建多个任务
   Task1 : Printer_Task := (ID => 1);
   Task2 : Printer_Task := (ID => 2);
   Task3 : Printer_Task := (ID => 3);

begin
   Ada.Text_IO.Put_Line("Main program started");
   
   -- 主程序等待一段时间，让任务执行
   delay 3.0;
   
   Ada.Text_IO.Put_Line("Main program ending");
end Parallel_Tasks;