package servlet;

public class User_States {
	private String user_id;
	private String favorite_recipe;
	private String favorite_user;
	private String good;
	private String posts;
	
	
	public User_States(String user_id, String favorite_recipe, String favorite_user, String good, String posts) {
		this.user_id = user_id;
		this.favorite_recipe = favorite_recipe;
		this.favorite_user = favorite_user;
		this.good = good;
		this.posts = posts;
	}
	
	public String getuser_id() {return user_id;}
	public String getfavorite_recipe() {return favorite_recipe;}
	public String getfavorite_user() {return favorite_user;}
	public String getgood() {return good;}
	public String getposts() {return posts;}
}