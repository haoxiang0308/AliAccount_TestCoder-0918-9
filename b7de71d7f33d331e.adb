-- Generic List Package Body in Ada
with Ada.Unchecked_Deallocation;

package body List_Package is

    function Create return List is
        Result : List;
    begin
        Result.Head := null;
        Result.Size := 0;
        return Result;
    end Create;

    procedure Append(List_Ptr : in out List; Item : in Item_Type) is
        New_Node : Node_Ptr := new Node;
        Current : Node_Ptr;
    begin
        New_Node.Data := Item;
        New_Node.Next := null;
        
        if List_Ptr.Head = null then
            List_Ptr.Head := New_Node;
        else
            Current := List_Ptr.Head;
            while Current.Next /= null loop
                Current := Current.Next;
            end loop;
            Current.Next := New_Node;
        end if;
        
        List_Ptr.Size := List_Ptr.Size + 1;
    end Append;

    function Get(List_Ptr : List; Index : Integer) return Item_Type is
        Current : Node_Ptr;
        Counter : Integer := 0;
    begin
        if Index < 0 or Index >= List_Ptr.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;
        
        Current := List_Ptr.Head;
        while Counter < Index loop
            Current := Current.Next;
            Counter := Counter + 1;
        end loop;
        
        return Current.Data;
    end Get;

    procedure Set(List_Ptr : in out List; Index : Integer; Item : in Item_Type) is
        Current : Node_Ptr;
        Counter : Integer := 0;
    begin
        if Index < 0 or Index >= List_Ptr.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;
        
        Current := List_Ptr.Head;
        while Counter < Index loop
            Current := Current.Next;
            Counter := Counter + 1;
        end loop;
        
        Current.Data := Item;
    end Set;

    function Length(List_Ptr : List) return Integer is
    begin
        return List_Ptr.Size;
    end Length;

    function Is_Empty(List_Ptr : List) return Boolean is
    begin
        return List_Ptr.Size = 0;
    end Is_Empty;

    procedure Remove(List_Ptr : in out List; Index : Integer) is
        Current, Prev : Node_Ptr;
        Counter : Integer := 0;
        procedure Free is new Ada.Unchecked_Deallocation(Node, Node_Ptr);
    begin
        if Index < 0 or Index >= List_Ptr.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;
        
        Current := List_Ptr.Head;
        
        if Index = 0 then
            List_Ptr.Head := Current.Next;
            Free(Current);
        else
            Prev := List_Ptr.Head;
            while Counter < Index - 1 loop
                Prev := Prev.Next;
                Counter := Counter + 1;
            end loop;
            
            Current := Prev.Next;
            Prev.Next := Current.Next;
            Free(Current);
        end if;
        
        List_Ptr.Size := List_Ptr.Size - 1;
    end Remove;

    procedure Clear(List_Ptr : in out List) is
        Current, Next : Node_Ptr;
        procedure Free is new Ada.Unchecked_Deallocation(Node, Node_Ptr);
    begin
        Current := List_Ptr.Head;
        while Current /= null loop
            Next := Current.Next;
            Free(Current);
            Current := Next;
        end loop;
        
        List_Ptr.Head := null;
        List_Ptr.Size := 0;
    end Clear;

end List_Package;