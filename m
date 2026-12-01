Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAAA2606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 05:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6r+Fb7o
Received: by kanga.kvack.org (Postfix)
	id 4E7866B05B8; Tue,  1 Dec 2026 00:37:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BF906B05B9; Tue,  1 Dec 2026 00:37:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D4C26B05BA; Tue,  1 Dec 2026 00:37:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C676F6B05B8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:37:36 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F240C1C47B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:35 +0000 (UTC)
X-FDA: 85494306870.09.8547F35
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	by imf16.hostedemail.com (Postfix) with ESMTP id 19D04180003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:33 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=S6r+Fb7o;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.53 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796103454;
	b=M67GDBEEpv1bL90bFOvQBBd+/6mAbAUsAzIKdDY34hJhn/OZ3K3y5+F0O3HjLvr4wy7zxM
	6TUNGnZSFFAA00+iMkpnfg8ZcoDZF/1nAA9OXwpcZXz6QipHfpV6hQ6COIGBKgYrYOIoiJ
	Wwh/C9BSICMS+6BxY8T6II2nKmXUn3w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796103454;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G1weoGYQXiZoayBcI8mbDmXPMTMBp2x33vL8b/svRIE=;
	b=sPsoLGOWNdLEuCg4mzc9jxLPkH6JuF9wyK2XoJ9nzPxwcwDcubAfaSfDF4ENY+uHlA9LxM
	d9eGTbKeCdK+3fCnvuF68swg15tnE1T9Ovai/yNd8XbBLnXTk0jATi9M/55WnvkqR+APLs
	GptCSvx9YtKg7fR+v4iKr1GibbXcVFQ=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=S6r+Fb7o;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.53 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso18969301c88.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103453; x=1796708253; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1weoGYQXiZoayBcI8mbDmXPMTMBp2x33vL8b/svRIE=;
        b=S6r+Fb7oCX/TQHzC9l8HSXKvPp1LN1ytkoJQF62qX/Y2fgPHMXxaJc6s77rZatXKS+
         /TLp0nT6eOKBzLp4dzEj+Mq8YoVMw1ZaRnnEzfoNOn84Ah5wRiuBx5LbR7xiOnItZ3tR
         RoVNcxA7ZuI9rMLW97RDs4Qlr43pg2V6aZq4feCQKHpP4iu1QOouESV8US5iXObZN8T9
         SatWom1xPwFGsl7jhdkw52xIQe4tBuYkQMR/3huaJNaFsF9jDr30IhvxnkNMXuTny5kj
         YvTq1w1+FbyW9lE0aB/kuUTbiQkwhyYodIv9A81XY59c8D0O2eHtvEuvd7NtaXEHITxQ
         XllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103453; x=1796708253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1weoGYQXiZoayBcI8mbDmXPMTMBp2x33vL8b/svRIE=;
        b=zC5t6Fpno4djU/iZNSXBaBTlxphf0sIW43AfKXEW3iDMO6qtAmyQ3z/QxUlDJZzzwS
         kgG/QH8Mq2dN4Ty916Wo996pGHcupPg5cFP2biuwKtVU7pRlFrpVgJXrU8B7QaiMoPb6
         o1HAxW2xzxTgFZCElhpBDOXSVHM3y4EzvyTeSN3+P/1tE58nBrRWMpIASikfDNDBNw5h
         IqXD3ZGVSsMR1NlDJ4SuXwZFuxt8h5mJR79fAf4EekfzJc132ar3fheZ35Yw0Wweoj6h
         C2YDXPuvtQvof5nUdKYhJsOcdeZ3ZYtvcNJkRjDkDVGqiGcR+GmtjIo0hoorZE4f9Unx
         vjUA==
X-Forwarded-Encrypted: i=1; AL+hErERX54tg3851qMPMiw4Vzwl9NcoGv2LKj9SMXgEWZYuboz5CTemle7Y9rkLBIfzCSzEGN3G1ahZnw==@kvack.org
X-Gm-Message-State: APuU4Z+G47O2xmuJ3JZt5eeZQMj1S0oXuC9j1dIFF/QB5qAr4eCt/Xab
	c98xYB8x0F+iGCAL0ofo52gyfL8P7khwA+OcCIVokgi7HzSorNvnSFn4
