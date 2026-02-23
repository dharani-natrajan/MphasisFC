<!DOCTYPE html>
<html>
<head><title>Confirm Payment</title></head>
<body>

<h2>Confirm Payment</h2>

<form action="SubmitOrderServlet" method="post">
Employee Name:<br>
<input type="text" name="emp" required><br><br>

UPI Reference No (optional):<br>
<input type="text" name="ref"><br><br>

<button type="submit">Confirm Order</button>
</form>

<p style="color:orange">
Order will be confirmed after admin verification.
</p>

</body>
</html>
