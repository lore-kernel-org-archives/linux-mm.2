Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FDE4606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 02:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxhNX4HW
Received: by kanga.kvack.org (Postfix)
	id 1BDBB6B05B2; Fri, 11 Dec 2026 21:40:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 195D46B05B3; Fri, 11 Dec 2026 21:40:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 083C46B05B4; Fri, 11 Dec 2026 21:40:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C79B96B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:40:54 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4841880C24
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:40:54 +0000 (UTC)
X-FDA: 85533778428.02.1E10063
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4272E14000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:40:52 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mxhNX4HW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of nogunix@gmail.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=nogunix@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797043252;
	b=n+2V608b8ElqHGg7tSIfhSE68NAy49QgjpcAHx4tfDgsCCESpHjKXWG+LZIADLFeZz/mUB
	NrCqoFOIPDh+p4nQvLuiYqQL8i0JcFSDRhtweEHLJtxsNkN20Or1CMISMLsbtKfLtKDGpu
	MaZfeMvpeBKoddJJCmIoMW1HB+1Q2hI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797043252;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Uk1d4Km/M8Za+zWibnU9RSv92CJQNUJb07dOq860v/Q=;
	b=6ey7vXT7nHU46T+XLSK3c8EPSU1DSGP09YInucdwxK6RNKe4QqUR/cSkgYVJByRlAtxd2s
	U1XG2UTvP/iIpzTBXkSSA0xUWowJlBN2VNavM2yNK+/vO4SUkRPJ5eTYOiHn8Vj5XAjUdF
	W5A9zGNcyOdN0RVGLGowQQ5EUfzEHis=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mxhNX4HW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of nogunix@gmail.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=nogunix@gmail.com
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2ed3df47bc7so5410175ad.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797043251; x=1797648051; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uk1d4Km/M8Za+zWibnU9RSv92CJQNUJb07dOq860v/Q=;
        b=mxhNX4HW+w/gEpZgxsi1L2RYGtrz9P08M1OTQfPZYdou3DLTU/oYJeyXNrXjALUAw8
         7+tolDUubx8t7Dlg+I5Q0uI7qfQ2+UhT8dCLmoAqbio05tIDiBaQN4qYdfPe/TM/MXQt
         obW0bmMpa2Ovl+NbMUY6TxG5Yf9xntUnglZvVbLiW/Xc7nW0IuFdnjs2T3JRrVMFihOb
         u4deBkbk+/6pENnRmAG3YlA26T82XB14dHpmkhwnwfSKJzPIfVXRQGsKFXHL8p5B//uH
         Z1b7cCOm/W75ngT7RLMusIBCqDtgdc7/UMcgLK9uoYmaTCW9DlCjMbQsfnY6Qe+WkgS/
         VA9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797043251; x=1797648051;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Uk1d4Km/M8Za+zWibnU9RSv92CJQNUJb07dOq860v/Q=;
        b=DYmMEugs1cLjnFw5+PAUNsn7ZqWOYPMpO8k1v+MuMzvVn0OzBuhF3fHl7aGPne0858
         bhePCqKQG3anfJ+GEkXqc80Vlfzhjl0F5hCvFLqKJVs2oYGfAkgAmXrxfv4PlqJj9pbN
         xWAn0/wdfSPU7LMWaM8j4lafJUQZLWzgWjyiGbMR4YC+JaqI4DzgD0tdHO+RL01AXUvQ
         DcrJMLAbuu38QLC+uulSf3KYGSLRObf4Tbw2+YFQlwYAYX2X0O69Fsd8mUjHR3pFS9pF
         NjHEBu9UbmEHwwPxprzGSEup+RjB1D2+xfvjb+u96Z8aA5oIDT6yNa1e4zqARbv113sp
         Cx4w==
X-Gm-Message-State: AB4q+uGWmsTVDsUM0dLJscr3wC303QSTsaTNBc9GKqNXi/Fpj3+L+hz1
	kLS8+OqwCJDn7aD5sF5Vf1JG9fcSiHRXH/1aZeyiMU1yIdU9K0glZ0et
