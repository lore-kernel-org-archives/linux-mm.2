Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D320606A33F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ccLcnmsX
Received: by kanga.kvack.org (Postfix)
	id E39376B05B7; Sun,  6 Dec 2026 03:49:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D9C416B05B8; Sun,  6 Dec 2026 03:49:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C3C5C6B05B9; Sun,  6 Dec 2026 03:49:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 993EF6B05B7
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:49:31 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1ED2C140385
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:49:31 +0000 (UTC)
X-FDA: 85512934542.17.FD48AA9
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	by imf24.hostedemail.com (Postfix) with ESMTP id 48EF3180003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:49:29 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=ccLcnmsX;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf24.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.171 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796546969;
	b=vjmgRmEKJaCzRNcKN0DNgg6r5SIl7NAGzkVpcyYVuE9wum6P4hP7al8RDnlQCQ7ReqE+PJ
	U5XL6sJaqcPymGJEYj4wXeRhyW7MoMsTPWjy14U1toS1OysnFiWpY7bTi+ZA/dIHqQsVVn
	uQGFVCxxqjnXvXn3qu9AZFeEfGA/1/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796546969;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nLAa9+tWYNV0YyXc5Y4tXCwlXxBFCUvge8+FJHH0+2c=;
	b=rLVjq8W/lbyORPpZtEnb/RNLYW6fgbkavj/tE7CSFki7aKfJTDSGmGUPVwZKV4dJpmp4No
	Cl+hOGNzZa9cal9bRsHMzWPMx67ZGIbIFIjVyn/TS8BbS6VvAB8YRC2Cn1IWJo43YdrEM9
	UxrahzbL1qw2owaLaHTKkmVPkczHrmk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=ccLcnmsX;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf24.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.171 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38699cf08dfso3438977eec.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 00:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546968; x=1797151768; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nLAa9+tWYNV0YyXc5Y4tXCwlXxBFCUvge8+FJHH0+2c=;
        b=ccLcnmsXbxJHdqot4FSIG6ITwCogrlO3v3BF8Ba8AgBW4kfX2YU8U+ADu7cbuKCfo8
         s6F+oDjQ1IRJF8ynL8iLlwPI6w8TQKpZYzuUDuw5lXh3LoGMtiPq/wyku2g/YpbrWpC5
         pL6bDw0NFB3RXVcUPJq/uowXEquzjWYfe0mis=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546968; x=1797151768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLAa9+tWYNV0YyXc5Y4tXCwlXxBFCUvge8+FJHH0+2c=;
        b=G6UNm9m+dKvfRF02vPRdtCKjvgv16jyJX4tprB9nVb6/B1arDHLH9UZcaMorMe487B
         RwLPPs0DYPxp6SfPFkkt4OvyTHxNd6TCK4YRJ378eHR7ow8r5i3neLv8wHpZHxF5fek/
         ykPdD5OgSUaCkjUxSDnj/mk48OUrVDWg3yn927A87KF5WnfO+0sKwnAXAW8q0j0G1ssp
         g8GVyN8TUr59OABvsXytODVppWE4cVXa7PV6JBewVnWyRKsrXaX6nP5B0r9CZ35bOwjs
         WnAAGtdH88o41FpIcBw0SLroiP4fo4DQM4wtRJD0WMBx5aQw0DIEcdbkWZ9bgWB2+Ult
         BBxg==
X-Forwarded-Encrypted: i=1; AL+hErHZtd1nayWxwsgj2RdtzoVLcO7B56T8aelxlJ+Ap52ouFEI/zosO7QPHNoEos4IrsFc84OAeOppzA==@kvack.org
X-Gm-Message-State: AB4q+uEgC9yyZW8Dg5zFneIM58FqHgfmlDZVxS4+wipW12npyXmItGYv
	MiewFG1L22MDPf7EbRdspEKe028NE54zua/6kaknTnuxTtgGx7PojFMv+5MvLNzOpg==
