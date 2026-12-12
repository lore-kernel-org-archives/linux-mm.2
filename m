Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68BB3606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bykWQUTX
Received: by kanga.kvack.org (Postfix)
	id 2C74B6B05B8; Fri, 11 Dec 2026 20:11:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2775F6B05BA; Fri, 11 Dec 2026 20:11:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 140676B05BB; Fri, 11 Dec 2026 20:11:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C28336B05B8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:11:50 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4644BA0C4D
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:50 +0000 (UTC)
X-FDA: 85533553980.16.41CB8D5
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by imf14.hostedemail.com (Postfix) with ESMTP id 99B6A100012
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:48 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=bykWQUTX;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3U58cawsKCGQPCOCPIWNCVKIQQING.EQONKPWZ-OOMXCEM.QTI@flex--namangulati.bounces.google.com designates 209.85.219.69 as permitted sender) smtp.mailfrom=3U58cawsKCGQPCOCPIWNCVKIQQING.EQONKPWZ-OOMXCEM.QTI@flex--namangulati.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797037908;
	b=aFWs4gTAGUBnaj2h0+CsEqT6o0CY8ufUu+6wIuAHNEp8XNfPupeMwxjTf18bdrmOH1fp4g
	qPxdzEwObhtakDTuS0EUx/jFS9HH60bdOu69TpweYjTEVrhzzl7Fix/UjzOe16XiuiF/IO
	65O/QA2VqsQ5S6Swv1PXRx5HRc5k43Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797037908;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cgsFcjkqftlFRXsYXuOEYti3g0CSsHFIu75CRrzTTHM=;
	b=zOA6kdfhOZz3QZNeuiXjDybv8G3RofgN4LpEBn2DMHLtp8ehTzuFKpThh9SPD7AC6LZRyJ
	Da+KPABC8usnvamwkgR0Zs1jfyNHDp2Lw18PuiDgfKUfXwKiadGp1ipq+dAY14OozYzmLu
	F9mPQlGBXDtnhHpcfdK3uOjTg/YVWHI=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=bykWQUTX;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3U58cawsKCGQPCOCPIWNCVKIQQING.EQONKPWZ-OOMXCEM.QTI@flex--namangulati.bounces.google.com designates 209.85.219.69 as permitted sender) smtp.mailfrom=3U58cawsKCGQPCOCPIWNCVKIQQING.EQONKPWZ-OOMXCEM.QTI@flex--namangulati.bounces.google.com
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923f6e82993so1568536d6.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037908; x=1797642708; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cgsFcjkqftlFRXsYXuOEYti3g0CSsHFIu75CRrzTTHM=;
        b=bykWQUTX+j1inoiF6zyF15DwKIUV8vG4+zp1Fqy242uuY6mhTplo/ZYdupb3tVrSat
         Jg/DnI43Li4jJvFNMGg9czxqgMzCM5qtZB4AbPXXZW+txOoXnkfTgToTgOfj/l/kq6vK
         K0X3IIenkw17uUVubz2Pxmd2n5wl4OQHa8aiHExAiCct+Rr46jsOxvyty+eS/7NxC7AA
         IuK8vqzxQEVoTb6ZGSbMg73XYjFx4Ikvbo7ZpY9BJ5cmSKC8pPeMreO+cLhlVnn4EDy6
         qXZ0bRwrX0VhGsds04+tzzawetXHSf1UBi56DIp9fwIzGse1xYLCcQ7IBR363F5rotVr
         M5EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037908; x=1797642708;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cgsFcjkqftlFRXsYXuOEYti3g0CSsHFIu75CRrzTTHM=;
        b=w0DMMArAN6AO4NI+Tq2SXi8HmjqzbRnXWGG3oSfkAvAgfS0sH1ZMfJXj5xYfXsXj3q
         SrirrguFjh7e/6SHYFm9MZjOalD1+3LBxFPM7kH+5O3Ga5Q9U3iArI1rdbjT5Nj24wLQ
         kWg1RNJ/uOQrresqewIjRtkKIgYmepEvuU2fPrIFZHza29/mC7Inrbubj6imGRhc7pG2
         0tPFJdTXUL06vsbvFpdsntkjXMcI1hB8zr1hvR2v3/t5sXFD+ezbn0SHwR9+LUq2PLUh
         GUTU/xI6GqfsdikZ4ImAtUgF+AbpHvJpwqm06To5x02SbXIXMut9/BxgJ2jpMKoghb2X
         AYJA==
