Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C2EF606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fgcp1g0U
Received: by kanga.kvack.org (Postfix)
	id 4C22E6B05B6; Fri, 11 Dec 2026 20:11:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49A0A6B05B7; Fri, 11 Dec 2026 20:11:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 33B5C6B05B8; Fri, 11 Dec 2026 20:11:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D9C796B05B6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:11:49 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 62635160BD4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:49 +0000 (UTC)
X-FDA: 85533553938.22.BF87CFE
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by imf15.hostedemail.com (Postfix) with ESMTP id B528AA000B
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:47 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Fgcp1g0U;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of 3Up8cawsKCGMOBNBOHVMBUJHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--namangulati.bounces.google.com designates 209.85.222.198 as permitted sender) smtp.mailfrom=3Up8cawsKCGMOBNBOHVMBUJHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--namangulati.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797037907;
	b=C6XCEnsD1eDhJaNZ2ZobJdZNcUoTryg+LKAe+ajrk6ou7yIc7jMPLWB1dMBA9bbe1vUBgH
	5sQfR6ScUACkMV+uGDDZktW02Ixg0ctZUdWZ3FnuD+VlLTz5vsk5jT1bWrKCdi2rmnaDEF
	/OClLVB6Du0lx9RUUTrcH+c7ax1Qx2k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797037907;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/sDaa/+CYJxtLyGVdlrhoWqj8rNqpyOd3l9R1CZVg7k=;
	b=7JTMKd9QiJ9At8N8pY7+W29yMP+UGFZY70NlAlEawXdyO1Xt569HmpTkPunITlHeoXtm1T
	Y/EkeyE9858d5IdwSOYFeROtlQQ/pfpnNlipGPbruSR3CHHT+/AJTrA5XnWIq41qUXAsLd
	ZZBvQ0PtZJAH5xh6xltNOIQGnDbtsbs=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Fgcp1g0U;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of 3Up8cawsKCGMOBNBOHVMBUJHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--namangulati.bounces.google.com designates 209.85.222.198 as permitted sender) smtp.mailfrom=3Up8cawsKCGMOBNBOHVMBUJHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--namangulati.bounces.google.com
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so338944985a.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037907; x=1797642707; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sDaa/+CYJxtLyGVdlrhoWqj8rNqpyOd3l9R1CZVg7k=;
        b=Fgcp1g0Ue2bsIGB/3WWAe+15dn2o8dcwaPAtnaI9zZNEe+Bxt8RNVAJ/o8iAcW4o2n
         Ywnhsn35v5yb9au7lL5cOZMBnrN2udZbSQMLVoOf6YOPZV61EWEgzUborB7eZVyoiML9
         L3AS6iTkKpiAQAsdzG6x8GT0fN1F1RBEkawr3X8FjZhn/QkD1ypxLl77qNjegmNASrfp
         NszJP+4cm0+IM5+JvtX9HnjYouKoh9CC/rjdq/ggFvy+NBajYt6LzLhVgHRnpgf0qa88
         SQ9+i4AJGHSKGbw7UqVvmaFt8WC34GctJOBrKfQcOn75Uj9ohT7x7Tk5wB43FmCaFSnI
         Qrxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037907; x=1797642707;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sDaa/+CYJxtLyGVdlrhoWqj8rNqpyOd3l9R1CZVg7k=;
        b=oiNXGAN+UriI7HxsyNOdfpYBFm3NMt1Lnj3JBy6NxMWabo2sfXC4U0qexuA/8jAGBv
         2eHxPq1mgnsGghWzJCKMIDro1oIjdODGGaYi9RQU9NLEClVwXi/SN1NmoUCIqVR64f55
         9ghPzRfBlSey3zC4kmFUKBwRFx4QG/FNHp+b2+mts9gymv0hCH/co2e7xCXkAcoZ6KZ0
         c5Bpn+mV+AbpokiPPP1oEM978bUEb3yQdZnh/sk1oC9srQY5DEKqhA4PYpETeDEDtuGP
         5gjK3dqcrfZ/xvDitYunW6Gk7OkrnDyWE13r0vAfakDsajhP8bm3xbYmFLYwxPV/fZG3
         8eqQ==
X-Gm-Message-State: APuU4Z9xrMJhiRlWx0I7cAQUyrKGRyf4ieb/8lQKzUp8OWkgM7kr28dw
	b+p4430GyXExTUXmC+psEedD8KXLAiuF9u7HfIHBqtKSxjkQ3/y4V3hPn+7DDFWgEX6JXVRcuLi
	/ceTjculLz1fRMx2T8V4ohQO6mw==