X-Gm-Gg: AZFdTZeDLUO2uBzOR9bOFl89RP9V1MsE+bT/WkknINo0wiCWdKvl6xpynOMGE7wsd40
	ce3uVXwRPqGVEXcmaNHCWsrJ/BUq+VdCYb3INKijfoaePJtb5BVVdGWw9WzFCNo4SDNxs6xd5pO
	8XoxrJ53TEMdXDnH1vGYSkxmqjwkdmr0Jr4kFDneDC4xEfhtxfYtSyT2vMTVJZU6vKki4ltlQIj
	F88oul3tcfj7pe3G7RhJ3qO6f9vD4XOCRjFh9fw/9cnN517qdplenvxoek/+yjzjebirxec6orC
	u9kAKBYPIZvyedwxCvkqhw9Zrx7nLcFLznBK84CLS0CdeqTHHh/sSGKznahH0OFjm0AHmVsnG20
	zmm8jZ0RLGhXzO7vw4kHDgObyYUQxYlaLaeYwovLWSm51U0jvFD6c8+bY/c9uFFcdgZOggVS7ZM
	qSFrNhGXVxGrBQ4P71etekz30LRhp23SK41yZrwvmx5+cxTw4qgdFhA+UFDeq4GHjzDwJOjpLdJ
	hVhInAeNcoOTHSQtTL9nwqjdCN9zherLMQzA75VGO1g//99OsO9wrV9lkW2j5lefjFBrAD4bdQH
	VkJ1YFXZ0PfAHqn/M0V3inkaU4rrjf0IPeySFmKQIFeWK1QqBA8ehnPNd6HkKapEiUAk6zbKQa2
	CqKqQA2ZE5tuoiD7xNg==
X-Received: by 2002:a05:7301:5156:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-387520ee706mr7682472eec.6.1796546968117;
        Sun, 06 Dec 2026 00:49:28 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:27 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v2 5/5] zsmalloc: back off deferred compaction on no-op runs
Date: Sun,  6 Dec 2026 17:48:54 +0900
Message-ID: <20261206084905.2849666-6-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261206084905.2849666-1-senozhatsky@chromium.org>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 48EF3180003
X-Stat-Signature: 95nwg3hhjz8ysat5gxqa4r4ew4kto8i7
X-Rspam-User:
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796546969-608877
X-HE-Meta: U2FsdGVkX19HKbnyS1gf7el86fmD1jdpvkwneJ0MUIDoDhbe7TxJMNawSSIiSLHzhlWuXXdVkJSx2StVopd9CmhRW0I1oMTjy+oVElgzIaawYTOMd5Hv6dx8fX3sMH75H7FrP1kA/7WHaJ9pzIE/dgUvNfIU8DFfUfWjIZHm7XGukvS9GjsJg8A4N1NMM9SsFDkC8v5NAx7DPT/Nm8j9fqGNHLRrxJ1Yk8JFvfigtfQcNk2a7dziwgmQyY24xE/byG0GOfH9WBnBZoaJMLtWL9NLlLfMLa8p1/fChZoSOPHF4u11jxezk1YyBaB3Jl7699iUhxzx7tVoZTq2y/UT5y1zZwbc8MrrpkJlv/w7ndtNrL5xWFqDWSi7HTMW6PTdy7a3JsRF+dtEDbWTtXnpnJojOTcL116hjgcCJcL0qY56LVvVyp/0IYCZ0OIZwic6wUxqQnI5FSxsMqjX5QuauRjeU1qHS8pnoKgQ0KwZt/LaXm9S+8VFrZ33LF/MPZL8utc1mW/raoq4yGjjBFaYWx9bVbz/vL+pKyekbOQ2A6MelhfMZFrZKgXjSi4JrqLeu/wAjn9mIIVCM72MHsnZRPElTw77kx9rq2hFSxTU1vzwkZs6Toe90cW3OD2vtCI4wYcgIGnNem143ad07aDc5tSAm/LKPeop3ew4rRrOKNWk6ufvyZooSwDYnpNKfe5mcaPbytlhpvl+Jw4CkjBoP+rduBkNR/7virATRKc0eJt96vHCfmRSaYEfocFHXMEbMOe7xDq6Pyin9YNB54ih+oo7Zij1iDOegaXLZDboSHbEVfGB+GvQ16hU/qMK9JzY6jYHibBQlpS1W9tPR8dfLeZUtHa5aEdgxELdidqIItp1fuU6xVQElHZk9ty8DTHU65M2DSEFGGF43f4TZ+tV0s5WgkGBRHrYdfyY3vaMFZSs2ca8dqGJuggovGYpmkLQnw+tOl9QPjJFy/H6huD
 nmISMIgd
 /1at07oBS1IWLQmyc/RH2lZFAVciUViNpIMgYmVDk5QcO4jjlTUovKmfYODS/Svz+7327MU1MbWNVdXWqh7hzNWbeju3xcwltlmnMBdgf4+WRwwfSefI7l7BTGx6gzzJQY6ewfEmKgr9roZ5b5AhjvxgXCz05HNUf0nXaqr0MsVq5ODxqcgUFvPjXjXVg38KE71Jl8NI2j1hX28ZDqF/ljos3a2nUo56FQ1VjXq6FryHjdwbdtsIWEs1p+jZb8xY38Uery8XijnCUQf8Clqhk/33Ml5/RpIUKoN9GS+FzNQVfHWMknwi7n12KGznsYz7LjvZs34xDfbwlRJMujKUUIWASwDntCmCr+JvRq+y8oykSe2TUp9QRJoHIUoUhw+BtIVvfvLDHYIel4nTzDRJbC2NeyVI40F7JRkKQsGKEDQFSz4DcpjgLvBoFGyCaMF3hefm94alhkVnCcP2M+7AvC4IHE7ZhSMQxm7UNBZZV1YCrBMJStgC/iHD+mNX2i0l3p4qaFKuZPaI1x2N3T+/SlKdeTxQ0H5HXwRbLB5qdvvGUVu17PKgvl4Y1zsKTyzwFnQ3fKXrDW4o+9bYwcKsQb7EggUl3AurtO/H+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With a fixed 5s delay, long stretches of below-threshold frees or
