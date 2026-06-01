<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>投稿フォーム</title>
</head>
<body>
<h1>レシピ投稿フォーム</h1>
<form action="toukou_kakunin" method="post" enctype="multipart/form-data">
  <input type="text" name="recipeName" placeholder="レシピ名" required><br>
  <input type="file" name="photo" accept="image/*" required><br>

  <div id="form-container">
    <div class="input-group">
      <input type="text" name="ingredient[]" placeholder="材料" required>
      <input type="text" name="amount[]" placeholder="量" required><br>
    </div>
  </div>

  <button type="button" id="add-btn">材料追加</button><br><br>

  <select name="genre" required>
    <option value="">ジャンルを選択</option>
    <option value="mabo">麻婆豆腐</option>
    <option value="hoi">回鍋肉</option>
    <option value="tin">青椒肉絲</option>
    <option value="tya">炒飯</option>
    <option value="other">その他</option>
  </select><br>

  <input type="checkbox" name="tag" value="かんたん">かんたん
  <input type="checkbox" name="tag" value="健康">健康
  <input type="checkbox" name="tag" value="コスパ最強">コスパ最強<br>

  <textarea name="step" placeholder="手順" required></textarea><br>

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
  div.appendChild(document.createElement('br'));

  container.appendChild(div);
});
</script>
</body>
</html>
