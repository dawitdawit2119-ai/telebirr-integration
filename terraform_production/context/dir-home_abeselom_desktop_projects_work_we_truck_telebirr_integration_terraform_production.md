# Source Code Context

Generated on: 2025-10-27T11:15:50Z

## Repository Overview
- Total Files: 9
- Total Size: 100553 bytes

## Directory Structure
```
.terraform/
  providers/
    registry.terraform.io/
      hashicorp/
        aws/
          6.18.0/
            linux_amd64/
              LICENSE.txt
              terraform-provider-aws_v6.18.0_x5
.terraform.lock.hcl
context/
  images/
main.tf
outputs.tf
prod-support.pem
terraform.tfstate
terraform.tfstate.backup
user-data.sh
variables.tf

```

## File Contents


### File: .terraform/providers/registry.terraform.io/hashicorp/aws/6.18.0/linux_amd64/LICENSE.txt

```
Copyright (c) 2017 HashiCorp, Inc.

Mozilla Public License Version 2.0
==================================

1. Definitions
--------------

1.1. "Contributor"
    means each individual or legal entity that creates, contributes to
    the creation of, or owns Covered Software.

1.2. "Contributor Version"
    means the combination of the Contributions of others (if any) used
    by a Contributor and that particular Contributor's Contribution.

1.3. "Contribution"
    means Covered Software of a particular Contributor.

1.4. "Covered Software"
    means Source Code Form to which the initial Contributor has attached
    the notice in Exhibit A, the Executable Form of such Source Code
    Form, and Modifications of such Source Code Form, in each case
    including portions thereof.

1.5. "Incompatible With Secondary Licenses"
    means

    (a) that the initial Contributor has attached the notice described
        in Exhibit B to the Covered Software; or

    (b) that the Covered Software was made available under the terms of
        version 1.1 or earlier of the License, but not also under the
        terms of a Secondary License.

1.6. "Executable Form"
    means any form of the work other than Source Code Form.

1.7. "Larger Work"
    means a work that combines Covered Software with other material, in
    a separate file or files, that is not Covered Software.

1.8. "License"
    means this document.

1.9. "Licensable"
    means having the right to grant, to the maximum extent possible,
    whether at the time of the initial grant or subsequently, any and
    all of the rights conveyed by this License.

1.10. "Modifications"
    means any of the following:

    (a) any file in Source Code Form that results from an addition to,
        deletion from, or modification of the contents of Covered
        Software; or

    (b) any new file in Source Code Form that contains any Covered
        Software.

1.11. "Patent Claims" of a Contributor
    means any patent claim(s), including without limitation, method,
    process, and apparatus claims, in any patent Licensable by such
    Contributor that would be infringed, but for the grant of the
    License, by the making, using, selling, offering for sale, having
    made, import, or transfer of either its Contributions or its
    Contributor Version.

1.12. "Secondary License"
    means either the GNU General Public License, Version 2.0, the GNU
    Lesser General Public License, Version 2.1, the GNU Affero General
    Public License, Version 3.0, or any later versions of those
    licenses.

1.13. "Source Code Form"
    means the form of the work preferred for making modifications.

1.14. "You" (or "Your")
    means an individual or a legal entity exercising rights under this
    License. For legal entities, "You" includes any entity that
    controls, is controlled by, or is under common control with You. For
    purposes of this definition, "control" means (a) the power, direct
    or indirect, to cause the direction or management of such entity,
    whether by contract or otherwise, or (b) ownership of more than
    fifty percent (50%) of the outstanding shares or beneficial
    ownership of such entity.

2. License Grants and Conditions
--------------------------------

2.1. Grants

Each Contributor hereby grants You a world-wide, royalty-free,
non-exclusive license:

(a) under intellectual property rights (other than patent or trademark)
    Licensable by such Contributor to use, reproduce, make available,
    modify, display, perform, distribute, and otherwise exploit its
    Contributions, either on an unmodified basis, with Modifications, or
    as part of a Larger Work; and

(b) under Patent Claims of such Contributor to make, use, sell, offer
    for sale, have made, import, and otherwise transfer either its
    Contributions or its Contributor Version.

2.2. Effective Date

The licenses granted in Section 2.1 with respect to any Contribution
become effective for each Contribution on the date the Contributor first
distributes such Contribution.

2.3. Limitations on Grant Scope

The licenses granted in this Section 2 are the only rights granted under
this License. No additional rights or licenses will be implied from the
distribution or licensing of Covered Software under this License.
Notwithstanding Section 2.1(b) above, no patent license is granted by a
Contributor:

(a) for any code that a Contributor has removed from Covered Software;
    or

(b) for infringements caused by: (i) Your and any other third party's
    modifications of Covered Software, or (ii) the combination of its
    Contributions with other software (except as part of its Contributor
    Version); or

(c) under Patent Claims infringed by Covered Software in the absence of
    its Contributions.

This License does not grant any rights in the trademarks, service marks,
or logos of any Contributor (except as may be necessary to comply with
the notice requirements in Section 3.4).

2.4. Subsequent Licenses

No Contributor makes additional grants as a result of Your choice to
distribute the Covered Software under a subsequent version of this
License (see Section 10.2) or under the terms of a Secondary License (if
permitted under the terms of Section 3.3).

2.5. Representation

Each Contributor represents that the Contributor believes its
Contributions are its original creation(s) or it has sufficient rights
to grant the rights to its Contributions conveyed by this License.

2.6. Fair Use

This License is not intended to limit any rights You have under
applicable copyright doctrines of fair use, fair dealing, or other
equivalents.

2.7. Conditions

Sections 3.1, 3.2, 3.3, and 3.4 are conditions of the licenses granted
in Section 2.1.

3. Responsibilities
-------------------

3.1. Distribution of Source Form

All distribution of Covered Software in Source Code Form, including any
Modifications that You create or to which You contribute, must be under
the terms of this License. You must inform recipients that the Source
Code Form of the Covered Software is governed by the terms of this
License, and how they can obtain a copy of this License. You may not
attempt to alter or restrict the recipients' rights in the Source Code
Form.

3.2. Distribution of Executable Form

If You distribute Covered Software in Executable Form then:

(a) such Covered Software must also be made available in Source Code
    Form, as described in Section 3.1, and You must inform recipients of
    the Executable Form how they can obtain a copy of such Source Code
    Form by reasonable means in a timely manner, at a charge no more
    than the cost of distribution to the recipient; and

(b) You may distribute such Executable Form under the terms of this
    License, or sublicense it under different terms, provided that the
    license for the Executable Form does not attempt to limit or alter
    the recipients' rights in the Source Code Form under this License.

3.3. Distribution of a Larger Work

You may create and distribute a Larger Work under terms of Your choice,
provided that You also comply with the requirements of this License for
the Covered Software. If the Larger Work is a combination of Covered
Software with a work governed by one or more Secondary Licenses, and the
Covered Software is not Incompatible With Secondary Licenses, this
License permits You to additionally distribute such Covered Software
under the terms of such Secondary License(s), so that the recipient of
the Larger Work may, at their option, further distribute the Covered
Software under the terms of either this License or such Secondary
License(s).

3.4. Notices

You may not remove or alter the substance of any license notices
(including copyright notices, patent notices, disclaimers of warranty,
or limitations of liability) contained within the Source Code Form of
the Covered Software, except that You may alter any license notices to
the extent required to remedy known factual inaccuracies.

3.5. Application of Additional Terms

You may choose to offer, and to charge a fee for, warranty, support,
indemnity or liability obligations to one or more recipients of Covered
Software. However, You may do so only on Your own behalf, and not on
behalf of any Contributor. You must make it absolutely clear that any
such warranty, support, indemnity, or liability obligation is offered by
You alone, and You hereby agree to indemnify every Contributor for any
liability incurred by such Contributor as a result of warranty, support,
indemnity or liability terms You offer. You may include additional
disclaimers of warranty and limitations of liability specific to any
jurisdiction.

4. Inability to Comply Due to Statute or Regulation
---------------------------------------------------

If it is impossible for You to comply with any of the terms of this
License with respect to some or all of the Covered Software due to
statute, judicial order, or regulation then You must: (a) comply with
the terms of this License to the maximum extent possible; and (b)
describe the limitations and the code they affect. Such description must
be placed in a text file included with all distributions of the Covered
Software under this License. Except to the extent prohibited by statute
or regulation, such description must be sufficiently detailed for a
recipient of ordinary skill to be able to understand it.

5. Termination
--------------

5.1. The rights granted under this License will terminate automatically
if You fail to comply with any of its terms. However, if You become
compliant, then the rights granted under this License from a particular
Contributor are reinstated (a) provisionally, unless and until such
Contributor explicitly and finally terminates Your grants, and (b) on an
ongoing basis, if such Contributor fails to notify You of the
non-compliance by some reasonable means prior to 60 days after You have
come back into compliance. Moreover, Your grants from a particular
Contributor are reinstated on an ongoing basis if such Contributor
notifies You of the non-compliance by some reasonable means, this is the
first time You have received notice of non-compliance with this License
from such Contributor, and You become compliant prior to 30 days after
Your receipt of the notice.

5.2. If You initiate litigation against any entity by asserting a patent
infringement claim (excluding declaratory judgment actions,
counter-claims, and cross-claims) alleging that a Contributor Version
directly or indirectly infringes any patent, then the rights granted to
You by any and all Contributors for the Covered Software under Section
2.1 of this License shall terminate.

5.3. In the event of termination under Sections 5.1 or 5.2 above, all
end user license agreements (excluding distributors and resellers) which
have been validly granted by You or Your distributors under this License
prior to termination shall survive termination.

************************************************************************
*                                                                      *
*  6. Disclaimer of Warranty                                           *
*  -------------------------                                           *
*                                                                      *
*  Covered Software is provided under this License on an "as is"       *
*  basis, without warranty of any kind, either expressed, implied, or  *
*  statutory, including, without limitation, warranties that the       *
*  Covered Software is free of defects, merchantable, fit for a        *
*  particular purpose or non-infringing. The entire risk as to the     *
*  quality and performance of the Covered Software is with You.        *
*  Should any Covered Software prove defective in any respect, You     *
*  (not any Contributor) assume the cost of any necessary servicing,   *
*  repair, or correction. This disclaimer of warranty constitutes an   *
*  essential part of this License. No use of any Covered Software is   *
*  authorized under this License except under this disclaimer.         *
*                                                                      *
************************************************************************

************************************************************************
*                                                                      *
*  7. Limitation of Liability                                          *
*  --------------------------                                          *
*                                                                      *
*  Under no circumstances and under no legal theory, whether tort      *
*  (including negligence), contract, or otherwise, shall any           *
*  Contributor, or anyone who distributes Covered Software as          *
*  permitted above, be liable to You for any direct, indirect,         *
*  special, incidental, or consequential damages of any character      *
*  including, without limitation, damages for lost profits, loss of    *
*  goodwill, work stoppage, computer failure or malfunction, or any    *
*  and all other commercial damages or losses, even if such party      *
*  shall have been informed of the possibility of such damages. This   *
*  limitation of liability shall not apply to liability for death or   *
*  personal injury resulting from such party's negligence to the       *
*  extent applicable law prohibits such limitation. Some               *
*  jurisdictions do not allow the exclusion or limitation of           *
*  incidental or consequential damages, so this exclusion and          *
*  limitation may not apply to You.                                    *
*                                                                      *
************************************************************************

8. Litigation
-------------

Any litigation relating to this License may be brought only in the
courts of a jurisdiction where the defendant maintains its principal
place of business and such litigation shall be governed by laws of that
jurisdiction, without reference to its conflict-of-law provisions.
Nothing in this Section shall prevent a party's ability to bring
cross-claims or counter-claims.

9. Miscellaneous
----------------

This License represents the complete agreement concerning the subject
matter hereof. If any provision of this License is held to be
unenforceable, such provision shall be reformed only to the extent
necessary to make it enforceable. Any law or regulation which provides
that the language of a contract shall be construed against the drafter
shall not be used to construe this License against a Contributor.

10. Versions of the License
---------------------------

10.1. New Versions

Mozilla Foundation is the license steward. Except as provided in Section
10.3, no one other than the license steward has the right to modify or
publish new versions of this License. Each version will be given a
distinguishing version number.

10.2. Effect of New Versions

You may distribute the Covered Software under the terms of the version
of the License under which You originally received the Covered Software,
or under the terms of any subsequent version published by the license
steward.

10.3. Modified Versions

If you create software not governed by this License, and you want to
create a new license for such software, you may create and use a
modified version of this License if you rename the license and remove
any references to the name of the license steward (except to note that
such modified license differs from this License).

10.4. Distributing Source Code Form that is Incompatible With Secondary
Licenses

If You choose to distribute Source Code Form that is Incompatible With
Secondary Licenses under the terms of this version of the License, the
notice described in Exhibit B of this License must be attached.

Exhibit A - Source Code Form License Notice
-------------------------------------------

  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at http://mozilla.org/MPL/2.0/.

If it is not possible or desirable to put the notice in a particular
file, then You may include the notice in a location (such as a LICENSE
file in a relevant directory) where a recipient would be likely to look
for such a notice.

You may add additional accurate notices of copyright ownership.

Exhibit B - "Incompatible With Secondary Licenses" Notice
---------------------------------------------------------

  This Source Code Form is "Incompatible With Secondary Licenses", as
  defined by the Mozilla Public License, v. 2.0.

```





