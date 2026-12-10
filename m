Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FA64606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pJ9w3aTs
Received: by kanga.kvack.org (Postfix)
	id 3C91F6B05BB; Wed,  9 Dec 2026 20:56:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3525D6B05BD; Wed,  9 Dec 2026 20:56:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 268306B05C2; Wed,  9 Dec 2026 20:56:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id EEE526B05BB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:56:20 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6EED11205FA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:56:20 +0000 (UTC)
X-FDA: 85526408520.15.3F90C7C
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	by imf05.hostedemail.com (Postfix) with ESMTP id 92083100008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:56:17 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=pJ9w3aTs;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf05.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796867778;
	b=Efv/2r2zyzDw4w+0ZGRldOH0HRP1JR5dS/ezjXtfu5LF2omOhyA9HdMY/bSKfT1nDD6Zlg
	Lp/by/pXyDxYS7GFKWiQLgt/6SLIG7LpK53luhCeF6TQZ96aNtCYyjrvBo8psUe23Oj3aW
	5vS7jAejG8EKpxvadRuerQGFP35vBlk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796867778;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5YPLMCnU9imOlweYUx/oFKw0rtNS2S3Svscs/ZaLUMU=;
	b=fErRl9bQ5SPy3aohaD1XwL51NKVRmYtF4UGILD0IX2lWWcPvzluIMBvJybRnBdh+Nj0zgB
	bJ7gwdvmOkBIaMW8AHylfmjCvanuDwRYiFGsIhxL9d/r++uoYD3tHtpmhuDoMRvnY6tiKF
	tOGCBTiUgvJg3NeiO9nq734+9Eumm2o=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=pJ9w3aTs;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf05.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=5Y
	PLMCnU9imOlweYUx/oFKw0rtNS2S3Svscs/ZaLUMU=; b=pJ9w3aTs5hDhnMQUb3
	c/ec/IdRkJwAAdtVUeQKFOf1gjkFOfP9Y/Sl6RQZ7a3/3wntmbFC6wZ8v+Q9g995
	t/ht4a5CXe7h3jXzTESZoAhT7jKpTiuI2KE41V3toHwuOowbUOhUvzh3FVpaXT8H
	iTek8I8eK9gJROeeE7Ag+RW00=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3fyK0BhprxhWCNw--.59629S4;
	Thu, 10 Dec 2026 09:56:06 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH 2/2] damon/core: fix 32-bit overflow in region merge
Date: Thu, 10 Dec 2026 09:56:04 +0800
Message-Id: <20261210015604.1486685-3-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210015604.1486685-1-liujinlong176@163.com>
References: <20261210015604.1486685-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3fyK0BhprxhWCNw--.59629S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFWrJw1kKFy8XFWDKr45Jrb_yoW8tr15pa
	n3t34YkrWagF13Z3y0ya4UZr1Yk3y7GF47uayFvw17A3Z3Xr15KFyxAay7C3ZrAr97Kw15
	Zr9rGFykGF92vrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jBLvtUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5xYQI2saBrbtoQAA3P
