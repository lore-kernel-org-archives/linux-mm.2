Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA48E606A681
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YIDcdaMe
Received: by kanga.kvack.org (Postfix)
	id 856DE6B05C2; Mon, 14 Dec 2026 03:17:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DD956B05C3; Mon, 14 Dec 2026 03:17:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67E0B6B05C4; Mon, 14 Dec 2026 03:17:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 351AE6B05C1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:17:02 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9D0C71602AC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:17:01 +0000 (UTC)
X-FDA: 85541883042.12.74EF362
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	by imf07.hostedemail.com (Postfix) with ESMTP id 2820040010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:57 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=YIDcdaMe;
	spf=pass (imf07.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236220;
	b=GTgSq0Fcv8CS0UOKw1f9o7Gx6GNQn35B6jxH1Rt+R+MZd1T/JvaL+487V8ElD0Pbh1puvl
	dNmj3RWSS13UQ++YPFtozznyblJ7HnKp0WrwL0YOixzDob+94SQd4dFDeLwuriwejrba8a
	SYe4W82PK0UZ1bBUoq1lQB+VBf7ERzA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236220;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o+aq6Ha4xMoErfbnA/ZXbgL+IjM/Y9MDIvORI6Ka0vU=;
	b=xrWfHWszxEiTsOclfD2wrs0RKIh+JKEBp9CaeZ7/z8FQNhku7lklk8uh2Bw1h2TUbgUlbb
	PXLenfEab85TkDIa3+1RKCu22MTgwr1jtc9zVAFQPyqEMsDw1PvOxhOHq9e2dL+NXUu+v6
	sQGWLhpw+M42LR2r4/z1ykx2E5BuuJg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=YIDcdaMe;
	spf=pass (imf07.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=o+
	aq6Ha4xMoErfbnA/ZXbgL+IjM/Y9MDIvORI6Ka0vU=; b=YIDcdaMejytnBnyV39
	v259kMiWH0yT/DFX1N5gjTaQ3sJPt4z52+Zj7ll+vv6QW6JxPPWpQosAcRJqEA0O
	g6qd2SaJMPUi3betl1HTY3Sl3r3weJIl8rXNUVr4m9hYPQ3uTa1wf//7xtaJ/uGF
	KH0EdpHz63PMg/go4ucH7Lho8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX5pnrpR9r914XLw--.51307S3;
	Mon, 14 Dec 2026 16:16:45 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v4 1/5] mm/damon/core: fix 32-bit overflow in age conversion
Date: Mon, 14 Dec 2026 16:16:39 +0800
Message-Id: <20261214081643.3788770-2-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214081643.3788770-1-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgAX5pnrpR9r914XLw--.51307S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7trW7XFW7tF4DWw17CFyDWrg_yoW8Gw1DpF
	Z3tr18Gr4qqw15Xw15Aa9rJ34Ykr9rGFW7AF93K34jkFZ0q3W2qryjvrWYyFnFkry8AF4j
	vry7ua4UZayDJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jxeOJUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5w1HWmsfpe3R+AAA3i
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2820040010
X-Stat-Signature: 6o7y8xuukb7w8om5f1ox68wfq14j9hcm
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797236217-210836
X-HE-Meta: U2FsdGVkX1/jUaJBPluv6AqvKD8dghVad+RrGT2zAOoM2xvGDAuziVUP6lCL8xwpPAMhoEtwb8JQEGrTycmLx/gB7IWshJHFARnEdPaVQfcXk6zt5N12YkeZpJxYf4bVjk/ymKSWQ9KJTQWIGghTPr++EElgUqkycletKUJNwA5pJb96nBhN9H4yQ+CC3W8yKWfVpmxWs5or/mtJfibfCrxK0HdZ0UXI0D3EodDWj0MoTrgqYDjYWA8R2ugnuJUEflsQKIP7btoYmtXOLP8JhgmL4TFgDY3DrpnsJzCSKx2px2yArF8gX7WIHCnB82M5gnRYnWNQHvhdjuoFpBH71VhB7NA6F3GSymiqH63jJ6PKA7Zm5ne94Lr8FcfkBRTikYvwhgd1GF1JPpoBFamXHfxkkp1cgMT0tupjNmGlxNkckIRmVeSP8MGpwSLklpxch5uNOmkuoDeBLtEwYnSEPqDIQF6p8+e/L6F5z2KiaqvBAnSXm13+/09aAqhqAT3qjfKfvgUMOva3rScKW9RrRxqyfcP5umb4dIAMNtlGaxtsWy2y8qf8Vn2Jl99xiL6tbc55coLfS1f3CbIuPf8RUpCYvI1A3o5XoN4Iug2GbxzmqKRh/fZAySlGUuERWuzbLyYkewkSSJxOTCyIS+btexB6TvgaCPS6uZszWKlD5+Gr+vf/GgxvSzGARv9wYMMh+K9aHw1GYDytK+wdgRcGyBSvAKNY4svI/uNCarqbOBOdXAnD207sXSHKpHSL927bFXd96P6R1DVqrr3vFgHCfz1kU69GiZ9QYZQwpGccZASvNdKwk8VTwtXjdxJze+bDA4UcLLeg8Kji7/6mKTcu7VSu87NH2N3H5QgdVmvB+T4F8OzIDM5ROhPVYEij/WR7vyFEoqdNfKJ82hE/RplciA6UIerygiYoBnj+r7ojGih0bFjIdD4cphGxYe3DhdgqBjuG1p8K+gt2lEK93L+
 cm1BoWJJ
 E4kPb7q9pm7IVUIpwmfupvL2cVFbHVplAPgiW0xqBQc+70jDncGpNMOUVAb+vF7HrVFrhJkJvc7kBDbjer4vzx14MYasg66PNHOPvrW5Opmo8LGB9WlEwtGymQmJg0KqvwfvrSuWfJiO1DYgcsS/kv3Mkwi98sP9+Q4NBdb7/oVGr1k+tL2hf3nJc4omk1UWewupjB2lmE9sPHHtoEsI8d5F3EW/vJPYyIU0UCR+KkcC71GHExmKgE3exf5RHtPVm2zJ+173U2HCYQcfG3nF3CckCFVD9GDnyhWz4RIlmd1clY0k4Iu8irm9QS5TUQls6No7oyBE32URbWu0dBxOkzmD/adJI2jq1dzk76IQUhW72WN1Qs3xg203i9tHU9AtMvm3DOvocR6GP256pp5DFLEK4ZBBdwWu37+J+sfa18kaPd+fRX4isbPp2UVqfXooiw2fUEizHWU5uCSQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

damon_age_for_new_attrs() converts a region age from the old aggregation
interval to the new one.  The multiplication is done in unsigned long,
which is 32 bits wide on 32-bit systems, so it overflows once age times
the old aggregation interval exceeds 2^32.  With the default 100 ms
aggregation interval this happens after about 72 minutes of monitoring.

The converted age wraps, so region merging after an attributes change
works on wrong ages.

Multiply in u64 and use div64_u64() for the division, which avoids the
32-bit __udivdi3 helper.

Fixes: 2f5bef5a590b ("mm/damon/core: update monitoring results for new monitoring attributes")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9995df4d9a61..dad66a02d9cd 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -988,7 +988,8 @@ static bool damon_attrs_equals(const struct damon_attrs *attrs1,
 static unsigned int damon_age_for_new_attrs(unsigned int age,
 		struct damon_attrs *old_attrs, struct damon_attrs *new_attrs)
 {
-	return age * old_attrs->aggr_interval / new_attrs->aggr_interval;
+	return div64_u64((u64)age * old_attrs->aggr_interval,
+			new_attrs->aggr_interval);
 }
 
 /* convert sample ratio in bp (per 10,000) to count */
-- 
2.25.1


