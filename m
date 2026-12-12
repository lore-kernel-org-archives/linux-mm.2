Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F234606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 02:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4orff/1
Received: by kanga.kvack.org (Postfix)
	id 5F3796B00EF; Fri, 11 Dec 2026 21:33:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5CADA6B05B1; Fri, 11 Dec 2026 21:33:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E1BF6B05B2; Fri, 11 Dec 2026 21:33:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 148FB6B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:33:52 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7C4ED160B9A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:33:51 +0000 (UTC)
X-FDA: 85533760662.28.786B789
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	by imf20.hostedemail.com (Postfix) with ESMTP id 9145D1C0004
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:33:49 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="E4orff/1";
	spf=pass (imf20.hostedemail.com: domain of nogunix@gmail.com designates 74.125.82.174 as permitted sender) smtp.mailfrom=nogunix@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797042829;
	b=STLr9fz2KfPqeqgA9/OirGwwxdqbylzrL+fUCqgstXuisU0O1VyFqg3ganAgCltFuB1CH6
	pM52BAsZRDcAaLihTa1su7jXzSDM64oU3R3WClZViE+36lGw7gGDvWzwDXiU2NCToEvXu3
	6HAMF5Swil5nR2Z6qM2ZFQ3lSAM8//o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797042829;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=9KWup5ZQlH0dOn1VwM9HWMgCKh36YXrhg5sjUTt6qUM=;
	b=th4OvdOXgpN+wF+2NX21QwNM18/JLbeplAk/+QJ5ZGww1VsVxHVzGcxuuvTjioAh/fLpA1
	Hwi1m7C3lpw3Fu69CWjhG0SmEqzmbOFtRZTKbHCwPIQDlgFXX+iV/j9tkXHmBR4wN07FTJ
	Ggge8ic5QwXOCdiJJPb1SBNHo1G8N4c=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="E4orff/1";
	spf=pass (imf20.hostedemail.com: domain of nogunix@gmail.com designates 74.125.82.174 as permitted sender) smtp.mailfrom=nogunix@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386a2dc17adso168075eec.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797042828; x=1797647628; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9KWup5ZQlH0dOn1VwM9HWMgCKh36YXrhg5sjUTt6qUM=;
        b=E4orff/1NfZuw5dks2li1pKdjBszw9B+H4uoDZuBrTQASkbIxTKxVveloyd8UXHBQU
         0a2PBC+uJ1cdGRFOe2sQkiA3MqmJu92le3DpOPJziTxOgvBjqd50xk3RjoPfqC35JaKO
         km0DbFgpp/CAQesLcO2ZIfzlgvX72CbTn/EljlRa24oWEx/G5QGK2ywGwH8yB7+SDu6L
         KWoZlvRNRx99QlzXcDtGfp8s3yfk0/XAEPcj2mAvbzeLnnKLRr6dJwVWcI1IVr7wW9XX
         O8nRd4kf8uSqyOhXUa1RpNDs2vBOHXekk9/rnQlh2LvQezgeR7IveFOlvj1N/nKri4xN
         +uiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042828; x=1797647628;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9KWup5ZQlH0dOn1VwM9HWMgCKh36YXrhg5sjUTt6qUM=;
        b=Mbt+V/FS+uF3cfVVVY8YiE1FxOhNzUYLBiwLfWnb0CPZMxzXrXC8j5smNjojgZRdu+
         0w0WeyRve7q5NKV0zOQtWW5vVFb9zpq0Pbz9MAWj/6VA2HTuaSuF81ooFMfEd5+e42P9
         +Tw3ykdBnQnPSRf2+H14KBaZu6EjBMgYqwhUapScvx5ljFi/PMwX5ZV7UTAvfnIh1LDD
         qH/eNgw5pTumh1zTOtOC0Uj49Z6XhY61wmBxUtDpre5tnZwpdNGUlWCTMHhccQd2sQ8A
         Z3GnnojKu5stYhG1IkQHjLhgN1gs5J08z4QbzpwRCv3d+huw8Qp/Q1F7xlyt8e/+K6Vk
         L7Gw==
X-Gm-Message-State: AB4q+uGt3F2VQ3PkbrTc8p9I/X+qutYY8Sdbvh89Tklb1RyHRIE0bJ21
	3SxC2JMIeKjMaqVQuv//gGeYkN0jM0rcY8eFm3VyrOBwt3lzMKw3rYSF