### File: .terraform.lock.hcl

```
# This file is maintained automatically by "terraform init".
# Manual edits may be lost in future updates.

provider "registry.terraform.io/hashicorp/aws" {
  version = "6.18.0"
  hashes = [
    "h1:kYe4gKHOceVoJE3tShRYRdHRD3FTJPkIE5mRrejTrBI=",
    "zh:0f22732930b4f51e345a2273cd92bd419a33d07bb6add096be09771eb391ed0e",
    "zh:164582e9be87e6ac2765d414269439ee2bc6f5a831e0d57d204e88006bce6cf7",
    "zh:47b0b230d100a270f5cb5a4ed7b2b0b3caef66cfd407617da558318279a8bb1b",
    "zh:73ac86ba28ec32357abbfd60742b9cdebfda59f65161f64f8246de1eaca45f38",
    "zh:7c68d3a83da55bf63972d50c4c5a6759e0c44ed74aa7fb3d70dd7ef1850cab34",
    "zh:8b0873c78e62e7930f2d0f9f232cacb6e3b34e6e4ec41989d43c591529a3f9d7",
    "zh:8e8017c67317811339fed4a5fe2568b025bdd3aeaad4e16186fbb24393d09d2d",
    "zh:9b12af85486a96aedd8d7984b0ff811a4b42e3d88dad1a3fb4c0b580d04fa425",
    "zh:ae7cc2d08ab9c6ced8291a7521ab3783d4e55cf4e18a36c8a487c6dfd3fb064e",
    "zh:ce0ccfed27f03d7366ba4a199ded19f9cc47b8a8a47922263b29eb9d4b42ce66",
    "zh:d165703f775c3f38891a53451fc2c11c68bd26262506aeb5354d8a75cabdfc3d",
    "zh:dc57c8e2b1307bfc05bc4b525de00ada58ca14b7a1737c969413833f4db50fc6",
    "zh:df09c6125eb353e4fe5ba73c16c88617a1c4b41c7fca81bd257884966d942b54",
    "zh:df9c94ed15d88b921876c9cd52942693743d5b0b5b9650bae5498117a44aae4e",
    "zh:fbcb0c7a5aff9eb794093c94fd98989739f0e0d377a6e8a15b4910703c13e228",
  ]
}

```





### File: main.tf

```
provider "aws" {
  region = var.aws_region
}

provider "aws" {
  alias   = "route53"
  region  = var.aws_region
  profile = "prod-support"
}

data "aws_ssm_parameter" "ubuntu_ami" {
  count = var.ubuntu_ami_id == "" ? 1 : 0
  name  = "/aws/service/canonical/ubuntu/server/22.04/stable/current/amd64/hvm/ebs-gp2/ami-id"
}

data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_subnet" "default" {
  filter {
    name   = "default-for-az"
    values = ["true"]
  }

  filter {
    name   = "availability-zone"
    values = [data.aws_availability_zones.available.names[0]]
  }
}

locals {
  selected_subnet_id = var.subnet_id != "" ? var.subnet_id : data.aws_subnet.default.id
}

resource "aws_security_group" "telebirr_client_sg" {
  name        = "${var.project_name}-sg"
  description = "Security group for the Telebirr client EC2 instance."

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.ssh_location
  }

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = concat(var.ssh_location, ["196.188.120.3/32"])
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = concat(var.ssh_location, ["196.188.120.3/32"])
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_cloudwatch_log_group" "telebirr_client_lg" {
  name = "${var.project_name}-lg"
}

resource "aws_iam_role" "telebirr_client_role" {
  name = "${var.project_name}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_policy" "secrets_manager_policy" {
  name        = "${var.project_name}-secrets-manager-policy"
  description = "Policy to allow access to specific Secrets Manager secrets"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Action = "secretsmanager:GetSecretValue",
        Effect   = "Allow",
        Resource = [
          "arn:aws:secretsmanager:${var.aws_region}:${data.aws_caller_identity.current.account_id}:secret:${var.telebirr_secrets}-*",
          "arn:aws:secretsmanager:${var.aws_region}:${data.aws_caller_identity.current.account_id}:secret:${var.github_app_id_secret_name}-*",
          "arn:aws:secretsmanager:${var.aws_region}:${data.aws_caller_identity.current.account_id}:secret:${var.github_app_private_key_secret_name}-*"
        ]
      }
    ]
  })
}

data "aws_caller_identity" "current" {}

resource "aws_iam_role_policy_attachment" "secrets_manager_attachment" {
  role       = aws_iam_role.telebirr_client_role.name
  policy_arn = aws_iam_policy.secrets_manager_policy.arn
}

resource "aws_iam_role_policy" "telebirr_client_policy" {
  name = "${var.project_name}-policy"
  role = aws_iam_role.telebirr_client_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "logs:DescribeLogStreams"
        ]
        Effect   = "Allow"
        Resource = "${aws_cloudwatch_log_group.telebirr_client_lg.arn}:*"
      }
    ]
  })
}

# Allow EC2 role to assume a cross-account Route53 role (if provided)
resource "aws_iam_policy" "assume_route53_role_policy" {
  name  = "${var.project_name}-assume-route53-role"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = ["sts:AssumeRole"],
        Resource = var.route53_assume_role_arn
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "assume_route53_role_attachment" {
  role       = aws_iam_role.telebirr_client_role.name
  policy_arn = aws_iam_policy.assume_route53_role_policy.arn
}

# (Removed) Route53 DNS-01 IAM policy and attachment – cert issuance handled manually

resource "aws_iam_instance_profile" "telebirr_client_profile" {
  name = "${var.project_name}-profile"
  role = aws_iam_role.telebirr_client_role.name
}

resource "aws_network_interface" "telebirr_client_primary" {
  subnet_id       = local.selected_subnet_id
  security_groups = [aws_security_group.telebirr_client_sg.id]

  tags = {
    Name = "${var.project_name}-eni"
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_instance" "telebirr_client" {
  ami           = var.ubuntu_ami_id != "" ? var.ubuntu_ami_id : data.aws_ssm_parameter.ubuntu_ami[0].value
  instance_type = var.instance_type
  key_name      = var.key_name
  iam_instance_profile = aws_iam_instance_profile.telebirr_client_profile.name

  network_interface {
    network_interface_id = aws_network_interface.telebirr_client_primary.id
    device_index         = 0
    delete_on_termination = false
  }

  metadata_options {
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
  }

  user_data = templatefile("${path.module}/user-data.sh", {
    git_repository_url = var.git_repository_url,
    telebirr_secrets   = var.telebirr_secrets,
    github_app_id_secret_name = var.github_app_id_secret_name,
    github_app_private_key_secret_name = var.github_app_private_key_secret_name,
    domain_name        = var.domain_name,
    aws_region         = var.aws_region,
    cloudwatch_log_group  = aws_cloudwatch_log_group.telebirr_client_lg.name,
    cloudwatch_log_stream = var.cloudwatch_log_stream,
    hosted_zone_id        = var.hosted_zone_id,
    route53_assume_role_arn = var.route53_assume_role_arn,
    route53_external_id     = var.route53_external_id
  })

  tags = {
    Name = var.project_name
  }
}

resource "aws_eip" "telebirr_client_eip" {
  domain = "vpc"

  tags = {
    Name = "${var.project_name}-eip"
  }
}

resource "aws_eip_association" "telebirr_client_eip_assoc" {
  allocation_id        = aws_eip.telebirr_client_eip.id
  network_interface_id = aws_network_interface.telebirr_client_primary.id
}

resource "aws_route53_record" "telebirr_client_dns" {
  provider = aws.route53

  zone_id = var.hosted_zone_id
  name    = var.domain_name
  type    = "A"
  ttl     = 300
  records = [aws_eip.telebirr_client_eip.public_ip]
}

```





### File: outputs.tf

```

output "instance_public_ip" {
  description = "The public IP address of the EC2 instance."
  value       = aws_eip.telebirr_client_eip.public_ip
}

```