X-Gm-Message-State: AB4q+uHSQObTXgNWk9RWIrMsilE3BiD/r5LLjnbNogl8XGP6b6DHA9zU
	ViNogqMFeLcok38ZSgWcn+csiTBbVPLqI//xbx6+iZP0c/mEJZewCq//KpQ4OFgaGkbxwmL+IzZ
	/QFT16DNX1AWlNZ+rZG8gb/8IJw==
X-Received: from qvbct6.prod.google.com ([2002:a05:6214:1786:b0:923:f573:775a])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:3199:b0:921:e1af:d20b with SMTP id 6a1803df08f44-923f5d17c31mr8133966d6.1.1797037907560;
 Fri, 11 Dec 2026 17:11:47 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:09 +0000
In-Reply-To: <20261212010810.3436586-1-namangulati@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212010810.3436586-8-namangulati@google.com>
Subject: [RFC net-next 7/8] net: netdev_dma: follow the page pool to another
 NUMA node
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
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rt1ogb9dhkxgtcafxbn7tmu7f37g1wiw
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 99B6A100012
X-HE-Tag: 1797037908-962087
X-HE-Meta: U2FsdGVkX1+o4/YWLGPSzBa223xS+zkmJZEnDuQ6WSTRmJ5RukUjRLpbP8tuwale8HHq2U6O7Opv7JDQ7hhguijRawnixAW+GqkOgHLCKH6oVO3E7E5ohv4s/p5IxeXJo9b+Un/Da4Lx79GJcv0w6qhB19GMuZdnUZFVMwY3NUdX+n4Mkv+es0pTVN1LHDAw3QCf/5m5dSu5sSuYvR66SaWHn0g5mPuM6ZVHpcDblCKtBFdvTPTk/avyxTwE8T0GCaiePbuFIyTuw6xlHYq1h7rqLlCpljDXCedD5GJOsohXEOw+EgpmFn6ZT55WAcSFgDiwikCUkqbXf0OaCI/q5xYXBqPgVas9TlrGak37ocQyf5XUUAdpQPGr7wtHMGrG2JwMupVUh9d/3KDjLaVYXlrdimO8jwvoEv7qZO6+3Q2rpXQd136Q+cspu1AbF1uA4XBdeQcn532QjVW5zlW2bb8E9yLKR8lzc37VTuOTGrGiSouZmDHtJcY5gbeTKWp7P/d71lHXX47EzJfr3yC8Ttz3sw3OB65xrvSSv/1RJUmLawMJXAFQ6jvWOEBFtRF5/GHnqlc3bGN0YvVGmgo9wYMb7Wsxu2cfGIZwxFOEW5jN0ZVUorgz3+xczdOGLxN11oEFnBZEhzXou7J+exWVnrYVWQNdZ8CzS8B1yq0Laeju3xIYOjCGx0PNj6ljHv74GMqOoyS9Wx0Cfq6/ZpB/xQmVP1TxKUuxKgQQsn3wkt61PHRYM+4daP55W+tr94V4qLvsjgoQEzDaDVihO/UNHjaZK+eKsyf2IpioR3idNzTdQDtQNxgwxsM1tav7gtUogj9jAYh3WM0UomWQy6Wp8lTKrg72c41F0wruT83C4bVNr9FHPFQ9HCHabF+S/VsqDhNb5UP6hOWvwfT0yjPP7yWA4W0W3ALUTTDW7r2PmsilFg7Binc4G1Uzx3kuIxMjHtyikkAQqRvTvlNZJJH
 6tvtAna/
 tsF3Jpw+t1s+q1VxQX1XacXB+CUWqFseTO8kCta4VUV+W0+dpGKZOinPj4gv753ewN+PwBIdKb3t46jfHJdr/BAVTKhbT1RFS6G9BrucvQjngDMaKTgUqRhM9a+cCrUrzmj5J451NxNK8kbn3qGjbNmtikF56ckAfnVOxvHQH/EOLu1OLAMZ46Jj73OFVpqF9AS1HMHz1mpqVNpfBWQT6OpMB8v4cMf2MYqodmUJBRRnjkjjnMsz9RFYuWugYr+WBsJShnZbTrikBDfMDlMMkyEAppgpBAc4jiz1eVkY1cVTln42HAgHro4fYrA0y3y+vEMPi5ZT90CVjmrYC7etBgMJWM4DK3CrKAk0W2S8rXtCa8xXL2dQt+ms/tOp1/eBdI+Ze4Xll8rLN9Mz+yGFvyWjo89rHEKq49U38QmujBydwq+jZsRwn4wv0UP3VokUt+gPkV9qh9ehu24j57zsiwjOzfQLzmxUTXdJMu699S4I/o33do0bpYayCLWj+YdXl0FJYOD9hxYgK2nf1IPNwGvzhurirIL9Si0K6pbBvfVypKdTc7BlmBUNzZEUTnul7D2Qc1Joqiz+9WMwbWcIeFQXJOZusgdrGr4SeQkl8n8GnLA1z5D7QKk7FzuyZfL493g62BIFwIadERiaokBcbhKUG6AEkIAaoVIxfhBd6YFVpeYlLSlrzGI7hdQ4cb4QmbulAt9SahcKoOHxV6NHQ8608TXVPvp1wZOdkQqPKiBcNXB2SItgCv9sT1zAQ2M/RKKNYRHuvx2weJnuNTJwQCZ6v3HhAeZWYbjI6xOvzxYH3vck0/g6xJqxHKUmLHCJP8XdHloKJq6v4Qx3W68KGejkerKmxYGNxKjcS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A page pool follows its NAPI to another NUMA node
