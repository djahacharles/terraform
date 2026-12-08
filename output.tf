// Out put
output "vpc-id" {
  value = aws_vpc.vpc1.id
}

output "pub-sub1-id" {
  value = aws_subnet.sub1.id
}
output "nat-gw" {
  value = aws_nat_gateway.nat1-gw.id
}

output "vpc-arn" {
  value = aws_vpc.vpc1.arn
}