Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C147606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 06:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaoWeGkE
Received: by kanga.kvack.org (Postfix)
	id F0C2E6B05B2; Sun, 13 Dec 2026 01:13:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E95616B05B3; Sun, 13 Dec 2026 01:13:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D5DEE6B05B4; Sun, 13 Dec 2026 01:13:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A518D6B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:13:45 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9814B80C33
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:13:43 +0000 (UTC)
X-FDA: 85537943526.04.D01A57B
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	by imf08.hostedemail.com (Postfix) with ESMTP id A0702160008
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:13:41 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vaoWeGkE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of nogunix@gmail.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=nogunix@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797142421;
	b=zSjadSUOq3I+bWdiANWyj+Wy9ywv7m0e+F30qkfYg/bC0wwEr1k7djAgM0Sin9CtNkpZ+8
	66a7wUit9ASL539GDMkHd4EB3X8TrbQuthqmV7WCQ0RUWx+1uyz2pWPbnR8nnm1wVbPdgh
	dqqKxgaDqiuV9eZupbiCNUUT0c9NjNs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797142421;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=jf953KlSNWJVqoRHyLS1X0Lq/PWUpR1sMUyC8blcO/I=;
	b=g+zDmpVzqRFz3TqF/cT5Isc7M4YPa3J6vr7yyWIT3ZwzjYQ/rbgZz6Dqo5xOy32Y613yvz
	UMmo5MPckS+N4eacwJ54WzK1g4GxIlR6NSJS4mlTbQm6A06inu1CbHz//rHmEiLLaDkV92
	hpWVHylQSLjm8KAZkbBiBM3woD7URSs=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vaoWeGkE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of nogunix@gmail.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=nogunix@gmail.com
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so427077a91.2
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 22:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142420; x=1797747220; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jf953KlSNWJVqoRHyLS1X0Lq/PWUpR1sMUyC8blcO/I=;
        b=vaoWeGkEZLx8VeU/Yi0RM2iK6r/rcKmVLYDdgXnvH2Z7f75vDbFF0i7fCbolr+lHVk
         dsLBfzVPOw3D5ZJNJBV4ci0zu8vhjlcwZNAMua93IEBclC1M1RghXRBI8Av73GbJ6tF8
         OkO/zn/Jl2Uqt0TWd4jcPpgqon0UIxKjx8agjtGh1xh/ODMRV0QJjaePD0UPQBJti0ox
         2Evz+EUCBODlK9Vv9qT+ec1UN5ocPZpZEZTII9SuNh6wpbsu+vfaDeagQ1fXOKFbueiT
         lAYdcH7Pd5+KYvEfMSsiz1WORiGYfocuriDWAXS29LcB6bpXLRLbpElHtMLggJXL2WrN
         k/Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142420; x=1797747220;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jf953KlSNWJVqoRHyLS1X0Lq/PWUpR1sMUyC8blcO/I=;
        b=y09mjqVXzhpEnQRTvq75qxUX/Wmdh9kC3dEkPPdNfvj4DgvK+bb4yjc8eTRNwEpTTc
         SxtPgt04K83EqsmCsGrij72JV3yoSkHeDDy6IotKRHiCOQ3zIKiX1fwmcIkmwkk2hXq1
         Kxa6DSHHmrCwm2Te9dtOEDavF9bk4Xyhnyjb8R7aPglj9J8agS0krbSk00etr9AN0Ymb
         /z1eNIbmk/lpJQvNz0MHLZpxgx4Uf2FT3orv0T9WROWmHmvchD5Ei3asJZJ13NgTvu0W
         9SS5SJ+FifbXBrax3kePiougjTtHi+zN5Dw5Jku9guzA9TYM/X5kB+Rk54YtzDHMOMSA
         HTfQ==
X-Gm-Message-State: AB4q+uEiHcKY7XTvbilzKLx2BCF/HZwv+Gip+yO/W7IgGCQAzOG+R5zX
	W2bDR51wbpG1jzbxzo/etNcuWMn1vJVGk0vrREPDaenDwKw8HqK2Qb2c