(page_pool_nid_changed()). page_pool then stops recycling the pages of
the old node: its refill path releases them and allocates on the new
node. So far the provider hands such a page out again, so the pool
keeps receiving into the old node's chunks.

Record the node of each chunk and the node the pool takes pages from. A
chunk is usable while it is mapped and on that node. When the node
changes, the chunks on the old node are taken off the list that pages
are handed out from. Pages released to them are not handed out again,
and each of these chunks is unmapped and freed once none of its pages
is handed out. New chunks are created on the new node.

The chunks of the old node are not kept in case the pool moves back:
page_pool does not keep its pages for that either, and a chunk kept
that way would stay mapped on a node the pool has left.

Signed-off-by: Naman Gulati <namangulati@google.com>
---
 net/core/netdev_dma.c | 53 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 47 insertions(+), 6 deletions(-)

diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
index 3d3cea1e8f0dc..544b6e775ce84 100644
--- a/net/core/netdev_dma.c
+++ b/net/core/netdev_dma.c
@@ -59,6 +59,7 @@ int sysctl_netdev_dma_provider __read_mostly;
 struct netdev_dma_chunk {
 	struct page		*base;		/* first page of the block */
 	dma_addr_t		dma;		/* valid while mapped */
+	int			nid;
 	unsigned int		order;		/* of its pages */
 	bool			mapped;		/* false only after scrub */
 	unsigned int		nr_free;	/* pages ready to hand out */
@@ -69,12 +70,16 @@ struct netdev_dma_chunk {
 	DECLARE_BITMAP(orphan, NETDEV_DMA_CHUNK_PAGES);
 };
 
-/* Per-page_pool state stored in pool->mp_priv */
+/*
+ * Per-page_pool state stored in pool->mp_priv. A chunk is usable if it is
+ * mapped and on the node pages are taken from.
+ */
 struct netdev_dma_priv {
 	spinlock_t		lock;		/* priv and its chunks */
-	struct list_head	partial;	/* mapped, with free pages */
+	struct list_head	partial;	/* usable, with free pages */
 	struct list_head	orphaned;	/* chunks with orphans */
 	struct xarray		chunks;		/* by pfn >> chunk order */
+	int			nid;		/* node pages are taken from */
 	bool			dead;		/* unmapped for good by scrub */
 };
 
@@ -112,6 +117,12 @@ static int netdev_dma_pool_nid(const struct page_pool *pool)
 	return nid;
 }
 
+static bool netdev_dma_chunk_usable(const struct netdev_dma_priv *priv,
+				    const struct netdev_dma_chunk *chunk)
+{
+	return chunk->mapped && chunk->nid == priv->nid;
+}
+
 static bool netdev_dma_chunk_unused(const struct netdev_dma_chunk *chunk)
 {
 	return (chunk->nr_free + chunk->nr_orphans) ==
@@ -169,6 +180,7 @@ netdev_dma_create_chunk(struct page_pool *pool, int nid, gfp_t gfp)
 			page_ref_unfreeze(page, 1);
 	}
 	chunk->dma = dma;
