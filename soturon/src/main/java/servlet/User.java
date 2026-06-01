package servlet;

public class User {
	private String user_id;
	private String pass;
	private String name;
	
	public User(String user_id, String pass, String name) {
		this.user_id = user_id;
		this.pass = pass;
		this.name = name;
	}
	
	public String getuser_id() {return user_id;}
	public String getpass() {return pass;}
	public String getname() {return name;}
}