### File: prod-support.pem

```
-----BEGIN RSA PRIVATE KEY-----
MIIEpAIBAAKCAQEAz+0LSZUi1uLVeTnddqtk15CC0THxCxb+ZpYJh9FDERgX2Brc
sosV4W4hjp6jBgxeKpbDwt+W82O5Bz9RY4FzUfs33H8VD4te3Aabg/xb6Tja8xd9
g4FJiuzrk+oOnX4S43FZdTc8DsEbaboXc/AFlXAyS7Rlj5yiUbczFjz/LtIP3zKK
xaO+D5/ZNH/KW5U/NNh08qBPW2fn2jw0POeRVYhALsau0habL3ohtj6lORfrFQ/P
LWclDqmzLCclWetNJ2yF3Dob8Yx7eqT5G1rzEJPQcGeI2KYUOXp2ty+ziw1ew+Ws
Qgf+tpg1z/9zq55DALMRiZjgrReQkNEWPuKL6QIDAQABAoIBAQCLC2fK8zJzJQnA
oZOZ8g/jn737izw4QE4r6BXDf4sr+UKov33q39vn/q/uIeO+/bJTJLMQtFjLtlpb
oFobAsxNfIPkrg81b+wlkz2YS8Bi/CRe/8xtjp3Ri5IWPiU76L1U384E9sTw0O42
C733SAFT582alq58FTDvGGXPb0bu1VIe5+ctIKW1HlHa7ctrK84TLLM1FYpzrqan
cSuV/ViD6USSLlE+jDAXvlkX0opVJp9YyRJiAXujSeqzVC8N/fK8hAmvPM2DaXFf
9BrU5kRa/dSUn+KWyqV0C/6zN51SwRZDvz7zE89FPBFLq2MWMihG1DhFiTMF8YT1
TcVKB6xpAoGBAOzHD+Vc92ZE9HlJNcjUDfU6zdbuOBeGZj77Px9aYruqf+5TMNEq
F3P7blE0Duaiya3ubETS49xzozBy6eOOMsMb02YE6TK+0aXLrW5WBxHpXmliVXn2
gBVYONV/e2s2Bv+d4mmfQxErKsh2OGN3W9EEn73ue6ku+2lURWprUp2vAoGBAODO
XBy3hRWrdBZMyzaNCRYupL46MHLAc04/taX8t6mbFkoOmRT31rFTnx1y62aMlISs
z4S6W3uzWeOfiFCzoyHtdtu2bUKXhXnQuI6J1WiO8tx2SbftFnfTT4QV/Iw3pA6U
pkNVuuD90LbS6PwrxU+A8DnJ895xAroL5Sf6aa3nAoGBAMWSELyFR1aJwSkXIo7y
CreOmsV2P0258sUo5nHl/K61RUx7FCfkJG+95D5T3v8p5HmCkcsX4dRIlWnO6UTc
mZTeOhZNkLysJsleW9fOZtXWUdZDnClJu3SUCdB0MGq0SUCv4IXbw52m1Gsy4jh1
FyMg5Z4ZSgxQzK4GCGoVJXm3AoGAe8ThreXUXdPhvA1XrJcFs7LGfP0og2U1lpU4
+0QiEj0Sjn9vBL5W85Zoehw1QmaPtmQ2dIrtpzNdgBbrRBNC84D7+Yd8rDckA6dI
lSGJ32EkkQCHIb5kqmAq3TwFqWVQ674ns9bVZt4XNTD1mTC4F0eT+x0XKRbrO2cl
KVeTK20CgYBVllzmS4Owszc5Zhjj2qAj6jonwDs+sL5ueK6FCsoy4SjWSrodolsm
zOTu14WKq8TSJhBFZk6NoG0zpv/B3pGAI/5l7969blONAQSHyHYJzQbKoNnS6fII
zapjzSbdPtXVJnS6cENFArJVFnVwTTWV323IJkE5dmwx4H1QGN9ntw==
-----END RSA PRIVATE KEY-----

```





### File: terraform.tfstate

