with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Messages is
   -- 定义任务类型
   task type Message_Task is
      entry Start(Msg: String);
   end Message_Task;

   -- 实现任务类型
   task body Message_Task is
      Message: String(1..100);
      Len: Natural;
   begin
      accept Start(Msg: String) do
         Message(1..Msg'Length) := Msg;
         Len := Msg'Length;
      end Start;
      
      -- 随机延迟以展示并行性
      delay Duration(Random(Gen)) / 1_000_000.0;  -- 随机微秒延迟
      
      Put_Line("Task says: " & Message(1..Len));
   end Message_Task;

   -- 创建多个任务实例
   Task1: Message_Task;
   Task2: Message_Task;
   Task3: Message_Task;
   
   -- 用于生成随机数的包
   subtype Rand_Range is Integer range 1 .. 5_000_000; -- 1到5秒范围内的微秒
   package Random_Int is new Ada.Numerics.Discrete_Random(Rand_Range);
   use Random_Int;
   Gen: Generator;
   
   Random_Name: Rand_Range;
begin
   Reset(Gen);
   Random_Name := Random(Gen);
   
   Put_Line("Starting parallel tasks with random number: " & Rand_Range'Image(Random_Name));
   
   -- 启动任务
   Task1.Start("Hello from Task 1!");
   Task2.Start("Greetings from Task 2!");
   Task3.Start("Message from Task 3!");
   
   Put_Line("All tasks initiated. Waiting for completion...");
   
   -- 等待所有任务完成
   delay 3.0;
   
   Put_Line("Program completed.");
end Parallel_Messages;