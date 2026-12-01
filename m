Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E931B606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 05:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgd2bm4l
Received: by kanga.kvack.org (Postfix)
	id 201646B05B9; Tue,  1 Dec 2026 00:37:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D9BE6B05BA; Tue,  1 Dec 2026 00:37:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C7656B05BB; Tue,  1 Dec 2026 00:37:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B1C286B05B9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:37:37 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E405D120D68
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:36 +0000 (UTC)
X-FDA: 85494306912.27.A1E9E64
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3117F180006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:35 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xgd2bm4l;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796103455;
	b=qIOXE0DTf/Ho1/mlMgs2YMwPVqWDcVcQoyNWDmOfZhmSOw13GA2QWhZsmpPv0moLUeJMSC
	eOmO6mPs6G6UkvQEeU9BEKSy62YAklGFlnyUfYT/vL2Uie9b7H3NAPzS8CtVfUZuPtw5sd
	pbCT8Ss2vRZKGS8MJANGX38W3HyuxR0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796103455;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K8wwDzsy4+DZZM2MO3YAVzE8XPV9XgrQlTiNaPItwsg=;
	b=oJmlIffnp9J+UZ5kNnZupTx+euLosHI53YU97VlIpdSq2qULmQ+/KirIdukN0OROzC5T7b
	d6OsFm3mZZT6GjwQA8Go0RvgOD6VCYCQNyiEB3oNTCYi3RQwmleX6x+0jm0VPGSH+9uVcu
	J1LLym9rfsCTbVb3sViXbpqHZD6+mOI=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xgd2bm4l;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15dd124bbe7so19211430c88.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103454; x=1796708254; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8wwDzsy4+DZZM2MO3YAVzE8XPV9XgrQlTiNaPItwsg=;
        b=xgd2bm4l/dnxRp5RNPGYfl3v39ly2DcB661f9F1Z2nF3L4MzLgUlIome5n1cRbsqt+
         cUnZhbxTMxz1m6+AAijyXHduIZlRYiGOGpE4hlQHhR2d2NyMXQbNjgt4a4v0nS3WD4nd
         6xT0NNLGH7IzGJ9gTMpYfWhunja6AzU2xTCLopr1qQlCK4bgF8CvMWX+TIRshkHDfJ6t
         oJ5a4gp6gDBA6LZHA5QVCWDH1u6cyPsWAbb1PG2yG+2aqJWbErBgquZw/Cuju0CJTMzz
         JE/XM2GVPv4M58P83zd+K8Q5XIZbuJjJAH+4diGyL5WdZvYmksPIkXmNqmER6Bt5ujgN
         14vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103454; x=1796708254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K8wwDzsy4+DZZM2MO3YAVzE8XPV9XgrQlTiNaPItwsg=;
        b=v5waGjxLIk4/jWjbOmM9zRybpGzxlqVBcvlHHYPwx5JgCLJ9tPgfZ9gns8imRCB4Z/
         urVgoJAv6t6wMbzdGOtzFwxR2aQfkQWkH6olnA1ITiRzVhCuA3zPLcdNt3L+aYt9uOyS
         FTGfUailNhfSIkkg0D6CZhliPBJmplaDBGi1J8iVR/RrNSUvNcwAkd5SGfBjC6yW3k0S
         FFCfCgeysWiTIZZba9aF6yai8toq4eASPgz5bBdSJWdselWlodCPNXXsndhy95uKy/XV
         1lEGo5XLYWxN2RjJQq6mIU+cEeWwdTnzx1N2RQOJlMLtsCi0QuLyeEehakZYpaJ8D4oX
         MMtg==
X-Forwarded-Encrypted: i=1; AL+hErGsTTeWzj+6mDA171y96TV3MJgGdbICbRD+nRwdi5Ihryl96u5r9c3KsN17X9omiqq1oXN3rTkpkw==@kvack.org
X-Gm-Message-State: APuU4Z+e34ztoNNGRoncnLMe4RVGDoM6OKrjxR/pr8HaGk6CwOnpdwMW
	/IFg4BUjY1WTn8JM0GLGm+TfxNfJuHbYCGz9B0EnGZKuNbvwos1l0JKU
