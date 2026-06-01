package servlet;

public class recipe {
	private String recipe_id;
	private String recipe_name;
	private String recipe_image;
	private String recipe_zairyo;
	private String user_id;
	
	public recipe(String recipe_id, String recipe_name, String recipe_image, String recipe_zairyo, String user_id) {
		this.recipe_id = recipe_id;
		this.recipe_name = recipe_name;
		this.recipe_image = recipe_image;
		this.recipe_zairyo = recipe_zairyo;
		this.user_id = user_id;
	}
	
	public String getemail() {return recipe_id;}
	public String getpass() {return recipe_name;}
	public String getname() {return recipe_image;}
	public String getphone() {return recipe_zairyo;}
	public String getgender() {return user_id;}
}