X-Gm-Gg: AZFdTZdCAXIYxkBovUagQlVJknDOdTdzCZ3gK7lQPkLwJlZJMFRaPNV2t79dmZl2VKw
	JJrTu3r27nIY3c1L/ze+JT4PohE3AwGyvDYskvplO09JaqNY37zl42Jo9/E7790iZk3sCyMjIJy
	OrMqMEgqQclaVgdtWLWyJQi2dhPKOjZbF/gbykI7IqbCVdi1i/gOKmwWrfmahszzbSKVlGQQP1I
	KwJ3wMltEBwZEW1OrNaUTcpp5zrkoWoMaNs3z2G+6CpzI3yCAbX1UyVWbhokt1SL/8bHTlIagR7
	hIbDetEPQMAr816wKEXNI4WbmXMhtRgdhxRf97UZ8dZUp9xi7gV2ro0lpnjj/F13GcOjSVkC+Kf
	KBO5LHxZ5YYcNElv6B93a1ilkTybeGpdHKvb6uk8pzJEF+GmtpPIyPUuInj7cKnhpsgwrfYtT88
	ru4wGx+FdsKfJgrQbv/CIRNQd/etyGRAHSy4Q+7N+qMMz+hyXOl+F2KoINY5+GyU1/PoyhDvdVP
	FM99cN9TKlXkcA57e4WVy1S/C68khmM8p/w2oXWwRHy4N/zHNVMfoPfto/M6GtaA1cnM4qirfn0
	ZbDutOX7Og2da+ExbXPBsoGQyPBBAcu9B5Ap
X-Received: by 2002:a17:903:234e:b0:2ef:da10:beaa with SMTP id d9443c01a7336-2f49a7d9e2emr18876995ad.1.1797043250871;
        Fri, 11 Dec 2026 18:40:50 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ae52asm29953675ad.66.2026.12.11.18.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:40:50 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sat, 12 Dec 2026 11:40:46 +0900
Subject: [PATCH v2] mm/zswap: make zswap_pools xarray lock IRQ-safe
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-zswap-pools-xa-irq-v2-1-ce8a498b9797@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NTQ6CMBBA4as0s2aMHX4qXXkPw6LACJMAxdYgS
 ri7kQO4fYvvbRA5CEewaoPAi0TxE1hFiYKmd1PHKC1YBXSmQpMm/MSXm3H2foi4OpTwwLK+sMm
 aMi/ZQKJgDnyX9UBvVaKgl/j04X08Fv2rf7lFo8a00HVOmWlTQ9dudDKcGj9Cte/7Fy/PvWm0A
 AAA
