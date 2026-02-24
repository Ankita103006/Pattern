<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>25 Patterns</title>
<style>
pre{
font-size:16px;
font-weight:bold;
}
</style>
</head>
<body>

<%
try{
int n = Integer.parseInt(request.getParameter("n1"));
String action = request.getParameter("click");

if(action != null){
%>

<h2>Output:</h2>
<pre>
<%
switch(action){

// 1 Simple Numbers
case "Pattern1":
for(int i=1;i<=n;i++)
out.print(i+"\n");
break;

// 2 Even
case "Pattern2":
for(int i=1;i<=n;i++)
if(i%2==0)
out.print(i+"\n");
break;

// 3 Odd
case "Pattern3":
for(int i=1;i<=n;i++)
if(i%2!=0)
out.print(i+"\n");
break;

// 4 Left Triangle
case "Pattern4":
for(int i=1;i<=n;i++){
for(int j=1;j<=i;j++)
out.print("* ");
out.print("\n");
}
break;

// 5 Right Triangle
case "Pattern5":
for(int i=1;i<=n;i++){
for(int s=1;s<=n-i;s++)
out.print("  ");
for(int j=1;j<=i;j++)
out.print("* ");
out.print("\n");
}
break;

// 6 Pyramid
case "Pattern6":
for(int i=1;i<=n;i++){
for(int s=1;s<=n-i;s++)
out.print(" ");
for(int j=1;j<=2*i-1;j++)
out.print("*");
out.print("\n");
}
break;

// 7 Reverse Pyramid
case "Pattern7":
for(int i=n;i>=1;i--){
for(int s=1;s<=n-i;s++)
out.print(" ");
for(int j=1;j<=2*i-1;j++)
out.print("*");
out.print("\n");
}
break;

// 8 Diamond
case "Pattern8":
for(int i=1;i<=n;i++){
for(int s=1;s<=n-i;s++)
out.print(" ");
for(int j=1;j<=2*i-1;j++)
out.print("*");
out.print("\n");
}
for(int i=n-1;i>=1;i--){
for(int s=1;s<=n-i;s++)
out.print(" ");
for(int j=1;j<=2*i-1;j++)
out.print("*");
out.print("\n");
}
break;

// 9 Floyd Triangle
case "Pattern9":
int num=1;
for(int i=1;i<=n;i++){
for(int j=1;j<=i;j++){
out.print(num+" ");
num++;
}
out.print("\n");
}
break;

// 10 Inverted Left
case "Pattern10":
for(int i=n;i>=1;i--){
for(int j=1;j<=i;j++)
out.print("* ");
out.print("\n");
}
break;

// 11 Number Triangle
case "Pattern11":
for(int i=1;i<=n;i++){
for(int j=1;j<=i;j++)
out.print(j+" ");
out.print("\n");
}
break;

// 12 Reverse Number Triangle
case "Pattern12":
for(int i=n;i>=1;i--){
for(int j=1;j<=i;j++)
out.print(j+" ");
out.print("\n");
}
break;

// 13 Same Number
case "Pattern13":
for(int i=1;i<=n;i++){
for(int j=1;j<=i;j++)
out.print(i+" ");
out.print("\n");
}
break;

// 14 Alphabet Triangle
case "Pattern14":
for(int i=1;i<=n;i++){
char ch='A';
for(int j=1;j<=i;j++){
out.print(ch+" ");
ch++;
}
out.print("\n");
}
break;

// 15 Reverse Alphabet
case "Pattern15":
for(int i=n;i>=1;i--){
char ch='A';
for(int j=1;j<=i;j++){
out.print(ch+" ");
ch++;
}
out.print("\n");
}
break;

// 16 Square
case "Pattern16":
for(int i=1;i<=n;i++){
for(int j=1;j<=n;j++)
out.print("* ");
out.print("\n");
}
break;

// 17 Hollow Square
case "Pattern17":
for(int i=1;i<=n;i++){
for(int j=1;j<=n;j++){
if(i==1||i==n||j==1||j==n)
out.print("* ");
else
out.print("  ");
}
out.print("\n");
}
break;

// 18 Number Pyramid
case "Pattern18":
for(int i=1;i<=n;i++){
for(int s=1;s<=n-i;s++)
out.print(" ");
for(int j=1;j<=i;j++)
out.print(j);
for(int j=i-1;j>=1;j--)
out.print(j);
out.print("\n");
}
break;

// 19 Reverse Number Pyramid
case "Pattern19":
for(int i=n;i>=1;i--){
for(int s=1;s<=n-i;s++)
out.print(" ");
for(int j=1;j<=i;j++)
out.print(j);
for(int j=i-1;j>=1;j--)
out.print(j);
out.print("\n");
}
break;

// 20 0-1 Triangle
case "Pattern20":
for(int i=1;i<=n;i++){
for(int j=1;j<=i;j++){
if((i+j)%2==0)
out.print("1 ");
else
out.print("0 ");
}
out.print("\n");
}
break;

// 21 Hollow Pyramid
case "Pattern21":
for(int i=1;i<=n;i++){
for(int s=1;s<=n-i;s++)
out.print(" ");
for(int j=1;j<=2*i-1;j++){
if(j==1||j==2*i-1||i==n)
out.print("*");
else
out.print(" ");
}
out.print("\n");
}
break;

// 22 X Pattern
case "Pattern22":
for(int i=1;i<=n;i++){
for(int j=1;j<=n;j++){
if(j==i||j==n-i+1)
out.print("*");
else
out.print(" ");
}
out.print("\n");
}
break;

// 23 Right Pascal
case "Pattern23":
for(int i=1;i<=n;i++){
for(int j=1;j<=i;j++)
out.print("* ");
out.print("\n");
}
for(int i=n-1;i>=1;i--){
for(int j=1;j<=i;j++)
out.print("* ");
out.print("\n");
}
break;

// 24 Butterfly
case "Pattern24":
for(int i=1;i<=n;i++){
for(int j=1;j<=i;j++)
out.print("*");
for(int s=1;s<=2*(n-i);s++)
out.print(" ");
for(int j=1;j<=i;j++)
out.print("*");
out.print("\n");
}
for(int i=n;i>=1;i--){
for(int j=1;j<=i;j++)
out.print("*");
for(int s=1;s<=2*(n-i);s++)
out.print(" ");
for(int j=1;j<=i;j++)
out.print("*");
out.print("\n");
}
break;

// 25 Reverse Number Line
case "Pattern25":
for(int i=n;i>=1;i--)
out.print(i+"\n");
break;

}
%>
</pre>

<%
}
}
catch(Exception e){
out.print("Enter valid number");
}
%>

</body>
</html>