X-Gm-Gg: AZFdTZd0UQIhXpbIpjkMR6EJ6lxIeazC44ryho6cMr24uf1KU/bPyseOrkrs4lcl9D5
	SfcrvCnA/oAOsJ+2YAvq5StOIDZDxkDHiAEbpGk5sVtHNkSbI+Y7lKmXJUKg3c+NyVNw19rGPg6
	lE78DhVkMqqKpljN48BYMAf+V/a9/a81K4vHMlXYdAUur7DNhMLbfkEVfp4Ybc4OtheGH8Kt+nZ
	tHsNYgRZ7X5NSifMkbE9ikrq4b8FWBtp7bTZkRUUbXrcUoiCF7tAyaXdacpc1jJk9j5Swn0KCB8
	OPt5alDjPojiPOKgsGtu9beBzvdlPog10MjYH472BokC8smhwV1ayAHFFDUSZ3p8TTFrrjgrjCE
	GwGASGKNfBYKho2xGAaDmvZmfJN+UxLi1tLexpy0hEfPjVeeR8/e6r5BNvQXj69Wy19eOkhTUOd
	TWYSRrVc/GredEU123EZkz6GniFetXsZYY9Xt/WOjvWZcVT4f3vYqKqaenKRQUjZDKLQ2cWBKtL
	NECK72z71HHP0mKI2HA7KpdgtVB8b0m7WHwizL5KAAPqRGrg+sSzI/vn2XEhQdJetOWEc1HfAZY
	Fx1PrqVzCttW+wZXUbcce04npN7kEsDA/LOJjKTp5g==
X-Received: by 2002:a05:7022:ed02:b0:167:d73a:e994 with SMTP id a92af1059eb24-1b5568f335cmr33129547c88.24.1796103453834;
        Mon, 30 Nov 2026 21:37:33 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm81183292c88.1.2026.11.30.21.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:37:33 -0800 (PST)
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
Subject: [PATCH v5 8/9] mm: zswap: Refactor and optimize zswap_store_pages() batch operations.
Date: Mon, 30 Nov 2026 21:37:10 -0800
Message-Id: <20261201053711.8090-9-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hh5hgx9hk7s3qizr5ur6tc51ri3mgx6k
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 3117F180006
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796103455-138504
X-HE-Meta: U2FsdGVkX18snRQraCbNt9c5FRQutuRc384h5ZQUcxeGP/M6R+peYULlaVu7TDV8iB1rkq/HI9CvdOCa2qJ5TPxST5vnfInablmIAG2JmFchZC9cmm+MPsliMi3C5jsX09jsR9GJCOGIjqjgo8xQsNBMJ+NMCXqmL2G8ZgYj4YFreX71JhFr9Ke2wsZYuD0/RGHyLM5+qHS4XBfdUbnp0veCraMG7WzbMO+AC0jeqFTz9TmmqkJf6uewzItqgpxe/1p76YY2CKeC9CcphraQwfpDFV3a2OKBenz4qalFGCkD4PseL3nJUMcqrl9m+ugp9UooLMPS5S2hCX5KxLzYGnpMQkA53ewpbxHEtjNgF2flVwZ78Dt5/X9G5NI8wAiN5wRsO6MJ94SZLNsdElpGrOYV1JbxLlv64u/udA53Y4jO+UP935P7XENRk4BfuB1GLlE5ftnUtHyarHCL6yU0sf2tGxx343Jdo1GY6yS4PQlSBT5O9YgODF6GAfhC6EbpAkU3c+0udSNkgnC+IkpG9r7hg/ECqqnERHjNr6Kluo0wkDIT6dFFax7+9txIT3RQARrHLr6ZRbQcConbRRl7nC+HSlnw5iHdGXHwoEl2Mhhc+DVahJ5GHn6aEfv7GZZvvPziFTM3q4hNf02CPxxfiDMrzkt8qdLM0dM7cgKhnfUqcCykAp20Tf8FSkYnfRT3i2ndfaATeKtlJ/eSx9AllbEWd6azOyVIhySK2Bq0biecu8chi815Ug5ncql/nUJaiMZwzWpNHbvLo2roh5KI0NkCTM+t37cokhINtPEtrOHMpPgJODUNYlC8EPBTxYN0hnQ1GPEBS300FqjnReOLX++fEgiKm7aAPbztaQRTG9F+gJoi3lrgml/cEcVWROwVdLPOgJe+y0tlRZuKLFPfuVwz8GPTgWvzsaWesty9v5FtRe8e3Mt4PxS4Z/tfZXFYUIBqceEQMALZriODPB3
 sBUuSUhn
 /vtJ05y132QXKlumgbuHAl0Or3x7LZ3i61u2mSvYZ0fnTxA5YA8TIE7ho5M1VVegvvkAXAl3YTOZ3aogp7vpVSY3yOeFiyV5XFkwXrx9QJBxKqAiYXmlVcnsNeJgsvxWgsTGJA6aDgctZm4dg2RHcOEknLhCkONhpspwepVivMXGWgJXaaZg7RJF9SdjbrnZ3fnR9NlijWMg+YyrGP9IZjl1q44IcC0Vpa3SQucTovUl+aafmZqGeSQ2+WyP1z6tQwF++uzvnLj9Orq5HFAF+yi5OB+f4BIgsSTzixIiyQe3lbR7FdiejUO7Yo66j0u4LqmtXhauMbMwP+w9pHGftBbv5RRdbaDWe5Q1yMMtNQ//GQJFhFnHCDAfcPD7MOEHdQEG3p8PwwgkHjO4V1n7Pls+fb0Zdn0is6yY1dGptfzFoVG78KtPE8CJNjwfZH/txroXXanIaPIerOBoQ1XErUDxC8JLz90YyRPSkB9Jobv8Tnzb/ZV3MhZDE0CdRMf1GOoB7TEAgH70CkqepbMaLWJBtonbTx+rrFsM+uf4YNCjQQHuBCDRksIFIzuU+F99NUas+J8hhjg2gHqR2/Jh0RxkKoe9IQNZiNEDamy2z+lLqB92YCBFyyewo5gz3HPy98xc2zGICLa68C/LjYKLZZIGqcguFmsBIp796snXSighlnBo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The various stages of zswap_store_pages() are broken down into routines
