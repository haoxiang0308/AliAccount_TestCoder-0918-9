-- Generic List Package in Ada
generic
    type Item_Type is private;
package List_Package is
    type List is private;
    
    -- Constructor
    function Create return List;
    
    -- Add an item to the list
    procedure Append(List_Ptr : in out List; Item : in Item_Type);
    
    -- Get item at index
    function Get(List_Ptr : List; Index : Integer) return Item_Type;
    
    -- Set item at index
    procedure Set(List_Ptr : in out List; Index : Integer; Item : in Item_Type);
    
    -- Get the length of the list
    function Length(List_Ptr : List) return Integer;
    
    -- Check if list is empty
    function Is_Empty(List_Ptr : List) return Boolean;
    
    -- Remove item at index
    procedure Remove(List_Ptr : in out List; Index : Integer);
    
    -- Clear the entire list
    procedure Clear(List_Ptr : in out List);
    
private
    type Node;
    type Node_Ptr is access Node;
    type Node is record
        Data : Item_Type;
        Next : Node_Ptr := null;
    end record;
    
    type List is record
        Head : Node_Ptr := null;
        Size : Integer := 0;
    end record;
end List_Package;