+	chunk->nid = nid;
 	chunk->mapped = true;
 	chunk->nr_free = netdev_dma_chunk_pages(chunk);
 	bitmap_fill(chunk->free, netdev_dma_chunk_pages(chunk));
@@ -246,7 +258,7 @@ static void netdev_dma_put_free_page(struct netdev_dma_priv *priv,
 	lockdep_assert_held(&priv->lock);
 	__set_bit(idx, chunk->free);
 	chunk->nr_free++;
-	if (!chunk->mapped)
+	if (!netdev_dma_chunk_usable(priv, chunk))
 		return;
 	if (list_empty(&chunk->list))
 		list_add(&chunk->list, &priv->partial);
@@ -278,7 +290,7 @@ static noinline void netdev_dma_reclaim_orphans(struct netdev_dma_priv *priv)
 		if (!first)
 			first = chunk;
 		list_move_tail(&chunk->orphan_list, &priv->orphaned);
-		if (!chunk->mapped)
+		if (!netdev_dma_chunk_usable(priv, chunk))
 			continue;
 		for_each_set_bit(idx, chunk->orphan,
 				 netdev_dma_chunk_pages(chunk)) {
@@ -331,6 +343,31 @@ static unsigned int netdev_dma_pop_free_pages(struct netdev_dma_priv *priv,
 	return n;
 }
 
+/*
+ * The node changes when a page pool follows its NAPI to another node
+ * (page_pool_nid_changed()); page_pool then stops recycling pages of the old
+ * node. Take the chunks there off @partial, which so holds only usable chunks,
+ * and free them as they become unused. Only the alloc side calls this, so it
+ * alone writes priv->nid.
+ */
+static noinline void netdev_dma_change_node(struct page_pool *pool, int nid)
+{
+	struct netdev_dma_priv *priv = pool->mp_priv;
+	struct netdev_dma_chunk *chunk, *tmp;
+	LIST_HEAD(dead);
+
+	spin_lock_bh(&priv->lock);
+	priv->nid = nid;
+	list_for_each_entry_safe(chunk, tmp, &priv->partial, list) {
+		if (netdev_dma_chunk_unused(chunk))
+			netdev_dma_retire_chunk(pool, chunk, &dead);
+		else
+			list_del_init(&chunk->list);
+	}
+	spin_unlock_bh(&priv->lock);
+	netdev_dma_free_chunk(&dead);
+}
+
 /*
  * No free page is left: create a chunk on @nid and take up to @nr pages from
  * it. Only __GFP_DMA and __GFP_DMA32 of @gfp are used for the chunk.
@@ -375,6 +412,9 @@ static unsigned int netdev_dma_get_pages(struct page_pool *pool, int nid,
 	struct netdev_dma_priv *priv = pool->mp_priv;
 	unsigned int n;
 
+	if (unlikely(priv->nid != nid))
+		netdev_dma_change_node(pool, nid);
+
 	spin_lock_bh(&priv->lock);
 	n = netdev_dma_pop_free_pages(priv, pages, nr);
 	spin_unlock_bh(&priv->lock);
@@ -455,8 +495,8 @@ static bool netdev_dma_release_netmem(struct page_pool *pool, netmem_ref netmem)
 	 * freed, and the next alloc would allocate and map a new one.
 	 */
 	if (netdev_dma_chunk_unused(chunk) &&
-	    (priv->dead || chunk->nr_orphans ||
-	     !list_is_singular(&priv->partial)))
+	    (priv->dead || !netdev_dma_chunk_usable(priv, chunk) ||
+	     chunk->nr_orphans || !list_is_singular(&priv->partial)))
 		netdev_dma_retire_chunk(pool, chunk, &dead);
 	spin_unlock_bh(&priv->lock);
 	netdev_dma_free_chunk(&dead);
@@ -477,6 +517,7 @@ static int netdev_dma_init(struct page_pool *pool)
 	INIT_LIST_HEAD(&priv->partial);
 	INIT_LIST_HEAD(&priv->orphaned);
 	xa_init(&priv->chunks);
+	priv->nid = nid;
 
 	pool->mp_priv = priv;
 	pool->readable = true;
-- 
2.56.1.987.g2ec0ab4260-goog