that work on a batch of data when a large folio is being processed:

 zswap_init_entries()
 zswap_tree_stores()

The struct zswap_store_context is used to pass constraints and data
among these batching components. The resulting code is highly simplified
and maintainable, where each of the batching sub-routines of
zswap_store() can be optimized modularly.

For instance, the zswap_tree_stores() now does the zswap atomics
counter increments, getting pool references, getting objcg references
and objcg zswap charging at the batch level. A new
obj_cgroup_charge_zswap_many() is added to enable batch charging of
compressed bytes for multiple pages/incompressible pages in the batch,
in order to accurately update the MEMCG_ZSWAP* counters.

The next commit will implement batching of zswap_compress().

Subsequent RFC patch series will be submitted, that implement ideas
building upon this batching framework:

 1) Replacing zsmalloc with SLUB allocator, comprising of kmem_caches
    for a finite # of compressed size bins. This enables bulk allocation
    of compressed buffers in a batch that belong to the same size
    bin. It gets rid of significant zsmalloc latency overhead (locks,
    compressed data spanning zspages, etc.), without compromising memory
    efficiency.

 2) vmscan reclaim batching of hybrid any-order folios, that will submit
    a batch of folios to zswap_store()'s batching framework to optimize
    storing of batches of pages from different folios, in addition to
    within large folios.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/linux/memcontrol.h |  13 ++-
 mm/memcontrol.c            |  16 ++--
 mm/zswap.c                 | 187 +++++++++++++++++++++++++------------
 3 files changed, 146 insertions(+), 70 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 980358bc6f49..1a0425c53d06 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1244,6 +1244,11 @@ struct mem_cgroup *mem_cgroup_from_css(struct cgroup_subsys_state *css)
 	return NULL;
 }
 