X-Received: from qknvw8.prod.google.com ([2002:a05:620a:5648:b0:93f:31eb:2292])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:1a1b:b0:949:7270:b96 with SMTP id af79cd13be357-94afde4ec1bmr13954485a.36.1797037906685;
 Fri, 11 Dec 2026 17:11:46 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:08 +0000
In-Reply-To: <20261212010810.3436586-1-namangulati@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212010810.3436586-7-namangulati@google.com>
Subject: [RFC net-next 6/8] net: netdev_dma: reclaim orphaned pages
From: Naman Gulati <namangulati@google.com>
To: netdev@vger.kernel.org
Cc: linux-mm@kvack.org, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Mina Almasry <almasrymina@google.com>, Willem de Bruijn <willemb@google.com>, 
	Luigi Rizzo <lrizzo@google.com>, Naman Gulati <namangulati@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: k6zwukzepyfwarbgjeyxdspgxepsisu1
X-Rspamd-Queue-Id: B528AA000B
X-HE-Tag: 1797037907-822528
X-HE-Meta: U2FsdGVkX1+2ACnhR9zn1832VTV6Zx9JkSPZ7hNTCT+/jU9m0xJT75ypUPOK+EKoGSohrwgplkeRBoZ2mwwjCfoS9RK/KSlltzRL0Fs1/awS308MTLvaMDJmBH4u1rcKmV2D7aao1MTjbdYZpZrX8ToGuFo7ZhA4ofh+gGs9qIyr5i1LQ3Gse/Z+Y0HehBYnTl5gGsr+HL6J5qsKJlOhsXBYwIUJ7kPvVaOLFAtMeCMAZ8nYnUIxCvKuqjJOOSmLOjBOviiZ59vhYliIeXojVKWgT4lWgJ49/RjIy9TKfKg77mzmRCZoei6Ym0t/Ig+1hgromnZGZtb2Gqoa1I5KO+R1ulsCsBWEQCBf82ZpQ7KxGjmkyEnVtrcUFX9q/bVQRbqRidGGLZQBtCBL/HR2mzPTwDMJx53d8PkEz3CKy5zZVhiTyqo2KJ1eAO2VyNSoAymNMgriO++kcGFvaL4VlP97YgT5Y/fWgV3lKtb1t95ueqkApl4kNofcP4n+c/qyo/YWsb5KTWiCOGCgfIq5JH1hDXSnhUy2SKb0q2j+ykcTt58W9ev6s0Tb5jfeVLJuw/nunGUeZWaT52ppeaymvp/JmkZ/7kNgoBTjTh5dLI81UxRvmBvgxIzzMZqdXJs/Q/wOw/1N0AsYdomfxlp5elS5sxhnMV2s++3nkUXimKV6MDaXTeSHLPabpsMOzmX6H91ulEeF2WIwBklQ9hknbTm87H9UZ0qiSEYKQawHvF5R03nxyC4/tiAbc/afxnbQoAB7+vm0uUzmUsBHjU6kfd3bw0VQgJLL+I7WuiQw8BD9q9/XcdNzRYwkmptBAZu5G+4xeQjYkMZezQ3ANpGEhdMK3O4LdK0F31Yg6i9slW0nrVdUm4A7BlVKlM+QPtuWl+ab6pNkITwrtoHBC5ydbepafiUfBHFWu4gc89V2wUiB3mwlnTZ/Dg092Y1oJ+IufR3VJg1JhPL2pIvHsDz
 jkltylXR
 129VDSCXD2GnHCaKmSiJrEuj7teWXeCj9f3vJnb01M9Fg9WL2G3w+Um4IXUuarZimPLp95dqhz+Pzz+mc0xcHCdxlZwepVWiHzj+bwBG2Oryodkp2sTM4H9WxMNW/v0n7DBhAZXSyBDv9cMTAUwYWsOqw/LBHozdVMMps0Zbbsxb0AURwRLQwQWh3w0h2JfRo5W76BdQuJqlaFA1r1hMkaRT3L9gkxN/gc6GG1vU+T0PpvZpY7mOVwQQ1WLJP43pdpuBQf5Wtv5YwLgoDe5P3JVjDKafQxZLjjFH/suvzNA/T6ak8NTTFz9RCMXpQOjVjxHFrvirS5xzP3M8pDxkxGViHepb2T7jKidY+rb7oEh60aNv3c2/ipG63eqzuCl3vdsXaDhCkj6TvpDs8QDPSpNspUdRP7YeqFOE1KvbtFHfkI4Syg19QKHGg2b64nSlciTsLv3CcUC1Xi4xJz7SvlkLP0ikiXSxH8l9mXL8BfUcUg3M7MIeKsZQ11TtmH0+ZjkrRoxHRp18cZrgWIGPPbjyA8IP/I3aUrhlFiNBPm9dcGyHgxROaLLZR/ZtfcgoYhY4qEatUsC5FkfRV0ldOWys9dJqb5lhmmYIC6d1PfPcG9ev0/mZfEzzySHZDLE+BW/aiHVHJ+AQx1fv+vzqFFzPxPTBSFgE46LQEv02VBMp34V+Aq3Lr1gucLjOFVd3q3JDUpKrhFmAN0CD/e/GuM/djsvnibC2P+c1aBPs9//UqHUW3hRIxGaiVg1XkDyKcM7DenIvAuxiW3X9Fnjo7ArLkg9bauBsOjsrBxvEdBeC7spwX0+30qvB82EZugq8/uMXFJFRS7fy6X8fw2G62uGKl6VHe1Mwz/i5O
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A page that page_pool releases while something else still holds a
reference to it, such as a zero-copy receive mapping or a pipe after
splice(), becomes an orphan. The provider keeps its own reference and
does not hand the page out again. Nothing tells the provider when the
other reference is dropped, so the page stays unused until its chunk is
freed.

