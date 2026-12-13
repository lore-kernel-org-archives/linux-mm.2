Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E1EC606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 01:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjqlBa/g
Received: by kanga.kvack.org (Postfix)
	id 2C9746B05B1; Sat, 12 Dec 2026 20:12:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 279836B05B2; Sat, 12 Dec 2026 20:12:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 196BF6B05B4; Sat, 12 Dec 2026 20:12:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D98016B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:12:44 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E40DE1A0C91
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:12:43 +0000 (UTC)
X-FDA: 85537185006.15.AFF7E2B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 37ACD100009
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:12:42 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="WjqlBa/g";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797124362;
	b=zZSjAiU5rHx/MJ+vSeZsHntN3786RYRpLjTCKxx5cmO208TqoFlhnjP9rBhYr8saG7iqOa
	ye4z3Ex5iOjQsOMYvG0sHxB2aPFZnf+wDzmBOTVE7Qqps0WMP6+KoVQbX+OqkFatC6wq+c
	WM/qzTkxT4rf0c6nQn20SGu5sJ8fbso=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797124362;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WpHJPfF1HXnwAoIu4taqd/nQYJoMXP4XchJ5P/KTwmI=;
	b=01wIwq/M6ha29QYjvSeQ7afr08RulrTxb509G6SSgLcZ8Dy3iBHsGLJQYm55Q2ZRzG16An
	W/ogQr4op1j/81Xfns5072Nb/YwrQnlwJHquT+NdWto03Y1+RrJVYVPwwEwjycumJbPOmm
	cvaaqTjg1j2nMPWZonZtfLl57IMsmJE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="WjqlBa/g";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5DB8C438B2;
	Sun, 13 Dec 2026 01:12:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4991B1F00936;
	Sun, 13 Dec 2026 01:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124361;
	bh=WpHJPfF1HXnwAoIu4taqd/nQYJoMXP4XchJ5P/KTwmI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WjqlBa/gf37H6WeZtJclldPCnAgS6XKwMR6uky5h6tq8gS4sbXBy0FBA0dIkSvV2q
	 npfMSFSbKEu+gOBah6nt80aiqvJCP8qWp2wLpBqO2rE0Q1PBDHNEbf/pkCUu5bvFOg
	 sDsQoHNoPhDqQwfFRPzcc4l0hSNqR42C0+/mflD20WrX7wNszKMAJBTjzVdpxDNUB5
	 YIc0UyLYBYPpIYXvtf1Ab+BkNlS1xLiCnuGAv35GHwLFp6rWzDJXdF83lTUxGiFxTC
	 CuQGHkAYdfhUs2TsFMCdAF7ho1DQQf3R9udbP47897t5JG8OGYiiRUMOPZaIbFDk6H
	 8Xe0lkXRyC8sg==
Message-ID: <sashiko-outbox-266166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC net-next 5/8] net: netdev_dma: Add the netdev_dma
 page-pool hugepage memory provider
Reply-To: sashiko-reviews@lists.linux.dev
To: "Naman Gulati" <namangulati@google.com>
Cc: linux-mm@kvack.org, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, "David S . Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R .
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Mina Almasry" <almasrymina@google.com>, "Willem de
 Bruijn" <willemb@google.com>, "Luigi Rizzo" <lrizzo@google.com>
In-Reply-To: <20261212010810.3436586-6-namangulati@google.com>
References: <20261212010810.3436586-1-namangulati@google.com>
 <20261212010810.3436586-6-namangulati@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 01:12:39 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 37ACD100009
