output "vpi_id" {
  value = aws_vpc.my-vpc.id
}

output "vpc_arn" {
  value = aws_vpc.my-vpc.arn
}
output "inter_gw_id" {
  value = aws_internet_gateway.inter-gw.id
}