```
{
  "version": 4,
  "terraform_version": "1.13.4",
  "serial": 26,
  "lineage": "87c317c1-1833-25ca-21ed-277deed0683b",
  "outputs": {
    "instance_public_ip": {
      "value": "16.28.129.184",
      "type": "string"
    }
  },
  "resources": [
    {
      "mode": "data",
      "type": "aws_availability_zones",
      "name": "available",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "all_availability_zones": null,
            "exclude_names": null,
            "exclude_zone_ids": null,
            "filter": null,
            "group_names": [
              "af-south-1-zg-1"
            ],
            "id": "af-south-1",
            "names": [
              "af-south-1a",
              "af-south-1b",
              "af-south-1c"
            ],
            "region": "af-south-1",
            "state": "available",
            "timeouts": null,
            "zone_ids": [
              "afs1-az1",
              "afs1-az2",
              "afs1-az3"
            ]
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0
        }
      ]
    },
    {
      "mode": "data",
      "type": "aws_caller_identity",
      "name": "current",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "account_id": "707843606181",
            "arn": "arn:aws:iam::707843606181:user/prod-support",
            "id": "707843606181",
            "user_id": "AIDA2JTWEI2SZEQ7QU6RH"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0
        }
      ]
    },
    {
      "mode": "data",
      "type": "aws_ssm_parameter",
      "name": "ubuntu_ami",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "index_key": 0,
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:ssm:af-south-1::parameter/aws/service/canonical/ubuntu/server/22.04/stable/current/amd64/hvm/ebs-gp2/ami-id",
            "id": "/aws/service/canonical/ubuntu/server/22.04/stable/current/amd64/hvm/ebs-gp2/ami-id",
            "insecure_value": "ami-08037f7166e3544b4",
            "name": "/aws/service/canonical/ubuntu/server/22.04/stable/current/amd64/hvm/ebs-gp2/ami-id",
            "region": "af-south-1",
            "type": "String",
            "value": "ami-08037f7166e3544b4",
            "version": 62,
            "with_decryption": true
          },
          "sensitive_attributes": [
            [
              {
                "type": "get_attr",
                "value": "value"
              }
            ]
          ],
          "identity_schema_version": 0
        }
      ]
    },
    {
      "mode": "data",
      "type": "aws_subnet",
      "name": "default",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:ec2:af-south-1:707843606181:subnet/subnet-0fc6d3c978a33271b",
            "assign_ipv6_address_on_creation": false,
            "availability_zone": "af-south-1a",
            "availability_zone_id": "afs1-az1",
            "available_ip_address_count": 4089,
            "cidr_block": "172.31.0.0/20",
            "customer_owned_ipv4_pool": "",
            "default_for_az": true,
            "enable_dns64": false,
            "enable_lni_at_device_index": 0,
            "enable_resource_name_dns_a_record_on_launch": false,
            "enable_resource_name_dns_aaaa_record_on_launch": false,
            "filter": [
              {
                "name": "availability-zone",
                "values": [
                  "af-south-1a"
                ]
              },
              {
                "name": "default-for-az",
                "values": [
                  "true"
                ]
              }
            ],
            "id": "subnet-0fc6d3c978a33271b",
            "ipv6_cidr_block": "",
            "ipv6_cidr_block_association_id": "",
            "ipv6_native": false,
            "map_customer_owned_ip_on_launch": false,
            "map_public_ip_on_launch": true,
            "outpost_arn": "",
            "owner_id": "707843606181",
            "private_dns_hostname_type_on_launch": "ip-name",
            "region": "af-south-1",
            "state": "available",
            "tags": {},
            "timeouts": null,
            "vpc_id": "vpc-0519df9965bf1f0d1"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_cloudwatch_log_group",
      "name": "telebirr_client_lg",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:logs:af-south-1:707843606181:log-group:telebirr-client-lg",
            "id": "telebirr-client-lg",
            "kms_key_id": "",
            "log_group_class": "STANDARD",
            "name": "telebirr-client-lg",
            "name_prefix": "",
            "region": "af-south-1",
            "retention_in_days": 0,
            "skip_destroy": false,
            "tags": {},
            "tags_all": {}
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "name": "telebirr-client-lg",
            "region": "af-south-1"
          },
          "private": "bnVsbA=="
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_eip",
      "name": "telebirr_client_eip",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "address": null,
            "allocation_id": "eipalloc-0a21b6c13434d8d5e",
            "arn": "arn:aws:ec2:af-south-1:707843606181:elastic-ip/eipalloc-0a21b6c13434d8d5e",
            "associate_with_private_ip": null,
            "association_id": "eipassoc-01bbd10a07a158fd5",
            "carrier_ip": "",
            "customer_owned_ip": "",
            "customer_owned_ipv4_pool": "",
            "domain": "vpc",
            "id": "eipalloc-0a21b6c13434d8d5e",
            "instance": "i-0f7dba81ba9ca0f2c",
            "ipam_pool_id": null,
            "network_border_group": "af-south-1",
            "network_interface": "eni-01def3a727fe80ad4",
            "private_dns": "ip-172-31-9-124.af-south-1.compute.internal",
            "private_ip": "172.31.9.124",
            "ptr_record": "",
            "public_dns": "ec2-16-28-129-184.af-south-1.compute.amazonaws.com",
            "public_ip": "16.28.129.184",
            "public_ipv4_pool": "amazon",
            "region": "af-south-1",
            "tags": {
              "Name": "telebirr-client-eip"
            },
            "tags_all": {
              "Name": "telebirr-client-eip"
            },
            "timeouts": null
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "private": "eyJlMmJmYjczMC1lY2FhLTExZTYtOGY4OC0zNDM2M2JjN2M0YzAiOnsiZGVsZXRlIjoxODAwMDAwMDAwMDAsInJlYWQiOjkwMDAwMDAwMDAwMCwidXBkYXRlIjozMDAwMDAwMDAwMDB9fQ=="
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_eip_association",
      "name": "telebirr_client_eip_assoc",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "allocation_id": "eipalloc-0a21b6c13434d8d5e",
            "allow_reassociation": null,
            "id": "eipassoc-01bbd10a07a158fd5",
            "instance_id": "i-0f7dba81ba9ca0f2c",
            "network_interface_id": "eni-01def3a727fe80ad4",
            "private_ip_address": "172.31.9.124",
            "public_ip": "16.28.129.184",
            "region": "af-south-1"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "private": "bnVsbA==",
          "dependencies": [
            "aws_eip.telebirr_client_eip",
            "aws_network_interface.telebirr_client_primary",
            "aws_security_group.telebirr_client_sg",
            "data.aws_availability_zones.available",
            "data.aws_subnet.default"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_instance_profile",
      "name": "telebirr_client_profile",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:iam::707843606181:instance-profile/telebirr-client-profile",
            "create_date": "2025-10-27T08:42:53Z",
            "id": "telebirr-client-profile",
            "name": "telebirr-client-profile",
            "name_prefix": "",
            "path": "/",
            "role": "telebirr-client-role",
            "tags": {},
            "tags_all": {},
            "unique_id": "AIPA2JTWEI2SSHUWDFY7K"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "private": "bnVsbA==",
          "dependencies": [
            "aws_iam_role.telebirr_client_role"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_policy",
      "name": "assume_route53_role_policy",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role",
            "attachment_count": 1,
            "description": "",
            "id": "arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role",
            "name": "telebirr-client-assume-route53-role",
            "name_prefix": "",
            "path": "/",
            "policy": "{\"Statement\":[{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:iam::047719638913:role/Assume_ManagedRoute53\"}],\"Version\":\"2012-10-17\"}",
            "policy_id": "ANPA2JTWEI2S2VQ5MDPEO",
            "tags": {},
            "tags_all": {}
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "arn": "arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role"
          },
          "private": "bnVsbA=="
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_policy",
      "name": "secrets_manager_policy",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy",
            "attachment_count": 1,
            "description": "Policy to allow access to specific Secrets Manager secrets",
            "id": "arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy",
            "name": "telebirr-client-secrets-manager-policy",
            "name_prefix": "",
            "path": "/",
            "policy": "{\"Statement\":[{\"Action\":\"secretsmanager:GetSecretValue\",\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:secretsmanager:af-south-1:707843606181:secret:backend-*\",\"arn:aws:secretsmanager:af-south-1:707843606181:secret:github-app-id-*\",\"arn:aws:secretsmanager:af-south-1:707843606181:secret:github-app-private-key-*\"]}],\"Version\":\"2012-10-17\"}",
            "policy_id": "ANPA2JTWEI2SZMVPO7UGW",
            "tags": {},
            "tags_all": {}
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "arn": "arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy"
          },
          "private": "bnVsbA==",
          "dependencies": [
            "data.aws_caller_identity.current"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_role",
      "name": "telebirr_client_role",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:iam::707843606181:role/telebirr-client-role",
            "assume_role_policy": "{\"Statement\":[{\"Action\":\"sts:AssumeRole\",\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"ec2.amazonaws.com\"}}],\"Version\":\"2012-10-17\"}",
            "create_date": "2025-10-27T08:42:52Z",
            "description": "",
            "force_detach_policies": false,
            "id": "telebirr-client-role",
            "inline_policy": [
              {
                "name": "telebirr-client-policy",
                "policy": "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:CreateLogStream\",\"logs:PutLogEvents\",\"logs:DescribeLogStreams\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:af-south-1:707843606181:log-group:telebirr-client-lg:*\"}]}"
              }
            ],
            "managed_policy_arns": [
              "arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role",
              "arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy"
            ],
            "max_session_duration": 3600,
            "name": "telebirr-client-role",
            "name_prefix": "",
            "path": "/",
            "permissions_boundary": "",
            "tags": {},
            "tags_all": {},
            "unique_id": "AROA2JTWEI2SQ65NM4P2U"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "name": "telebirr-client-role"
          },
          "private": "bnVsbA=="
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_role_policy",
      "name": "telebirr_client_policy",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "id": "telebirr-client-role:telebirr-client-policy",
            "name": "telebirr-client-policy",
            "name_prefix": "",
            "policy": "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:CreateLogStream\",\"logs:PutLogEvents\",\"logs:DescribeLogStreams\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:af-south-1:707843606181:log-group:telebirr-client-lg:*\"}]}",
            "role": "telebirr-client-role"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "name": "telebirr-client-policy",
            "role": "telebirr-client-role"
          },
          "private": "bnVsbA==",
          "dependencies": [
            "aws_cloudwatch_log_group.telebirr_client_lg",
            "aws_iam_role.telebirr_client_role"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_role_policy_attachment",
      "name": "assume_route53_role_attachment",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "id": "telebirr-client-role/arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role",
            "policy_arn": "arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role",
            "role": "telebirr-client-role"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "policy_arn": "arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role",
            "role": "telebirr-client-role"
          },
          "private": "bnVsbA==",
          "dependencies": [
            "aws_iam_policy.assume_route53_role_policy",
            "aws_iam_role.telebirr_client_role"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_role_policy_attachment",
      "name": "secrets_manager_attachment",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "id": "telebirr-client-role/arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy",
            "policy_arn": "arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy",
            "role": "telebirr-client-role"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "policy_arn": "arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy",
            "role": "telebirr-client-role"
          },
          "private": "bnVsbA==",
          "dependencies": [
            "aws_iam_policy.secrets_manager_policy",
            "aws_iam_role.telebirr_client_role",
            "data.aws_caller_identity.current"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_instance",
      "name": "telebirr_client",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 2,
          "attributes": {
            "ami": "ami-08037f7166e3544b4",
            "arn": "arn:aws:ec2:af-south-1:707843606181:instance/i-0f7dba81ba9ca0f2c",
            "associate_public_ip_address": true,
            "availability_zone": "af-south-1a",
            "capacity_reservation_specification": [
              {
                "capacity_reservation_preference": "open",
                "capacity_reservation_target": []
              }
            ],
            "cpu_options": [
              {
                "amd_sev_snp": "",
                "core_count": 1,
                "threads_per_core": 2
              }
            ],
            "credit_specification": [
              {
                "cpu_credits": "unlimited"
              }
            ],
            "disable_api_stop": false,
            "disable_api_termination": false,
            "ebs_block_device": [],
            "ebs_optimized": false,
            "enable_primary_ipv6": null,
            "enclave_options": [
              {
                "enabled": false
              }
            ],
            "ephemeral_block_device": [],
            "force_destroy": false,
            "get_password_data": false,
            "hibernation": false,
            "host_id": "",
            "host_resource_group_arn": null,
            "iam_instance_profile": "telebirr-client-profile",
            "id": "i-0f7dba81ba9ca0f2c",
            "instance_initiated_shutdown_behavior": "stop",
            "instance_lifecycle": "",
            "instance_market_options": [],
            "instance_state": "running",
            "instance_type": "t3.small",
            "ipv6_address_count": 0,
            "ipv6_addresses": [],
            "key_name": "prod-support",
            "launch_template": [],
            "maintenance_options": [
              {
                "auto_recovery": "default"
              }
            ],
            "metadata_options": [
              {
                "http_endpoint": "enabled",
                "http_protocol_ipv6": "disabled",
                "http_put_response_hop_limit": 2,
                "http_tokens": "required",
                "instance_metadata_tags": "disabled"
              }
            ],
            "monitoring": false,
            "network_interface": [
              {
                "delete_on_termination": false,
                "device_index": 0,
                "network_card_index": 0,
                "network_interface_id": "eni-01def3a727fe80ad4"
              }
            ],
            "outpost_arn": "",
            "password_data": "",
            "placement_group": "",
            "placement_group_id": "",
            "placement_partition_number": 0,
            "primary_network_interface": [
              {
                "delete_on_termination": false,
                "network_interface_id": "eni-01def3a727fe80ad4"
              }
            ],
            "primary_network_interface_id": "eni-01def3a727fe80ad4",
            "private_dns": "ip-172-31-9-124.af-south-1.compute.internal",
            "private_dns_name_options": [
              {
                "enable_resource_name_dns_a_record": false,
                "enable_resource_name_dns_aaaa_record": false,
                "hostname_type": "ip-name"
              }
            ],
            "private_ip": "172.31.9.124",
            "public_dns": "ec2-16-28-129-184.af-south-1.compute.amazonaws.com",
            "public_ip": "16.28.129.184",
            "region": "af-south-1",
            "root_block_device": [
              {
                "delete_on_termination": true,
                "device_name": "/dev/sda1",
                "encrypted": false,
                "iops": 100,
                "kms_key_id": "",
                "tags": {},
                "tags_all": {},
                "throughput": 0,
                "volume_id": "vol-058eb9feb556c2d87",
                "volume_size": 8,
                "volume_type": "gp2"
              }
            ],
            "secondary_private_ips": [],
            "security_groups": [
              "telebirr-client-sg"
            ],
            "source_dest_check": true,
            "spot_instance_request_id": "",
            "subnet_id": "subnet-0fc6d3c978a33271b",
            "tags": {
              "Name": "telebirr-client"
            },
            "tags_all": {
              "Name": "telebirr-client"
            },
            "tenancy": "default",
            "timeouts": null,
            "user_data": "#!/bin/bash\n\nset -euxo pipefail\n\nexport DEBIAN_FRONTEND=noninteractive\n\n# Update and install base dependencies\napt-get update\n  apt-get install -y --no-install-recommends \\\n    ca-certificates \\\n    curl \\\n    gnupg \\\n    lsb-release \\\n    apt-transport-https \\\n    awscli \\\n    jq \\\n    git \\\n    certbot\n\n# Install Docker Engine + Compose v2 from Docker apt repo\ninstall -m 0755 -d /etc/apt/keyrings\ncurl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg\nchmod a+r /etc/apt/keyrings/docker.gpg\necho \"deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(. /etc/os-release \u0026\u0026 echo $VERSION_CODENAME) stable\" \u003e /etc/apt/sources.list.d/docker.list\napt-get update\napt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin\n\n# Add ubuntu user to docker group after installation\nusermod -aG docker ubuntu\n\n# Install gh cli\ncurl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg\necho \"deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main\" | tee /etc/apt/sources.list.d/github-cli.list \u003e /dev/null\napt-get update\napt-get install gh -y\n\n# Ensure Docker daemon is running and enabled\nsystemctl enable --now docker\n\n# Set environment variables\necho \"TELEBIRR_SECRETS=backend\" \u003e\u003e /etc/environment\necho \"AWS_REGION=af-south-1\" \u003e\u003e /etc/environment\necho \"AWS_DEFAULT_REGION=af-south-1\" \u003e\u003e /etc/environment\necho \"CLOUDWATCH_LOG_GROUP=telebirr-client-lg\" \u003e\u003e /etc/environment\necho \"CLOUDWATCH_LOG_STREAM=app\" \u003e\u003e /etc/environment\necho \"DOMAIN_NAME=telebirr.wetruck.ai\" \u003e\u003e /etc/environment\necho \"HZ_ID=Z0321889HQMMHT77G8VG\" \u003e\u003e /etc/environment\necho \"CERTBOT_AWS_ROLE_ARN=arn:aws:iam::047719638913:role/Assume_ManagedRoute53\" \u003e\u003e /etc/environment\necho \"CERTBOT_AWS_EXTERNAL_ID=route53-cross-123\" \u003e\u003e /etc/environment\nsource /etc/environment\n\n# Get GitHub App credentials from Secrets Manager\nAPP_ID=$(aws secretsmanager get-secret-value --secret-id github-app-id --region af-south-1 | jq -r .SecretString)\nPRIVATE_KEY=$(aws secretsmanager get-secret-value --secret-id github-app-private-key --region af-south-1 | jq -r .SecretString)\n\n# Helper: base64url without external dependency\nb64url() {\n  base64 -w 0 | tr '+/' '-_' | tr -d '='\n}\n\n# Generate JWT\nNOW=$(date +%s)\nIAT=$(($NOW - 60))\nEXP=$(($NOW + 600))\nHEADER=$(printf '{\"alg\":\"RS256\",\"typ\":\"JWT\"}' | b64url)\nPAYLOAD=$(printf '{\"iat\":%s,\"exp\":%s,\"iss\":\"%s\"}' \"$IAT\" \"$EXP\" \"$APP_ID\" | b64url)\n\n# Write private key to a temporary file for openssl\necho \"$PRIVATE_KEY\" \u003e /tmp/private_key.pem\nSIGNATURE=$(printf \"%s\" \"$HEADER.$PAYLOAD\" | openssl dgst -sha256 -sign /tmp/private_key.pem -binary | base64 -w 0 | tr -d '=' | tr '+' '-' | tr '/' '_')\nrm /tmp/private_key.pem\n\nJWT=\"$HEADER.$PAYLOAD.$SIGNATURE\"\n\n# Get installation ID\nINSTALLATION_ID=$(curl -s -X GET -H \"Authorization: Bearer $JWT\" -H \"Accept: application/vnd.github.v3+json\" https://api.github.com/app/installations | jq -r ' .[0].id')\n\n# Get installation token\nINSTALLATION_TOKEN=$(curl -s -X POST -H \"Authorization: Bearer $JWT\" -H \"Accept: application/vnd.github.v3+json\" https://api.github.com/app/installations/$INSTALLATION_ID/access_tokens | jq -r ' .token')\n\n# Clone the repository as the ubuntu user and ensure ownership\ninstall -d -o ubuntu -g ubuntu /home/ubuntu\ncd /home/ubuntu\nsudo -u ubuntu -H git clone \"https://x-access-token:$INSTALLATION_TOKEN@github.com/wetruck-ai/telebirr-integration.git\" app\nsudo chown -R ubuntu:ubuntu /home/ubuntu/app\n\n# Ensure shell helper scripts are executable for timers/hooks\nfind /home/ubuntu/app/scripts -type f -name '*.sh' -exec chmod +x {} +\n",
            "user_data_base64": null,
            "user_data_replace_on_change": false,
            "volume_tags": null,
            "vpc_security_group_ids": [
              "sg-0dd00e030f163d0de"
            ]
          },
          "sensitive_attributes": [
            [
              {
                "type": "get_attr",
                "value": "ami"
              }
            ]
          ],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "id": "i-0f7dba81ba9ca0f2c",
            "region": "af-south-1"
          },
          "private": "eyJlMmJmYjczMC1lY2FhLTExZTYtOGY4OC0zNDM2M2JjN2M0YzAiOnsiY3JlYXRlIjo2MDAwMDAwMDAwMDAsImRlbGV0ZSI6MTIwMDAwMDAwMDAwMCwicmVhZCI6OTAwMDAwMDAwMDAwLCJ1cGRhdGUiOjYwMDAwMDAwMDAwMH0sInNjaGVtYV92ZXJzaW9uIjoiMiJ9",
          "dependencies": [
            "aws_cloudwatch_log_group.telebirr_client_lg",
            "aws_iam_instance_profile.telebirr_client_profile",
            "aws_iam_role.telebirr_client_role",
            "aws_network_interface.telebirr_client_primary",
            "aws_security_group.telebirr_client_sg",
            "data.aws_availability_zones.available",
            "data.aws_ssm_parameter.ubuntu_ami",
            "data.aws_subnet.default"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_network_interface",
      "name": "telebirr_client_primary",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:ec2:af-south-1:707843606181:network-interface/eni-01def3a727fe80ad4",
            "attachment": [
              {
                "attachment_id": "eni-attach-0dc77baadc59e3ce4",
                "device_index": 0,
                "instance": "i-0f7dba81ba9ca0f2c",
                "network_card_index": 0
              }
            ],
            "description": "",
            "enable_primary_ipv6": null,
            "id": "eni-01def3a727fe80ad4",
            "interface_type": "interface",
            "ipv4_prefix_count": 0,
            "ipv4_prefixes": [],
            "ipv6_address_count": 0,
            "ipv6_address_list": [],
            "ipv6_address_list_enabled": false,
            "ipv6_addresses": [],
            "ipv6_prefix_count": 0,
            "ipv6_prefixes": [],
            "mac_address": "06:f7:ef:98:b8:ef",
            "outpost_arn": "",
            "owner_id": "707843606181",
            "private_dns_name": "ip-172-31-9-124.af-south-1.compute.internal",
            "private_ip": "172.31.9.124",
            "private_ip_list": [
              "172.31.9.124"
            ],
            "private_ip_list_enabled": false,
            "private_ips": [
              "172.31.9.124"
            ],
            "private_ips_count": 0,
            "region": "af-south-1",
            "security_groups": [
              "sg-0dd00e030f163d0de"
            ],
            "source_dest_check": true,
            "subnet_id": "subnet-0fc6d3c978a33271b",
            "tags": {
              "Name": "telebirr-client-eni"
            },
            "tags_all": {
              "Name": "telebirr-client-eni"
            }
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "private": "bnVsbA==",
          "dependencies": [
            "aws_security_group.telebirr_client_sg",
            "data.aws_availability_zones.available",
            "data.aws_subnet.default"
          ],
          "create_before_destroy": true
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_route53_record",
      "name": "telebirr_client_dns",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"].route53",
      "instances": [
        {
          "schema_version": 2,
          "attributes": {
            "alias": [],
            "allow_overwrite": null,
            "cidr_routing_policy": [],
            "failover_routing_policy": [],
            "fqdn": "telebirr.wetruck.ai",
            "geolocation_routing_policy": [],
            "geoproximity_routing_policy": [],
            "health_check_id": "",
            "id": "Z0321889HQMMHT77G8VG_telebirr.wetruck.ai_A",
            "latency_routing_policy": [],
            "multivalue_answer_routing_policy": false,
            "name": "telebirr.wetruck.ai",
            "records": [
              "16.28.129.184"
            ],
            "set_identifier": "",
            "timeouts": null,
            "ttl": 300,
            "type": "A",
            "weighted_routing_policy": [],
            "zone_id": "Z0321889HQMMHT77G8VG"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "name": "telebirr.wetruck.ai",
            "set_identifier": null,
            "type": "A",
            "zone_id": "Z0321889HQMMHT77G8VG"
          },
          "private": "eyJlMmJmYjczMC1lY2FhLTExZTYtOGY4OC0zNDM2M2JjN2M0YzAiOnsiY3JlYXRlIjoxODAwMDAwMDAwMDAwLCJkZWxldGUiOjE4MDAwMDAwMDAwMDAsInVwZGF0ZSI6MTgwMDAwMDAwMDAwMH0sInNjaGVtYV92ZXJzaW9uIjoiMiJ9",
          "dependencies": [
            "aws_eip.telebirr_client_eip"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_security_group",
      "name": "telebirr_client_sg",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 1,
          "attributes": {
            "arn": "arn:aws:ec2:af-south-1:707843606181:security-group/sg-0dd00e030f163d0de",
            "description": "Security group for the Telebirr client EC2 instance.",
            "egress": [
              {
                "cidr_blocks": [
                  "0.0.0.0/0"
                ],
                "description": "",
                "from_port": 0,
                "ipv6_cidr_blocks": [],
                "prefix_list_ids": [],
                "protocol": "-1",
                "security_groups": [],
                "self": false,
                "to_port": 0
              }
            ],
            "id": "sg-0dd00e030f163d0de",
            "ingress": [
              {
                "cidr_blocks": [
                  "98.116.237.142/32",
                  "102.218.51.145/32",
                  "196.188.120.3/32"
                ],
                "description": "",
                "from_port": 443,
                "ipv6_cidr_blocks": [],
                "prefix_list_ids": [],
                "protocol": "tcp",
                "security_groups": [],
                "self": false,
                "to_port": 443
              },
              {
                "cidr_blocks": [
                  "98.116.237.142/32",
                  "102.218.51.145/32",
                  "196.188.120.3/32"
                ],
                "description": "",
                "from_port": 8000,
                "ipv6_cidr_blocks": [],
                "prefix_list_ids": [],
                "protocol": "tcp",
                "security_groups": [],
                "self": false,
                "to_port": 8000
              },
              {
                "cidr_blocks": [
                  "98.116.237.142/32",
                  "102.218.51.145/32"
                ],
                "description": "",
                "from_port": 22,
                "ipv6_cidr_blocks": [],
                "prefix_list_ids": [],
                "protocol": "tcp",
                "security_groups": [],
                "self": false,
                "to_port": 22
              }
            ],
            "name": "telebirr-client-sg",
            "name_prefix": "",
            "owner_id": "707843606181",
            "region": "af-south-1",
            "revoke_rules_on_delete": false,
            "tags": {},
            "tags_all": {},
            "timeouts": null,
            "vpc_id": "vpc-0519df9965bf1f0d1"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "id": "sg-0dd00e030f163d0de",
            "region": "af-south-1"
          },
          "private": "eyJlMmJmYjczMC1lY2FhLTExZTYtOGY4OC0zNDM2M2JjN2M0YzAiOnsiY3JlYXRlIjo2MDAwMDAwMDAwMDAsImRlbGV0ZSI6OTAwMDAwMDAwMDAwfSwic2NoZW1hX3ZlcnNpb24iOiIxIn0=",
          "create_before_destroy": true
        }
      ]
    }
  ],
  "check_results": null
}

```





