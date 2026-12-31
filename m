Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43FE6606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kjtn71GI
Received: by kanga.kvack.org (Postfix)
	id 0D4BF6B05B0; Wed, 30 Dec 2026 21:40:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 086026B05B2; Wed, 30 Dec 2026 21:40:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB7D96B05B3; Wed, 30 Dec 2026 21:40:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D0AF76B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:40:17 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 432561A0A96
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:40:17 +0000 (UTC)
X-FDA: 85602724074.15.FD99A7C
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	by imf25.hostedemail.com (Postfix) with ESMTP id 0FDCDA0007
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:40:13 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=kjtn71GI;
	spf=pass (imf25.hostedemail.com: domain of caixinchen1@huawei.com designates 113.46.200.221 as permitted sender) smtp.mailfrom=caixinchen1@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798684815;
	b=Tu9DOapjs1a3KES+n+zMqQLVs6mKKRhnnOICLQA8/gcrntAJuKYhRlV15Y/LvTw/65VNYd
	Cmi3CJGYE8lsdev/I8dYCzK8L3B6qmOXqL0xkYgftcwplnUxdGaI/C+uz/1czwNPsSvykg
	Fm6GsYbVk6kv7EbsxMXuYYusU64YkXQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798684815;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eeKw55xdjZl8aNC79RbHNQXnYPkGcGWTD4BC93IpjUA=;
	b=y8qu48nfY7Ttw9WNlId6TB7FIUalg7EnhxJ+Rff3HFvcfM8FTSqLFwFdR2OK9FeCfkhhOp
	pmvzF4TE2Rlc0eAQvIBMRRFomJxWC6ENSkiU3Z2x08SQUzr9vyN8eVWo3aGMo/CMCl+QF+
	/yZvg1Nh7eyV3gfvckMPBxW4LXzNhPQ=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=kjtn71GI;
	spf=pass (imf25.hostedemail.com: domain of caixinchen1@huawei.com designates 113.46.200.221 as permitted sender) smtp.mailfrom=caixinchen1@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=eeKw55xdjZl8aNC79RbHNQXnYPkGcGWTD4BC93IpjUA=;
	b=kjtn71GIXMQ1RL/URcuPfUfe79GdcCjvlogmzRsylVRZBDMJQMn6ECGec+/h1XfOR4r7HFkhy
	C03qJTys4b3GydIcnSqidJp1/TV+YkLTyUPs0cgj0dtr8hOSpRzgjuCItl9KStXeGv/e+kA40Zu
	VTlI6cGEkRck/biKaNnIgUo=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4k0B2W3KnbzRhQX;
	Thu, 31 Dec 2026 10:38:27 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 38EFF40584;
	Thu, 31 Dec 2026 10:40:09 +0800 (CST)
Received: from octopus.huawei.com (10.67.174.191) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 10:40:08 +0800
From: Cai Xinchen <caixinchen1@huawei.com>
To: <hannes@cmpxchg.org>, <yosry@kernel.org>, <nphamcs@gmail.com>,
	<akpm@linux-foundation.org>
