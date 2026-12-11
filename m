Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F12E6606A6B5
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzRNuoBR
Received: by kanga.kvack.org (Postfix)
	id EC44D6B0613; Fri, 11 Dec 2026 11:40:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E757D6B0616; Fri, 11 Dec 2026 11:40:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB6DA6B0613; Fri, 11 Dec 2026 11:40:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B74E06B0613
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:40:04 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3BDF6160AC2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:04 +0000 (UTC)
X-FDA: 85532264328.22.686DD0E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 9B0F0180017
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:02 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bzRNuoBR;
	spf=pass (imf24.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007202;
	b=rsueNOmm2YyEDcDaD+kAC64WttWGnBtmVfYv/hltsVUN912PIYrt+I1bM1ADeQwaEfk/5T
	O1DCgp1Er0KQ4T7uhIHO3N3/CEgdVP3un0n/Vvasul9uwNqG85tlUP+HrevZXbDT3MxH6x
	ORFqXZP5PuxHRqo0L6p24zQZa7dKqJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007202;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ztyTQ/Vdmu5ATYOiSA7Z3wgxcBet9RtVZuGu5WPToZg=;
	b=Wh73XeGC0FSyn0sat7ALI3ScEZsbTYeCQwZn2F0lPwIqUy2hL0u1+3CBnaehEh04IrWzkS
	8hT6k7/oSGjB+HcISx50MnShkbcWtxPpa+0D95wfCfbbRPmxARrpZqdEWgiFmo7pSYPc3m
	qYcbSQu67oWvkxhphnzkob9H4WLJY8o=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bzRNuoBR;
	spf=pass (imf24.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C46462E00;
	Fri, 11 Dec 2026 16:40:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680901F01563;
	Fri, 11 Dec 2026 16:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007201;
	bh=ztyTQ/Vdmu5ATYOiSA7Z3wgxcBet9RtVZuGu5WPToZg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bzRNuoBR08vN7A1ax7ehv5WOMR/q5At5k7F5QBfoBtjlXTCwX6hVDWKrLLv1vBtuR
	 zMnH/LnU0bhXiZG3vozvPnYeN9JNwZAv4C2paca/7/jyXvroVBpYcGbllvlCdxvaLj
	 v+iix/8TxsAIWbchOa2IZg6qRekI+3hk3+YwFWtVXW239k+520Dd+ca1sTzw7GnGJX
	 9BPHTdyG7ViXSiSH+alWz1o6Xrf0nv+jPHPyC/jqqmGpZP01No7SW6oDbUOnDD2FBg
	 spNXQaZaoLwNcLrzC6sihADIGfPMONFi5Qyvv62ILUUcA6cIsyErBxqkcsqRIgH5zA
	 19csNarbT2ERQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [RFC PATCH 01/10] mm: zswap: support basic batched entry freeing
Date: Fri, 11 Dec 2026 16:39:45 +0000
Message-ID: <20261211163954.2782889-2-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9B0F0180017
X-Stat-Signature: prejowp3yonrrcmwooo3nhar9qegng16
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797007202-679710
X-HE-Meta: U2FsdGVkX1/Ij7dx+YRrgRezgUlnz8XDYyrzqSfSXDxvJ+jsRBoXHNrZ5SN2bUAlAKLExv8Qiw5GRD+fRrb1OlDQ9wLnVdZ2Jlxkl50R35FA/sO5bNbz6Nbkqmuub7adFvJGH+oH/36MZAfkd6dvY7q76k1Ux8pMTBccEnupV3GgcN8WE1BxO83S/NNxrAVMWBms2HyPdwPzLg641FnOloyXPI9QXsfAl+8i/YlFWfoNVtihU2DA6DdebJscYO7SbuWCeITRX3F5TAXbL8pWrrJa9/mPw+YBsfx8nPHzMatSuQLfpQBaYm2yfshKTakh+t0PTFs7rlhnQattcnZkqUoHyTUueqt3MF9YboRigaG193Oq2fzOr+f1w9RLORFa9zdZmxI1DpPSignWb33nGagnuNbKder+YOLTXZmhkpPax6INSCel2jRG6EnkT0xabxY2bxhmhoAFfV4kC0rCPqAia56VBVXdKB/nR+x0c3PAkYKVIa46Vi159yA0XOWv/kFw/fzN6EJtN8ulWYzO/DHZhHkTfSEQDOgRmXp61bYypfvl5R4rnKT7Si5lQlmwTSu4xSagoR2/yAd909FCYLTR5e8mgLNXoqnMPaFfqPGa9PY29L166xhNOe11HbJp3wf1hzjGqjgaAUtEvwvmCXEVmBIosUJJlPFKXnHcZY/KTF4RjMSYPwyxSTuOmy521TsBg9Bi76wPRjwFIW8OladMAChyenXGFJWBUmOGh9NOA76rs6O49O1NXclLwTN4A0ecsulIMERfI5eOqngJJNx/+BbwzmZH9m2dP3qIBgvsbQssldV6am2qgsW6IlqvlMsaXrlPgCKDB9cG/653hJCX540WJeojJYQEZPMX7Aum8U7ZOFTv5Omd/KRmGSydrWDKmbuwhcyJv8EHf3lpEpRjRfuj20SE3bOvEfiX5w1u9qkcR7RjXpg7/Ekmlkwt/FUeAM0Kms2P9df5+/F
 a/Gdh4qI
 o94fC4kasaoxIFJI3gcH4X7Fbov0jndq10jV1lpm8BZHx9ExwMe8H0qC5ApRcWsQoTuJhXcQEAl+rZ6G8qBhsXyizffopokBnIt9+oH1e0VBaMXcWr3eXZqMnvpvvd4zgZM3WZEAMpJ3GJZRud7BngsK8DIwqN1d7yppTirRI37kg2pKCblzG1bJpDN6Np/lldD2YzZUUezgsQmzFNrAOnI3V3R+RrByu/i2b2SUciO4ehec1HKYx3jzNUw29c+eY3kpY2upPx1ByQIAlOmw9Ufhq+8iTKvmL2ws/Z6Od8MOgPYKjxbz0JLdLo6EP4JHYr37KivrqjwOtshBZBH/dIf+r4vBYE96miV8/vXIFMKTo2sklYINhf+NjSMcWu5TsFjeO0mKs/8lobbBfsTzk0vYsq22yq4ECv+hWmLeEAsf0Fpeo2gn0R5CEqR1JZlXJ/mAMQHr5mHGzLp1wvmMnbWtTCzjjJzxE+0gMavomvAugMpKPucydLfrarA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add __zswap_entry_free() to free an array of entries belonging to the
same zswap_pool, batching pool percpu_ref puts via percpu_ref_put_many()
and atomic updates to zswap_stored_pages and
zswap_stored_incompressible_pages.

Accept an array of struct zs_handle pointers, not struct zswap_entry
pointers, as it will be reused later for zsmalloc batched freeing.
Preserve the existing !pool handling of unlinking entries from the LRU
and leaking them.

Express zswap_entry_free() in terms of __zswap_entry_free(). Since
zswap_entry_free() is currently the only caller and passes a single
entry, no batching takes place yet.

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zswap.c | 65 +++++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 50 insertions(+), 15 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 811e240d71c8e..18d159be92c5e 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -231,6 +231,12 @@ static struct zswap_pool *zswap_entry_pool(struct zswap_entry *entry)
 	return xa_load(&zswap_pools, entry->pool_idx);
 }
 
+static inline struct zswap_entry *
+zswap_entry_from_handle(struct zs_handle *handle)
+{
+	return container_of(handle, struct zswap_entry, handle);
+}
+
 static struct xarray *zswap_trees[MAX_SWAPFILES];
 static unsigned int nr_zswap_trees[MAX_SWAPFILES];
 
@@ -469,9 +475,14 @@ static void zswap_pool_get(struct zswap_pool *pool)
 	percpu_ref_get(&pool->ref);
 }
 