### File: terraform.tfstate.backup

```
{
  "version": 4,
  "terraform_version": "1.13.4",
  "serial": 23,
  "lineage": "87c317c1-1833-25ca-21ed-277deed0683b",
  "outputs": {
    "instance_public_ip": {
      "value": "16.28.129.184",
      "type": "string"
    }
  },
  "resources": [
    {
      "mode": "data",
      "type": "aws_availability_zones",
      "name": "available",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "all_availability_zones": null,
            "exclude_names": null,
            "exclude_zone_ids": null,
            "filter": null,
            "group_names": [
              "af-south-1-zg-1"
            ],
            "id": "af-south-1",
            "names": [
              "af-south-1a",
              "af-south-1b",
              "af-south-1c"
            ],
            "region": "af-south-1",
            "state": "available",
            "timeouts": null,
            "zone_ids": [
              "afs1-az1",
              "afs1-az2",
              "afs1-az3"
            ]
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0
        }
      ]
    },
    {
      "mode": "data",
      "type": "aws_caller_identity",
      "name": "current",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "account_id": "707843606181",
            "arn": "arn:aws:iam::707843606181:user/prod-support",
            "id": "707843606181",
            "user_id": "AIDA2JTWEI2SZEQ7QU6RH"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0
        }
      ]
    },
    {
      "mode": "data",
      "type": "aws_ssm_parameter",
      "name": "ubuntu_ami",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "index_key": 0,
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:ssm:af-south-1::parameter/aws/service/canonical/ubuntu/server/22.04/stable/current/amd64/hvm/ebs-gp2/ami-id",
            "id": "/aws/service/canonical/ubuntu/server/22.04/stable/current/amd64/hvm/ebs-gp2/ami-id",
            "insecure_value": "ami-08037f7166e3544b4",
            "name": "/aws/service/canonical/ubuntu/server/22.04/stable/current/amd64/hvm/ebs-gp2/ami-id",
            "region": "af-south-1",
            "type": "String",
            "value": "ami-08037f7166e3544b4",
            "version": 62,
            "with_decryption": true
          },
          "sensitive_attributes": [
            [
              {
                "type": "get_attr",
                "value": "value"
              }
            ]
          ],
          "identity_schema_version": 0
        }
      ]
    },
    {
      "mode": "data",
      "type": "aws_subnet",
      "name": "default",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:ec2:af-south-1:707843606181:subnet/subnet-0fc6d3c978a33271b",
            "assign_ipv6_address_on_creation": false,
            "availability_zone": "af-south-1a",
            "availability_zone_id": "afs1-az1",
            "available_ip_address_count": 4089,
            "cidr_block": "172.31.0.0/20",
            "customer_owned_ipv4_pool": "",
            "default_for_az": true,
            "enable_dns64": false,
            "enable_lni_at_device_index": 0,
            "enable_resource_name_dns_a_record_on_launch": false,
            "enable_resource_name_dns_aaaa_record_on_launch": false,
            "filter": [
              {
                "name": "availability-zone",
                "values": [
                  "af-south-1a"
                ]
              },
              {
                "name": "default-for-az",
                "values": [
                  "true"
                ]
              }
            ],
            "id": "subnet-0fc6d3c978a33271b",
            "ipv6_cidr_block": "",
            "ipv6_cidr_block_association_id": "",
            "ipv6_native": false,
            "map_customer_owned_ip_on_launch": false,
            "map_public_ip_on_launch": true,
            "outpost_arn": "",
            "owner_id": "707843606181",
            "private_dns_hostname_type_on_launch": "ip-name",
            "region": "af-south-1",
            "state": "available",
            "tags": {},
            "timeouts": null,
            "vpc_id": "vpc-0519df9965bf1f0d1"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_cloudwatch_log_group",
      "name": "telebirr_client_lg",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:logs:af-south-1:707843606181:log-group:telebirr-client-lg",
            "id": "telebirr-client-lg",
            "kms_key_id": "",
            "log_group_class": "STANDARD",
            "name": "telebirr-client-lg",
            "name_prefix": "",
            "region": "af-south-1",
            "retention_in_days": 0,
            "skip_destroy": false,
            "tags": {},
            "tags_all": {}
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "name": "telebirr-client-lg",
            "region": "af-south-1"
          },
          "private": "bnVsbA=="
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_eip",
      "name": "telebirr_client_eip",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "address": null,
            "allocation_id": "eipalloc-0a21b6c13434d8d5e",
            "arn": "arn:aws:ec2:af-south-1:707843606181:elastic-ip/eipalloc-0a21b6c13434d8d5e",
            "associate_with_private_ip": null,
            "association_id": "eipassoc-01bbd10a07a158fd5",
            "carrier_ip": "",
            "customer_owned_ip": "",
            "customer_owned_ipv4_pool": "",
            "domain": "vpc",
            "id": "eipalloc-0a21b6c13434d8d5e",
            "instance": "",
            "ipam_pool_id": null,
            "network_border_group": "af-south-1",
            "network_interface": "eni-01def3a727fe80ad4",
            "private_dns": "ip-172-31-9-124.af-south-1.compute.internal",
            "private_ip": "172.31.9.124",
            "ptr_record": "",
            "public_dns": "ec2-16-28-129-184.af-south-1.compute.amazonaws.com",
            "public_ip": "16.28.129.184",
            "public_ipv4_pool": "amazon",
            "region": "af-south-1",
            "tags": {
              "Name": "telebirr-client-eip"
            },
            "tags_all": {
              "Name": "telebirr-client-eip"
            },
            "timeouts": null
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "private": "eyJlMmJmYjczMC1lY2FhLTExZTYtOGY4OC0zNDM2M2JjN2M0YzAiOnsiZGVsZXRlIjoxODAwMDAwMDAwMDAsInJlYWQiOjkwMDAwMDAwMDAwMCwidXBkYXRlIjozMDAwMDAwMDAwMDB9fQ=="
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_eip_association",
      "name": "telebirr_client_eip_assoc",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "allocation_id": "eipalloc-0a21b6c13434d8d5e",
            "allow_reassociation": null,
            "id": "eipassoc-01bbd10a07a158fd5",
            "instance_id": "",
            "network_interface_id": "eni-01def3a727fe80ad4",
            "private_ip_address": "172.31.9.124",
            "public_ip": "16.28.129.184",
            "region": "af-south-1"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "private": "bnVsbA==",
          "dependencies": [
            "aws_eip.telebirr_client_eip",
            "aws_network_interface.telebirr_client_primary",
            "aws_security_group.telebirr_client_sg",
            "data.aws_availability_zones.available",
            "data.aws_subnet.default"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_instance_profile",
      "name": "telebirr_client_profile",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:iam::707843606181:instance-profile/telebirr-client-profile",
            "create_date": "2025-10-27T08:42:53Z",
            "id": "telebirr-client-profile",
            "name": "telebirr-client-profile",
            "name_prefix": "",
            "path": "/",
            "role": "telebirr-client-role",
            "tags": {},
            "tags_all": {},
            "unique_id": "AIPA2JTWEI2SSHUWDFY7K"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "private": "bnVsbA==",
          "dependencies": [
            "aws_iam_role.telebirr_client_role"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_policy",
      "name": "assume_route53_role_policy",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role",
            "attachment_count": 1,
            "description": "",
            "id": "arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role",
            "name": "telebirr-client-assume-route53-role",
            "name_prefix": "",
            "path": "/",
            "policy": "{\"Statement\":[{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:iam::047719638913:role/Assume_ManagedRoute53\"}],\"Version\":\"2012-10-17\"}",
            "policy_id": "ANPA2JTWEI2S2VQ5MDPEO",
            "tags": {},
            "tags_all": {}
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "arn": "arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role"
          },
          "private": "bnVsbA=="
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_policy",
      "name": "secrets_manager_policy",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy",
            "attachment_count": 1,
            "description": "Policy to allow access to specific Secrets Manager secrets",
            "id": "arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy",
            "name": "telebirr-client-secrets-manager-policy",
            "name_prefix": "",
            "path": "/",
            "policy": "{\"Statement\":[{\"Action\":\"secretsmanager:GetSecretValue\",\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:secretsmanager:af-south-1:707843606181:secret:backend-*\",\"arn:aws:secretsmanager:af-south-1:707843606181:secret:github-app-id-*\",\"arn:aws:secretsmanager:af-south-1:707843606181:secret:github-app-private-key-*\"]}],\"Version\":\"2012-10-17\"}",
            "policy_id": "ANPA2JTWEI2SZMVPO7UGW",
            "tags": {},
            "tags_all": {}
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "arn": "arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy"
          },
          "private": "bnVsbA==",
          "dependencies": [
            "data.aws_caller_identity.current"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_role",
      "name": "telebirr_client_role",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:iam::707843606181:role/telebirr-client-role",
            "assume_role_policy": "{\"Statement\":[{\"Action\":\"sts:AssumeRole\",\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"ec2.amazonaws.com\"}}],\"Version\":\"2012-10-17\"}",
            "create_date": "2025-10-27T08:42:52Z",
            "description": "",
            "force_detach_policies": false,
            "id": "telebirr-client-role",
            "inline_policy": [
              {
                "name": "telebirr-client-policy",
                "policy": "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:CreateLogStream\",\"logs:PutLogEvents\",\"logs:DescribeLogStreams\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:af-south-1:707843606181:log-group:telebirr-client-lg:*\"}]}"
              }
            ],
            "managed_policy_arns": [
              "arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role",
              "arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy"
            ],
            "max_session_duration": 3600,
            "name": "telebirr-client-role",
            "name_prefix": "",
            "path": "/",
            "permissions_boundary": "",
            "tags": {},
            "tags_all": {},
            "unique_id": "AROA2JTWEI2SQ65NM4P2U"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "name": "telebirr-client-role"
          },
          "private": "bnVsbA=="
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_role_policy",
      "name": "telebirr_client_policy",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "id": "telebirr-client-role:telebirr-client-policy",
            "name": "telebirr-client-policy",
            "name_prefix": "",
            "policy": "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:CreateLogStream\",\"logs:PutLogEvents\",\"logs:DescribeLogStreams\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:af-south-1:707843606181:log-group:telebirr-client-lg:*\"}]}",
            "role": "telebirr-client-role"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "name": "telebirr-client-policy",
            "role": "telebirr-client-role"
          },
          "private": "bnVsbA==",
          "dependencies": [
            "aws_cloudwatch_log_group.telebirr_client_lg",
            "aws_iam_role.telebirr_client_role"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_role_policy_attachment",
      "name": "assume_route53_role_attachment",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "id": "telebirr-client-role/arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role",
            "policy_arn": "arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role",
            "role": "telebirr-client-role"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "policy_arn": "arn:aws:iam::707843606181:policy/telebirr-client-assume-route53-role",
            "role": "telebirr-client-role"
          },
          "private": "bnVsbA==",
          "dependencies": [
            "aws_iam_policy.assume_route53_role_policy",
            "aws_iam_role.telebirr_client_role"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_iam_role_policy_attachment",
      "name": "secrets_manager_attachment",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "id": "telebirr-client-role/arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy",
            "policy_arn": "arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy",
            "role": "telebirr-client-role"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "policy_arn": "arn:aws:iam::707843606181:policy/telebirr-client-secrets-manager-policy",
            "role": "telebirr-client-role"
          },
          "private": "bnVsbA==",
          "dependencies": [
            "aws_iam_policy.secrets_manager_policy",
            "aws_iam_role.telebirr_client_role",
            "data.aws_caller_identity.current"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_instance",
      "name": "telebirr_client",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 2,
          "attributes": {
            "ami": "ami-08037f7166e3544b4",
            "arn": "arn:aws:ec2:af-south-1:707843606181:instance/i-0f7dba81ba9ca0f2c",
            "associate_public_ip_address": true,
            "availability_zone": "af-south-1a",
            "capacity_reservation_specification": [
              {
                "capacity_reservation_preference": "open",
                "capacity_reservation_target": []
              }
            ],
            "cpu_options": [
              {
                "amd_sev_snp": "",
                "core_count": 1,
                "threads_per_core": 2
              }
            ],
            "credit_specification": [
              {
                "cpu_credits": "unlimited"
              }
            ],
            "disable_api_stop": false,
            "disable_api_termination": false,
            "ebs_block_device": [],
            "ebs_optimized": false,
            "enable_primary_ipv6": null,
            "enclave_options": [
              {
                "enabled": false
              }
            ],
            "ephemeral_block_device": [],
            "force_destroy": false,
            "get_password_data": false,
            "hibernation": false,
            "host_id": "",
            "host_resource_group_arn": null,
            "iam_instance_profile": "telebirr-client-profile",
            "id": "i-0f7dba81ba9ca0f2c",
            "instance_initiated_shutdown_behavior": "stop",
            "instance_lifecycle": "",
            "instance_market_options": [],
            "instance_state": "running",
            "instance_type": "t3.small",
            "ipv6_address_count": 0,
            "ipv6_addresses": [],
            "key_name": "prod-support",
            "launch_template": [],
            "maintenance_options": [
              {
                "auto_recovery": "default"
              }
            ],
            "metadata_options": [
              {
                "http_endpoint": "enabled",
                "http_protocol_ipv6": "disabled",
                "http_put_response_hop_limit": 2,
                "http_tokens": "required",
                "instance_metadata_tags": "disabled"
              }
            ],
            "monitoring": false,
            "network_interface": [
              {
                "delete_on_termination": false,
                "device_index": 0,
                "network_card_index": 0,
                "network_interface_id": "eni-01def3a727fe80ad4"
              }
            ],
            "outpost_arn": "",
            "password_data": "",
            "placement_group": "",
            "placement_group_id": "",
            "placement_partition_number": 0,
            "primary_network_interface": [
              {
                "delete_on_termination": false,
                "network_interface_id": "eni-01def3a727fe80ad4"
              }
            ],
            "primary_network_interface_id": "eni-01def3a727fe80ad4",
            "private_dns": "ip-172-31-9-124.af-south-1.compute.internal",
            "private_dns_name_options": [
              {
                "enable_resource_name_dns_a_record": false,
                "enable_resource_name_dns_aaaa_record": false,
                "hostname_type": "ip-name"
              }
            ],
            "private_ip": "172.31.9.124",
            "public_dns": "ec2-16-28-129-184.af-south-1.compute.amazonaws.com",
            "public_ip": "16.28.129.184",
            "region": "af-south-1",
            "root_block_device": [
              {
                "delete_on_termination": true,
                "device_name": "/dev/sda1",
                "encrypted": false,
                "iops": 100,
                "kms_key_id": "",
                "tags": {},
                "tags_all": {},
                "throughput": 0,
                "volume_id": "vol-058eb9feb556c2d87",
                "volume_size": 8,
                "volume_type": "gp2"
              }
            ],
            "secondary_private_ips": [],
            "security_groups": [
              "telebirr-client-sg"
            ],
            "source_dest_check": true,
            "spot_instance_request_id": "",
            "subnet_id": "subnet-0fc6d3c978a33271b",
            "tags": {
              "Name": "telebirr-client"
            },
            "tags_all": {
              "Name": "telebirr-client"
            },
            "tenancy": "default",
            "timeouts": null,
            "user_data": "#!/bin/bash\n\nset -euxo pipefail\n\nexport DEBIAN_FRONTEND=noninteractive\n\n# Update and install base dependencies\napt-get update\n  apt-get install -y --no-install-recommends \\\n    ca-certificates \\\n    curl \\\n    gnupg \\\n    lsb-release \\\n    apt-transport-https \\\n    awscli \\\n    jq \\\n    git \\\n    certbot\n\n# Install Docker Engine + Compose v2 from Docker apt repo\ninstall -m 0755 -d /etc/apt/keyrings\ncurl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg\nchmod a+r /etc/apt/keyrings/docker.gpg\necho \"deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(. /etc/os-release \u0026\u0026 echo $VERSION_CODENAME) stable\" \u003e /etc/apt/sources.list.d/docker.list\napt-get update\napt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin\n\n# Add ubuntu user to docker group after installation\nusermod -aG docker ubuntu\n\n# Install gh cli\ncurl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg\necho \"deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main\" | tee /etc/apt/sources.list.d/github-cli.list \u003e /dev/null\napt-get update\napt-get install gh -y\n\n# Ensure Docker daemon is running and enabled\nsystemctl enable --now docker\n\n# Set environment variables\necho \"TELEBIRR_SECRETS=backend\" \u003e\u003e /etc/environment\necho \"AWS_REGION=af-south-1\" \u003e\u003e /etc/environment\necho \"AWS_DEFAULT_REGION=af-south-1\" \u003e\u003e /etc/environment\necho \"CLOUDWATCH_LOG_GROUP=telebirr-client-lg\" \u003e\u003e /etc/environment\necho \"CLOUDWATCH_LOG_STREAM=app\" \u003e\u003e /etc/environment\necho \"DOMAIN_NAME=telebirr.wetruck.ai\" \u003e\u003e /etc/environment\necho \"HZ_ID=Z04249823MCX4O1U6GHO9\" \u003e\u003e /etc/environment\necho \"CERTBOT_AWS_ROLE_ARN=arn:aws:iam::047719638913:role/Assume_ManagedRoute53\" \u003e\u003e /etc/environment\necho \"CERTBOT_AWS_EXTERNAL_ID=route53-cross-123\" \u003e\u003e /etc/environment\nsource /etc/environment\n\n# Get GitHub App credentials from Secrets Manager\nAPP_ID=$(aws secretsmanager get-secret-value --secret-id github-app-id --region af-south-1 | jq -r .SecretString)\nPRIVATE_KEY=$(aws secretsmanager get-secret-value --secret-id github-app-private-key --region af-south-1 | jq -r .SecretString)\n\n# Helper: base64url without external dependency\nb64url() {\n  base64 -w 0 | tr '+/' '-_' | tr -d '='\n}\n\n# Generate JWT\nNOW=$(date +%s)\nIAT=$(($NOW - 60))\nEXP=$(($NOW + 600))\nHEADER=$(printf '{\"alg\":\"RS256\",\"typ\":\"JWT\"}' | b64url)\nPAYLOAD=$(printf '{\"iat\":%s,\"exp\":%s,\"iss\":\"%s\"}' \"$IAT\" \"$EXP\" \"$APP_ID\" | b64url)\n\n# Write private key to a temporary file for openssl\necho \"$PRIVATE_KEY\" \u003e /tmp/private_key.pem\nSIGNATURE=$(printf \"%s\" \"$HEADER.$PAYLOAD\" | openssl dgst -sha256 -sign /tmp/private_key.pem -binary | base64 -w 0 | tr -d '=' | tr '+' '-' | tr '/' '_')\nrm /tmp/private_key.pem\n\nJWT=\"$HEADER.$PAYLOAD.$SIGNATURE\"\n\n# Get installation ID\nINSTALLATION_ID=$(curl -s -X GET -H \"Authorization: Bearer $JWT\" -H \"Accept: application/vnd.github.v3+json\" https://api.github.com/app/installations | jq -r ' .[0].id')\n\n# Get installation token\nINSTALLATION_TOKEN=$(curl -s -X POST -H \"Authorization: Bearer $JWT\" -H \"Accept: application/vnd.github.v3+json\" https://api.github.com/app/installations/$INSTALLATION_ID/access_tokens | jq -r ' .token')\n\n# Clone the repository as the ubuntu user and ensure ownership\ninstall -d -o ubuntu -g ubuntu /home/ubuntu\ncd /home/ubuntu\nsudo -u ubuntu -H git clone \"https://x-access-token:$INSTALLATION_TOKEN@github.com/wetruck-ai/telebirr-integration.git\" app\nsudo chown -R ubuntu:ubuntu /home/ubuntu/app\n\n# Ensure shell helper scripts are executable for timers/hooks\nfind /home/ubuntu/app/scripts -type f -name '*.sh' -exec chmod +x {} +\n",
            "user_data_base64": null,
            "user_data_replace_on_change": false,
            "volume_tags": null,
            "vpc_security_group_ids": [
              "sg-0dd00e030f163d0de"
            ]
          },
          "sensitive_attributes": [
            [
              {
                "type": "get_attr",
                "value": "ami"
              }
            ]
          ],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "id": "i-0f7dba81ba9ca0f2c",
            "region": "af-south-1"
          },
          "private": "eyJlMmJmYjczMC1lY2FhLTExZTYtOGY4OC0zNDM2M2JjN2M0YzAiOnsiY3JlYXRlIjo2MDAwMDAwMDAwMDAsImRlbGV0ZSI6MTIwMDAwMDAwMDAwMCwicmVhZCI6OTAwMDAwMDAwMDAwLCJ1cGRhdGUiOjYwMDAwMDAwMDAwMH0sInNjaGVtYV92ZXJzaW9uIjoiMiJ9",
          "dependencies": [
            "aws_cloudwatch_log_group.telebirr_client_lg",
            "aws_iam_instance_profile.telebirr_client_profile",
            "aws_iam_role.telebirr_client_role",
            "aws_network_interface.telebirr_client_primary",
            "aws_security_group.telebirr_client_sg",
            "data.aws_availability_zones.available",
            "data.aws_ssm_parameter.ubuntu_ami",
            "data.aws_subnet.default"
          ]
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_network_interface",
      "name": "telebirr_client_primary",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "arn": "arn:aws:ec2:af-south-1:707843606181:network-interface/eni-01def3a727fe80ad4",
            "attachment": [],
            "description": "",
            "enable_primary_ipv6": null,
            "id": "eni-01def3a727fe80ad4",
            "interface_type": "interface",
            "ipv4_prefix_count": 0,
            "ipv4_prefixes": [],
            "ipv6_address_count": 0,
            "ipv6_address_list": [],
            "ipv6_address_list_enabled": false,
            "ipv6_addresses": [],
            "ipv6_prefix_count": 0,
            "ipv6_prefixes": [],
            "mac_address": "06:f7:ef:98:b8:ef",
            "outpost_arn": "",
            "owner_id": "707843606181",
            "private_dns_name": "ip-172-31-9-124.af-south-1.compute.internal",
            "private_ip": "172.31.9.124",
            "private_ip_list": [
              "172.31.9.124"
            ],
            "private_ip_list_enabled": false,
            "private_ips": [
              "172.31.9.124"
            ],
            "private_ips_count": 0,
            "region": "af-south-1",
            "security_groups": [
              "sg-0dd00e030f163d0de"
            ],
            "source_dest_check": true,
            "subnet_id": "subnet-0fc6d3c978a33271b",
            "tags": {
              "Name": "telebirr-client-eni"
            },
            "tags_all": {
              "Name": "telebirr-client-eni"
            }
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "private": "bnVsbA==",
          "dependencies": [
            "aws_security_group.telebirr_client_sg",
            "data.aws_availability_zones.available",
            "data.aws_subnet.default"
          ],
          "create_before_destroy": true
        }
      ]
    },
    {
      "mode": "managed",
      "type": "aws_security_group",
      "name": "telebirr_client_sg",
      "provider": "provider[\"registry.terraform.io/hashicorp/aws\"]",
      "instances": [
        {
          "schema_version": 1,
          "attributes": {
            "arn": "arn:aws:ec2:af-south-1:707843606181:security-group/sg-0dd00e030f163d0de",
            "description": "Security group for the Telebirr client EC2 instance.",
            "egress": [
              {
                "cidr_blocks": [
                  "0.0.0.0/0"
                ],
                "description": "",
                "from_port": 0,
                "ipv6_cidr_blocks": [],
                "prefix_list_ids": [],
                "protocol": "-1",
                "security_groups": [],
                "self": false,
                "to_port": 0
              }
            ],
            "id": "sg-0dd00e030f163d0de",
            "ingress": [
              {
                "cidr_blocks": [
                  "98.116.237.142/32",
                  "102.218.51.145/32",
                  "196.188.120.3/32"
                ],
                "description": "",
                "from_port": 443,
                "ipv6_cidr_blocks": [],
                "prefix_list_ids": [],
                "protocol": "tcp",
                "security_groups": [],
                "self": false,
                "to_port": 443
              },
              {
                "cidr_blocks": [
                  "98.116.237.142/32",
                  "102.218.51.145/32",
                  "196.188.120.3/32"
                ],
                "description": "",
                "from_port": 8000,
                "ipv6_cidr_blocks": [],
                "prefix_list_ids": [],
                "protocol": "tcp",
                "security_groups": [],
                "self": false,
                "to_port": 8000
              },
              {
                "cidr_blocks": [
                  "98.116.237.142/32",
                  "102.218.51.145/32"
                ],
                "description": "",
                "from_port": 22,
                "ipv6_cidr_blocks": [],
                "prefix_list_ids": [],
                "protocol": "tcp",
                "security_groups": [],
                "self": false,
                "to_port": 22
              }
            ],
            "name": "telebirr-client-sg",
            "name_prefix": "",
            "owner_id": "707843606181",
            "region": "af-south-1",
            "revoke_rules_on_delete": false,
            "tags": {},
            "tags_all": {},
            "timeouts": null,
            "vpc_id": "vpc-0519df9965bf1f0d1"
          },
          "sensitive_attributes": [],
          "identity_schema_version": 0,
          "identity": {
            "account_id": "707843606181",
            "id": "sg-0dd00e030f163d0de",
            "region": "af-south-1"
          },
          "private": "eyJlMmJmYjczMC1lY2FhLTExZTYtOGY4OC0zNDM2M2JjN2M0YzAiOnsiY3JlYXRlIjo2MDAwMDAwMDAwMDAsImRlbGV0ZSI6OTAwMDAwMDAwMDAwfSwic2NoZW1hX3ZlcnNpb24iOiIxIn0=",
          "create_before_destroy": true
        }
      ]
    }
  ],
  "check_results": null
}

```





