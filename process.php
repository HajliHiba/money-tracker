<?php
$fullname = $_POST['name'];
$description = $_POST['description'];
// var_dump($_POST);
$host = "";
$user = "root";
$password = "";
$databse = "money_tracker";

$conn = mysqli_connect($host,$user,$password,$databse);

if($conn)
    echo "connected";

$sql = 'INSERT INTO categories(name,description) VALUES(?,?)';
$stmt = mysqli_prepare($conn , $sql);
$stmt -> bind_param("ss",$fullname,$description);
try {

    $reslut = mysqli_stmt_execute($stmt);
}
catch(e){
    echo e;
}
if($reslut)
    echo "added";
$select = 'SELECT * FROM categories';
$test = mysqli_query($conn,$select);

while($rida = mysqli_fetch_assoc($test)){
    
    
    // var_dump($rida[1]);
    ?> 
<h3><?=$rida['name'];?></h3>
<h3><?=$rida['description'];?></h3>
<?php
};
?>