X-Gm-Gg: AZFdTZfx+kDSzsKSJZDEsRxwNMTLeSs3xzK5oKwMDzp+ODWj6c0GTCd8IfaQyKUWl2j
	ed5u9Wtl6HxunG+tniLDgM9OaGTQia+S+ncZKvb7+AbgWEy/tWvWqWa5f6sZcEdSIx4yei5JVqT
	Y0e6J9jowOJmbGZbkxRG59nacnVPtYuGU1GbrV9Gw2LpVqVwtMVRJBSvKwKPaTf3p0vdOKd6Gb2
	fDx+qBdnT6OlMbqC7HzKrCbwbgM2K+N2AXKeUqnOzAWVXaLA0fOXAcXAdzkN1PnxqCL/DcUY60i
	GlMfSDInyK9VrB2YCI4BpRqs+A9Cp7oXRwM4QUYG4e+gI3lKRtkoGRA5t1VhZ44U0lLd08hb7c1
	QCgDGgVJriKWtR4Raa7gSgo55DR07sSEYh9JT1JiwL2iBVYbNACyUo17w0UDqVYsvZUBPVRSQhC
	KNFCYZBenrhCTEDwWXCb+wT/BknNXUyneQDTNLXNYNQ55Wp+piDlSZGfZBNn8TSp5a8EA9pWc5U
	t1WaS3te3PLVJ9fgUkV+u9z0JQ4VnqgqhpPRMnY5Aeld9LPtqHfGnjqDS6w/wAmD7wy942spWjf
	iJ8k2TPYBQJJPxVJhI9OeOUD/kLHVlmOvOuW
X-Received: by 2002:a05:693c:8804:20b0:386:a698:6755 with SMTP id 5a478bee46e88-389f455a065mr1088842eec.0.1797042827993;
        Fri, 11 Dec 2026 18:33:47 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm1577007eec.24.2026.12.11.18.33.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:33:47 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sat, 12 Dec 2026 11:33:40 +0900
Subject: [PATCH] mm/zswap: make zswap_pools xarray lock IRQ-safe
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-zswap-pools-xa-irq-v1-1-361b5247d372@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+2ACbU2uUpxkdqpHSgmzYBKx
 bsLfQd4O0yqiiHSjiqLmuYZkVxDGN9pnoT1iUjwrb867zz/bE2FS84f4y2x1i+Hx036yxi6ID0
 aQqny0u2f3ofjOAGa/FRWZAAAAA==