Record which pages of a chunk are orphans and which chunks have any.
When no free page is left, and before a chunk is created, check the
orphans of a few of those chunks and take back the ones that only the
provider still references. The check runs under the lock and often in
NAPI, so it covers at most 8 chunks and stops at the first chunk that
gives a page back.

Signed-off-by: Naman Gulati <namangulati@google.com>
---
 net/core/netdev_dma.c | 77 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 70 insertions(+), 7 deletions(-)

diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
index 28ea6b8b3a9d8..3d3cea1e8f0dc 100644
--- a/net/core/netdev_dma.c
+++ b/net/core/netdev_dma.c
@@ -9,8 +9,8 @@
  * A page is free (held by the provider alone), issued (handed out to the
  * page_pool with page->dma_addr set), or an orphan (returned by the page_pool
  * while external references remain). The provider keeps its own reference on
- * an orphan so the device never writes to a page that was freed and reused.
- * An orphan is not handed out again, and is freed with its chunk.
+ * an orphan so the device never writes to a page that was freed and reused,
+ * and reclaims it once that reference is the last one.
  *
  * A chunk none of whose pages is issued is unused and is unmapped and freed
  * immediately, unless it is the only chunk with free pages.
@@ -48,6 +48,11 @@
 #define NETDEV_DMA_CHUNK_PAGES	BIT(NETDEV_DMA_CHUNK_ORDER)
 
 #define NETDEV_DMA_ATTRS	(DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_WEAK_ORDERING)
+/*
+ * Chunks with orphans scanned per reclaim pass: each may have hundreds of
+ * orphans to check, under the lock and often in NAPI.
+ */
+#define NETDEV_DMA_RECLAIM_MAX	8
 
 int sysctl_netdev_dma_provider __read_mostly;
 
@@ -59,13 +64,16 @@ struct netdev_dma_chunk {
 	unsigned int		nr_free;	/* pages ready to hand out */
 	unsigned int		nr_orphans;	/* released with other refs */
 	struct list_head	list;		/* priv->partial, or to free */
+	struct list_head	orphan_list;	/* priv->orphaned */
 	DECLARE_BITMAP(free, NETDEV_DMA_CHUNK_PAGES);
+	DECLARE_BITMAP(orphan, NETDEV_DMA_CHUNK_PAGES);
 };
 
 /* Per-page_pool state stored in pool->mp_priv */
 struct netdev_dma_priv {
 	spinlock_t		lock;		/* priv and its chunks */
 	struct list_head	partial;	/* mapped, with free pages */
+	struct list_head	orphaned;	/* chunks with orphans */
 	struct xarray		chunks;		/* by pfn >> chunk order */
 	bool			dead;		/* unmapped for good by scrub */
 };
@@ -165,6 +173,7 @@ netdev_dma_create_chunk(struct page_pool *pool, int nid, gfp_t gfp)
 	chunk->nr_free = netdev_dma_chunk_pages(chunk);
 	bitmap_fill(chunk->free, netdev_dma_chunk_pages(chunk));
 	INIT_LIST_HEAD(&chunk->list);
+	INIT_LIST_HEAD(&chunk->orphan_list);
 	return chunk;
 
 unmap:
