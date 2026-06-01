package model;

public class rireki {
	private int HISTORY_NO;
	private String USER_ID;
	private String REGISTERED_DATE;
	private int CATEGORY_NO;
	private int PRICE;
	private String NOTE;
	
	public rireki() {
	}
	
	public rireki(int HISTORY_NO, String USER_ID, String REGISTERED_DATE, int CATEGORY_NO, int PRICE, String NOTE) {
		this.HISTORY_NO = HISTORY_NO;
		this.USER_ID = USER_ID;
		this.REGISTERED_DATE = REGISTERED_DATE;
		this.CATEGORY_NO = CATEGORY_NO;
		this.PRICE = PRICE;
		this.NOTE = NOTE;
	}
	
	public int getHISTORY_NO() {
		return HISTORY_NO;
	}
	
	public void setHISTORY_NO(int HISTORY_NO) {
		this.HISTORY_NO = HISTORY_NO;
	}
	public String getUSER_ID() {
		return USER_ID;
	}
	
	public void setUSER_ID(String USER_ID) {
		this.USER_ID = USER_ID;
	}
	public String getREGISTERED_DATE() {
		return REGISTERED_DATE;
	}
	
	public void setREGISTERED_DATE(String REGISTERED_DATE) {
		this.REGISTERED_DATE = REGISTERED_DATE;
	}
	public int getCATEGORY_NO() {
		return CATEGORY_NO;
	}
	
	public void setCATEGORY_NO(int CATEGORY_NO) {
		this.CATEGORY_NO = CATEGORY_NO;
	}
	public int getPRICE() {
		return PRICE;
	}
	
	public void setPRICE(int PRICE) {
		this.PRICE = PRICE;
	}
	public String getNOTE() {
		return NOTE;
	}
	
	public void setNOTE(String NOTE) {
		this.NOTE = NOTE;
	}
	
}