X-Stat-Signature: 8j8bju36yxwkco85egsjgj1t6ctb3gyz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797124362-222968
X-HE-Meta: U2FsdGVkX19HkcReo6Z/qjN7P2Od0LX00YY1tr0QDlPEmAD+LxPLkXpFmDgNuurgCfhlFkEAs/pdSGuSrxXpafcF1CD8JarYAp2OAI+KEAcELVwBLx3Q6/Z8XU6BGp/GDejc0vFpp0WkURDOP4lueNou0JR+0ey8zAYgR/yIjJc5aKn2AN10+1N9ChmUwXDguOTXHQEfm454ZgV03gmZcRtf2vbtqyaVlCGQTm5K84DrKZFFHN7Bxz+MkocLLvjxnpIcbPg+w9ryQsXG/z5JOqeTRKIMyafMuWep5V1SgpDoR8WcSuH3FptBj7SYePbM5KLio50xUGZvHPjABqKXPZeedK0N49KpijKBJMorkSR/Vl0oAv1omtViTYfntf4b+LFhcGxAD10uBW1tA2rbHF/rTb6Dvdj44Vpv867WDmEdfp0A1SwHLwazodio02nAbu/sIDofm7vuy9xxO7QLRWWj+y6vFjKU0bjgHW2VVQTelIVQPIj4bz62ljB91sTiHX4LW2nb0coYN0H4sq6OeFxIZmBG9HohwysK3LiMuhpchBUVzOwkYk5J35/BMHaSKlYqwd1kb/4oQad4IykYl6e0XwvbYvcOysp2egKHDooIstVcfb8FQkznAc0EyDbyS1TjSJ5dkOqFBHz9qm80WkxSpI/T/zLsGz/AnLaFztR5YOOfgmtbPnFbUdldYaqjUP4lPqVRwyiIllqEaL0WIjsGa6w0Vue26sMXA6whkRsGAxSItnmP2/5VBhmrrAp6CCYA6/b3aftYN7UXh+c0bv7S84tCUYgLF70QgayV6b4WGFA95YlbE5ycvdR5ZcFvG2bRW6hdU2GauiqO7YQpTcsLDtJYSR797zishu3mqijML9b2KC8UylFsp+z2YEeWzC6Jji62UaHxzNMAOvicU9J1M7kfQNVvCxFcKwA1ZNq6w4brhcU1AX5cTLNttLe5+iFQrcYIx3GzGPC1BqC
 Ogz5RAgK
 0XdYZukABtU62zzoXFhLHhBVT///BuC75QOms53MqfkcUhqj+eUJ2WYQyARJLAIUjUwhtVFmDd3M8jrHfk7sqJF4NAWQRaJKFKeBJH47S5MmZfqHb0J/W8WH/LIKTXFSKPW8lSRvqyjlm60hoPgWKfj5tA6H41NSTjEEivbLS6U6qHCBD0Pdy9uiFMw1+A9Nf/iecEXZRCZ68HmyHSunGI9S+j+cJewuJXrTLI4qgdc8tC6ADIerxGyk2wPG9Cve9G2XwiTGTIMHJsjA9We2XHQ6/smlCK/zbZIwsLn3zd5x9CF3kzkC1eJrlXVGh9jIFCcLjSw1N4clkW6xipWHoF5vfCsMm2jO5btJ9PZnARmQgkI8MVJORYB1CEkCiRhxTlKVoUB+sLgI8zAlm/QYByeDf6M3S/BwbKtIyXmZjQPINj77b1QOCK3bFNK81evUm6E/oLdXFYLwH4GkY0BhmA9ddqwurs3WjriWNQX6XgsViTYwdNy6pEY67f/JMvjQsjP10LJ+REPRbYAk10z7Cg9d5Ze1GPQYLuvGQVB4VlQbaGxRTa3amZJ8n2g6EykEPDDjOL0kt2BzTuUhaTphd2h6DL2G5tu248Ps8bz1rhpNdanSjG0jF0IxgXS+wKOx8yXyZTYyph9+umSDdJHiEgiFVQbdiPF5r8eM0IU32vQfy/ITmAkYRAOQWz8ukkUJBcTdOsJwxl7Jq2zvnhRCXirzwtlnDoLJdDtqPSRZUWno5nSDEA3KawuOdMIE77g33H76LSEjD6TKC77aA0DN1axVCG+kNsnygUZoYpt/idFkRH+XbW2aE1Gb6JRVZ5Um7DN5+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net: netdev_dma: orphaned chunks stay pinned and bypass reclaim
  cap
- [Medium] net: netdev_dma: dma_unmap_page_attrs() called under
  priv->lock
- [Medium] net: netdev_dma_get_pages() lacks order-9 backoff and shares
  priv cacheline
- [Low] net: idle chunk on priv->partial not retired in
  netdev_dma_release_netmem()
--

commit 51528f095e25f151ee20d54ee30402bf8f8699a0
Author: Naman Gulati <namangulati@google.com>

net: netdev_dma: Add the netdev_dma page-pool hugepage memory provider

This commit adds the netdev_dma page_pool memory provider, which allocates
and DMA-maps 2 MiB blocks and splits them into pages of the pool's order,
controlled by the net.core.netdev_dma_provider sysctl.

> diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
> new file mode 100644
> index 0000000000000..28ea6b8b3a9d8
> --- /dev/null
> +++ b/net/core/netdev_dma.c
> @@ -0,0 +1,506 @@

[ ... ]

> +static void netdev_dma_retire_chunk(struct page_pool *pool,
> +				    struct netdev_dma_chunk *chunk,
> +				    struct list_head *dead)
> +{
> +	struct netdev_dma_priv *priv =3D pool->mp_priv;
> +
> +	lockdep_assert_held(&priv->lock);
> +	list_move(&chunk->list, dead);
> +	netdev_dma_unmap_chunk(pool, chunk);
> +	xa_erase(&priv->chunks, netdev_dma_chunk_key(chunk->base));
> +}

[Severity: Medium]
Can calling dma_unmap_page_attrs() on a 2 MiB chunk under priv->lock stall
NAPI refills and concurrent releases behind IOMMU unmap contention?

In drivers/iommu/iova.c, IOVA_RANGE_CACHE_MAX_SIZE is 6 (128 KiB on 4-KiB
granules), so a 2 MiB unmap bypasses the per-CPU IOVA rcache and falls
through to free_iova(), acquiring the domain-wide iovad->iova_rbtree_lock;
in strict IOMMU mode it also runs synchronous hardware IOTLB invalidation.

