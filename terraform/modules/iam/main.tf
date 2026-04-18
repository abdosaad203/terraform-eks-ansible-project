# create group
resource "aws_iam_group" "devops" {
  name = "devops"
}

# create users
resource "aws_iam_user" "users" {
  count = 2
  name  = "user${count.index + 1}"
}

# add users to group
resource "aws_iam_group_membership" "membership" {
  name  = "devops-membership"
  users = aws_iam_user.users[*].name
  group = aws_iam_group.devops.name
}

# create role
resource "aws_iam_role" "eks_role" {
  name = "eks-access-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action = "sts:AssumeRole",
      Effect = "Allow",
      Principal = {
        AWS = "*"
      }
    }]
  })
}
resource "aws_iam_instance_profile" "ec2_profile" {
  name = "eks-access-profile"
  role = aws_iam_role.eks_role.name
}
# create policy
resource "aws_iam_policy" "eks_policy" {
  name = "eks-access-policy"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Action = [
        "eks:*",
        "ec2:*"
      ],
      Resource = "*"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "eks_full_access" {
  role       = aws_iam_role.eks_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}
resource "aws_iam_role_policy_attachment" "eks_service_access" {
  role       = aws_iam_role.eks_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSServicePolicy"
}

# attach policy to group
resource "aws_iam_group_policy_attachment" "attach" {
  group      = aws_iam_group.devops.name
  policy_arn = aws_iam_policy.eks_policy.arn
}