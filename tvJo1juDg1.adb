with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Messages is
   package TIO renames Ada.Text_IO;
   
   -- 定义任务类型
   task type Message_Task is
      entry Start(ID: in Integer);
   end Message_Task;
   
   -- 任务实现
   task body Message_Task is
      My_ID: Integer;
      subtype Message_Range is Integer range 1..5;
      package Rand_Int is new Ada.Numerics.Discrete_Random(Message_Range);
      G: Rand_Int.Generator;
      Delay_Time: Message_Range;
   begin
      accept Start(ID: in Integer) do
         My_ID := ID;
      end Start;
      
      -- 生成随机延迟时间
      Rand_Int.Reset(G);
      Delay_Time := Rand_Int.Random(G);
      
      -- 等待随机时间后打印消息
      delay Duration(Delay_Time);
      TIO.Put("Task ");
      TIO.Put(My_ID);
      TIO.Put_Line(" finished with delay " & Delay_Time'Img);
   end Message_Task;
   
   -- 声明任务实例
   Task1: Message_Task;
   Task2: Message_Task;
   Task3: Message_Task;
   Task4: Message_Task;
   Task5: Message_Task;
   
begin
   TIO.Put_Line("Starting parallel tasks...");
   
   -- 启动任务
   Task1.Start(1);
   Task2.Start(2);
   Task3.Start(3);
   Task4.Start(4);
   Task5.Start(5);
   
   TIO.Put_Line("All tasks started. Waiting for completion...");
   
   -- 主程序等待一段时间以确保所有任务完成
   delay 10.0;
   
   TIO.Put_Line("Main procedure ending.");
end Parallel_Messages;