X-Change-ID: 20261212-zswap-pools-xa-irq-9b8e74c959e7
To: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Jianyue Wu <wujianyue000@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797043249; l=4856;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=fFLS8jVmsYb+bd8K3xJA5niHUm58NIv1HjHSMJ4cVzI=;
 b=6QYAzCl7U81rsrKAZLC/dNccuyszS8YWbvZNavmFfYrdZzR20wOOrwCQRuMdIrOkO9sVdyMO8
 68EHwDZhItTBO52/X/zqLtv2yGvoKG43gdTtql4eTi0FEsE6mXPRiat
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=
X-Rspamd-Queue-Id: 4272E14000C
X-Stat-Signature: k6nf1r38dpcehxzut8sopyx39o68pr9p
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797043252-552346
X-HE-Meta: U2FsdGVkX1//axmNieAGHlFAoNWpejF/6pvipTK2Z0CJzdjNtBJa1Tp0raeL74Je7RN4iUi3o/CB8GFeB4YMuiTVRp/cWPV1xO2p3X3W051cPrz0JDXP1tU1zHnabF1fu+lWXqnlq42icncJ8CeziMOgxsuz+i0uef1eyT1kkX2tPqbslKJazbL71XAZXgQcNfR7AwwAosiR05WLquWtf+bbU5M9g6i4cU4VkJHcb7WL9L6odhQXtzrwNgWZWIfGWbJbd3+JCHOYg5znDoW+yl56VMJuMSa9coMPP+FjvBO8Y9ZDMbR7Ff/IUpGg+t6QYPRbqKodT4ZapAW21kFS0JRtycekQtpIfa7F1nnBUjySMkDgcm3ZMIbLgNVp1I/HksPffMESr/kstax6IMN1KvvFCzO5I/iwh0E6ZNqe7OPWzIAH9oBOpsmCA8HpfShrJVTjsdLBd30SFmOw7cxAQ+au+SFhrhe22JQXiMJTBfem9yEtnBT5Ktu4MeGVEBPZXMpHllGGJbrneiL8IhXmGNvQbTHwsytTM1fofCtL7apOysfNJ1Wvc5Ot1oKPqCKxHCAFRlbOsrWcY51sa2bAfnXZFe2g9XHvMibGguF/VuI/WWmveRMsxuQhJmo+MNwSHJ64+Q7YHIKFUmdbhHkocc4lRK+LLW+1pi08aHasf1fd7QK9DyagNRoK8p+4G6sGKNbrYZlkEs8kQbrd9c0h7J1Duxy62JBuXWZ7yV11x5JweGBn6tkUtgRe5WQoCvhc6OBpmKumNL0y90+IBHTcZ2lLfHRrqn9Nm/CSrT1cS5YNQpYhxU1K7BUjKizziw8glOK1v5XXnIyEyUxAMcdHSzt99WU30Fg98kxELYco5ln4F3s2QfO+U25GEsDWdogSn25E9jiof0t78ZEEjs/gROSjKOfJrHTvm/HbTePV3EK4QWL56vwII1+GuDIt2OTLDw9j/chFWkTvMqPHYsz
 qwdFeNeS
 /4kyfzmnwmdT2pi+P1knvDW/1iNV2EFdWigq8kLUppbaW8jBlLVO3KcbnJE51zM0u4XnUmkj495su9scrmMXFG+CpMBw4pt2K2Gtk0sMKKEhQYdMuv3QnfMtEcmSU3Dr5YUdQgJma4njMGai7LpEAgy3HOEFY7Z7R8HUF3RglpO9IeJGWUMeh903VoaYxX5ZINXjcS/gopddUxKFFTcvmTTtfqD1X8+m0uRTSNV57PFwy6lGs+Ysd0Hf7MzWYVX+W60tpOsjWGtHoYwjglj0GNBFidTTcNcC/pv3eippXCD0h3uBsHXv4I1bRvtw3GYYtIZ1naTHwgADYhUH54DooOq89bq/6jVFzaTwfHK5hessNu+qK2kEDPCJWld+HjB3Gy984qZPv7vqhP+oOhFQZaVUC+e8/fbv7ba5TG8fFAF2htlCYYORrDKz4MsMXBT4X5FsoR2VHUXntZNNIqkkgiHO9NNxi5mPs5NPcm0SrmK9FZpYUJXJiTa1lVVjiF1UyaU3aPhUaEEoKTal92mGx626d7GXabp0P2o2FxY5rzi0HtISXXb9qlgiCcX/wDLVkB8Vn5C0q1U5pi8K1G8mPh9DmmSWAoUm/RJ1F2Crqxh+A9SKST2GCYhizmybGm8hAGPgiiOvKDI7quTm1WF1Wp5exGoTw301TByY3nZoWD9OT1uSP7ukGguABUKBkn/aSHcW3pVtOPvK9Bt5Z/aJCI8Uho/MLBBDCtaTO0iKRXABG/EFlbtrL9bBh6MLxKKU5NYxtJOYjooqj3AknQ5m5JK8ddxEeZa0zS24fGKvdi8NVKpb6agdQ/clq7K0rTUojV8zQ3TsLOcKgiRkAsyCQ9bECI+hDLSpFC7k58Lj8PkuhRgVsbIxguHPpkaHJwB1GNyVwtH5PlR6HuwqN5wL0AtTDkzV3p9qgjobXEnL7O1A3/XXsKWwC/kxdInXLU88ogMoTbt99Yvutnd2fNQb7s9iEGgww
 DfYg/kX7
 yzPkohQTdDcPqEwbyUsTQ2bd9S6w57wZO/wzos3Qd6nhziK0GHjlXA==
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
Closes: https://syzkaller.appspot.com/bug?extid=8c0d16449ca24f4c9d82
Fixes: 6ff57b96ab6b ("mm/zswap: replace the zswap_pools list with an allocating xarray")
Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help analyze the report and draft the
patch and commit message; all changes were reviewed, verified (W=1 build
and ARCH=um lockdep test), and signed off by the submitter.
---
Changes in v2:
- Fix typo in Closes: URL (appspotmail.com -> appspot.com).
- Link to v1: https://lore.kernel.org/r/20261212-zswap-pools-xa-irq-v1-1-361b5247d372@gmail.com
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


