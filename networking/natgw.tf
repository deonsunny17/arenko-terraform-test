resource "aws_nat_gateway" "nat-az-a" {
  subnet_id     = aws_subnet.public-1.id
  allocation_id = aws_eip.nat_a.id


  depends_on = [
    aws_internet_gateway.igw
  ]
}

resource "aws_eip" "nat_a" {
  domain = "vpc"
}


# Another NAT gateway in a different AZ for high availability
resource "aws_nat_gateway" "nat-az-b" {
  subnet_id     = aws_subnet.public-2.id
  allocation_id = aws_eip.nat_b.id
  depends_on = [
    aws_internet_gateway.igw
  ]
}
resource "aws_eip" "nat_b" {
  domain = "vpc"

}