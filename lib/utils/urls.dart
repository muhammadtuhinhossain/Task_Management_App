class Urls{
  static String _baseUrl='https://task-manager-api.ostad.live/api/v1';
  static String SingUpUrl= '$_baseUrl/registration';
  static String LoginUrl='$_baseUrl/login';
  static String AddTaskURL='$_baseUrl/createTask';
  static String TaskCountURL='$_baseUrl/taskStatusCount';
  static String TaskByStatusURL(String status)=>'$_baseUrl/listTaskByStatus/$status';
  static String DeleteTaskURL(String id)=>'$_baseUrl/deleteTask/$id';
  static String ChangeStatusURL(String id, String status)=> '$_baseUrl/updateTaskStatus/$id/$status';
  static String ProfileUpdateURL='$_baseUrl/profileUpdate';

  static String RecoverVerifyEmailURL(String email) => '$_baseUrl/RecoverVerifyEmail/$email';
  static String RecoverVerifyOtpURL(String email, String otp) => '$_baseUrl/RecoverVerifyOtp/$email/$otp';
  static String RecoverResetPasswordURL = '$_baseUrl/RecoverResetPassword';
}