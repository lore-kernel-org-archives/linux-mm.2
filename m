Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56B09606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4flut2u
Received: by kanga.kvack.org (Postfix)
	id 11AD06B05C0; Tue,  8 Dec 2026 01:37:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F2836B05C1; Tue,  8 Dec 2026 01:37:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F22EE6B05C2; Tue,  8 Dec 2026 01:37:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B9E106B05C1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:37:31 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2A294140A97
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:31 +0000 (UTC)
X-FDA: 85519859502.26.8B7F088
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf25.hostedemail.com (Postfix) with ESMTP id 4628AA000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:29 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=s4flut2u;
	spf=pass (imf25.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796711849;
	b=PqvPAD3L78hdCjO6qbYNwb8H6CIGJpPvWgYbVMHIwWCVVgkA9AQqZUOAzU5GfJtagYtPIM
	LrZuXqcRMypWgaVY24ym5a/GuLM31XG6jAWb8S3YnTgVhg1rYSyjj+Cr5AiqNuExQ3nQFu
	SXoV00AEHtZ1NKCqIkgFQlt3M8EWsJM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711849;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AX3BDkoNAvawH0mIq3OPU24lSHrUKrbWQFLzanRojog=;
	b=HsL/451E69z+cLCodFj/3TGDHGaR18qNQEBQAnVUjAVWFObcdeYkSrsi12mGZkkyFxp0pN
	afjLuhnt4ric0/+gjmGfZ35q/1pmC4e0nEKMRJqfn+UyHU8X00nZaFsQE1R4w4yosUefLF
	b4oOPQQllQOYphj2r9U7ZCQhixMpfic=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=s4flut2u;
	spf=pass (imf25.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c336eab8so693622eec.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711848; x=1797316648; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AX3BDkoNAvawH0mIq3OPU24lSHrUKrbWQFLzanRojog=;
        b=s4flut2uiJCGF4r6XUFStJZmqOHeGg1ZE2fWXfDDESUNGcL+zqC1sRYENrvORnAwBo
         RBK47qKuscYOVaZr/HDb7IpngOzSRcN7+doH8zaIDjGOWv41AAywmwXVvaH+x2PRscZY
         JD64Z6LIUWhRrTJK5JLyIKS++RNv4I5iQUQTSP69pjGFfgAOxlOqK0gn6daHFDVbXMfB
         AIXC4CeJJYOinUMQuKU1IQn3kwFLshwSgSGSpzs8i5lEpXSQo6gmKoDYaMSQl/hHQyXx
         VKqsffVDFejTnIuD5YgdLiwJpU9md95gKaDhzpLaOuX5+2WR4TK7++73mAmXhyHhJn7p
         Lxvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711848; x=1797316648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AX3BDkoNAvawH0mIq3OPU24lSHrUKrbWQFLzanRojog=;
        b=ZjuHowmImwxSXH3v7E9i73Jv8+PHYkdfOS3cUUm49H7zNA0L4/QPvbQyEKJlkxaK7W
         JcE/zWrPgE/FtAa4lUUMzXaUwoscVlng7xToJeQTIPhvv7Nr9FVV9DY9/AAbtpwg+m63
         TtQ74AWosBBbLlQ+9A1ljHuoXFDcf/F7gGtC1mxgpwwIEPg46AS4/GfkpkRG7dOebIHr
         bZ3IWpchhhknOEIQpgo+/eJLqtSC/V+bTIJjBlB1qgl5HuPE8cnJdCuowPZSjXk1CEJa
         gm6/2wjR4Tv1dFeUp5zJLBS5krTsEvmKTqpxsYjS5SRXLTVpHq+hRLm8CxYx4fQ0CB3Y
         6nyA==
X-Forwarded-Encrypted: i=1; AL+hErFU+N6GjMqPptBfSmBDVrosc5o6BhAEPrubqTt44tYY/1holo/HFjPY8GffnGBt7tI5/yi8yUKRTQ==@kvack.org
X-Gm-Message-State: AB4q+uGpHaAYIbOQjsqL4Pxq+wr/aZ8FGRd8uPWpB87byuPBquAWDETj
	WUqaPH05itqyyT0yb5u8S6ZotH7tnIwGexF//Q9v15cycHZzfDItGi/w
X-Gm-Gg: AZFdTZd3aoNFahzO3I/daT1piId1GRBEQYBUy/7/arCVhyuSwj5p9SOa9DUl3C0uoeT
	CYL1auf1uh5ha3gO1PwEAKSYpaRzmeLagBRzQRUfU0nsnbLz/DcW2dJkY/7amByEPDStzP6NGfx
	NlSQ1WyM2/tYcpMZVX7E+3TeMDTLX3DSHS5rP3OIyBbKHUffE+UyM+Cpbc95obDJSkKzizs8Gpg
	4KjdlA6n422R5sCyFjc3/wCETrsCd/pnNw1UIC5SrJyAQky44NvP6msRUJGBUjO85qWSOgkr1IB
	BW4DtU9Sgzi851bCN9Zsow5t1f6VAKLg9zZmHqTyJkTwabs/XpuxcgdNdQBQgkCCTYBb1RQDWSS
	90rT0b/IHQrQuQ9VmsPB0w57j1Zs2ycLZMSjx74xJtfmp/6z/DXpH0X/Ne/Om77cMXWyDgMVAEE
	75SHb/FAJ2NWfsuICTzia4LCsehoHbjJxdioGagJ0shV7B8P3lMWDnCpvhxtqYsunQACiRRzGxp
	It2jGxvDI611ZzvfNYogyTOyEpiiDKYjjht5mxNFAhigaYsF5iq38FcxTBYA+zBDOjcLr6i1N2V
	JL7cJLEsK21hETwBC4h/GTQ3sPL/GM558Q2UZ4xTc2qrm1IdpPHETdXdTa1wIiA=
X-Received: by 2002:a05:693c:8942:20b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-389abcff854mr1820166eec.4.1796711847863;
        Mon, 07 Dec 2026 22:37:27 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:27 -0800 (PST)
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
Subject: [PATCH v6 6/8] mm: zswap: Store large folios in batches
Date: Mon,  7 Dec 2026 22:37:12 -0800
Message-Id: <20261208063714.20814-7-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4628AA000A
X-Rspam-User:
X-Stat-Signature: 36d9dpzpuqk7b6str1ddhjjnhcfbnjb8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796711849-592930
X-HE-Meta: U2FsdGVkX18xonTA6DDXzdAASpkJUcvxM9LL8QjNfNt/ndWtNa7tED+/cTi0bbRujhGPd9kCr37maVh8x/Wx6FthlTWa+fGoxVm0FZmh3gPTxtQOjnmxcybWEEe4Y/B1iAOIYQBNNm80sOFX6LSAMgcENcpQ2GTHmR9efeGfQK8wQiXTurTheahF11v+rVcPvLKQ01NMkaayGDIf9Eg5Cy0ORw5TOWqHo+pvyMkSvzBX3Zb9fAQ5RuvZjZC7UHpp8VQdCB9J52NOIWgrKW2rZOftPYReMujknuHYI96HJWirYfsF1uXKRhkK6Hd5Loc4dziZFC874OyDEhnGF/XuFSDewyz3sUskK7B2MLE5mVr0Gwd7o7oVY4EUSvbRWg9J1ycR6O5uMH9r7gdNkjY6jtK7O5aI9ozrHvUevd88VRVLbLEwmLc/1NVmIWzLLOlLwVHD9w0cX1WRd2xGaTgk9jquzqCrKuK31il4SL9/w+wBmETyP2NcM8nKug9j6O9xa4+rEmGUuzpQkj66gZLYZr+WjkLhKBMrykk/0a8nIULfPiJIsgrESFKrwkI43z4LwCg2aNgFZC/otYBFRYSghd8N+4bWWGMsldCXzUCOecYJ0ujJQmLPprNVMxggK/Odk5Ivt5Or1h0j0az3P2AvDr2zY7Q7ns8jumJDrkjXY8MalnkbxC8K824wS/CygCkmG+Sg/X/gYa5D6r5wxWFerlENTp7oRTtqlM+GGPKVx7AceT4IvSnBuijLPM3ivkXA3ZG7TO2LtcbFjzaGTS9jRdUADKpS6l95ZIRO/Z/nmAVTNl/ziF9KsnLU+LLKjQs4goigpWVIN9oCmg+dE48BEWvIIQrw6NI/t+HX5FHtxP8rfxv4fVnjNM5muX8107bE9sPE0JxapaFoM3wax27v+kzcM5ImT6D7JG4IKyCAJYh614Z7WlIx6m9TcbHq4wCD31mcrcGehKt6/GS9s81
 Hx7RNUVI
 U8oQtxgDEeBFrhQSEpFl4TYJGb/KXGb8pOTd005bzcZXjHkX5JmbMM5J4zfhAGiD0LPBYeccDQdrcXqbAnLfXejimkVT8UfbYjuWx2vRZC3vVi4opZHatWTOTT6DXYIFu6H7bH4lSfzQtxUjSWNiPXo/AIsDL7tzAtMnpj0gmqH3q/FTp4i/ls6MTOyHXgoZ+a7xk7HYbSofW5wZ6KRh7f6H+igA6j9UMKuhT0q70SXtfUrEneXCVFs+QlqGMbpueXSTVW7FqU/jZdmRZTUla/hbmAbZL+xEZmw6M9h4RwKEmFyVFCAYFhoav1TIz30tBCMRZ14CKo3j5bA0meQA4PYsAb/X8o5tEfOSsDzo7Ivxi1P0akuPuWxN32t8RLp3xzqeqHMW2PLSdO8i4yRzD50P+t1uaJFF+RvsHUN3315rEYAYWCCt49XWGN5G0+Mwc31autQRJKGmm+/Cs/ch6GQYV/PMj355e0VKIIo/fWsIHuG30OO2FEoGLo1YiP+WJRCqVwAMmMlLu5Su/yTavYAHRUvgbi5ByufchYYlR/xG9diwOGBDQBF3vUrXQc8KR0+xiCC5pu4QLUjrFTUMJJs7mshBGkhkw7WuX8kalZ2Qaw9KS9UMM3+MfBTZj8ZSkaW1FU3J01yMvwxrcyONeItXmIRMBZFvo/7LbHpUHYUqfLzb43pymFmzn5757+VUdooyRi0MrQa/1zwc=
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

Obtain the nid once to use during each batch store of a large folio. To
facilitate this, a "struct zswap_store_context" is introduced to keep
function parameter lists concise.

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 292 ++++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 208 insertions(+), 84 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index d8f65a1da60b..175fa5b016b1 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -85,6 +85,11 @@ static bool zswap_pool_reached_full;
 
 #define ZSWAP_PARAM_UNSET ""
 
+/* Limit the batch size to limit per-CPU memory usage for dst buffers. */
+#define ZSWAP_MAX_BATCH_SIZE 4U
+
+static_assert(ZSWAP_MAX_BATCH_SIZE <= U8_MAX);
+
 static int zswap_setup(void);
 
 /* Enable/disable zswap */
@@ -144,10 +149,12 @@ struct zswap_acomp_req {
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
@@ -162,6 +169,7 @@ struct crypto_acomp_ctx {
  * The only case where lru_lock is not acquired while holding tree.lock is
  * when a zswap_entry is taken off the lru for writeback, in that case it
  * needs to be verified that it's still valid in the tree.
+ *
  */
 struct zswap_pool {
 	struct zs_pool *zs_pool;
@@ -226,6 +234,14 @@ struct zswap_entry {
 
 static_assert(ZSWAP_COMPRESSED_LENGTH_BITS <= 23);
 
+struct zswap_store_context {
+	struct folio *folio;
+	unsigned long folio_start;
+	int nid;
+	u8 nr_pages;
+	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
+};
+
 /*
  * No RCU section is needed around the returned pointer: a stored entry pins
  * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
@@ -284,6 +300,8 @@ static void __zswap_pool_empty(struct percpu_ref *ref);
 
 static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
 {
+	u8 i;
+
 	if (!acomp_ctx)
 		return;
 
@@ -302,8 +320,12 @@ static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
 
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
@@ -388,6 +410,7 @@ static struct zswap_pool *zswap_pool_create(char *compressor)
 cpuhp_add_fail:
 	for_each_possible_cpu(cpu)
 		acomp_ctx_free(per_cpu_ptr(pool->acomp_ctx, cpu));
+
 error:
 	if (pool->acomp_ctx)
 		free_percpu(pool->acomp_ctx);
@@ -778,6 +801,40 @@ static void zswap_entry_cache_free(struct zswap_entry *entry)
 	kmem_cache_free(zswap_entry_cache, entry);
 }
 
+static inline void zswap_entries_cache_free_batch(struct zswap_entry **entries, u8 nr_entries)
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
@@ -842,7 +899,9 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 {
 	struct zswap_pool *pool = hlist_entry(node, struct zswap_pool, node);
 	struct crypto_acomp_ctx *acomp_ctx = per_cpu_ptr(pool->acomp_ctx, cpu);
+	int nid = cpu_to_node(cpu);
 	int ret = -ENOMEM;
+	u8 i;
 
 	/*
 	 * To handle cases where the CPU goes through online-offline-online
@@ -853,15 +912,11 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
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
@@ -873,6 +928,24 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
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
@@ -903,7 +976,7 @@ static bool zswap_compress(struct folio *folio, long index,
 	comp_ctx = &raw_cpu_ptr(pool->acomp_ctx)->comp;
 	mutex_lock(&comp_ctx->areq.mutex);
 
-	dst = comp_ctx->buffer;
+	dst = comp_ctx->buffers[0];
 	sg_init_table(&input, 1);
 	sg_set_folio(&input, folio, PAGE_SIZE, index * PAGE_SIZE);
 
@@ -1530,101 +1603,141 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
-static bool zswap_store_page(struct folio *folio, long index,
-			     struct obj_cgroup *objcg,
-			     struct zswap_pool *pool)
+/*
+ * Store multiple pages in @zc->folio, starting from the page at index @start up
+ * to the page at index @end-1.
+ */
+static bool zswap_store_pages(struct zswap_store_context *zc,
+			      unsigned long start,
+			      unsigned long end,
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
+
+	VM_WARN_ON_ONCE(zc->nr_pages <= 0 || zc->nr_pages > ZSWAP_MAX_BATCH_SIZE);
 
-	if (!zswap_compress(folio, index, entry, pool))
-		goto compress_failed;
+	ret = zswap_entries_cache_alloc_batch(zc);
+	if (unlikely(!ret))
+		return false;
 
 	/*
-	 * Set pool_idx before the xa_store() below publishes the entry, or a
-	 * concurrent reader could resolve a stale pool_idx left by slab reuse
-	 * to an unrelated live pool.
+	 * Co-locate entry initialization as much as possible here to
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
+				    zc->entries[i], pool))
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
 
 bool zswap_store(struct folio *folio)
 {
-	long nr_pages = folio_nr_pages(folio);
+	unsigned long nr_pages = folio_nr_pages(folio);
 	swp_entry_t swp = folio->swap;
 	struct obj_cgroup *objcg = NULL;
 	struct mem_cgroup *memcg = NULL;
-	struct zswap_pool *pool;
+	int nid = folio_nid(folio);
 	bool ret = false;
-	long index;
+	struct zswap_pool *pool;
+	unsigned long start, end;
+	struct zswap_store_context zc = {
+		.folio = folio,
+		.nid = nid,
+	};
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
 	VM_WARN_ON_ONCE(!folio_test_swapcache(folio));
@@ -1658,8 +1771,19 @@ bool zswap_store(struct folio *folio)
 		mem_cgroup_put(memcg);
 	}
 
-	for (index = 0; index < nr_pages; ++index) {
-		if (!zswap_store_page(folio, index, objcg, pool))
+	/*
+	 * Store the folio in batches of ZSWAP_MAX_BATCH_SIZE, where the pages
+	 * in the batch are compressed in batches of the compressor's
+	 * batch_size. This gives better performance than invoking
+	 * zswap_store_pages() per-page, due to cache locality of working set
+	 * structures.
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