### File: user-data.sh

```bash
#!/bin/bash

set -euxo pipefail

export DEBIAN_FRONTEND=noninteractive

# Update and install base dependencies
apt-get update
  apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    gnupg \
    lsb-release \
    apt-transport-https \
    awscli \
    jq \
    git \
    certbot

# Install Docker Engine + Compose v2 from Docker apt repo
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
chmod a+r /etc/apt/keyrings/docker.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo $VERSION_CODENAME) stable" > /etc/apt/sources.list.d/docker.list
apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Add ubuntu user to docker group after installation
usermod -aG docker ubuntu

# Install gh cli
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | tee /etc/apt/sources.list.d/github-cli.list > /dev/null
apt-get update
apt-get install gh -y

# Ensure Docker daemon is running and enabled
systemctl enable --now docker

# Set environment variables
echo "TELEBIRR_SECRETS=${telebirr_secrets}" >> /etc/environment
echo "AWS_REGION=${aws_region}" >> /etc/environment
echo "AWS_DEFAULT_REGION=${aws_region}" >> /etc/environment
echo "CLOUDWATCH_LOG_GROUP=${cloudwatch_log_group}" >> /etc/environment
echo "CLOUDWATCH_LOG_STREAM=${cloudwatch_log_stream}" >> /etc/environment
echo "DOMAIN_NAME=${domain_name}" >> /etc/environment
echo "HZ_ID=${hosted_zone_id}" >> /etc/environment
echo "CERTBOT_AWS_ROLE_ARN=${route53_assume_role_arn}" >> /etc/environment
echo "CERTBOT_AWS_EXTERNAL_ID=${route53_external_id}" >> /etc/environment
source /etc/environment

# Get GitHub App credentials from Secrets Manager
APP_ID=$(aws secretsmanager get-secret-value --secret-id ${github_app_id_secret_name} --region ${aws_region} | jq -r .SecretString)
PRIVATE_KEY=$(aws secretsmanager get-secret-value --secret-id ${github_app_private_key_secret_name} --region ${aws_region} | jq -r .SecretString)

# Helper: base64url without external dependency
b64url() {
  base64 -w 0 | tr '+/' '-_' | tr -d '='
}

# Generate JWT
NOW=$(date +%s)
IAT=$(($NOW - 60))
EXP=$(($NOW + 600))
HEADER=$(printf '{"alg":"RS256","typ":"JWT"}' | b64url)
PAYLOAD=$(printf '{"iat":%s,"exp":%s,"iss":"%s"}' "$IAT" "$EXP" "$APP_ID" | b64url)

# Write private key to a temporary file for openssl
echo "$PRIVATE_KEY" > /tmp/private_key.pem
SIGNATURE=$(printf "%s" "$HEADER.$PAYLOAD" | openssl dgst -sha256 -sign /tmp/private_key.pem -binary | base64 -w 0 | tr -d '=' | tr '+' '-' | tr '/' '_')
rm /tmp/private_key.pem

JWT="$HEADER.$PAYLOAD.$SIGNATURE"

# Get installation ID
INSTALLATION_ID=$(curl -s -X GET -H "Authorization: Bearer $JWT" -H "Accept: application/vnd.github.v3+json" https://api.github.com/app/installations | jq -r ' .[0].id')

# Get installation token
INSTALLATION_TOKEN=$(curl -s -X POST -H "Authorization: Bearer $JWT" -H "Accept: application/vnd.github.v3+json" https://api.github.com/app/installations/$INSTALLATION_ID/access_tokens | jq -r ' .token')

# Clone the repository as the ubuntu user and ensure ownership
install -d -o ubuntu -g ubuntu /home/ubuntu
cd /home/ubuntu
sudo -u ubuntu -H git clone "https://x-access-token:$INSTALLATION_TOKEN@github.com/${git_repository_url}" app
sudo chown -R ubuntu:ubuntu /home/ubuntu/app

# Ensure shell helper scripts are executable for timers/hooks
find /home/ubuntu/app/scripts -type f -name '*.sh' -exec chmod +x {} +

```





