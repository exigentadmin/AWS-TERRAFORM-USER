resource "aws_iam_role" "this" {
  name = "terraform_user"
  description           = "Role for terraform to create resources."

  assume_role_policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::433162890764:user/terraform-user"
      },
      "Action": "sts:AssumeRole",
      "Condition": {}
    }
  ]
}
EOF
}

resource "aws_iam_role_policy_attachment" "this" {
  role       = aws_iam_role.this.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

resource "aws_iam_user" "this" {
  name = "terraform-user"

  tags = {
    tag-key = "tag-value"
  }
}