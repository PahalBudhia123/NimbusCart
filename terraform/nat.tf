resource "aws_nat_gateway" "main" {
  availability_mode = "regional"
  connectivity_type = "public"
  vpc_id            = aws_vpc.data.id

  availability_zone_address {
    allocation_ids    = ["eipalloc-04a688d8a036f11b1"]
    availability_zone = "ap-southeast-2a"
  }

  tags = {
    Name = "nimbus-shared-nat"
  }

  lifecycle {
    ignore_changes = [
      secondary_allocation_ids,
      secondary_private_ip_addresses
    ]
  }
}