+static inline void obj_cgroup_get_many(struct obj_cgroup *objcg,
+				       unsigned long nr)
+{
+}
+
 static inline void obj_cgroup_get(struct obj_cgroup *objcg)
 {
 }
@@ -1920,7 +1925,8 @@ static inline void mem_cgroup_calculate_protection_path(struct mem_cgroup *root,
 
 #if defined(CONFIG_MEMCG) && defined(CONFIG_ZSWAP)
 bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  u8 nr_pages, u8 nr_incomp_pages);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
 #else
@@ -1928,8 +1934,9 @@ static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
 	return true;
 }
-static inline void obj_cgroup_charge_zswap(struct obj_cgroup *objcg,
-					   size_t size)
+static inline void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg,
+						size_t size, u8 nr_pages,
+						u8 nr_incomp_pages)
 {
 }
 static inline void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg,
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 7e0bc63f0a11..739d47c969f9 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6348,14 +6348,18 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 }
 
 /**
- * obj_cgroup_charge_zswap - charge compression backend memory
+ * obj_cgroup_charge_zswap_many - bulk charge compression backend memory
+ *                                from compressing a batch of pages.
  * @objcg: the object cgroup
- * @size: size of compressed object
+ * @size: total compressed length of a batch of compressed objects
+ * @nr_pages: # of pages that were compressed to store in zswap
+ * @nr_incomp_pages: # of incompressible pages to store in zswap
  *
  * This forces the charge after obj_cgroup_may_zswap() allowed
  * compression and storage in zswap for this cgroup to go ahead.
  */
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  u8 nr_pages, u8 nr_incomp_pages)
 {
 	struct mem_cgroup *memcg;
 
@@ -6374,9 +6378,9 @@ void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(objcg);
 	mod_memcg_state(memcg, MEMCG_ZSWAP_B, size);
-	mod_memcg_state(memcg, MEMCG_ZSWAPPED, 1);
-	if (size == PAGE_SIZE)
-		mod_memcg_state(memcg, MEMCG_ZSWAP_INCOMP, 1);
+	mod_memcg_state(memcg, MEMCG_ZSWAPPED, nr_pages);
+	if (nr_incomp_pages)
+		mod_memcg_state(memcg, MEMCG_ZSWAP_INCOMP, nr_incomp_pages);
 	rcu_read_unlock();
 }
 
diff --git a/mm/zswap.c b/mm/zswap.c
index acfb29f3404b..8a80b6e8e235 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -491,12 +491,12 @@ static int __must_check zswap_pool_tryget(struct zswap_pool *pool)
 }
 
 /* The caller must already have a reference. */
-static void zswap_pool_get(struct zswap_pool *pool)
+static inline void zswap_pool_get_many(struct zswap_pool *pool, u8 nr)
 {
-	percpu_ref_get(&pool->ref);
+	percpu_ref_get_many(&pool->ref, nr);
 }
 
-static void zswap_pool_put(struct zswap_pool *pool)
+static inline void zswap_pool_put(struct zswap_pool *pool)
 {
 	percpu_ref_put(&pool->ref);
 }
@@ -1601,55 +1601,60 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
+/* Functions called by zswap_store(), that operate on batches of pages. */
+
 /*
- * Store multiple pages in @zc->folio, starting from the page at index @start up
- * to the page at index @end-1.
+ * zswap_init_entries() co-locates most of the zswap entry fields' setup under
+ * the assumption that all phases of store processing will succeed. An important
+ * marker to simplify catch-all cleanup in zswap_store_pages() is done by
+ * initializing each entry's @handle to ERR_PTR(-EINVAL).
  */