+static void zswap_pool_put_many(struct zswap_pool *pool, unsigned long nr)
+{
+	percpu_ref_put_many(&pool->ref, nr);
+}
+
 static void zswap_pool_put(struct zswap_pool *pool)
 {
-	percpu_ref_put(&pool->ref);
+	zswap_pool_put_many(pool, 1);
 }
 
 static struct zswap_pool *__zswap_pool_current(void)
@@ -780,27 +791,51 @@ static void zswap_entry_cache_free(struct zswap_entry *entry)
 }
 
 /*
- * Carries out the common pattern of freeing an entry's zsmalloc allocation,
- * freeing the entry itself, and decrementing the number of stored pages.
+ * Carries out the common pattern of freeing entries' zsmalloc allocations,
+ * freeing the entries themselves, and decrementing the number of stored pages.
+ * All entries in @handles must belong to @pool.
  */
-static void zswap_entry_free(struct zswap_entry *entry)
+static void __zswap_entry_free(struct zswap_pool *pool,
+			       struct zs_handle **handles, unsigned int nr)
 {
-	struct zswap_pool *pool = zswap_entry_pool(entry);
+	struct zswap_entry *entry;
+	unsigned long nr_incomp = 0;
+	unsigned int i;
 
-	zswap_lru_del(entry);
+	for (i = 0; i < nr; i++)
+		zswap_lru_del(zswap_entry_from_handle(handles[i]));
+
+	/*
+	 * Entries are unlinked from LRU, but leaked: zsmalloc may still
+	 * reference entry->handle.
+	 */
 	if (WARN_ON_ONCE(!pool))
 		return;
 
-	zs_free(pool->zs_pool, &entry->handle);
-	zswap_pool_put(pool);
-	if (entry->objcg) {
-		obj_cgroup_uncharge_zswap(entry->objcg, entry->length);
-		obj_cgroup_put(entry->objcg);
+	for (i = 0; i < nr; i++) {
+		entry = zswap_entry_from_handle(handles[i]);
+
+		zs_free(pool->zs_pool, handles[i]);
+		if (entry->objcg) {
+			obj_cgroup_uncharge_zswap(entry->objcg, entry->length);
+			obj_cgroup_put(entry->objcg);
+		}
+		if (entry->length == PAGE_SIZE)
+			nr_incomp++;
+		zswap_entry_cache_free(entry);
 	}
-	if (entry->length == PAGE_SIZE)
-		atomic_long_dec(&zswap_stored_incompressible_pages);
-	zswap_entry_cache_free(entry);
-	atomic_long_dec(&zswap_stored_pages);
+
+	zswap_pool_put_many(pool, nr);
+	if (nr_incomp)
+		atomic_long_sub(nr_incomp, &zswap_stored_incompressible_pages);
+	atomic_long_sub(nr, &zswap_stored_pages);
+}
+
+static void zswap_entry_free(struct zswap_entry *entry)
+{
+	struct zs_handle *handle = &entry->handle;
+
+	__zswap_entry_free(zswap_entry_pool(entry), &handle, 1);
 }
 
 /*********************************
-- 
2.56.1.987.g2ec0ab4260-goog