X-Gm-Gg: AZFdTZeOZ6z9gp50iGECt/oyuu7MVlMJvCSpHdlJoJQYLOBNdWGV0HVZGz8i/CN+cS6
	q6TwOFmfsN6dIGsogOgI/gScC3G8j/UcTNRIXmt7YbZOMOJ6KhRQ51GREx9tjWMc6dDnGHPijv9
	HVaEWhBuOxjYiCajVh85du1KEEz0kqszfjCPP6D6Bo9miuaWH+APEIxTXqxydyMPZJ4hcCwQr5O
	otOy2VUsuuoCd1vg8/XNsGgvxhhJPKg+lSuGX4iUFg7uxhgNOLP1L2hjQIpavihl/ShyB9jchV0
	SMu39dXRnFhZuEsYsXcw6KNAhhbtBohcwpVwbn3DoiqApEw0ZOPvZ3ITBFZ0LrrLLG5Mo6U0DZz
	KpBFCPxbvAlME1iP4ps2QmU7aTI0q2deFRn5dz6J0F62XZozyiriEqJdX5QXIzBpsgDN6z8xHPR
	Hi4HqPl9Ls6+ZT9fwGtentMr1TlEQRmuPTjNgqfpsAHWtMu+atHo1ZGyxQFmkzK6K7BBUMtExx0
	fDWsPmmnzEaTOfMOD4ggsPmcXsWNSX7jVL17Ej8Ewe7lHolEb8j4+hq+wmX/eGQWE0F3pR+fW9H
	7tBulzJk35QxRakhgbIVxTqfWgXWHiLyJHvZVGxL8IivjRc/hOsGhckchHzfPfk=
