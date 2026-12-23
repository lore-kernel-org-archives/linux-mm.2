Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24E35606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 14:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQA1UVkp
Received: by kanga.kvack.org (Postfix)
	id F092C6B00EF; Wed, 23 Dec 2026 09:12:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EBA396B05B0; Wed, 23 Dec 2026 09:12:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD0C36B05B2; Wed, 23 Dec 2026 09:12:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 725F26B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:12:09 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5F8B6C07B6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:12:07 +0000 (UTC)
X-FDA: 85575437094.11.1CF7129
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	by imf21.hostedemail.com (Postfix) with ESMTP id 22B9D1C001E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:12:04 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qQA1UVkp;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of chelsyratnawat2001@gmail.com designates 74.125.82.50 as permitted sender) smtp.mailfrom=chelsyratnawat2001@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798035125;
	b=ubKs+qF1lX+ItKa79UppW9qVhR2F/T2BdN5ihQGm7W2KYsrEf/1TGzX27h4EB4jf3Xg66G
	fbbKZExCDmO41BxHkJv6wlHWS9xzpP+BiggYpUkbLLnd4cs2QMWpRJm/RaiY+XBXLhAAdp
	vhDCj4OsoRnSwaezuYV5n9WOVvtAo1Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798035125;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=m1H6RwTr+M5KCkogxrY998AouFobwKPkp+evmyvE+Vo=;
	b=LiDO0WiVqS+ODJB9Lejg6rvYo1nDmywrp7R6zqNbCxKA+QvBILbrw9hvkEibpmUk1bINSj
	NzvEnJ6ED9IwXrrMGvFHMZkZ23I3NR7Oj05PKqIdB/aOvOION8SkLfWnBYU7JnSIpDNEog
	sGZdxY1pOeR/8JL6vJMRZtO5aE0cUks=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qQA1UVkp;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of chelsyratnawat2001@gmail.com designates 74.125.82.50 as permitted sender) smtp.mailfrom=chelsyratnawat2001@gmail.com
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1355679c88.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798035124; x=1798639924; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m1H6RwTr+M5KCkogxrY998AouFobwKPkp+evmyvE+Vo=;
        b=qQA1UVkpWBnv0tO1fznv/bjqMdN8jYcbqz0C2b7F3sLKrLe4mV+wujhPd74BZ/skdh
         oyGK+GAA81t7E5Vn/TAW7HZPq65ZbhEvUi/NYjfGeX8rvDDqnB+DawINKZiaYXOltnif
         mSCSmqgfswyhUc7UDpCLOBFagX4RMowyzocI2LKjgQ3p8EC8YKKiqwPNK1q8aiLcFDiV
         8xlUf9EpgxGNg+p7UISgWgx6+0P1cw10T0f/rJZDIHck9LEmLVfymwphFDrcg1weZTzi
         5gf4HoUG6bIWfAZ7vb4QpYibsRrVBkJ8AtWcYh7wIrY6Df/SKE1/ZVNfWs1XGkwwpv0+
         ipiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035124; x=1798639924;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m1H6RwTr+M5KCkogxrY998AouFobwKPkp+evmyvE+Vo=;
        b=X46ultbBtl1AOn7xXeBcPCEe60mE+Uu1TpipS1FeSBPk6GDUL0BjnIpgYk3ynMqeZp
         ilhehItml5A8wjF0mhl9r4qSu7mbJsfUuYTsAtu5Az66r1nPFG7WRfnf3osPMQsBHxSf
         DkDRDLDIselXn6FAsINoon9evtasP7DaWreB3eh/T4wYHHUronksn13XkFs2uyPTl9s6
         Rn0RNjqjNyGasz24q0W4ndSa82g4HY77yazj28XJ6hSb1V/JzpDQr0bXSCaWuKZvtdF9
         5fvRaWLuvSJ5QYLTZsVPKInHj0i3YqK4Y5URRVWufcEyDOR8GCS41gdz6Rn1+lHS4LOT
         cTRg==
X-Gm-Message-State: AB4q+uFUVewqDSyF5+h1PjM8Kzeg7YaeBKBpCwKgcVzHkJbd4NehdIqN
	kpC5d3qtO1++bFRsEowBKiXjKDhWAa4LMcLvnTw8NHVHEdMxtCArww48
