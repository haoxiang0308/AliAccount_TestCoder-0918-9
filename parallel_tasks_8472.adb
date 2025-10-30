with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification;

procedure Parallel_Tasks is
   task type Printer_Task;
   type Task_Access is access Printer_Task;

   task body Printer_Task is
      My_Id : Integer := Integer(Ada.Task_Identification.Image(Ada.Task_Identification.Current_Task)'Address mod 1000);
   begin
      for I in 1..5 loop
         Put_Line("Task " & Integer'Image(My_Id) & " - Message " & Integer'Image(I));
         delay 0.1; -- 短暂延迟以允许其他任务运行
      end loop;
   end Printer_Task;

   -- 创建多个任务实例
   Task1 : aliased Printer_Task;
   Task2 : aliased Printer_Task;
   Task3 : aliased Printer_Task;

begin
   Put_Line("Starting parallel tasks...");
   -- 任务会在它们的执行体中自动运行
   delay 2.0; -- 等待所有任务完成
   Put_Line("All tasks completed.");
end Parallel_Tasks;