X-Received: by 2002:a05:7022:4099:b0:1b2:3e9b:3dcd with SMTP id a92af1059eb24-1b5568b2e59mr34269929c88.10.1796103452575;
        Mon, 30 Nov 2026 21:37:32 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm81183292c88.1.2026.11.30.21.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:37:31 -0800 (PST)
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
Subject: [PATCH v5 7/9] mm: zswap: Store large folios in batches.
Date: Mon, 30 Nov 2026 21:37:09 -0800
Message-Id: <20261201053711.8090-8-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 19D04180003
X-Stat-Signature: m81k1xectsa9y9nnrx56xtcfw493pzku
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796103453-985444
X-HE-Meta: U2FsdGVkX1+Zepe4N/yMxq5xA+DvYepfbuq/KwU2vhDmKw98fIS3bGV3k6iQbD97edsMZnyLtcHp2gPGTliN5aqCp5Hop8O8oMfgQnVIwgH6pUPKMshdzGJul74dV9Yvm2rDGHwuxscJTG7wMioZHNaQti5AMJCAw7QzQ1WD3MNc0IQZJIeX7Kr+hvH35UWO6PH4mQpwglfTi9n6MlYL65SBq4wyJbjLcYaepRvR4Ms7dYjntrYgBHkNc+Wa80078LMO/UzUCBW/JS4mcDEVN+R2Azjy92MiDKtjteGpcn/VjnFvVz/wbrarwfEPE1z19cg2qnbZKSaE+UkAr0QAUo5nM7HCbPsWwwTj0d6k3I84xdVeqPYoK66Qjeruhyk099sQjag7c9wxZbBtSHYW7YRn/tgNwOeQcy0at2veu7UV2eFp1oW4j5Axm8J7EFRDW7gj4q0bjJXmo3VgE6jkabbhYfxSMevO+YepaonO/pxtHoyv2bHAcWGMqiIKx7SnVohM/WRr50yQKOno16ZD1PzPnQ0DTVh9o8eaNm8JDwwUvXNKV0BWYe18TVD78pxYa+oRK5bvhMGVt/B+VOHj5rlHMLXV//ehoNhJOiCBvP5i0LqEiNPhAtOpxZ/h7dLyKep+Z0fgWFxEZefufsSQ3ggO+VezbDAUK92tOUYLUeGDSRuy9F/Uaf2FpWbwkgTO4Pf9+1zwqGYjsWJL81svx+FCshwCugRZRd1J37edngt/G0MjY0ABLfiqok2XIooBBKdPjk215X0EuoCnBoWXwpAtGWJwMJqc9IYXObbv4aD/tXX8zY37EHe7tIQbQj8rM/c8OGXvEZ8haAEhqGBu564XX7Uzci93MKCN+7YB8ow4q6gVe3pPoVAJ/p12jsUIzf4Aru2a9xRPLBX8k1EaWsyfOqwZvfFHQXdRrtci5+00TnbpoxhMOylx0fh7dARfZ+A5OVyo1OoES+IiDkU
 VfYGMK7o
 bZqtEPvCN8JoHg027CJkkW6gN02floZRmiKtkwhuqB1u8kr1QmUGg2s/zsMVpw5bkUBbbox70Y/uszqFhLWvR7y3oGU1XE7j7rtiYU6qrfMHLHUF6rO70UJtH7PMOZF7OE5N+zvMHj0ESU5+RtjKA3S9RiQAHOie5vrxu6SOIQhrS0b0dMrauxoMHuEJUsuyW0X+vQhW7zPK0lyXSY1B2ucJzuOWLXjykVl3DEEcgODkyEcpF59zquGUQpI5RY9uGT7pB2lmIDOMnXaKhp4qmoDWauz9rAhzH0j861FlFPFDbumbGsVLKKQs8jhpTY1S9Nb/gU21asJ6qjEktc+JZrpCjtMytJMmR7He1qFHj03La6IkXFGsNtGxUZiWOy1Iq8fTtBFbnX7ldVnplhftGNAO5AGT3vTnwFsxqjhCaph4kv9SB6YYg0o7O6zRC+q2JdseBtk1WhIQHmlpvp2okxzlxGlwr+TqtJI6GqtGcnGuewSykJseYnaOvZuPoEwx6Q+4dYVjQ3twrElIRkLZTpDpv/yk+qbexh5uIvIRhNto6a5yFgnxHfabbl0kEbWj55dtaN+Yxz3NzB4tpq9z0d31l/StkLR0dr7FSG0+/pdDZg5cU2RrsH8OWx4GNR39ETRDFZKVnF+oFylmxK/OYzQ0MRBQnHdXKVnPDCjexciwF5bRZlYbI61AZ8qy3V1rQtbGk44FEjDClWCE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use batching when storing large folios in zswap. A new constant,
ZSWAP_MAX_BATCH_SIZE is defined as 4U to support processing batches of
up to 4 pages at a time while storing large folios. This commit
modifies the "store single page" approach to "store a batch of pages".

As part of CPU onlining per-CPU acomp_ctx setup, ZSWAP_MAX_BATCH_SIZE
compression buffers are allocated to eventually be able to compress and
store ZSWAP_MAX_BATCH_SIZE pages. This happens in subsequent commits.

For existing software compressors, the extra overhead is the
the extra 'buffers' pointer, 3 additional elements in 'buffers' and 3
additional 4K space per 'buffers[i]': in all ~12 KB per-CPU on
x86_64. Only the first buffer is currently used.

zswap_store_page() is replaced with zswap_store_pages(), which processes
a batch of pages and allows for batching optimizations. For now, only
optimize allocating entries by using batch allocations from the slab
cache.

Avoid repeatedly calling mem_cgroup_zswap_writeback_enabled() for every
page and only call it once for the folio, since the entire folio is
charged to a single memcg. Similarly, obtain the nid once to use during
each batch store of a folio. To facilitate this, a "struct
zswap_store_context" is introduced to keep function parameter lists
concise.

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 295 +++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 209 insertions(+), 86 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index c0c00696599b..acfb29f3404b 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -85,6 +85,9 @@ static bool zswap_pool_reached_full;
 
 #define ZSWAP_PARAM_UNSET ""
 