X-Change-ID: 20261212-zswap-pools-xa-irq-9b8e74c959e7
To: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Jianyue Wu <wujianyue000@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797042825; l=4681;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=+RSZV4NKihr22Ixp835JNtokSBUlrfLx0GbRxcNvqQk=;
 b=VTQaSHaEJ6QaOJS7xtqlJJ1u44m0N6pDLmQ/sfYZe+ZL3hJc7JhQ1+QQyYKKUmlYNv0E6mMMa
 2RcENyc3rS9BDjXj4ML2BbbZPzfBPMo+I0oFQHjdxTLweA84XDtJfhL
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=
X-Stat-Signature: 95c9utsfdm8x3ao7diwxnhyu16x6ghyr
X-Rspam-User:
X-Rspamd-Queue-Id: 9145D1C0004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797042829-662999
X-HE-Meta: U2FsdGVkX1/eewE3RX8s0KqgM90OqW3xdQLAspj/HVb4IdJtdR2hFnmkJHgFnvzwmy4CI6zGQD8gDzl9+d1LnKl3q/JERGWI8ksoiEpFFGe4tm8RLdsi9YXkE1Fv05CO1b14/gg7qhVSasLjFTy8Loh2cg165aaPbHZ7q1oiNgIWDYLR8dfKp4kOV3WBRdUykcFBYuU3GDV6omcqPoRSBjlWTII+WCPmowHrq699rco3cqkp33kwDH0aUIPYxCJRqjYVRCM4ogbksXd00ZBF+rNN9+Cgy0O+v/+CZRlA2Sfz1E+GFZdGO2XjnZiv303zjD9xLVq+OVjaYBsXah83M4bsaf0B5D+uGmLnJOn34FbJo8niACM4Jq4qKVfw/bc3azInnmXYeY5Vi8y0SoPDmJjjL2pIW2JzVKsPCmfYmQkhWwnFw+mJWqTfZ+zyjrP7PYdNUaF8zLoDSHHnl55kAYlmv7nIKR1gTNUsLH7BSK+H4MBEV+n/Zpgl0xHX4E5VMFIK4WcCCPtAwj2QjH+cSsMMtOiCTi/1sKJW2aPG/MhRrCxOhA0ZBI+qtSvnZCC9iEQmX51qbHY/DGeZo/CqqilPCjDp9WnWDVs242yUkEg9NqsuYCVrW+LpctG8MtNoSHZuRJDCkzw5bFCOSkOzuv2zy4QHwu7nIKSugYgKMRaPpFe2pRZCT+qbZENMQJA9nOwbqUwZMTX99h45XrxSwc72h3QZPOxOwLQF+NQG6wm2IIxp5mwE9XIQO3fTzIlmV1el2iGYCp4zw7KJYbov4Wa3w/5z7rzxMuhAty493wY30sWpKuNzKwZg+zq4X2uMFS7S30yCsH+bZB2+NYQNAPSaazVL+A9E1Am9eStQeSY2wnq0vcc7BVWio9sbfBJj29H7b3ZXXJ3klEsZMOpSZQ4McNPetpqwgengHOCjK7YX3XvSiCGuhgWmSF+bJeNMbOu0cmXKTovBDP7f7qq
 hN1Mmlu5
 Tc/RFMuBnDXWU5FEZqFPXYqYmGbw/xeKq8vhQASiqyySG55Yu0zqZ1KykeyliANCFXzl1Jkla1mFrc7ed1dSRk6tGmUdgNf4uI34tgtbRNmGXFFGwVkMVogllxyJdhF9dP921ktSfUyDLSpMprdxcnDGy/cUSU1MsKLkop6sGmCT+rA/aUdcW+JoXZIGla9ACNzBfzk30betey5nOoztTiApkSxC1dS3mrnMRmpdDgn4eJCqWW46hyTDQDBjv3fUH04ilmjMwMVo3l6f75ECrKlTtKIRz+u7M0fLa1ktM8+54leCyvtyrivyPevnzbEn4Qb+Y6pBlAZGd3bOyvaVZ6E9HEcsDlMpLh85xrPI8cc//X2K4W+X6sFCRu8bMz+jUlbuGeSkBWoiTVqL+5VJajVyCEa6I4GEL7n+scOarmWBwCdHh/TvnoZ1iE4QOyGoy5eL+Y/2Ut34RvEJeJrDnTL3oFH/oFzo5JlgZBz+ssNdBeOC1q3926HzPacJu2HFDpw3cjUzSaSBRe6CfAInSuLgthyJlEUyUdLJke6D1IlXA2Ndyr0CRzY1u799glCpTXdWTl2kAmb7dzciUzIi3s644MCPKE0OJHw2ERMjh4PLBiZSetPMUFRZxr6G9Ai9YAzJ77GvjE9C7ad5Jt41D2A91O47dGfvnVimDCMTa+aBXSZGOOpwz9swyzRWy2QFaZIR0tntxxtZghWdmAerOkvftt8ybpDDXkDIns47edf6tsthXGYtAT7HYpRFzdglGXuIvqbP9Np6KKRSx36MEgzWPAWl8p3lnpDKX0Rqc5fYWmrEG/8W+oPArKDevf1O4xhXPJRGsq8m6+5Y2wBNC7thuvoDsRKHNWmN8E/c3S+kiQUUxk8DQ6uj5dIdSljllHJF8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

zswap_pools is currently initialized with XA_FLAGS_LOCK_BH and updated
via xa_alloc_bh() and xa_erase_bh(), assuming __zswap_pool_empty() only
runs in softirq or process context.

However, when zswap_invalidate() is invoked from __remove_mapping() ->
__swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
swap_range_free(), the caller holds swap_cluster_info::lock via
swap_cluster_get_and_lock_irq() with hardirqs disabled.  If
zswap_entry_free() drops the last reference to a decommissioned pool in
this path, percpu_ref_put() invokes __zswap_pool_empty() synchronously
with hardirqs disabled.  Calling xa_erase_bh() then invokes
spin_unlock_bh() -> __local_bh_enable_ip(), triggering
lockdep_assert_irqs_enabled() in kernel/softirq.c.