X-Rspamd-Queue-Id: 92083100008
X-Stat-Signature: oiu38j1sbyrh8pmp44zysuhsff71nhe6
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796867777-335284
X-HE-Meta: U2FsdGVkX18rhyJRgirjW8jh0KALXk17mQbgnJA/sA4XECnSIOM2MZ/JuxQnaxQyv9c+IIOxp/2HB0AG0dgG4thIGbX/EWN+O1DdKUa5oNwC7/Ef60fPPE5DCMUPWxh4gKDnIJa0Qr+xsoGKXf7fpU0Cb+C0IrCjvJ5WNsKElB6oMNG7/dTULOZ5KKRCtT6C0MtyeScFcHfK58WjDyZRg3K7/wbsxgWjZ2bjDqiIZR8OL4XlQ4vopDw11mrqYzqZtao9r6y0BOAKBqzVGZP+WZOhkZp+BrZ26U9NDCGCnaErwI4Pi9SeJ96PgQgCuHFIytMgnMSTxQrowaVTPnaCD1vEI63qlW7Kr8A1KPUtYfKAcUpi0fe0Uuz+GQaNYkQkoVcSzMayKu5GHYh88xDIrFtWQkYumZJGqzAt1WLl/KpgdoXwurhXLtWDR6E07vPl3RE3YSm61nM58n3kX1VIFlzVHu3czq++Lzy/lcf63qD17iKuMAJc857PT9aRJaMqs4J1xk5P5viY6YlvBB+grhiCgu4eF9IkQTQ5gPQ10Hc0GQhAGBYJdTPk/GhhHXgVL0Re+pVzmePXw3reZAvCa4QYJRBNe+D+6eJTkvk3w9zBs2BO8PIY8lt2NNlls2VrejKHBNhFBwMYqiQc4F3hm8cBngjS0v+GHIAHSWrJUBkGUYcYE+66G8tZ9X+iQ1q4OZqK6oii3CuCfpDvzS1CXI1rjyTXyX8IbgfnliaYHp1cZKFEzdhpWnnI5KzyaLHdpMnaCxdD42BpmQw3RPX7UWvzfytLDR0oWh+60nuM8iL+XmaRNuZ6njc3FIB7RgFpc6npEz8o9LMoRUQtt13V9M5iguW2N9ouWuAclYS9c0Yxc+Zh5l7E6e6lpXd87uH5H9odZX9H1Pfrw+m6wgSXwaS/KI6FCuoxiIbZie9dx239HwQpDeq4a7+p3xe8IOR49GuBqxf5Mh/VgLj5pb2
 +WbdJTCn
 rtLr0xfbd3/1vbyaWChkj/GIbRNNIGJ/D5/vdIYzh8ZgzN6SJe45pXaPlZ5Pys11f145dBU3fSryUwE+yUxtRXk+r99f8GQ5087NHPOP0EQr2IzTtsfWKfbvTfbrxzpNsTmyXpiqJOC8P/WBw8xSPb0uClG/yLTc4qThRf2Y58zghezaxWQ6yubwyQLX5j3rNpw7xPRRFJlMRD2LmmYNKKhh8iLHxmLawSV6Y0SdwI2fpgFh6sAdVTCls8bKV40gfec7y4a+VuQS0jeKdoKdEIDSvNdfS2VoZOCkNUdMDcAp72PsxP3jbN3WJxo8VPHhThgig8oC9w5lIH2ny7akzwGaKDTQRyZA5WH6Lp8ZP0cXbChYIZH1skQlQileTFeUGXAkDLrfDUDHTMgEqKAuIe+gu8k+PxWt2w+bVKtS3O3sSGh2FEXc6wuEsZGWBYOmfmqyOeTClhnRWiEs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

damon_merge_two_regions() computes size-weighted averages of
nr_accesses, age, and probe_hits when merging two adjacent regions.
The multiplications are done in unsigned long, which is 32 bits on
32-bit architectures.  With default monitoring parameters and 2 GB of
monitored memory, the age multiplication overflows after about 2
seconds of monitoring, since each region can be up to ~200 MB and age
increments every 100 ms.  The probe_hits multiplication overflows with
regions as small as 17 MB when probe_hits is at its maximum of 255.

The overflow produces incorrect weighted averages, corrupting the
access frequency and age information that DAMOS schemes rely on for
deciding which memory regions to target.

Use div64_u64 with u64 intermediates for all three calculations.

Fixes: b9a6ac4e4ede ("mm/damon: adaptively adjust regions")
Fixes: 57c6332f2548 ("mm/damon/core: introduce damon_region->probe_hits")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index f02b988b0845..f70bb650ed0c 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3578,14 +3578,15 @@ static void damon_merge_two_regions(struct damon_target *t,
 	unsigned long sz_l = damon_sz_region(l), sz_r = damon_sz_region(r);
 	int i;
 
-	l->nr_accesses = (l->nr_accesses * sz_l + r->nr_accesses * sz_r) /
-			(sz_l + sz_r);
-	l->age = (l->age * sz_l + r->age * sz_r) / (sz_l + sz_r);
+	l->nr_accesses = div64_u64((u64)l->nr_accesses * sz_l +
+			(u64)r->nr_accesses * sz_r, sz_l + sz_r);
+	l->age = div64_u64((u64)l->age * sz_l + (u64)r->age * sz_r,
+			sz_l + sz_r);
 	l->ar.end = r->ar.end;
 	/* todo: do this for only installed probes */
 	for (i = 0; i < DAMON_MAX_PROBES; i++)
-		l->probe_hits[i] = (l->probe_hits[i] * sz_l + r->probe_hits[i]
-				* sz_r) / (sz_l + sz_r);
+		l->probe_hits[i] = div64_u64((u64)l->probe_hits[i] * sz_l +
+				(u64)r->probe_hits[i] * sz_r, sz_l + sz_r);
 	damon_verify_merge_two_regions(l, r);
 	damon_destroy_region(r, t);
 }
-- 
2.25.1