-static bool zswap_store_pages(struct zswap_store_context *zc,
-			      long start,
-			      long end,
-			      struct zswap_pool *pool,
-			      struct obj_cgroup *objcg)
+static inline void zswap_init_entries(struct zswap_store_context *zc,
+				      struct zswap_pool *pool,
+				      struct obj_cgroup *objcg)
 {
-	u8 i, store_fail_idx = 0;
-	bool ret;
-
-	zc->nr_pages = end - start;
-	zc->folio_start = start;
-
-	VM_WARN_ON_ONCE(zc->nr_pages <= 0 || zc->nr_pages > ZSWAP_MAX_BATCH_SIZE);
-
-	ret = zswap_entries_cache_alloc_batch(zc);
-	if (unlikely(!ret))
-		return false;
+	struct zswap_entry *entry;
+	u8 i;
 
 	/*
 	 * We co-locate entry initialization as much as possible here to
 	 * minimize potential cache misses.
 	 */
 	for (i = 0; i < zc->nr_pages; ++i) {
+		entry = zc->entries[i];
 		/*
-		 * Set pool_idx before the xa_store() below publishes the entry, or a
-		 * concurrent reader could resolve a stale pool_idx left by slab reuse
-		 * to an unrelated live pool.
+		 * Set pool_idx before the xa_store() in zswap_tree_stores()
+		 * publishes the entry, or a concurrent reader could resolve a
+		 * stale pool_idx left by slab reuse to an unrelated live pool.
 		 */
-		zc->entries[i]->pool_idx = pool->idx;
-		zc->entries[i]->swpentry = folio_swap_entry(zc->folio,
-							zc->folio_start + i);
-		zc->entries[i]->objcg = objcg;
-		zc->entries[i]->referenced = true;
-		zc->entries[i]->nid = zc->nid;
-		INIT_LIST_HEAD(&zc->entries[i]->lru);
+		entry->pool_idx = pool->idx;
+		entry->swpentry = folio_swap_entry(zc->folio,
+						   zc->folio_start + i);
+		entry->objcg = objcg;
+		entry->referenced = true;
+		entry->nid = zc->nid;
+		INIT_LIST_HEAD(&entry->lru);
 	}
+}
 
