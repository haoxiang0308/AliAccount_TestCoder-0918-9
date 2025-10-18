public class Student {
    // 学生信息属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 构造函数
    public Student(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }
    
    // Getter方法
    public String getName() {
        return name;
    }
    
    public int getAge() {
        return age;
    }
    
    public String getStudentId() {
        return studentId;
    }
    
    public String getMajor() {
        return major;
    }
    
    public double getGpa() {
        return gpa;
    }
    
    // Setter方法
    public void setName(String name) {
        this.name = name;
    }
    
    public void setAge(int age) {
        if (age > 0) {  // 年龄必须大于0
            this.age = age;
        }
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setMajor(String major) {
        this.major = major;
    }
    
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {  // GPA应在0.0到4.0之间
            this.gpa = gpa;
        }
    }
    
    // 其他方法
    public void study(String subject) {
        System.out.println(name + " is studying " + subject);
    }
    
    public void takeExam(String subject) {
        System.out.println(name + " is taking an exam in " + subject);
    }
    
    public boolean isHonorStudent() {
        return gpa >= 3.5;
    }
    
    public int getStudyYears() {
        // 假设年龄减去18为学习年数（简化模型）
        return Math.max(0, age - 18);
    }
    
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }
    
    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生实例
        Student student1 = new Student("Alice", 20, "S001", "Computer Science", 3.8);
        Student student2 = new Student("Bob", 19, "S002", "Mathematics", 3.2);
        
        // 测试方法
        System.out.println(student1.toString());
        System.out.println(student2.toString());
        
        student1.study("Java Programming");
        student1.takeExam("Data Structures");
        
        System.out.println("Is " + student1.getName() + " an honor student? " + student1.isHonorStudent());
        System.out.println("Is " + student2.getName() + " an honor student? " + student2.isHonorStudent());
        
        System.out.println(student1.getName() + " has been studying for " + student1.getStudyYears() + " years.");
    }
}