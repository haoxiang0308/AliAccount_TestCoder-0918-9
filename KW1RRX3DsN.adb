with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Float_Random;

procedure Parallel_Messages is
   package Random_Numbers is new Ada.Numerics.Float_Random(Random_Generator);
   Gen : Random_Numbers.Random_Generator;
   
   -- 定义任务类型
   task type Message_Task is
      entry Start(Msg : String; Task_Id : Integer);
   end Message_Task;

   -- 任务实现
   task body Message_Task is
      Local_Msg : String(1..100);
      Actual_Length : Natural;
      Local_Id : Integer;
   begin
      accept Start(Msg : String; Task_Id : Integer) do
         Local_Msg(1..Msg'Length) := Msg;
         Actual_Length := Msg'Length;
         Local_Id := Task_Id;
      end Start;
      
      -- 生成随机延迟，以使输出更随机
      delay Duration(Random_Numbers.Random(Gen) * 2.0); -- 最多延迟2秒
      
      Put_Line("Task" & Integer'Image(Local_Id) & ": " & Local_Msg(1..Actual_Length));
   end Message_Task;

   -- 创建多个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   Task4 : Message_Task;
   Task5 : Message_Task;
   
begin
   Random_Numbers.Reset(Gen); -- 初始化随机数生成器
   
   -- 启动任务，传递不同的消息和ID
   Task1.Start("Hello from Task 1!", 1);
   Task2.Start("Greetings from Task 2!", 2);
   Task3.Start("Message from Task 3!", 3);
   Task4.Start("Task 4 reporting in!", 4);
   Task5.Start("Task 5 is here!", 5);
   
   -- 等待一小段时间以确保所有任务完成
   delay 3.0;
   
   Put_Line("All tasks completed.");
end Parallel_Messages;