CC: <linux-mm@kvack.org>, <lujialin4@huawei.com>
Subject: [PATCH v2 -next 1/2] mm: zswap: refactor LRU stop tracking in zswap_shrink_ctl
Date: Thu, 31 Dec 2026 11:06:42 +0800
Message-ID: <20261231030643.1408630-2-caixinchen1@huawei.com>
X-Mailer: git-send-email 2.18.0.huawei.25
In-Reply-To: <20261231030643.1408630-1-caixinchen1@huawei.com>
References: <20261231030643.1408630-1-caixinchen1@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk100010.china.huawei.com (7.152.184.41)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0FDCDA0007
X-Stat-Signature: q7r1a6iwai7kk8ysdfzd83t98iri4rkt
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798684813-328045
X-HE-Meta: U2FsdGVkX1/BJ56FQAKFXssd8IM39i2YvYU4+h1tPQaxqmL/HyQe8xIgziIndvDwx5BC3wJjxD1KAiM0Pem9XdE/8IjmTgbA12qzmehy+BWy7IM8OlFgOAz9VwNLdwUGJfObTx6O21KLoyT0L9zcF6FLigL6CYkuX0EoNxEnnldzFUWNp2lG0RVlARdt+D4W9wISvMkCOIHgBMpbf36BwyvdI1x/5exEGwPzEhKPQnkk7C+Cq28rV8nB0t/bJ8HDupyLTfhqkWlSxaXFutLTQjp2gdG3u3f9SPoPPYT7Sg0Vm3K0J5nHAWh7LdSXkQgQXdr3mSpMjWwKoN+gEuLg3XramwWteF9DzTvLT/uJghBAPVtYSv5RgZYAoXZf5ify+iRNW3hWm6lDBv5CtofDBzZiA/jrn+M0FxJPHzBpvTvC0tSNbCvmDOXPFnRii6KBKjcgZB07ZyGVVHxbbLrOtXaeEfOf2H+B+4NJe7ly96oHhbhIQ27xtH2Sr+vfO+VYSZ6TU8/TW9/eKjjXvPxklfnHEFD3RLGeWES9sJLHTn3/5PLWMrcdbYqX/CKTKaL42SB2aC0V5vDOkhZfvnOKKDMK1CuO2iSMGEWetKIBuAcUwNnX2GyDLmfbo3POsu5ZGUTYHLOTnZXuP2JHkVVcI7ZPXq/D4BiPrmm5kLkhd5b2wFYv0XfOtwwxt0zRbymfYj1CAMfl9jk/8idOY111GmFZ1hNjsXq9wK7RYwOW9y9Jb6MYrBUwl+9cQm+UT/gLoN7fdUAwIGVcBGHh4EjIlMN0mnkyvXjD3rbum3WpAWrDZ1Q6QKQzcphAy9NmBKa60HUUFf27LjMgZ5D9ixiQalYfOPVHxU1NkxyU1J4iI6GrlyiJF0m+F04r0xDtEiJzqzBsCf4TkMMIRlnQf+gsv6hadYjp6wt/my6NVSYOQLFHJfm4ogCUYHvwbEe1EYUDhcuLD85YV6NdWfKgdtR
 ber72Qyc
 aTkFyQ/OP+VB37E6ijsNiZ/Y+HWAUu3AbnpFZmFZmFOwi5M+5I2/tRmtXaTpJT4XP+RkORw2CXb0S4ca2Y/EsXULuOacm4OzfPljYDGKSGamiLbdgYFmS7T6uqcusIXs++AdqWqW+pCoMuaMgs6VB0BInuWdpP6dqONXJYHU+QmivKFQImjno2yFb1OS21Fp0qiaaX5saytd/hjOSDB1vG+lDNWJ4ekhFFhqhHuNk8pHy+cL+gCASjKnG4zBM+vaJfdOxSciuP9TjTehx/F/FFAE2fG0A4ZAoXViN4hl8x+7Kbkfnh4e7vlT8JtpoVuXkzZUH0GDdet9vyEBeAccoWJu2X+VVgdvZHbttZsdK2EnbX0hsPL72bEm4H5ugyzbG2bPm9sLCHgWLjF2ZPHJmbtBwLSkj+YCEysLVWWkWILZKnrfYt7OnqlTp4OtUG/oG1m4/CAQWGQyw+P5FePLvNHK7uY6xMiAQA7JkhM7KwWvaB9M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

zswap_shrink_ctl currently uses an output bool pointer to report that
writeback encountered a folio already in the swap cache.  Replace it
with an input flag and an output error code:

- stop_on_swapcache requests stopping the walk on -EEXIST.
- stop_writeback_err records the writeback error that caused LRU_STOP.

shrink_memcg_cb() now records writeback_result whenever it stops the
walk, and zswap_shrinker_scan() stops if any writeback error was
recorded.  This makes it possible for callers that walk multiple nodes
to check the exact stop reason in a follow-up patch.

Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
---
 mm/zswap.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index cbaf928f869a..7306906f6eef 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1053,10 +1053,12 @@ struct zswap_shrink_ctl {
 	 */
 	struct swap_io_ctx io_ctx;
 	/*
-	 * If not NULL, stop the walk when writeback finds a folio already in
-	 * the swap cache, and set it to true.
+	 * Stop the walk when writeback finds a folio already in the swap cache.
 	 */
-	bool *encountered_page_in_swapcache;
+	bool stop_on_swapcache;
+
+	/* The writeback error code leading to LRU walk stop (or 0 otherwise). */
+	int stop_writeback_err;
 };
 
 /*
@@ -1269,11 +1271,10 @@ static enum lru_status shrink_memcg_cb(struct list_head *item, struct list_lru_o
 		 * Also stop hammering if the allocation is failing (e.g. hit
 		 * memcg limit).
 		 */
-		if (writeback_result == -EEXIST && ctl->encountered_page_in_swapcache) {
-			ret = LRU_STOP;
-			*ctl->encountered_page_in_swapcache = true;
-		} else if (writeback_result == -ENOMEM) {
+		if (writeback_result == -ENOMEM ||
+		    (writeback_result == -EEXIST && ctl->stop_on_swapcache)) {
 			ret = LRU_STOP;
+			ctl->stop_writeback_err = writeback_result;
 		}
 	} else {
 		zswap_written_back_pages++;
@@ -1285,9 +1286,8 @@ static enum lru_status shrink_memcg_cb(struct list_head *item, struct list_lru_o
 static unsigned long zswap_shrinker_scan(struct shrinker *shrinker,
 		struct shrink_control *sc)
 {
-	bool encountered_page_in_swapcache = false;
 	struct zswap_shrink_ctl ctl = {
-		.encountered_page_in_swapcache = &encountered_page_in_swapcache,
+		.stop_on_swapcache = true,
 	};
 	unsigned long shrink_ret;
 	struct blk_plug plug;
@@ -1305,7 +1305,7 @@ static unsigned long zswap_shrinker_scan(struct shrinker *shrinker,
 	swap_write_submit(&ctl.io_ctx);
 	blk_finish_plug(&plug);
 
-	if (encountered_page_in_swapcache)
+	if (ctl.stop_writeback_err)
 		return SHRINK_STOP;
 
 	return shrink_ret ? shrink_ret : SHRINK_STOP;
-- 
2.18.0.huawei.25


