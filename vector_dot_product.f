C     Subroutine to calculate the dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
      
      RESULT = 0.0
      DO I = 1, N
         RESULT = RESULT + A(I) * B(I)
      ENDDO
      
      RETURN
      END
      
C     Example program demonstrating the use of the dot product subroutine
      PROGRAM TEST_DOT_PRODUCT
      REAL A(3), B(3), RESULT
      
C     Initialize test vectors
      A(1) = 1.0
      A(2) = 2.0
      A(3) = 3.0
      
      B(1) = 4.0
      B(2) = 5.0
      B(3) = 6.0
      
C     Call the dot product subroutine
      CALL DOT_PRODUCT_VEC(A, B, 3, RESULT)
      
C     Print the result
      PRINT *, 'Dot product result: ', RESULT
      
      STOP
      END