X-Gm-Gg: AZFdTZdgEsoi5Gjf/xdICAiCdLINWJP3Ajil+o/LWDmtqURWeB73MdUhIhPyYxVvp8g
	suKQifhSr/2wP3duDMmgEAkuo5pG/4kwPp0BWQngEM62gNsKJchP+0dxOFkfcI0oB48Z58KmYPW
	1hszLDaHcOFZxRh4CByz0gOP0oA1DH7F5uUnSNp6f4a2PXxdatSUKRasAQ79oujH8ECk1vA2jpN
	md3zsW8/LeZzQxKt6dLUMHYglkrCJl0o0RKW7ofDkfUBYhEqqWHSvk64mVchjmrljsBUPKY2djM
	N8+Q75TrNcD6UzZyU4G1T2lpgNw0/o3AidjOcYd7dEsUNZ4V5Nv6oTd6uJGwVY0mCzoc+duCU9j
	kl5kydmloP34OkIwC9vmaE3gTFfNhUWdSU16VR+WFT76HjKUHKdXyguN8V4IWYH5H4ySQOXCJOY
	GA6J5oJQfJWDI3sM9us8aiVdv92bJf95vrt0m1R0viLNEm0yX4gJ1onNkbuWjqsK/ts8DzjX+cd
	ZipGDAf4Zm8Zvz2nzFkJP/huar500DZj8t4y+GSJ4Ex+BFDRWfbCACIF+ULd2ftk6RxUh1CEghK
	8mGQy6rHgKNVa5UxCvv+W+aT3zn5DMHJNT1856kBsRo22LreAi/jZzuxMw==
X-Received: by 2002:a17:90b:558f:b0:3b7:e58d:8cad with SMTP id 98e67ed59e1d1-3b8dcd9b5cfmr4957790a91.1.1797142420298;
        Sat, 12 Dec 2026 22:13:40 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c58d9sm10740915a91.15.2026.12.12.22.13.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:13:39 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sun, 13 Dec 2026 15:13:36 +0900
Subject: [PATCH v3] mm/zswap: make zswap_pools xarray lock IRQ-safe
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-zswap-pools-xa-irq-v3-1-ae34b0074e4f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNTQ6CMBBA4as0s2aMLT+lrLyHcVHKCJOAxdYgS
 ri7gZUr3b7F9xaIFJgiVGKBQBNH9jeoRJoIcJ29tYTcQCVAHVUhlVT4jk874uh9H3G2yOGOpi5
 JZ87khjQkAsZAV5539HxJBHQcHz689sckt/qTmyRKTAtZ5yrTTarVqR0s9wfnB9i4Sf0nFEp0V
 NrMlLXRRn8T67p+ABnSrz/3AAAA
