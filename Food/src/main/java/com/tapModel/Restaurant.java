package com.tapModel;

public class Restaurant {

	private int restaurantId;
	private String restaurantName;
	private String discption;
	private String address;
	private String rating;
	private String ETD;
	private String img;
	
	public Restaurant() {
		super();
	}
		


	public Restaurant(int restaurantId, String restaurantName, String discption, String address, String rating,
			String eTD, String img) {
		super();
		this.restaurantId = restaurantId;
		this.restaurantName = restaurantName;
		this.discption = discption;
		this.address = address;
		this.rating = rating;
		ETD = eTD;
		this.img = img;
	}



	public int getRestaurantId() {
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	public String getRestaurantName() {
		return restaurantName;
	}

	public void setRestaurantName(String restaurantName) {
		this.restaurantName = restaurantName;
	}

	public String getDiscption() {
		return discption;
	}

	public void setDiscption(String discption) {
		this.discption = discption;
	}

	public String getAddtess() {
		return address;
	}

	public void setAddtess(String address) {
		this.address = address;
	}

	public String getRating() {
		return rating;
	}

	public void setRating(String rating) {
		this.rating = rating;
	}

	public String getETD() {
		return ETD;
	}

	public void setETD(String eTD) {
		ETD = eTD;
	}

	@Override
	public String toString() {
		return "Restaurant [restaurantId=" + restaurantId + ", restaurantName=" + restaurantName + ", discption="
				+ discption + ", address=" + address + ", rating=" + rating + ", ETD=" + ETD + ", img=" + img + "]";
	}

	public String getImg() {
		return img;
	}

	public void setImg(String img) {
		this.img = img;
	}
	
	
}

