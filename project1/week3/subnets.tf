resource "aws_subnet" "public" {

  count                   = length(var.public_subnet_cidrs)
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.public_subnet_cidrs[count.index]
  availability_zone       = local.azs[count.index % length(local.azs)]
  map_public_ip_on_launch = true
  tags = merge(var.common_tags, {
    Name = "${var.project_name}-public-${count.index + 1}", Tier = "public"
    }
  )
}

resource "aws_subnet" "private" {

  count                   = length(var.private_subnet_cidrs)
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.private_subnet_cidrs[count.index]
  availability_zone       = local.azs[count.index % length(local.azs)]
  map_public_ip_on_launch = false
  tags = merge(var.common_tags, {
    Name = "${var.project_name}-private-${count.index + 1}", Tier = "private"
    }
  )
}
