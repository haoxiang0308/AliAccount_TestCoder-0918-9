C     Fortran子程序计算向量点积
      SUBROUTINE DOT_PRODUCT_VEC(N, A, B, RESULT)
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
      
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END
      
C     主程序示例
      PROGRAM TEST_DOT_PRODUCT
      INTEGER N
      PARAMETER (N = 5)
      REAL A(N), B(N), RESULT
      
C     初始化向量A和B
      DATA A /1.0, 2.0, 3.0, 4.0, 5.0/
      DATA B /2.0, 3.0, 4.0, 5.0, 6.0/
      
C     调用子程序计算点积
      CALL DOT_PRODUCT_VEC(N, A, B, RESULT)
      
C     输出结果
      PRINT *, '向量A: 1.0, 2.0, 3.0, 4.0, 5.0'
      PRINT *, '向量B: 2.0, 3.0, 4.0, 5.0, 6.0'
      PRINT *, '点积结果: ', RESULT
      
      STOP
      END