### File: variables.tf

```

variable "aws_region" {
  description = "The AWS region to deploy the resources in."
  type        = string
  default     = "af-south-1"
}

variable "instance_type" {
  description = "The type of EC2 instance to launch."
  type        = string
  default     = "t3.small"
}

variable "key_name" {
  description = "The name of the EC2 Key Pair to allow SSH access."
  type        = string
  default     = "prod-support" 
}

variable "subnet_id" {
  description = "Optional: specific subnet ID to host the Telebirr client. Leave blank to use the default subnet in the first available AZ."
  type        = string
  default     = ""
}


variable "ubuntu_ami_id" {
  description = "Optional: explicit Ubuntu AMI ID to use (bypass SSM lookup)."
  type        = string
  default     = ""
}



variable "project_name" {
  description = "The name of the project."
  type        = string
  default     = "telebirr-client"
}

variable "git_repository_url" {
  description = "The URL of the Git repository to clone."
  type        = string
  default     = "wetruck-ai/telebirr-integration.git"
}

variable "github_app_id_secret_name" {
  description = "The name of the AWS Secret containing the GitHub App ID."
  type        = string
  default     = "github-app-id"
}

variable "github_app_private_key_secret_name" {
  description = "The name of the AWS Secret containing the GitHub App private key."
  type        = string
  default     = "github-app-private-key"
}

variable "telebirr_secrets" {
  description = "The name of the AWS Secret containing the Telebirr credentials."
  type        = string
  default     = "backend"
}

variable "ssh_location" {
  description = "The IP addresses to allow SSH access from. For better security, this should be your own IP address."
  type        = list(string)
  default     = ["98.116.237.142/32", "102.218.51.145/32"]
}

variable "domain_name" {
  description = "The domain name for the application."
  type        = string
  default     = "telebirr.wetruck.ai"
}

variable "hosted_zone_id" {
  description = "The ID of the hosted zone for the domain."
  type        = string
  default     = "Z0321889HQMMHT77G8VG"
}

variable "route53_assume_role_arn" {
  description = "Optional: Cross-account IAM Role ARN in the hosted-zone account that EC2 may assume for DNS-01 automation (sts:AssumeRole). Leave blank to skip."
  type        = string
  default     = "arn:aws:iam::047719638913:role/Assume_ManagedRoute53"
}

variable "cloudwatch_log_stream" {
  description = "CloudWatch Log Stream name for application logs."
  type        = string
  default     = "app"
}

variable "route53_external_id" {
  description = "External ID of the assumed role in main account with Route53 permissions"
  type        = string
  default     = "route53-cross-123"
}

```