+/* Limit the batch size to limit per-CPU memory usage for dst buffers. */
+#define ZSWAP_MAX_BATCH_SIZE 4U
+
 static int zswap_setup(void);
 
 /* Enable/disable zswap */
@@ -144,10 +147,12 @@ struct zswap_acomp_req {
 	struct mutex mutex;
 };
 
-/* The compression mutex also protects the output buffer. */
+/*
+ * The compression mutex also protects the output buffer(s).
+ */
 struct zswap_comp_ctx {
 	struct zswap_acomp_req areq;
-	u8 *buffer;
+	u8 **buffers;
 };
 
 /* Separate requests, so that decompression does not wait for compression. */
@@ -162,6 +167,7 @@ struct crypto_acomp_ctx {
  * The only case where lru_lock is not acquired while holding tree.lock is
  * when a zswap_entry is taken off the lru for writeback, in that case it
  * needs to be verified that it's still valid in the tree.
+ *
  */
 struct zswap_pool {
 	struct zs_pool *zs_pool;
@@ -226,6 +232,15 @@ struct zswap_entry {
 	struct list_head lru;
 };
 
+struct zswap_store_context {
+	struct folio *folio;
+	long folio_start;
+	bool wb_enabled;
+	int nid;
+	u8 nr_pages;
+	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
+};
+
 /*
  * No RCU section is needed around the returned pointer: a stored entry pins
  * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
@@ -284,6 +299,8 @@ static void __zswap_pool_empty(struct percpu_ref *ref);
 
 static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
 {
+	u8 i;
+
 	if (!acomp_ctx)
 		return;
 
@@ -302,8 +319,12 @@ static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
 
 	acomp_ctx->acomp = NULL;
 
-	kfree(acomp_ctx->comp.buffer);
-	acomp_ctx->comp.buffer = NULL;
+	if (acomp_ctx->comp.buffers) {
+		for (i = 0; i < ZSWAP_MAX_BATCH_SIZE; ++i)
+			kfree(acomp_ctx->comp.buffers[i]);
+		kfree(acomp_ctx->comp.buffers);
+	}
+	acomp_ctx->comp.buffers = NULL;
 }
 
 static struct zswap_pool *zswap_pool_create(char *compressor)
@@ -388,6 +409,7 @@ static struct zswap_pool *zswap_pool_create(char *compressor)
 cpuhp_add_fail:
 	for_each_possible_cpu(cpu)
 		acomp_ctx_free(per_cpu_ptr(pool->acomp_ctx, cpu));
+
 error:
 	if (pool->acomp_ctx)
 		free_percpu(pool->acomp_ctx);
@@ -778,6 +800,42 @@ static void zswap_entry_cache_free(struct zswap_entry *entry)
 	kmem_cache_free(zswap_entry_cache, entry);
 }
 
+static inline void zswap_entries_cache_free_batch(
+	struct zswap_entry **entries,
+	u8 nr_entries)
+{
+	/*
+	 * It is okay to use this to free entries allocated separately
+	 * by zswap_entry_cache_alloc().
+	 */
+	kmem_cache_free_bulk(zswap_entry_cache, nr_entries, (void **)entries);
+}
+
+static bool zswap_entries_cache_alloc_batch(struct zswap_store_context *zc)
+{
+	u8 i;
+
+	bool ret = kmem_cache_alloc_bulk(zswap_entry_cache, GFP_KERNEL,
+					 zc->nr_pages, (void **)zc->entries);
+
+	if (likely(ret)) {
+		for (i = 0; i < zc->nr_pages; ++i)
+			zs_handle_init(&zc->entries[i]->handle);
+	} else {
+		for (i = 0; i < zc->nr_pages; ++i) {
+			zc->entries[i] = zswap_entry_cache_alloc(GFP_KERNEL);
+
+			if (unlikely(!zc->entries[i])) {
+				zswap_reject_kmemcache_fail++;
+				zswap_entries_cache_free_batch(zc->entries, i);
+				return false;
+			}
+		}
+	}
+
+	return true;
+}
+
 /*
  * Carries out the common pattern of freeing an entry's zsmalloc allocation,
  * freeing the entry itself, and decrementing the number of stored pages.
@@ -842,7 +900,9 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 {
 	struct zswap_pool *pool = hlist_entry(node, struct zswap_pool, node);
 	struct crypto_acomp_ctx *acomp_ctx = per_cpu_ptr(pool->acomp_ctx, cpu);
+	int nid = cpu_to_node(cpu);
 	int ret = -ENOMEM;
+	u8 i;
 
 	/*
 	 * To handle cases where the CPU goes through online-offline-online
@@ -853,15 +913,11 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 		return 0;
 	}
 
-	acomp_ctx->comp.buffer = kmalloc_node(PAGE_SIZE, GFP_KERNEL, cpu_to_node(cpu));
-	if (!acomp_ctx->comp.buffer)
-		return ret;
-
 	/*
 	 * In case of an error, crypto_alloc_acomp_node() returns an
 	 * error pointer, never NULL.
 	 */
-	acomp_ctx->acomp = crypto_alloc_acomp_node(pool->tfm_name, 0, 0, cpu_to_node(cpu));
+	acomp_ctx->acomp = crypto_alloc_acomp_node(pool->tfm_name, 0, 0, nid);
 	if (IS_ERR(acomp_ctx->acomp)) {
 		pr_err("could not alloc crypto acomp %s : %pe\n",
 				pool->tfm_name, acomp_ctx->acomp);
@@ -873,6 +929,24 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 	if (ret)
 		goto req_fail;
 
+	/*
+	 * Allocate up to ZSWAP_MAX_BATCH_SIZE dst buffers for all compressors.
+	 */
+	acomp_ctx->comp.buffers = kcalloc_node(ZSWAP_MAX_BATCH_SIZE,
+					       sizeof(u8 *), GFP_KERNEL, nid);
+	if (!acomp_ctx->comp.buffers) {
+		ret = -ENOMEM;
+		goto req_fail;
+	}
+
+	for (i = 0; i < ZSWAP_MAX_BATCH_SIZE; ++i) {
+		acomp_ctx->comp.buffers[i] = kmalloc_node(PAGE_SIZE, GFP_KERNEL, nid);
+		if (!acomp_ctx->comp.buffers[i]) {
+			ret = -ENOMEM;
+			goto req_fail;
+		}
+	}
+
 	/* Skip the per-CPU request when decompression can use the stack. */
 	if (acomp_is_async(acomp_ctx->acomp)) {
 		ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp);
@@ -904,7 +978,7 @@ static bool zswap_compress(struct folio *folio, long index,
 	comp_ctx = &raw_cpu_ptr(pool->acomp_ctx)->comp;
 	mutex_lock(&comp_ctx->areq.mutex);
 
-	dst = comp_ctx->buffer;
+	dst = comp_ctx->buffers[0];
 	sg_init_table(&input, 1);
 	sg_set_folio(&input, folio, PAGE_SIZE, index * PAGE_SIZE);
 
@@ -1527,90 +1601,124 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
-static bool zswap_store_page(struct folio *folio, long index,
-			     struct obj_cgroup *objcg,
-			     struct zswap_pool *pool,
-			     bool wb_enabled)
+/*
+ * Store multiple pages in @zc->folio, starting from the page at index @start up
+ * to the page at index @end-1.
+ */
+static bool zswap_store_pages(struct zswap_store_context *zc,
+			      long start,
+			      long end,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
 {
-	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
-	struct zswap_entry *entry, *old;
-	int nid = folio_nid(folio);
+	u8 i, store_fail_idx = 0;
+	bool ret;
 
-	/* allocate entry */
-	entry = zswap_entry_cache_alloc(GFP_KERNEL);
-	if (!entry) {
-		zswap_reject_kmemcache_fail++;
-		return false;
-	}
+	zc->nr_pages = end - start;
+	zc->folio_start = start;
 
-	if (!zswap_compress(folio, index, entry, pool, wb_enabled))
-		goto compress_failed;
+	VM_WARN_ON_ONCE(zc->nr_pages <= 0 || zc->nr_pages > ZSWAP_MAX_BATCH_SIZE);
+
+	ret = zswap_entries_cache_alloc_batch(zc);
+	if (unlikely(!ret))
+		return false;
 
 	/*
-	 * Set pool_idx before the xa_store() below publishes the entry, or a
-	 * concurrent reader could resolve a stale pool_idx left by slab reuse
-	 * to an unrelated live pool.
+	 * We co-locate entry initialization as much as possible here to
+	 * minimize potential cache misses.
 	 */
-	entry->pool_idx = pool->idx;
-	entry->nid = nid;
-
-	old = xa_store(swap_zswap_tree(page_swpentry),
-		       swp_offset(page_swpentry),
-		       entry, GFP_KERNEL);
-	if (xa_is_err(old)) {
-		int err = xa_err(old);
+	for (i = 0; i < zc->nr_pages; ++i) {
+		/*
+		 * Set pool_idx before the xa_store() below publishes the entry, or a
+		 * concurrent reader could resolve a stale pool_idx left by slab reuse
+		 * to an unrelated live pool.
+		 */
+		zc->entries[i]->pool_idx = pool->idx;
+		zc->entries[i]->swpentry = folio_swap_entry(zc->folio,
+							zc->folio_start + i);
+		zc->entries[i]->objcg = objcg;
+		zc->entries[i]->referenced = true;
+		zc->entries[i]->nid = zc->nid;
+		INIT_LIST_HEAD(&zc->entries[i]->lru);
+	}
 
-		WARN_ONCE(err != -ENOMEM, "unexpected xarray error: %d\n", err);
-		zswap_reject_alloc_fail++;
-		goto store_failed;
+	for (i = 0; i < zc->nr_pages; ++i) {
+		if (!zswap_compress(zc->folio, zc->folio_start + i,
+				    zc->entries[i], pool, zc->wb_enabled))
+			goto store_pages_failed;
 	}
 
-	/*
-	 * We may have had an existing entry that became stale when
-	 * the folio was redirtied and now the new version is being
-	 * swapped out. Get rid of the old.
-	 */
-	if (old)
-		zswap_entry_free(old);
+	for (i = 0; i < zc->nr_pages; ++i) {
+		struct zswap_entry *old, *entry = zc->entries[i];
+
+		old = xa_store(swap_zswap_tree(entry->swpentry),
+			       swp_offset(entry->swpentry),
+			       entry, GFP_KERNEL);
+		if (unlikely(xa_is_err(old))) {
+			int err = xa_err(old);
+
+			WARN_ONCE(err != -ENOMEM, "unexpected xarray error: %d\n", err);
+			zswap_reject_alloc_fail++;
+			/*
+			 * Entries up to this point have been stored in the
+			 * xarray. zswap_store() will erase them from the xarray
+			 * and call zswap_entry_free(). Local cleanup in
+			 * 'store_pages_failed' only needs to happen for
+			 * entries from [@i to @nr_pages).
+			 */
+			store_fail_idx = i;
+			goto store_pages_failed;
+		}
 
-	/*
-	 * The entry is successfully compressed and stored in the tree, there is
-	 * no further possibility of failure. Grab refs to the pool and objcg,
-	 * charge zswap memory, and increment zswap_stored_pages.
-	 * The opposite actions will be performed by zswap_entry_free()
-	 * when the entry is removed from the tree.
-	 */
-	zswap_pool_get(pool);
-	if (objcg) {
-		obj_cgroup_get(objcg);
-		obj_cgroup_charge_zswap(objcg, entry->length);
-	}
-	atomic_long_inc(&zswap_stored_pages);
-	if (entry->length == PAGE_SIZE)
-		atomic_long_inc(&zswap_stored_incompressible_pages);
+		/*
+		 * We may have had an existing entry that became stale when
+		 * the folio was redirtied and now the new version is being
+		 * swapped out. Get rid of the old.
+		 */
+		if (unlikely(old))
+			zswap_entry_free(old);
 
-	/*
-	 * We finish initializing the entry while it's already in xarray.
-	 * This is safe because:
-	 *
-	 * 1. Concurrent stores and invalidations are excluded by folio lock.
-	 *
-	 * 2. Writeback is excluded by the entry not being on the LRU yet.
-	 *    The publishing order matters to prevent writeback from seeing
-	 *    an incoherent entry.
-	 */
-	entry->swpentry = page_swpentry;
-	entry->objcg = objcg;
-	entry->referenced = true;
-	INIT_LIST_HEAD(&entry->lru);
-	zswap_lru_add(entry);
+		/*
+		 * The entry is successfully compressed and stored in the tree,
+		 * and further failures will be cleaned up in zswap_store().
+		 * Grab refs to the pool and objcg, charge zswap memory, and
+		 * increment zswap_stored_pages. The opposite actions will be
+		 * performed by zswap_entry_free() when the entry is removed
+		 * from the tree.
+		 */
+		zswap_pool_get(pool);
+		if (objcg) {
+			obj_cgroup_get(objcg);
+			obj_cgroup_charge_zswap(objcg, entry->length);
+		}
+		atomic_long_inc(&zswap_stored_pages);
+		if (unlikely(entry->length == PAGE_SIZE))
+			atomic_long_inc(&zswap_stored_incompressible_pages);
+
+		/*
+		 * We finish by adding the entry to the LRU while it's already
+		 * in xarray. This is safe because:
+		 *
+		 * 1. Concurrent stores and invalidations are excluded by folio lock.
+		 *
+		 * 2. Writeback is excluded by the entry not being on the LRU yet.
+		 *    The publishing order matters to prevent writeback from seeing
+		 *    an incoherent entry.
+		 */
+		zswap_lru_add(entry);
+	}
 
 	return true;
 
-store_failed:
-	zs_free(pool->zs_pool, &entry->handle);
-compress_failed:
-	zswap_entry_cache_free(entry);
+store_pages_failed:
+	for (i = store_fail_idx; i < zc->nr_pages; ++i) {
+		if (zs_handle_is_allocated(&zc->entries[i]->handle))
+			zs_free(pool->zs_pool, &zc->entries[i]->handle);
+	}
+
+	zswap_entries_cache_free_batch(&zc->entries[store_fail_idx],
+				       zc->nr_pages - store_fail_idx);
+
 	return false;
 }
 
@@ -1620,10 +1728,14 @@ bool zswap_store(struct folio *folio)
 	swp_entry_t swp = folio->swap;
 	struct obj_cgroup *objcg = NULL;
 	struct mem_cgroup *memcg = NULL;
-	struct zswap_pool *pool;
+	int nid = folio_nid(folio);
 	bool ret = false;
-	bool wb_enabled;
-	long index;
+	struct zswap_pool *pool;
+	long start, end;
+	struct zswap_store_context zc = {
+		.folio = folio,
+		.nid = nid,
+	};
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
 	VM_WARN_ON_ONCE(!folio_test_swapcache(folio));
@@ -1658,11 +1770,22 @@ bool zswap_store(struct folio *folio)
 	}
 
 	rcu_read_lock();
-	wb_enabled = mem_cgroup_zswap_writeback_enabled(folio_memcg(folio));
+	zc.wb_enabled = mem_cgroup_zswap_writeback_enabled(folio_memcg(folio));
 	rcu_read_unlock();
 
-	for (index = 0; index < nr_pages; ++index) {
-		if (!zswap_store_page(folio, index, objcg, pool, wb_enabled))
+	/*
+	 * For batching and non-batching compressors, store the folio in
+	 * batches of ZSWAP_MAX_BATCH_SIZE, where the pages in the batch
+	 * are compressed in batches of the compressor's batch_size. This gives
+	 * better performance than invoking zswap_store_pages() per-page,
+	 * due to cache locality of working set structures.
+	 */
+	for (start = 0; start < nr_pages; start += ZSWAP_MAX_BATCH_SIZE) {
+		end = min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);
+
+		ret = zswap_store_pages(&zc, start, end, pool, objcg);
+
+		if (unlikely(!ret))
 			goto put_pool;
 	}
 
-- 
2.39.5


