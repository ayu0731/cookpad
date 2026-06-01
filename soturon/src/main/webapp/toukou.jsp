<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>レシピ投稿フォーム</title>

<style>
body {
  font-family: 'Segoe UI', 'ヒラギノ角ゴ ProN W3', sans-serif;
  background-color: #fff8f0;
  color: #333;
  margin: 0;
  padding: 30px;
}


form {
  background: #fff;
  max-width: 600px;
  margin: 0 auto;
  padding: 30px 40px;
  border-radius: 15px;
  box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}


h1 {
  text-align: center;
  color: #f67280;
  margin-bottom: 30px;
}


input[type="text"],
textarea,
select {
  width: 100%;
  padding: 10px 12px;
  margin-bottom: 15px;
  border: 1px solid #ddd;
  border-radius: 8px;
  font-size: 1rem;
  box-sizing: border-box;
  transition: border-color 0.2s;
}

input[type="text"]:focus,
textarea:focus,
select:focus {
  border-color: #f67280;
  outline: none;
}


#add-btn {
  background-color: #f8b195;
  color: white;
  border: none;
  padding: 8px 16px;
  border-radius: 8px;
  cursor: pointer;
  font-size: 0.95rem;
  margin-bottom: 20px;
  transition: background-color 0.2s;
}
#add-btn:hover {
  background-color: #f67280;
}


.input-group button {
  background-color: #999;
  color: white;
  border: none;
  padding: 5px 10px;
  border-radius: 6px;
  margin-left: 10px;
  cursor: pointer;
  transition: background-color 0.2s;
}
.input-group button:hover {
  background-color: #666;
}


input[type="file"] {
  margin-bottom: 15px;
}


input[type="checkbox"] {
  margin-right: 6px;
}


input[type="submit"] {
  width: 100%;
  background-color: #f67280;
  color: white;
  border: none;
  padding: 12px;
  border-radius: 10px;
  font-size: 1.1rem;
  cursor: pointer;
  transition: background-color 0.2s;
}
input[type="submit"]:hover {
  background-color: #f45b69;
}


.input-group {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 10px;
}
.input-group input[type="text"] {
  flex: 1;
}


textarea {
  height: 120px;
  resize: vertical;
}


select {
  background-color: #fff;
}


.checkbox-group {
  margin-bottom: 15px;
  font-size: 0.95rem;
}
</style>
</head>

<body>
<h1>レシピ投稿フォーム</h1>
<form action="toukou_kakunin" method="post" enctype="multipart/form-data">

  <input type="text" name="recipeName" placeholder="レシピ名" required><br>
  <input type="file" name="photo" accept="image/*" required><br>

  <div id="form-container">
    <div class="input-group">
      <input type="text" name="ingredient[]" placeholder="材料" required>
      <input type="text" name="amount[]" placeholder="量" required>
    </div>
  </div>

  <button type="button" id="add-btn">＋ 材料追加</button><br><br>

  <select name="genre" required>
    <option value="">ジャンルを選択</option>
    <option value="mabo">麻婆豆腐</option>
    <option value="hoi">回鍋肉</option>
    <option value="tin">青椒肉絲</option>
    <option value="tya">炒飯</option>
    <option value="other">その他</option>
  </select><br>

  <div class="checkbox-group">
    <label><input type="checkbox" name="tag" value="かんたん">かんたん</label>
    <label><input type="checkbox" name="tag" value="健康">健康</label>
    <label><input type="checkbox" name="tag" value="コスパ最強">コスパ最強</label>
  </div>

  <textarea name="step" placeholder="手順を入力してください" required></textarea><br>

  <input type="submit" value="確認画面へ">
</form>

<script>
const container = document.getElementById('form-container');
const addBtn = document.getElementById('add-btn');

addBtn.addEventListener('click', () => {
  const div = document.createElement('div');
  div.className = 'input-group';

  const ingredientInput = document.createElement('input');
  ingredientInput.type = 'text';
  ingredientInput.name = 'ingredient[]';
  ingredientInput.placeholder = '材料';
  ingredientInput.required = true;

  const amountInput = document.createElement('input');
  amountInput.type = 'text';
  amountInput.name = 'amount[]';
  amountInput.placeholder = '量';
  amountInput.required = true;

  const delBtn = document.createElement('button');
  delBtn.type = 'button';
  delBtn.textContent = '削除';
  delBtn.onclick = () => container.removeChild(div);

  div.appendChild(ingredientInput);
  div.appendChild(amountInput);
  div.appendChild(delBtn);

  container.appendChild(div);
});
</script>
</body>
</html>