@@ -203,6 +212,7 @@ static void netdev_dma_retire_chunk(struct page_pool *pool,
 
 	lockdep_assert_held(&priv->lock);
 	list_move(&chunk->list, dead);
+	list_del_init(&chunk->orphan_list);
 	netdev_dma_unmap_chunk(pool, chunk);
 	xa_erase(&priv->chunks, netdev_dma_chunk_key(chunk->base));
 }
@@ -242,7 +252,53 @@ static void netdev_dma_put_free_page(struct netdev_dma_priv *priv,
 		list_add(&chunk->list, &priv->partial);
 }
 
-/* Take up to @nr free pages, using up the first chunk on @partial first */
+/*
+ * Reclaim orphans that only the provider still references. Scan a few chunks
+ * with orphans and stop at the first one that gives a page back.
+ */
+static noinline void netdev_dma_reclaim_orphans(struct netdev_dma_priv *priv)
+{
+	struct netdev_dma_chunk *chunk, *first = NULL;
+	bool reclaimed = false;
+	unsigned int i, idx;
+	struct page *page;
+
+	lockdep_assert_held(&priv->lock);
+	/*
+	 * Go around the list: a chunk that was looked at moves to the tail, so
+	 * the next pass starts after it, and this pass ends when it is back at
+	 * its first chunk.
+	 */
+	for (i = 0; i < NETDEV_DMA_RECLAIM_MAX && !reclaimed; i++) {
+		chunk = list_first_entry_or_null(&priv->orphaned,
+						 struct netdev_dma_chunk,
+						 orphan_list);
+		if (!chunk || chunk == first)
+			break;
+		if (!first)
+			first = chunk;
+		list_move_tail(&chunk->orphan_list, &priv->orphaned);
+		if (!chunk->mapped)
+			continue;
+		for_each_set_bit(idx, chunk->orphan,
+				 netdev_dma_chunk_pages(chunk)) {
+			page = netdev_dma_chunk_page(chunk, idx);
+			if (page_ref_count(page) != 1)
+				continue;
+			__clear_bit(idx, chunk->orphan);
+			chunk->nr_orphans--;
+			netdev_dma_put_free_page(priv, chunk, idx);
+			reclaimed = true;
+		}
+		if (!chunk->nr_orphans)
+			list_del_init(&chunk->orphan_list);
+	}
+}
+
+/*
+ * Take up to @nr free pages, using up the first chunk on @partial first. When
+ * there is no free page, orphans are reclaimed first.
+ */
 static unsigned int netdev_dma_pop_free_pages(struct netdev_dma_priv *priv,
 					      struct page **pages,
 					      unsigned int nr)
@@ -253,6 +309,8 @@ static unsigned int netdev_dma_pop_free_pages(struct netdev_dma_priv *priv,
 	dma_addr_t dma;
 
 	lockdep_assert_held(&priv->lock);
+	if (unlikely(list_empty(&priv->partial)))
+		netdev_dma_reclaim_orphans(priv);
 	while (n < nr && !list_empty(&priv->partial)) {
 		chunk = list_first_entry(&priv->partial,
 					 struct netdev_dma_chunk, list);
@@ -382,11 +440,15 @@ static bool netdev_dma_release_netmem(struct page_pool *pool, netmem_ref netmem)
 
 	spin_lock_bh(&priv->lock);
 	/* Released twice? */
-	DEBUG_NET_WARN_ON_ONCE(test_bit(idx, chunk->free));
-	if (page_ref_count(page) == 1)
+	DEBUG_NET_WARN_ON_ONCE(test_bit(idx, chunk->free) ||
+			       test_bit(idx, chunk->orphan));
+	if (page_ref_count(page) == 1) {
 		netdev_dma_put_free_page(priv, chunk, idx);
-	else
-		chunk->nr_orphans++;
+	} else {
+		__set_bit(idx, chunk->orphan);
+		if (!chunk->nr_orphans++)
+			list_add_tail(&chunk->orphan_list, &priv->orphaned);
+	}
 	/*
 	 * Keep an unused chunk if it is the only one with free pages. Else,
 	 * when a ring drains between bursts, the chunk would be unmapped and
@@ -413,6 +475,7 @@ static int netdev_dma_init(struct page_pool *pool)
 
 	spin_lock_init(&priv->lock);
 	INIT_LIST_HEAD(&priv->partial);
+	INIT_LIST_HEAD(&priv->orphaned);
 	xa_init(&priv->chunks);
 
 	pool->mp_priv = priv;
-- 
2.56.1.987.g2ec0ab4260-goog