X-Gm-Gg: AZFdTZd6WxbqUmQygxc/Q1C0ZJGA2fWoTkVN7XSTFIXoUgcT93WJOzj91apn5MQYhp+
	Qc2yQZfSQs4eHZMfnEffgk+ETzZwwJZhXm2bFvWFKeHy/Pd2TbbiLt4UO96wxPb1voLJh554wqU
	vdmSaQ6HOOXKHB5h7/DL2RuDKZW6ZOI+PUkMjGwQcBdrNWczCD1/2KYnwoFU8IfXwwpqPXpDw5O
	ePJ3I7z5oqvPMgs8FLcHZVEfev+EcrVXTpg2+OTdtMSVkZQWwlJPv4TTN4iHUAjaQP+5WTrA5+a
	OFBshIqrj4dZceRBKvY0kPt39cIh7muy29o3jkQ43QamLiLhTJdHYEzEuvZpquExe/87+OtS2Gp
	42r4+UiZbH8cUJxflm0XRQfZkkg8z7N6fKgHWaHJ0zUmIridddkTf4MYhT3fPzo7q9GC61cU10a
	ldRe5rXsMy097G7q9U1/AbYrMOnaetEcFmrwj7VuwsrEwyQdpE5DPgNRB3s0fOb00U4V7yyy1V6
	x+Eaa3v4lD6+lz82H7/CtfYyfwP0kGkU86IZvrLWNtsvzGDNbv5tHUREmEdOeZ5jn4T1K1Jgtmc
	eZ9M+gmJ+GoN1IMvp363dfH/VJ9Il/Ulj4xPSu3ie+/2BALASb57NGQajTF2ZjzTEl1KZpkTIdU
	Eft0irE46NatiVYnrtxGSRa2MtggFuYus+t1H
X-Received: by 2002:a05:701b:4594:10b0:1a6:53cc:7454 with SMTP id a92af1059eb24-1c9b94dfe3cmr4747985c88.27.1798035123677;
        Wed, 23 Dec 2026 06:12:03 -0800 (PST)
Received: from ub-linux711.fyre.ibm.com ([170.225.223.17])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm42829363c88.5.2026.12.23.06.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:12:03 -0800 (PST)
From: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
To: hughd@google.com,
	baolin.wang@linux.alibaba.com,
	akpm@linux-foundation.org
Cc: linux-mm@kvack.org,
	Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