X-Change-ID: 20261212-zswap-pools-xa-irq-9b8e74c959e7
To: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Jianyue Wu <wujianyue000@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797142418; l=5176;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=+PSxJFInkhpM1n9Jq28RQuptbfIdVaNdz1Bqm0MFEXk=;
 b=5vtA8waWVOr7Ue7g6KRqqinS2cD9nfKDrS8es/BLDWTCgDwQu2goTTvUVnd7TDN1wmYnBlmg4
 ALmToTQy1lLDHWjo5KWwrqFh6gLle8IFlAtrCuXRz9iH/zJ1PzSdRm+
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A0702160008
X-Stat-Signature: xb8d8pkjouwtritf9r8zoema886pqpnq
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797142421-63804
X-HE-Meta: U2FsdGVkX1/kY+F1A+8W2dYqyv17zAVpZzs3G/yo+YEBV2KPFhXxZbWBWp4Rl6Gih3mVJBIHDJW5b2ziEIBc9nNpPkcHaSjg+Okys41Scky/8BzUF45m3Tdm8G626cEznTHbgcMllnWXaiTS/AZ3ybWEHviJaX5+fHfzxVpNvh95xgapgO+LLDDQGmQFJMFByRSbPbjMzPU2IOHVrXatcu1ZLXsxytCZwpzqRmCrQvhDyz0NYX7V8hpwzlhjAfJIwgdtz7eVW0gOdDzJ0NHYoPETjTs5/NdifSOZK6VXmThcUGYy19ZkzuYbWZrd/Bsn70cPWCS2loRY/tE3DD0JAE711UGf5KYpvuNjt5eEgi0vPgYrMFSkgOWf0e3W4CdQL/1qoHMNBaHecy9TrHI2WA+yW/OHhjgJE+yHZJS2P4dSx4JcuyLY0lYj0qTucEr/4F7uf0XwW2iwvYldMOdeDlG/pbWsizw6IT22vvul1NKJJE9LRMFI+gbXlU+wF5SUCCAMA/ntD8+UNZRWMCF1alfgd9G9vcPxccXmU/kG4Rk1hup1JZKOqu2haAvrAHL0L4KUXAMDPPHsrJWW0DDfnDbZ4ENoPmSsBSmLKpK4DNm+Stf+Xurk8GAr9Y6IHVNSU02JdHY9DcAPSW54kznnI8E7MeRjPYUBpIqk2MmHznuxqut9LQ6cfWGZntWNWdbnkPyMS7Law21fKM1CtINve1Lqytq/rjHweu5Nh2+lBPHb0RylX/BzF6iV+HMx8e6fHbqqQUtMPfOYdXXM1L3wrp62fkXPzXgMBVrRmAVmIJ9pZB6+WnLAS0+AF10/7TK9uXe2+8EYz1PJNa86m/FERM9Uj8FXJoclPm0PPC8PlWZtl0wrfO4VyWYU4HQ7dSMwmsMAmWO8q1bXahCaXKXCaAtGBnlwSPHyNbZhPhUBcWDbHu2ZjRherjqyoU/MrZx3qUjmSxrbwPoNoWrV6BF
 JEdKGu3O
 fLcNodyUF88wZJPPJMJTOhHjqOp6zidC0b59JXoICcX7xBHhLqe5Ilz42UM+R9ipHVQE//1Efe8vT0ngl25YPIZlAQY7079iOTujdWJLoAWfLoMH5vBwRPPaWpkBczC+MHkUB+eEvyAjARguPmkukElxZUzvVtdj8201OdWN0s3FNJLk4UPG9AU8bGHkvDor+Vb0afdL8AS8lH5vvp60/MXaatwTfALl6NctVoWLxPk0VWhJNZzv2/aXmdJL+x75j6B1E3I4xIarifgTTID0CjWR04wMImoEAzwaxN1GbUCtnIDwiniCO1aqBzb8VPCAr3d6mPJfS2ld8RCCwlPcJGd8CX34sQafJY5fi532z4RBkgROuXnAM6HhqbpjrRkePkWT09gpZb2Mpc+IL0cJYIuu01/MdVONVxzUTy3GlAKVvFTfFuchwCSCR5bIP0K1TLv9ciIxVifiWD1JOqFP2hrVaABn00mGAFXm2d8fQHUvTvwdjsAYqRGL8B/UjarXDcSt3hK9Te9nKeaTtvmx7M7XQP/HNu0SsCKuoZFPRz7fYYMCiPN+mEIb6XLO1pdu5niZeKzBmgVZkweIeoxBD9A41dRvJ5dOTQAgIaU03ME+MfqDTU2XgRWvmY+EmrlTbsuGQl8mP1aY7+PcIHELDNTINPGlOGnjuosQcvdcfoMuHWTv7xe5I/MeErbfu3ZAtDimpkFXbqdwRaGANip+25B25BN9G/ID+kGV5rRoijy5Ozz1OUE6A5jh+OyuBJV7TTJVLqom+ouDMhnfzoYu9SBh7cGpPHaXkKiTlQ508234OE919z/iBIOBz1JU7IF2Z2r2zm4hbp6V1UusHfKVOqDrbj3Wm0EUdOlPxsRnHYMOVwTGnNmNTqtK3/3rZWkbFF4B0C8fhrKkNy+qWFEw+H9S+8R0p+bSerM2/uAyiKqq413bVN+5c1b37mPZ+Ozha/R5xZG4KVEBqGoA8t0RWMnUbw0dU
 yZk077J8
 3TC0XQz89pdOVUsZiURmq8OHZiKSOmvvHj741YSl3Ad84f+TVk7gwg==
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
Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize layer")
Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help analyze the report and draft the
patch and commit message; all changes were reviewed, verified (W=1 build
and ARCH=um lockdep test), and signed off by the submitter.
---
Changes in v3:
- Point Fixes: tag to 2732acda82c9 ("mm, swap: use swap cache as the swap
  in synchronize layer"), since __zswap_pool_empty() already used
  spin_lock_bh() before the xarray conversion (reported by Sashiko).
- Link to v2: https://lore.kernel.org/r/20261212-zswap-pools-xa-irq-v2-1-ce8a498b9797@gmail.com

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


