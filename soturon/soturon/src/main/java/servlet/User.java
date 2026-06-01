package servlet;

public class User {
	private String user_id;
	private String pass;
	private String name;
	private String phone;
	private String gender;
	
	public User(String user_id, String pass, String name, String phone, String gender) {
		this.user_id = user_id;
		this.pass = pass;
		this.name = name;
		this.phone = phone;
		this.gender = gender;
	}
	
	public String getuser_id() {return user_id;}
	public String getpass() {return pass;}
	public String getname() {return name;}
	public String getphone() {return phone;}
	public String getgender() {return gender;}
}