Subject: [PATCH] mm/shmem: use seq_puts() for constant strings in shmem_show_options()
Date: Wed, 23 Dec 2026 06:11:36 -0800
Message-ID: <20261223141136.528110-1-chelsyratnawat2001@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: tmzr9xe8iye9grgde4nmd9smbgzxciw4
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 22B9D1C001E
X-Rspamd-Server: rspam07
X-HE-Tag: 1798035124-550826
X-HE-Meta: U2FsdGVkX19Ad4qPOFoxeUWp8q2SU/iKsxDpIHxPdeqEgbvIjb2FFXP9t60Qia391EBF6d3Ck0uUpsc1QLqwHisrHe1BgQr14ZUdvO3bQqsptnNzCzTuDPVKPXZHLB997TKbE+8cc4FGeGUzhz8TqwgRoocKxzFkrm8MNvWjt9xc6ykDNvlkpm8NSejx9aQO23/4YYgjmbaZih8+MNGmeXBdUbkA64Pt4YL5gwJt4va/GrZGCsAGpzKeFcWiTSrsZLVb/vxpgDXxEApYbr1XyuyuARMFkVvqn+8QmLcfkw63iwE4khg3n1WLyYE+7GGmrLyYy86duF71CQB4sEjO5wuIYeuw7JhcFaj+hspHNe43Muk9ue0hDu2xVV5jmWZGrPPNfJeGoUhhH7StF78RmcEWMAyr45xG1wT1QCUW2TWnz3Gqqy6QQyU6RI23aNPg2K77SoZ9anzoYE0DfNbn0JL1hwWW8tviPqi1DtUHWNZ0ZLt2NOQFDVEXgVgXfUU84r8PMaM+7n7w5A1mn/5wrTl/SUYNuaK6Fr11DXVvAHPBfOf/jakDtSd4wh6TwBxcfYPCP2zr4dh4ZVc+wWCf/VMHMJkB1WhXrun4qTcK0tQc+0tEq9+HtMrY5UFNoyM+oCruKFG9jWG/xA+kokXlwvfa/8cDY05A9DSithwaISN4vHAHHgafk4Im6ZOygbidNx1iO2s8Tj5t6hvrNuznzs47/q9CSGOKuJlGJ4GS/jSOe4mYMcS0WOY/F6X7gBx5rkVtkpWbKitXrDrSIhlRF+pvD+wsXYybrq6AtB9y05tiF2NNGXSWHFqFnlc8lDWe1Jjfdmf9So14trvd0GaJ2hQQ5/JCZxdwuXHGUqXJDtT05/9cVL2C4N2nMHbRXkC1qpuQVv2Fa73Z5si49pm9t/XLbshg/E5JPFC5a7v8sNr6htI7OcH+/L/dUplYKckTEncjUS1T1Xm2pVEMDqJ
 uDkuJFad
 xiFwRvuc57wr5hNUB4p4gLU8WRaIzhVDSr0Nqs8CE9mIAkI1Dd2sScv+IX6NfS7+Cxh3/h1UrDPbkw9LqK2eCk9o/h4/71WRSscifuSBtMArfuDHzAnBMfhOBuGAZcYKRnZyroA86sAhq3T1XirFFblwowwCq7LlhPJ5qhfKeQNNUsB09IDLysMu36ulvd3UL417AtV9+t8bj5FCO8OmFkFKp+1ZODEZSPIxRTkrMTAfezj3OYWKkqZ/fyFqDiDaeIYCgSoNmpdA8RPgVEWgo9NqLiLPBSzSm52wYxtBTr6csiWTydqdgT+Edx8fU69B0cIYCrDwZPeugbCz/Kg4OdOI7PT0g7X+0U6Ih9d+QR25sMoWKtZi4rnkBwl/PlFlMOxlQp3J8/loJIxQpHEZoT4QUxtlJHs6eyk2fvMieIt8+LMezWCzcY488B+iwJkwuXsyuY6IpFo4DERVqASoQbsFo3M+6Tzeb9vkqrkVeXLQddMpxSCAj4OyBmC1pgdvDmt6cB9YHTuI1BDfRRMsaFbdvjL7l4Gx5djUpRsmufLGgGyA5yIPTnMPZNM4NFwStI61xdJdYPBgr8ovVUCtX/8ChgBbn3s9lOqAWd9Q37C4sbFrDbDkgo0M3gHvJ6j2Enov5KZI4ek2qKD0qDV9n/7SvU21A0tGzHigvjjZy+vM9gbA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ",noswap", ",usrquota" and ",grpquota" options are emitted with
seq_printf() using constant strings that contain no format specifiers.
Use seq_puts() instead, which avoids the format-string parsing and is
the preferred helper for plain strings.

No functional change.

Signed-off-by: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
---
 mm/shmem.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 3b5dc21b323c..c8a4f43bdb31 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -4945,12 +4945,12 @@ static int shmem_show_options(struct seq_file *seq, struct dentry *root)
 	shmem_show_mpol(seq, mpol);
 	mpol_put(mpol);
 	if (sbinfo->noswap)
-		seq_printf(seq, ",noswap");
+		seq_puts(seq, ",noswap");
 #ifdef CONFIG_TMPFS_QUOTA
 	if (sb_has_quota_active(root->d_sb, USRQUOTA))
-		seq_printf(seq, ",usrquota");
+		seq_puts(seq, ",usrquota");
 	if (sb_has_quota_active(root->d_sb, GRPQUOTA))
-		seq_printf(seq, ",grpquota");
+		seq_puts(seq, ",grpquota");
 	if (sbinfo->qlimits.usrquota_bhardlimit)
 		seq_printf(seq, ",usrquota_block_hardlimit=%lld",
 			   sbinfo->qlimits.usrquota_bhardlimit);
-- 
2.43.0


