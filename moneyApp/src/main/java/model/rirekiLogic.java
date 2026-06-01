package model;

import java.util.List;

import dao.rirekiDAO;

public class rirekiLogic {
	public List<rireki> execute() {
		rirekiDAO dao = new rirekiDAO();
		return dao.findAll();
	}
}
