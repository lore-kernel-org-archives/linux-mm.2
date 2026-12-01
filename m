Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B775B606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 05:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmDm5dTX
Received: by kanga.kvack.org (Postfix)
	id 620A66B05B7; Tue,  1 Dec 2026 00:37:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F7326B05B6; Tue,  1 Dec 2026 00:37:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 498D86B05B9; Tue,  1 Dec 2026 00:37:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DEE696B05B6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:37:33 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DD64DA8BB8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:32 +0000 (UTC)
X-FDA: 85494306744.29.CB3C289
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	by imf01.hostedemail.com (Postfix) with ESMTP id 067BD40006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:30 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qmDm5dTX;
	spf=pass (imf01.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.43 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796103451;
	b=fkU+45eVF0ebAUVeXsB8c5XK896tweFMp+bLsxCSA+azbffTmvlfPbdd7Db7abdQYwmoOU
	FNEL+8XNPQ9wONlfPbaS21kjvltr5PdqPKxUxuDx66z8APkHN+J5aV2jlAR2xinEFtrhPJ
	yh3dbxly3I1kExphYEu4ptm+Bs0ECko=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796103451;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kOFYeUP2gtBrMW+kleY5/LoTIfkC45ytsLrmulqbOkM=;
	b=sQxEvd1a6IO6/5uqtZPZxbxJsviA1CF0z6AwOgv6O4XtzrVqKFkyjnrniYL/FnGcpsUd18
	tErCYGlbhNUaarCercj36nN/bA//HR0dAw9dS/UhTi4kN8VA6neyCrg6OBJvGScSTO831E
	LfR5JnQNVMMkJ3hGtE6FR03QrNLTah0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qmDm5dTX;
	spf=pass (imf01.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.43 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so17299831c88.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103450; x=1796708250; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOFYeUP2gtBrMW+kleY5/LoTIfkC45ytsLrmulqbOkM=;
        b=qmDm5dTXcwz1KshDS2MhQGfyBFg8BFugcUECNtbBZjAad9KXYZbOhN9S7QsdR0RYYC
         nnSBiSHIQ/JzazDYbSn0B5nuwC54hHD5MIwe3su7NAld6sqnOYLijXZ81KPRlYpAsgXH
         nDUgsGUBk5Pl3ogVR0QD1dXAtzf+8VLRvGYEX37AtuzCkQk0gihyHpyvtJUKQQVgjLL4
         0LWzpfhoSCB8ZWtjsCU5N3KdQXaqy3jjF2wEk9DD1PnDBIroZxdCrPMPny8xJeMeoM+a
         AKFnoyHOmR4pOUaujqEk7PYgecF5Js/Nla2cr0OQaiY9P6ASzKyWLQIt7Y9zLfr6wuHS
         Y1VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103450; x=1796708250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kOFYeUP2gtBrMW+kleY5/LoTIfkC45ytsLrmulqbOkM=;
        b=khviml0LDSxpK4ZBGiah6mQUsw74jAYOfD5GB+zjkInOvAcSQ7AoRr7ee04lW6JD47
         vlkFX7DJ5bYT7KjvUVdU/sTpAvfaCCzA7b9RyBEyaNxON5OHqqTKwNpEM6Vt8etcbqmH
         mamm6lwaQVK7srjdGUPULqWb7gZztZ+R/FAl84aPe3pF/gWKb4zVXgNB/mrzMHV0rcAk
         9bblyu3pOAzq+SRbXfdKkbJzIZK3dWp4HrwrNx0yOhRac0U1agRcZBWJzLM2nUx8i0Yp
         k0knJE+g/AzPNNuUHZk2feLDTBtv+bWyQ/I69+ezEpQv9njFCOJPuWur+I8yhjqaBbIR
         Rr+g==
X-Forwarded-Encrypted: i=1; AL+hErH+d1DlhFrdopO9CX9WcpY/kotEabcl2WSePrMN3F0EFyynMaY6Pr4qCix07wVKYU6BOHrQW/CAyw==@kvack.org
X-Gm-Message-State: APuU4Z/R2ebMCQKQYXU0J/V3FntIVnLf+Dozp0kivyJJSJLKcHw2F9Nl
	kA1VS+yM6Ih+PyDuCwHcOiioeLTZXA8HM0j6Jd0BbvDGX9Ob6f8ZMtke
X-Gm-Gg: AZFdTZfWhlF+AW3l1xkNtbfdXXgBpremo7RkJ3mq1tSNvpy6rz/wgx0g6hXx+2iIHAO
	dUeOFbC7LVLvALjLTn8J22lEeuSOACL+yTQypstGAnpoH1I/TLeO3C9UbFZAm/Fsv7MTTJvRzAX
	HT4rYgnZg0X4ILIw4ZFB9XKVMRtBIGct4dxXowkNUtozsCh37ga60MTJlXxFfMJKvOMRP3eypyd
	h6VbxN4G/3lN9a4Ox58t7foevaXZFEeHZLDUeACj4PdNDM7OlaVpePM+raonjYAXCrnRV6AZz4L
	L7EhhcH15CzjADgCcp7jOk0j9q4NcCrtJSsqmHiyQMZ+qUmYcybh2KPUftCYTp5+0o4L5FaJ2e4
	WrFEVvEjY9sjQ1taL6jNnZ4Tz1PpWjJ7lFUJxaJprWIfMssrM2c+mWcZie7r1hmFa6MdpHShTKm
	TZQUGDKSrmlhOtgK3bR+gt/dStVDodAN2AYsEiE2orvCbcpz4/ZTMYymUhlsOUCsw+SPiVu/l9x
	hjYtIabh/nRSD9cMCmUQbZt/VKBeq6hZHy5CBKA/C6clbD74kKfD2uqWNNVMaZAD07xhWrMiPMX
	B6XE9oQRWxOZgWa3mdV6JKNH8+6r+sGKTydRyXsvoA==
X-Received: by 2002:a05:7022:f50f:b0:1ac:1022:b60c with SMTP id a92af1059eb24-1b5567b2091mr29725812c88.1.1796103449761;
        Mon, 30 Nov 2026 21:37:29 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm81183292c88.1.2026.11.30.21.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:37:29 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the zswap_entry.
Date: Mon, 30 Nov 2026 21:37:07 -0800
Message-Id: <20261201053711.8090-6-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 067BD40006
X-Rspam-User:
X-Stat-Signature: wejfahgznenuh17c76xbo89h7istk85m
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796103450-993622
X-HE-Meta: U2FsdGVkX192wRWiHrZiWZUMKR94khHmS02JqJrvyBPX1UpoB04sdOd+MYxjugl0xw9Qn1DyRjmohF1B0ls+cz8pt920qRWsAEIT12+tRlx1E13yGFy75Nu8iomzpZiOoqeuRfKYiHtFDiGtFRta26OfEDzlI8t0b5T9Bqhhs+Vbg+t5Cd0LReS1QVWTDzwvo5/X2TvvEVhLACJ8md3qnRtpZpR8ahF1XC/r0FejL4ixYy2Fg+LHGdIndoJ/CllfXANj3Hdd0T6RYKaENubDbe+z6M8c+goLxDSYrBvu1ydNp6flv4qc12uCKa42922uYzoqpUBeDKYkBxcqIeuI3CvKAXvUtzmyTupr/HWfP7M8xG9Th9QeX3j8nhfjSzBIprenuoU0l90rnHIOgM+6bK9sYCejPoSmdypk+EHwUKqdGIQmSqslaEWH3eUxBhswSJUlDaHVILOAI8ZIDHgO8ZS15j8cm1coK7yqUsT0oqHMhBRUYT5AEg7eckhjAH4EGSlbwtZI4mOJ4Dg2F6aAzGgj+u5TaeIZ3nBdgqIMH0lnZ7lRkEHaQ8nfA50jzJ9YV8Q7Zs4yaa2B8863RzW2yoMZQnB04jrx4/6MDMATRUXoX/7xlpdsKikYxmawt8f4NczQ/6KbLOTG4jDi4r8y8iX8Hqw/sY47RC2nDYH6lwZvWBBVCqlmKGkV5/Z985SMozKjj19+ST1BiKqnD2ARYjg3vb6d0FYKtB7fomszlIt0+eXSuRRAz1eybTW5qX9CvLQdCuo2AbOaFq01Qjc8EXFAcVEplqAbTaLBD2o2mpIJDw4hGyOvWHTvn5l91OeIvtHjjOKDw92vfLgpEM7JYH3MpIJx17KHqBKP6+WMdNszuV5SbOcdCoqwMa2gsDfPgKXuPMchVCe+DL1MqemUzrI27wsMD8R/ScGWj5iqGAiy+mheOun/N1xYk5sWi2Byq7LBIk8QpNRWIxGkrzM
 1fG1Tfvb
 F7GwY1H05dovuWCFx9/p+22sl1qwWfXLU8b/UXphH8b35ztmay5GTjwEVSIR0d3WeoLxnD4weyeExUobVgeUq/dU8ZZNACdCr6xjAb+EcomrTyWvQrp27eOLV+3g7XsUOpKp01Xa9wYnjVfOVF49a55aKjC5JyvdrxXjHMwesRh6uXrFlFh8/J5T08nVUDxcvyiurEa7ZMKZ2pUD7+Kk1HZCSYQc2sLYBTxmx4nCLS7/FUeUkQAjpcYfNMUKF+7rIX3yJEryFWY8anJyHaJdex1CPLhyNybAca5f+ykzCIyHDF+SCsT0VbZCA1ivfUlC904BGlf4hBShatAPUrdAIjwGrvK4L2G9+1dmQhguTA7tAxuijb7ozQXUHjN5auVnF9og7bgfgznr2JogvgtDpBXkCNcIwycxOkyM6ywaOZLTt36MmmcF2CP/TsC2FiI1eer8Tk2xrq21m8YPsavpb55kUxjgrmaqMiltuD0T6VwNZhgz+Zx0Wrl6MxMWhuTqlGBmvt8BEeUsTKOjfSE49c/DHZ94U5oOmWW8oOWlgJyUhkNefX58CJUafmFtXWlscJhnKy63YKPYfDXnfFrzcxLOjK0HQ2m1kvzfkDvVD0C53pzia6mDvH0ySO4oNycHgnF9Ycq4uFNh7XibdKlV3oTCQ15VbJlmJliPTLcZK0IdbJlBpb8egCPKPm2ku0K+c4nfq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When storing a folio in zswap, save the folio's node id in the zswap
entry instead of relying on the zswap_entry being allocated on the same
node. This enables optimizations such as batch allocation of zswap
entries for large folios using kmem_cache_alloc_bulk() that does not
support specifying a node id.

Accordingly, replace the SLUB allocation in zswap_entry_cache_alloc() to
be node-agnostic.

The size of the zswap_entry remains unchanged as 'referenced' is lumped
in with the 'length' (as it doesn't need a full unsigned int anyway).
A build time assertion checks for the zswap_entry's 'length' bitfield
being large enough to represent PAGE_SIZE, which can be 256KB on some
architectures.

Suggested-by: Nhat Pham <nphamcs@gmail.com>
Suggested-by: Yosry Ahmed <yosry.ahmed@linux.dev>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 9ee20b576eff..cdca497ef8db 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -181,6 +181,7 @@ struct zswap_pool {
  */
 #define ZSWAP_FIRST_POOL_ID 1
 #define ZSWAP_MAX_POOL_ID U8_MAX
+#define ZSWAP_MAX_COMPR_LENGTH_SHIFT 19U
 static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_BH);
 static struct zswap_pool __rcu *zswap_current_pool;
 
@@ -207,15 +208,19 @@ static struct shrinker *zswap_shrinker;
  *              logic if referenced is unset. See comments in the shrinker
  *              section for context.
  * pool_idx - id of the zswap_pool that the entry's data is in.
+ * nid - NUMA node id of the original page of this zswap entry.
  * handle - zsmalloc allocation handle that stores the compressed page data
  * objcg - the obj_cgroup that the compressed memory is charged to
  * lru - handle to the pool's lru used to evict pages.
  */
 struct zswap_entry {
 	swp_entry_t swpentry;
-	unsigned int length;
-	bool referenced;
-	u8 pool_idx;
+	struct {
+		unsigned int length:ZSWAP_MAX_COMPR_LENGTH_SHIFT;
+		bool referenced:1U;
+		u8 pool_idx;
+	};
+	int nid;
 	struct zs_handle handle;
 	struct obj_cgroup *objcg;
 	struct list_head lru;
@@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *val,
 * lru functions
 **********************************/
 
-static inline int entry_to_nid(struct zswap_entry *entry)
-{
-	return page_to_nid(virt_to_page(entry));
-}
-
 static void zswap_lru_add(struct zswap_entry *entry)
 {
-	int nid = entry_to_nid(entry);
 	struct mem_cgroup *memcg;
 
 	/*
@@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *entry)
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(entry->objcg);
 	/* will always succeed */
-	list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
+	list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
 	rcu_read_unlock();
 }
 
 static void zswap_lru_del(struct zswap_entry *entry)
 {
-	int nid = entry_to_nid(entry);
 	struct mem_cgroup *memcg;
 
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(entry->objcg);
 	/* will always succeed */
-	list_lru_del(&zswap_list_lru, &entry->lru, nid, memcg);
+	list_lru_del(&zswap_list_lru, &entry->lru, entry->nid, memcg);
 	rcu_read_unlock();
 }
 
@@ -764,10 +762,11 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg)
 **********************************/
 static struct kmem_cache *zswap_entry_cache;
 
-static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp, int nid)
+static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp)
 {
 	struct zswap_entry *entry;
-	entry = kmem_cache_alloc_node(zswap_entry_cache, gfp, nid);
+
+	entry = kmem_cache_alloc(zswap_entry_cache, gfp);
 	if (!entry)
 		return NULL;
 	zs_handle_init(&entry->handle);
@@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *folio, long index,
 {
 	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
 	struct zswap_entry *entry, *old;
+	int nid = folio_nid(folio);
 
 	/* allocate entry */
-	entry = zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
+	entry = zswap_entry_cache_alloc(GFP_KERNEL);
 	if (!entry) {
 		zswap_reject_kmemcache_fail++;
 		return false;
@@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 	 * to an unrelated live pool.
 	 */
 	entry->pool_idx = pool->idx;
+	entry->nid = nid;
 
 	old = xa_store(swap_zswap_tree(page_swpentry),
 		       swp_offset(page_swpentry),
@@ -1928,6 +1929,8 @@ static int zswap_setup(void)
 	struct zswap_pool *pool;
 	int ret;
 
+	BUILD_BUG_ON(ZSWAP_MAX_COMPR_LENGTH_SHIFT <= PAGE_SHIFT);
+
 	zswap_entry_cache = KMEM_CACHE(zswap_entry, 0);
 	if (!zswap_entry_cache) {
 		pr_err("entry cache creation failed\n");
-- 
2.39.5


