Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4000A606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fdjS5aks
Received: by kanga.kvack.org (Postfix)
	id D3E3A6B064D; Wed,  9 Dec 2026 21:49:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE04F6B0650; Wed,  9 Dec 2026 21:49:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB5DC6B0650; Wed,  9 Dec 2026 21:49:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9378D6B064D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:49:50 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E15CAA81D1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:49:49 +0000 (UTC)
X-FDA: 85526543298.14.9BFA897
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	by imf19.hostedemail.com (Postfix) with ESMTP id 68C9F1A000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:49:46 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=fdjS5aks;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf19.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796870988;
	b=hYR8IIoeOlZzdkIveqf/aFUpuPYBwkTwImJNgKykk/OYrOfov9OhttUiJ3Ba5yVDEa72DM
	53BmQFRViJb+aWGy5Nq62ObaiTx6TNVaDLAV/vGRLOVfI+pxKvAOlfaFRKo6s6d5keWefw
	iZ+2GepiPi3xqxqr5j1Z7RhfHWj+98A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870988;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xhy/ESGSfCMub9zUf9kVWynbxcVfruTgsSN2/zq5ibY=;
	b=1SFlaLnEEJZfOWFtTvGp5Pof1xP8ScLNGvVVAVXJftkLw/8IeT6OfTn/kMB0UbR6WjxHoc
	60V5jBJ+G/OF63BVtuB9eSy5xtWDsDvKIcwnVqUvbrzYXQZ0f9BgL2mJkZlRYe6vsgmmCz
	4Wybs7Vgkj6CIZTbKPi1LYCQieKkfmU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=fdjS5aks;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf19.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=xh
	y/ESGSfCMub9zUf9kVWynbxcVfruTgsSN2/zq5ibY=; b=fdjS5aks/J7cxXmiE8
	AXpONMMinSayxVZTF62A6bPeZ7uKR0wkFtcdHSO37IAZ0ujlSk67oHjMKQWjXtsR
	Ee2jZxvOYQW3P4v4vwsiXCxw+5UpNoSmfTZj6/isYhPrW/k3EGBMdBfcWczI3ntD
	7VbBiCtkw/EZ520bx540fOSDM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAXoJ4+ExpraLOfKw--.59516S4;
	Thu, 10 Dec 2026 10:49:36 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v2 2/2] damon/core: fix 32-bit overflow in region merge
Date: Thu, 10 Dec 2026 10:49:34 +0800
Message-Id: <20261210024934.1501204-3-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210024934.1501204-1-liujinlong176@163.com>
References: <20261210024934.1501204-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgAXoJ4+ExpraLOfKw--.59516S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFWrJw1kKFy8XFWDKr45Jrb_yoW8tFyrpa
	n3t34YkrWagF13Z3y0ya4UZr1Yk3y7GF17uayFyw17AFn3Xr15KFWxJay7CFnrAr97Kw15
	Zr9rGFykGF92vrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jBLvtUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5wA2SWsaE0BS3gAA32
X-Rspamd-Queue-Id: 68C9F1A000C
X-Stat-Signature: dwiaztc5odoxhngpps8rf1mg1aa1wbj4
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796870985-318689
X-HE-Meta: U2FsdGVkX18Q8eeyDD+aTi2wFJlXXZdOSeHTlxPKViAU6kLTsafv3wZGRYuWQevVlWbWhg4XQqQIYsXR9TLjWGeoIuhuEe0mDtLviOhSFeKqzLM7XcVgWCmqlLLu13e0injWpWQbI8/rFHwSafjKwEN1rnT1q9QmArv4u0AkFqXrvEPcS+s5hftsBvWf3lNM2ca/0UqZheN8ZQkA8hRTM/LRAbs369fiBqXCNaYcdLQ/flx0ktx7dud6m6YiD9BzbYUMNCVpauwPBucmcCkVF8NDxY9kh6cTpflkUCrqrI1HbyFdfrxRZRYYx06t3N8d/2+K1kOr/Lsnt4pD3kuyDkGpytWlv3GZpmnjUlmglc4X8QxxALN8ZDBI4eMGAbXCF3mBT5Y+pkuWdYtNt5I5uY2yWFaIbQxXgK6SNXpoyxTs/+6WiNEwiPbBQJ2ci1Cb5W/oqLZf2uVb5au9an69dHtttE0EZh7z9kwR2FGe8i9X2UJUrSHpg504Y+QmBZGo3Lo/k5cn2GXIYK+/2JM/T9CrNvmyl82WRN25vV+CmgadBjIl85wpNu95C7eOfnSz2n77CcJ9CdT6mlzMoM3zdfHoYksJqxxDK9Xub/dmTxf5D68sN3AsUx437QBYmX7pmQROoREV9PkLNJlCiZ5iY7kxprhCzgV0HTXsuD4KzvcdX1RDD8XkSXITf6gbUaryBNKlZaVUqdfgwzK2DUc6XE+UIKVdEtrByjvO5cyCi7tqDLCZWaWg4eXNgy0e1WkIjuRp65U83hWgEMD7XsQ0ZvIlkBaSkE939PYcmHYWXB0PaZppVO1qxNpWKSrN+G1HNQP6Rx1TWmbedLkysZXtDRyvNrspAJs2kdHptQqyXVT7dem+WXp3oeIfJAZjkBloHxERM/PJBqpf7mEoXNWHHzswPxr+Z5ED8wZMmATRbRKq4rrydYSs5I83h1V3as52FBPRzX7ua315b0FSGZT
 yH2c4ESc
 sS4AydAHydnbanGyfcljkcX4E49puHVzxtl5zXrnQ6zYsdYFZXViA0KzLp8DYIYZpIQ6zwkvBjX+NfZNLnCvfT1ROvM3CuHuUMbbpDHNd/c+TkR5WOjf1z3dU2lT+BJZG5fvcyMUWN4uaUjqz29Sd/3IivlycDtRfneK3t9Lek4an6mv0M0YYavd1QFnFfabkHyoipvJk/Fm9OyJPhew6zzuHSQctpE1wwp+WEd1pVAJP0jeffyL2PsPH6MFobrnY4P4gC3Vw3a7mo9x7KPNGTO7qpr3Z7CijQqO9RkA/C9tdbkdNoG5DivpM2sfaD2NL8tma3Kx1/Q961kyN/x0DHlhaj/hmPFNSK17lG7ZFNF6EJfpgYAAcXISTVjVQPI1Y1C8lXm3wnkOMU6o1u7DgwFexN3KHLn0cduE6w/oazvyE2ZAGEfKNuHFJSFRDQuJNgtbBlJbBiVHmlU8=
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
Fixes: fda504fade7f ("mm/damon/core: account age of target regions")
Fixes: 57c6332f2548 ("mm/damon/core: introduce damon_region->probe_hits")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 046f9acb1362..7c4b0e0d78ef 100644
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