-	for (i = 0; i < zc->nr_pages; ++i) {
-		if (!zswap_compress(zc->folio, zc->folio_start + i,
-				    zc->entries[i], pool, zc->wb_enabled))
-			goto store_pages_failed;
-	}
+/*
+ * zswap_tree_stores() stores the batch entries in xarray and adds them to the
+ * zswap LRU list. If an error occurs during xa_store(), localized state
+ * unwinding is done to erase prior batch entries from the xarray and delete
+ * them from the zswap LRU list. Remaining batch cleanup occurs in
+ * zswap_store_pages(). As batch entries are processed, we maintain aggregate
+ * statistics to do the accounting in one bulk operation.
+ */
+static bool zswap_tree_stores(struct zswap_store_context *zc,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	u8 i, store_fail_idx = 0, nr_incomp = 0;
+	size_t total_batch_comp_length = 0;
+	struct zswap_entry *old, *entry;
 
 	for (i = 0; i < zc->nr_pages; ++i) {
-		struct zswap_entry *old, *entry = zc->entries[i];
+		entry = zc->entries[i];
 
 		old = xa_store(swap_zswap_tree(entry->swpentry),
 			       swp_offset(entry->swpentry),
@@ -1661,13 +1666,11 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 			zswap_reject_alloc_fail++;
 			/*
 			 * Entries up to this point have been stored in the
-			 * xarray. zswap_store() will erase them from the xarray
-			 * and call zswap_entry_free(). Local cleanup in
-			 * 'store_pages_failed' only needs to happen for
-			 * entries from [@i to @nr_pages).
+			 * xarray. Local cleanup in 'tree_store_failed' needs to
+			 * erase entries up until now.
 			 */
 			store_fail_idx = i;
-			goto store_pages_failed;
+			goto tree_store_failed;
 		}
 
 		/*
@@ -1678,22 +1681,10 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 		if (unlikely(old))
 			zswap_entry_free(old);
 
-		/*
-		 * The entry is successfully compressed and stored in the tree,
-		 * and further failures will be cleaned up in zswap_store().
-		 * Grab refs to the pool and objcg, charge zswap memory, and
-		 * increment zswap_stored_pages. The opposite actions will be
-		 * performed by zswap_entry_free() when the entry is removed
-		 * from the tree.
-		 */
-		zswap_pool_get(pool);
-		if (objcg) {
-			obj_cgroup_get(objcg);
-			obj_cgroup_charge_zswap(objcg, entry->length);
-		}
-		atomic_long_inc(&zswap_stored_pages);
+		total_batch_comp_length += entry->length;
+
 		if (unlikely(entry->length == PAGE_SIZE))
-			atomic_long_inc(&zswap_stored_incompressible_pages);
+			++nr_incomp;
 
 		/*
 		 * We finish by adding the entry to the LRU while it's already
@@ -1708,17 +1699,91 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 		zswap_lru_add(entry);
 	}
 
+	/*
+	 * Each batch entry is successfully compressed and stored in the tree,
+	 * and further failures will be cleaned up in zswap_store().
+	 * Next, we do bulk accounting for the batch: grab refs to the pool and
+	 * objcg, charge zswap memory, increment zswap_stored_pages and
+	 * zswap_stored_incompressible_pages. The opposite actions will be
+	 * performed by zswap_entry_free() when the entry is removed from the
+	 * tree.
+	 */
+	zswap_pool_get_many(pool, zc->nr_pages);
+	if (objcg) {
+		obj_cgroup_get_many(objcg, zc->nr_pages);
+		obj_cgroup_charge_zswap_many(objcg, total_batch_comp_length,
+					     zc->nr_pages, nr_incomp);
+	}
+	atomic_long_add(zc->nr_pages, &zswap_stored_pages);
+	if (unlikely(nr_incomp))
+		atomic_long_add(nr_incomp, &zswap_stored_incompressible_pages);
+
+	return true;
+
+tree_store_failed:
+	/*
+	 * We only cleanup the current batch here. The cleanup of other
+	 * batches in the folio is deferred to zswap_store().
+	 */
+	for (i = 0; i < store_fail_idx; ++i) {
+		xa_erase(swap_zswap_tree(zc->entries[i]->swpentry),
+			 swp_offset(zc->entries[i]->swpentry));
+		zswap_lru_del(zc->entries[i]);
+	}
+
+	return false;
+}
+
+/*
+ * Store multiple pages in @zc->folio, starting from the page at index @start up
+ * to the page at index @end-1, i.e. @zc->nr_pages. Each phase of
+ * zswap_store_pages() does batch processing of @zc->nr_pages in the folio.
+ * State unwinding is kept to a minimum as a result of the batch processing: a
+ * batch proceeds to the next phase of store processing only if it passes this
+ * stage. The batch cleanup is consolidated under the @store_pages_failed
+ * label. Errors in storing a batch result in folio level cleanup occurring in
+ * zswap_store().
+ */
+static bool zswap_store_pages(struct zswap_store_context *zc,
+			      long start,
+			      long end,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	bool ret;
+	u8 i;
+
+	zc->nr_pages = end - start;
+	zc->folio_start = start;
+
+	VM_WARN_ON_ONCE(zc->nr_pages <= 0 || zc->nr_pages > ZSWAP_MAX_BATCH_SIZE);
+
+	ret = zswap_entries_cache_alloc_batch(zc);
+	if (unlikely(!ret))
+		return false;
+
+	zswap_init_entries(zc, pool, objcg);
+
+	for (i = 0; i < zc->nr_pages; ++i) {
+		if (!zswap_compress(zc->folio, zc->folio_start + i,
+				    zc->entries[i], pool, zc->wb_enabled))
+			goto store_pages_failed;
+	}
+
+	ret = zswap_tree_stores(zc, pool, objcg);
+
+	if (unlikely(!ret))
+		goto store_pages_failed;
+
 	return true;
 
 store_pages_failed:
-	for (i = store_fail_idx; i < zc->nr_pages; ++i) {
+	for (i = 0; i < zc->nr_pages; ++i) {
 		if (zs_handle_is_allocated(&zc->entries[i]->handle))
 			zs_free(pool->zs_pool, &zc->entries[i]->handle);
 	}
 
-	zswap_entries_cache_free_batch(&zc->entries[store_fail_idx],
-				       zc->nr_pages - store_fail_idx);
-
+	zswap_entries_cache_free_batch(zc->entries, zc->nr_pages);
 	return false;
 }
 
-- 
2.39.5


