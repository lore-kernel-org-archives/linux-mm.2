Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FEA0606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mgAoA7nK
Received: by kanga.kvack.org (Postfix)
	id 725516B05BB; Thu, 10 Dec 2026 22:09:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FD4B6B05BC; Thu, 10 Dec 2026 22:09:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EBC56B05BD; Thu, 10 Dec 2026 22:09:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 34BCB6B05BB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:09:52 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id ABB401A08A2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:09:51 +0000 (UTC)
X-FDA: 85530222582.25.3AF7777
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	by imf04.hostedemail.com (Postfix) with ESMTP id D32DB4000B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:09:48 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=mgAoA7nK;
	spf=pass (imf04.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958590;
	b=CFL12LAPSMGPcGm8koYoVmA6kUcjAjqTZf5d2VRs0tCJ23LGTuA+OBdM6///G2z0AH1X+B
	RZ5XXB5U4QxMfqECB0VO27Ji5UIoe65wO74tIxSbxQ5spHobrR0wBCva0VCUmhNj8vn+q+
	dhoiUfmY6Q4EH+Feuam7U5y2LfH2X7c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958590;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RLiidAGFszSEjMLp/nTPBp9URwGQWNtRCllFSjFRQBM=;
	b=m+4uHHwwjhMGm5Uylf6dzbYeushGNsw06PNu2XcdsyvFButXfz/cNtkCcXj29AX5BnmiH0
	sj12Tm/p+HaBUnqfECv9injwz6qXW8mJ+MGr6IdwiZM3soIJ5UDaujFnv5Rej4/wAI0wTq
	E2IAEPulEwjv/5JrBUsTxDA8CJDxuTQ=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=mgAoA7nK;
	spf=pass (imf04.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=RL
	iidAGFszSEjMLp/nTPBp9URwGQWNtRCllFSjFRQBM=; b=mgAoA7nKQ1tXVFmx1W
	/IjbM/CtE7rE0sObeXs1HO7uxG6cI9Ts/Bc3ILiGRHeQ7hOoCYBTR21DstyXCWep
	KwKcpBio9wGTsAaC4v+D9URrBCrF1uUdgyGqduKbZwKEZF/MQThCeRGxZSjOf8oN
	UxYetcVyCqdobvFCJx5WIsHh8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD339ddaRtr4znhOw--.27094S6;
	Fri, 11 Dec 2026 11:09:39 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 4/5] mm/damon/core: fix 32-bit overflow in age weighted average
Date: Fri, 11 Dec 2026 11:09:13 +0800
Message-Id: <20261211030914.2026084-5-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211030914.2026084-1-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD339ddaRtr4znhOw--.27094S6
X-Coremail-Antispam: 1Uf129KBjvJXoWrKr48Cr48Xw13Cry5CFyUJrb_yoW8Jryrpw
	s5tw1jkrsFgFy3Zay0yFZrZFyjy39xKr429a90yr1UAFnYg3WY9FWfGay2kanFyFWxGay3
	Zr9rAasrWFyqqrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jsuc_UUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6BMYK2sbaXP9LAAA3z
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D32DB4000B
X-Rspam-User:
X-Stat-Signature: t1uj6b8w6injegcknttmhq98u5tzewyf
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796958588-791826
X-HE-Meta: U2FsdGVkX19cG72jN8UWapgypGQaPlBHx6Sc2rwkU0dSa8ZiuvvsfGUx8oAiRE1QO/ybclIJ2laDBbt7ZcIj0urO3Zb6QKLA2pa4aYNGkFu41S1mbFfg3iy0SaRSqX4wO3zJX0sbIA1AVXqSQJW8HLLzIWPUXrQUl3TCCEXpioJnEgna7vMivMSIIAzQsm/011iPjNiQkSQl7d6/cmJWCDUbcdbtgQnbgDJs3q/W+L56qHWgDO5qnaLMNGaNpOVO5VjUy/h10Qev+C/Lsy4v+RlSaHOOShOvfgNWLHTECPrdhPcVhYDkDW+LyF0egGSynVHnpvBxLt2zGiu1+zen4DcoglKEWwJmPRbRFc68Vgm0T4Z/nTYur/LtLonsdf3CaBal+nuKVS2NXVyVazMI5JCPgYOd+uCJp7mE32tlKekfvwL3id5+oEloQAgSb/snxN1E6bROmT76ohvFGv9IVbpa66mjtBBGujVSscEBb/5384rGMQPGcctYJ/qmyP125+sRHV7+x8jPQmCAej0sxTTMcf/FlRE8YKInBgK6sDq/gnqkk42skVYY9gTi7uepXZwIqfyvUhQHVfxvL3alDowHCp9IT3kBvk7yqrKxZZctDSfkCBagluWfxefcZEFul/NR35yim5NcRwTx15YpY8RVV1PY0iFDFzrxqCFXax2sMtyFmNV0nv5Woef2d5KmLLcdEULE1+YQu+2pr7uSdZ0c6N35azJhi1MGsxOdBd5F7nC5QtvBtd6OkF4eHa0F0W2OUhD9mYNVqDvrhNAquWuyPrpVeKCP5kppraF2ftJ1qkzZdGp1DG91mHytGwCv/lEi6w5z8Ej0QVdneDpldEEnkOVcyMsq459h111ap/9Ath/kAt9of0th0foGe5d/zNu61J/hwcTA3vyLJauvicKUGQnkOvlyNxbba3yJWF7QlzO/CI/161Tlr+eXJfQ78qeXvZCpQET0GFxeTfu
 er+BOaEs
 8Y0uxTmnoz7IVSobbRdMILygWjj/09nEq+dYeCvNxbTWjkWwp0PlN+fm8f7vszFkBjzgK1Ich00L7zwzjI7w9omZorpErtuF6vuyRpYayvEgqWZVFtUfObDzsJiHOlxNgdQ2uBI62ydaUGgLZUSYO4HPtPqa2D8tFZCLCTEV4JsCVxIwjN+W/eucvQGHXKC6jxLnxs9C8LJ9i7ITMmY52laBfaCAQ0DbVjcdQQxoQ1XPJg3smt/epeBvxZhyYE96UL447BO0g0h3eDGXjgVjgwV2gTsUEKDlns9boZaNakaAdV6HM6ltXXYZW7v3FFj4/uAtxMaYDgKSAoD1nHjwSeObnqlcuhF+7zvJHMXMw0UCv8/lPoqcDI0bhvgK9a6Ag47vfPjmQjtv8qwakpemeMZKyubWs9v/SXm4NqP+0iRxD8AOqvN/fHzOxO07hJR1OY9P0Is8qP8y+U8M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

damon_merge_two_regions() computes the size-weighted average of the ages
of the two regions being merged.  The multiplication is done in unsigned
long, so on 32-bit systems it overflows once age times the region size
exceeds 2^32.  age grows by one every aggregation interval, so with the
default 100 ms interval and regions of about 200 MB this takes only a
few seconds.

The merged region then gets a wrong age.

Use div64_u64() with u64 intermediates for the calculation.

Fixes: fda504fade7f ("mm/damon/core: account age of target regions")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index ff323d74d3b1..067def2627a2 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3710,7 +3710,8 @@ static void damon_merge_two_regions(struct damon_ctx *ctx,
 
 	l->nr_accesses = div64_u64((u64)l->nr_accesses * sz_l +
 			(u64)r->nr_accesses * sz_r, sz_l + sz_r);
-	l->age = (l->age * sz_l + r->age * sz_r) / (sz_l + sz_r);
+	l->age = div64_u64((u64)l->age * sz_l +
+			(u64)r->age * sz_r, sz_l + sz_r);
 	l->ar.end = r->ar.end;
 
 	i = 0;
-- 
2.25.1