Because netdev_dma_release_netmem() calls netdev_dma_retire_chunk() under
spin_lock_bh(&priv->lock) (and netdev_dma_add_chunk() also unmaps under
priv->lock on failure), NAPI netdev_dma_get_pages() and remote releases
block with BHs disabled across the unmap.  Could unmapping retired chunks
be deferred to netdev_dma_free_chunk() outside priv->lock, synchronizing
with netdev_dma_scrub() via RCU or an in-flight unmap counter?

[ ... ]

> +static void netdev_dma_put_free_page(struct netdev_dma_priv *priv,
> +				     struct netdev_dma_chunk *chunk,
> +				     unsigned int idx)
> +{
> +	lockdep_assert_held(&priv->lock);
> +	__set_bit(idx, chunk->free);
> +	chunk->nr_free++;
> +	if (!chunk->mapped)
> +		return;
> +	if (list_empty(&chunk->list))
> +		list_add(&chunk->list, &priv->partial);
> +}

[Severity: High]
Does unconditionally inserting a chunk at the head of priv->partial via
list_add() prevent chunks with orphans from draining and retiring?

Because netdev_dma_pop_free_pages() always allocates from the head of
priv->partial, a heavily orphaned chunk placed ahead of healthy chunks is
preferentially re-issued instead of reaching netdev_dma_chunk_unused().
That keeps its pages pinned and keeps the 2 MiB block DMA-mapped over
externally referenced pages (for example from splice() or
TCP_ZEROCOPY_RECEIVE).

In addition, netdev_dma_release_netmem() orphans pages with external
references without reclaiming them, and even with follow-up commit "net:
netdev_dma: reclaim orphaned pages", capping each reclaim pass at
NETDEV_DMA_RECLAIM_MAX (8) chunks lets 8 still-pinned or wrong-node chunks
at the head of priv->orphaned hide reclaimable chunks behind them.  Each
time those 8 chunks rotate to the head while priv->partial is empty,
netdev_dma_get_pages() allocates another 2 MiB chunk, allowing unbounded
kernel memory retention far past the peak active usage documented in
Documentation/admin-guide/sysctl/net.rst.

[ ... ]

> +static unsigned int netdev_dma_get_pages(struct page_pool *pool, int nid,
> +					 gfp_t gfp, struct page **pages,
> +					 unsigned int nr)
> +{
> +	struct netdev_dma_priv *priv =3D pool->mp_priv;
> +	unsigned int n;
> +
> +	spin_lock_bh(&priv->lock);
> +	n =3D netdev_dma_pop_free_pages(priv, pages, nr);
> +	spin_unlock_bh(&priv->lock);
> +	if (likely(n))
> +		return n;
> +
> +	return netdev_dma_add_chunk(pool, nid, gfp, pages, nr);
> +}

[Severity: Medium]
When a NUMA node is fragmented and 2 MiB allocations fail, can retrying
netdev_dma_add_chunk() on every refill without backoff degrade the
fallback path and the buddy allocator?

For pools with pool->p.order > 0, __page_pool_alloc_netmems_slow() returns
only one page and leaves pool->alloc.count at zero, so every slow-path
page allocation re-enters netdev_dma_get_pages(), takes priv->lock, and
runs up to three zonelist scans in mm/page_alloc.c.  Each failing order-9
check in get_page_from_freelist() also sets ZONE_BELOW_HIGH on zone->flags
(adjacent to zone->lock), shrinking pcp->high to high_min across all CPUs
on that zone even when order-0 memory is plentiful.

Also, struct netdev_dma_priv packs priv->lock and priv->chunks into one
64-byte cacheline, so remote CPUs doing the lockless xa_load() for
fallback pages in netdev_dma_release_netmem() bounce that cacheline
against NAPI's spin_lock_bh(&priv->lock) in netdev_dma_get_pages().

[ ... ]

> +	if (netdev_dma_chunk_unused(chunk) &&
> +	    (priv->dead || chunk->nr_orphans ||
> +	     !list_is_singular(&priv->partial)))
> +		netdev_dma_retire_chunk(pool, chunk, &dead);
> +	spin_unlock_bh(&priv->lock);

[Severity: Low]
Can a previously retained unused chunk stay pinned on priv->partial once
another chunk returns to the list?

If chunk C2 becomes unused while C1 is full (not on priv->partial),
list_is_singular(&priv->partial) keeps C2 as the sole spare.  When a page
from C1 is later returned, netdev_dma_put_free_page() inserts C1 at the
head of priv->partial, and netdev_dma_release_netmem() only tests
netdev_dma_chunk_unused() on C1.  Since netdev_dma_pop_free_pages() takes
from the head, C2 can sit unused and DMA-mapped at the tail indefinitely
while steady-state traffic runs out of C1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212010810.3436=
586-1-namangulati@google.com?part=3D5

