! Fortran subprogram to calculate the dot product of two vectors
      subroutine calculate_dot_product(vector_a, vector_b, n, result)
      implicit none
      
      ! Input parameters
      integer, intent(in) :: n                    ! Size of vectors
      real, intent(in) :: vector_a(n)            ! First vector
      real, intent(in) :: vector_b(n)            ! Second vector
      real, intent(out) :: result                ! Result of dot product
      
      ! Local variables
      integer :: i
      real :: temp_sum
      
      ! Calculate dot product
      temp_sum = 0.0
      do i = 1, n
         temp_sum = temp_sum + vector_a(i) * vector_b(i)
      end do
      
      result = temp_sum
      
      end subroutine calculate_dot_product