contended compactions that free no pages still wake up the compaction
worker every 5s.

Follow mm/compaction.c's defer-shift pattern: exponentially back off
(5s -> 10s -> 20s -> 40s -> 80s) when deferred compaction has nothing
to compact or fails to free pages, resetting back to 5s once compaction
makes progress or the threshold is changed.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 mm/zsmalloc.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index f5a0f9cd4393..5cff1eaf364a 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -43,6 +43,7 @@
 
 #define ZSPAGE_MAGIC	0x58
 #define ZS_COMPACT_DELAY	(5 * HZ)
+#define ZS_COMPACT_MAX_DEFER_SHIFT	4
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -276,6 +277,7 @@ struct zs_pool {
 	struct work_struct free_work;
 #endif
 	unsigned int compact_threshold;
+	unsigned int compact_defer_shift;
 	struct delayed_work compact_work;
 	/* protect zspage migration/compaction */
 	rwlock_t lock;
@@ -2156,26 +2158,41 @@ static void async_compact_pool(struct work_struct *work)
 	struct zs_pool *pool = container_of(work, struct zs_pool,
 					    compact_work.work);
 	unsigned int threshold = READ_ONCE(pool->compact_threshold);
+	unsigned int shift = READ_ONCE(pool->compact_defer_shift);
 	unsigned long total_pages;
 	unsigned long pages_to_free;
 
-	if (!threshold || atomic_read(&pool->compaction_in_progress))
+	if (!threshold)
 		return;
 
+	if (atomic_read(&pool->compaction_in_progress))
+		goto backoff;
+
 	total_pages = zs_get_total_pages(pool);
-	if (!total_pages)
+	if (!total_pages) {
+		WRITE_ONCE(pool->compact_defer_shift, 0);
 		return;
+	}
 
 	pages_to_free = zs_pool_can_compact(pool);
 	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
+		goto backoff;
+
+	if (zs_compact(pool)) {
+		WRITE_ONCE(pool->compact_defer_shift, 0);
 		return;
+	}
 
-	zs_compact(pool);
+backoff:
+	if (shift < ZS_COMPACT_MAX_DEFER_SHIFT)
+		WRITE_ONCE(pool->compact_defer_shift, shift + 1);
 }
 
 static void maybe_schedule_compact(struct zs_pool *pool,
 				   struct size_class *class)
 {
+	unsigned long delay;
+
 	if (!READ_ONCE(pool->compact_threshold))
 		return;
 	if (delayed_work_pending(&pool->compact_work))
@@ -2183,8 +2200,8 @@ static void maybe_schedule_compact(struct zs_pool *pool,
 	if (!zs_class_can_compact(class))
 		return;
 
-	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
-			   ZS_COMPACT_DELAY);
+	delay = ZS_COMPACT_DELAY << READ_ONCE(pool->compact_defer_shift);
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work, delay);
 }
 
 static void init_deferred_compact(struct zs_pool *pool)
@@ -2212,6 +2229,7 @@ int zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
 		return -EINVAL;
 
 	WRITE_ONCE(pool->compact_threshold, threshold);
+	WRITE_ONCE(pool->compact_defer_shift, 0);
 	if (!threshold)
 		cancel_delayed_work_sync(&pool->compact_work);
 	return 0;
-- 
2.56.1.987.g2ec0ab4260-goog