Convert zswap_pools to XA_FLAGS_LOCK_IRQ, use xa_alloc_irq() in
zswap_pool_create(), and use xa_lock_irqsave() / __xa_erase() /
xa_unlock_irqrestore() in __zswap_pool_empty() so erasing preserves the
caller's IRQ state.

Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
Closes: https://syzkaller.appspotmail.com/bug?extid=8c0d16449ca24f4c9d82
Fixes: 6ff57b96ab6b ("mm/zswap: replace the zswap_pools list with an allocating xarray")
Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help analyze the report and draft the
patch and commit message; all changes were reviewed, verified (W=1 build
and ARCH=um lockdep test), and signed off by the submitter.
---
 mm/zswap.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index ae19e301fced..c36503ad8aa0 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -163,13 +163,14 @@ struct zswap_pool {
 
 /*
  * Live pools keyed by id (1..ZSWAP_MAX_POOL_ID).  XA_FLAGS_ALLOC1 keeps id 0
- * reserved so it is never handed to a live pool.  XA_FLAGS_LOCK_BH makes the
- * xa_lock softirq-safe: it is taken from __zswap_pool_empty(), which runs from
- * a percpu_ref release callback in softirq context.
+ * reserved so it is never handed to a live pool.  XA_FLAGS_LOCK_IRQ makes the
+ * xa_lock IRQ-safe: it is taken from __zswap_pool_empty(), which can run from
+ * percpu_ref_put() in hardirq-disabled context (e.g., zswap_invalidate() under
+ * swap_cluster_info::lock) as well as softirq context.
  */
 #define ZSWAP_FIRST_POOL_ID 1
 #define ZSWAP_MAX_POOL_ID U8_MAX
-static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_BH);
+static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_IRQ);
 static struct zswap_pool __rcu *zswap_current_pool;
 
 /* Global LRU lists shared by all zswap pools. */
@@ -347,12 +348,12 @@ static struct zswap_pool *zswap_pool_create(char *compressor)
 
 	/*
 	 * Publish only after the pool is fully built, so lockless walkers
-	 * never see a half-initialized pool.  The _bh variant pairs with the
-	 * softirq-context xa_lock taken in __zswap_pool_empty().
+	 * never see a half-initialized pool.  The _irq variant pairs with the
+	 * IRQ-safe xa_lock taken in __zswap_pool_empty().
 	 */
-	ret = xa_alloc_bh(&zswap_pools, &id, pool,
-			  XA_LIMIT(ZSWAP_FIRST_POOL_ID, ZSWAP_MAX_POOL_ID),
-			  GFP_KERNEL);
+	ret = xa_alloc_irq(&zswap_pools, &id, pool,
+			   XA_LIMIT(ZSWAP_FIRST_POOL_ID, ZSWAP_MAX_POOL_ID),
+			   GFP_KERNEL);
 	if (ret) {
 		if (ret == -EBUSY)
 			pr_err("cannot allocate pool id (max %d live pools)\n",
@@ -436,12 +437,15 @@ static void __zswap_pool_release(struct work_struct *work)
 static void __zswap_pool_empty(struct percpu_ref *ref)
 {
 	struct zswap_pool *pool;
+	unsigned long flags;
 
 	pool = container_of(ref, typeof(*pool), ref);
 
 	WARN_ON(pool == rcu_access_pointer(zswap_current_pool));
 
-	xa_erase_bh(&zswap_pools, pool->idx);
+	xa_lock_irqsave(&zswap_pools, flags);
+	__xa_erase(&zswap_pools, pool->idx);
+	xa_unlock_irqrestore(&zswap_pools, flags);
 
 	INIT_RCU_WORK(&pool->release_rwork, __zswap_pool_release);
 	queue_rcu_work(system_percpu_wq, &pool->release_rwork);
@@ -499,7 +503,7 @@ static struct zswap_pool *zswap_pool_find_get(char *compressor)
 	unsigned long id;
 
 	/*
-	 * __zswap_pool_empty() can erase from zswap_pools in softirq while we
+	 * __zswap_pool_empty() can erase from zswap_pools concurrently while we
 	 * walk.  rcu_read_lock() keeps the walk consistent and each pool alive
 	 * across tryget().  xa_for_each()'s own RCU does not span the loop body.
 	 */

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261212-zswap-pools-xa-irq-9b8e74c959e7

Best regards,
-- 
Masaharu Noguchi <nogunix@gmail.com>


