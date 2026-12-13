Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A1B2606A325
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 01:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rw+9isCL
Received: by kanga.kvack.org (Postfix)
	id 931216B05B4; Sat, 12 Dec 2026 20:12:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E2696B05B5; Sat, 12 Dec 2026 20:12:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75DFF6B05B7; Sat, 12 Dec 2026 20:12:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 474456B05B4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:12:48 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2DD614084B
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:12:46 +0000 (UTC)
X-FDA: 85537185132.22.30160F5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 7598C1C000D
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:12:44 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rw+9isCL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797124364;
	b=Bt5WlThQie4/q+2IDI70pPgYx6pDPjJDxqW+c59183IMaZkUZwAvtuP8l7WMpVhRBJOusY
	d8UAb5BhEeEB881XIvq+90a8QvKygbZMT1s6ZdJ24uMi1u2lN/w/J+seNF50Y+533YSlTe
	TiV7hEJ1LD7HBQVhMjf9gyKH98aJKq0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797124364;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VwowCNyrGJNo4t4wJei3VJ9+1jluN11Vtv95DRtx/yU=;
	b=qViGi3QUjvoW1N+Mr/MgfjZ6sC3q69bp35G+kaCunYZvpKkbg2lzfugnraLJq3n+cLHRJW
	WS/lLZ9Zd1qbDzF65A1ASAX5igjVEEGNnT46jSW2rG9/e9Cyc/+f+n0iCohH3p5CaVPWXV
	mdWfgK8UNlq7/ACrtFuEDcILvpAPzt8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rw+9isCL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0115760D43;
	Sun, 13 Dec 2026 01:12:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B163E1F00936;
	Sun, 13 Dec 2026 01:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124362;
	bh=VwowCNyrGJNo4t4wJei3VJ9+1jluN11Vtv95DRtx/yU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rw+9isCLjnV/iy/rcdahJAYT4rtC0ycG3zfhb8uXTQdHEk6r9zIvhItrgP2kwauyp
	 UzxHVgDPjpvC4QAf51mU7Y3lDw1tZVFr4BYwLoeS9nuT8mKWHjJZGHpkSGg5xfGyub
	 bkqFmlU/ODu9Zxzspb/ZD1JBkg/OHyFIk8GiVk+Bf+vL1mb1UZTx5+2CMX+17TwpRE
	 eOajXUib++dju8c68N2o1ICR9gz8uFUH86niUkDXb0RQMazZ3QLY9jhBOxqJsabioK
	 9wDvvrUMi6QZ279uFBZkwZ2eeg1mqxHCsmr7IN7hMTXFUHroUv850SwDOfe0mDBykx
	 mwLQ/EtWEldfw==
Message-ID: <sashiko-outbox-266167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC net-next 6/8] net: netdev_dma: reclaim orphaned pages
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
In-Reply-To: <20261212010810.3436586-7-namangulati@google.com>
References: <20261212010810.3436586-1-namangulati@google.com>
 <20261212010810.3436586-7-namangulati@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 01:12:41 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7598C1C000D
X-Stat-Signature: q5axka541npsqihzwraxci85subk133n
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797124364-281128
X-HE-Meta: U2FsdGVkX1+FFa70JJ93YLKTF8idXt+P0Kz7JyZ1jZHhC9KzSNyKqmBoQN/sVf3sOhZpHkvlJK1ydhe8lB/xBiAUQsaI4eS0mxq9ddC5+rLDZQdw8cP4U9Gvt55MfGMSti/qE+jMFno7xjU2VPB3XnBqAvFdq1m4yZ3jV0xKmfKhzBCYIdJkBi4ccTtp/0Fwsk1jAhNXENr/Bge4Pyy+Oc/8AzlquGYSPUz737O1uaubCUNxXWgZKqJOhUPfkr1cNM46g1Tfj+aEO8qOJsLwSZqakJrngLwruSH1/i+bm5bMjuftXYB4+kFnZFGP0AnqIvhDJ0GI1+J9oPz7yNGZo/Pw921R2fdPiE5VRCpqBDtVAGNcp/BRONnKrvv39FLgFdpgZDUI/bnj7+egyogu+kYhWT4iu5qxc/b/fwZE0kUKZexOVbs66HfD+R6q1qRrcORT2SiDnGWzrEf7oE1cVy0TYTck7zooRs+vnArfXlpcwRvbW6XJo/jJP2GBxN6VshjEsBQmroFILrLdoMFp6syBFSJ+uqNKwmJ37HMLc/JhG2zTQ0REqyTC5hlrgbYTr4pwxF7qQARzYQpVQXAr/laVkJTxRLqZDaSt5GaAF2x2dDNERcTGfYEaV5WvM9WyTUahMuy5uVy5zsKIPO8ysXSDuoNcmx+xObgQ10p9Z2HULjVqyb9zraUNY6k9/g/dMMbUfvacb8PFT/30v3SDS0LlnENRCwpl2JHhqOZpPaDK64/QIkz7MAe7wL5yGky3tKMFI2uvVdYDV8JyuET93rMYA4LQmZMjubuThFTvPfl4Brd5L90AFA1D++UxSr7rMMIGlejNvd23Y4aAQiwxAMOlj/TtE+9E3333YDd48E/m3gTmhVE6Ghgwc7xy75gCVwIIGv9vtiQGUqUE3cQYPiiWoonSGD1w8eYYuajAY7POiIkPXa0PKCJbDVui+0fUHYVlDexQn9+4uM163Zi
 rWvAZHIv
 z0C5tDHs08dxx5VnjQxhVKZ2QlfLbv4DVBHyIfm6hUMmlEbPMZM7Jc3/Hgkkl31aluglk86MxTxFOsdp0lqa66uhjDG6k94vKXurVyrFV7cHgt/Tf/yE8UNlPqff0lQaUBESaRD0sGKrQM/lXDEAWQmcKmWrEaLfAtwgQ08Z/OLBrtbqt6ZHPzDUyojpALNKcyIedrKXU415XfxDQf6qW9JP9DSX2p1cKxeRozBUQl1eCQG1UBJ+X9Maer/EAC5tR6eyweAjCMoDj2GLHvxwPnSEwVAUlG2o1qrkzC1rgKU7F1nKqV6TCzgdULRIDeCdpInSKnchjrjrSq7TeBTqJ/O+3+//Z43HlIu3WHrno404UqhvMZ+FrBkljHPdUi6RZO7I60L0jFqqoaRmk5c/GOuUuuwB4DWjLiVoK20jeJU7qneg1qxlNzSPm08bjrK0ym1Mbytz+K7TMgjh2qovB2cxEokOATLb86N5ZpzIdpQ9BKVbQNARwjpNvhokJ9aPeItRNa04tD2UvQmY/PNgGdY+uGSRqX74iQPiET98iUlzwvaIZFr01emwYIeulRNJ4p4JxbvOpMSUlZldgcc5+PlETZI+bz3/PvhuEOlVM5MwbcDSv0tl+U648PQGa9aw721/egqa3IhQq9OCsPrmh9fz3a5V30MfV2aXrpmwB/0MxjWJ+KRx19DSN2ihSB8dR0eqrKOy6fWtY7TY0Rmlih1YHwanTgEmkgJFPtUBa90lkZRvcTIFNelmlUmdVxnNrMrfCqFk5RGGDkA2WoWIZ0zKiXmXMt5sfZ39Sh4Lf5qTGdUxIaDsOFlXMvLMrSXWugiab
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: netdev_dma: netdev_dma_reclaim_orphans() collapses
  refill batching
- [Medium] net: netdev_dma_reclaim_orphans() lacks backoff during
  fallback refills
--

commit 500952530a962efa6026e292aa6f51d58cf72594
Author: Naman Gulati <namangulati@google.com>

net: netdev_dma: reclaim orphaned pages

This patch tracks orphaned pages per chunk and links chunks with orphans on=
to
a list in netdev_dma_priv.  When priv->partial is empty,
netdev_dma_pop_free_pages() scans up to eight orphaned chunks under priv->l=
ock
to reclaim pages whose refcount has dropped back to one.

> diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
> index 28ea6b8b3a9d8..3d3cea1e8f0dc 100644
> --- a/net/core/netdev_dma.c
> +++ b/net/core/netdev_dma.c

[ ... ]

> @@ -242,7 +252,53 @@ static void netdev_dma_put_free_page(struct netdev_d=
ma_priv *priv,
>  		list_add(&chunk->list, &priv->partial);
>  }
> =20
> -/* Take up to @nr free pages, using up the first chunk on @partial first=
 */
> +/*
> + * Reclaim orphans that only the provider still references. Scan a few c=
hunks
> + * with orphans and stop at the first one that gives a page back.
> + */
> +static noinline void netdev_dma_reclaim_orphans(struct netdev_dma_priv *=
priv)
> +{
> +	struct netdev_dma_chunk *chunk, *first =3D NULL;
> +	bool reclaimed =3D false;
> +	unsigned int i, idx;
> +	struct page *page;
> +
> +	lockdep_assert_held(&priv->lock);
> +	/*
> +	 * Go around the list: a chunk that was looked at moves to the tail, so
> +	 * the next pass starts after it, and this pass ends when it is back at
> +	 * its first chunk.
> +	 */
> +	for (i =3D 0; i < NETDEV_DMA_RECLAIM_MAX && !reclaimed; i++) {
> +		chunk =3D list_first_entry_or_null(&priv->orphaned,
> +						 struct netdev_dma_chunk,
> +						 orphan_list);
> +		if (!chunk || chunk =3D=3D first)
> +			break;
> +		if (!first)
> +			first =3D chunk;
> +		list_move_tail(&chunk->orphan_list, &priv->orphaned);
> +		if (!chunk->mapped)
> +			continue;
> +		for_each_set_bit(idx, chunk->orphan,
> +				 netdev_dma_chunk_pages(chunk)) {
> +			page =3D netdev_dma_chunk_page(chunk, idx);
> +			if (page_ref_count(page) !=3D 1)
> +				continue;
> +			__clear_bit(idx, chunk->orphan);
> +			chunk->nr_orphans--;
> +			netdev_dma_put_free_page(priv, chunk, idx);
> +			reclaimed =3D true;
> +		}
> +		if (!chunk->nr_orphans)
> +			list_del_init(&chunk->orphan_list);
> +	}
> +}

[Severity: Medium]
Can stopping netdev_dma_reclaim_orphans() at the first chunk that yields a
page collapse the PP_ALLOC_CACHE_REFILL batching down to a single page?

When priv->partial is empty and the first scanned chunk on priv->orphaned h=
as
only one reclaimable orphan, netdev_dma_pop_free_pages() pops that page and
returns n =3D 1, leaving priv->partial empty again.

netdev_dma_get_pages() returns on any non-zero n without calling
netdev_dma_add_chunk(), and netdev_dma_alloc_netmems() consumes that page
right away, leaving pool->alloc.count at 0.

The next RX allocation then re-acquires priv->lock and rescans priv->orphan=
ed,
multiplying contention with remote CPUs in netdev_dma_release_netmem().
Passing nr into netdev_dma_reclaim_orphans() and reclaiming across chunks up
to NETDEV_DMA_RECLAIM_MAX until nr pages are free would preserve batching.

[ ... ]

> @@ -253,6 +309,8 @@ static unsigned int netdev_dma_pop_free_pages(struct =
netdev_dma_priv *priv,
>  	dma_addr_t dma;
> =20
>  	lockdep_assert_held(&priv->lock);
> +	if (unlikely(list_empty(&priv->partial)))
> +		netdev_dma_reclaim_orphans(priv);
>  	while (n < nr && !list_empty(&priv->partial)) {

[Severity: Medium]
Should netdev_dma_reclaim_orphans() back off after an unsuccessful scan when
chunk allocation is falling back to the slow path?

Under memory fragmentation, netdev_dma_create_chunk() fails immediately
because its order-9 allocation omits reclaim and compaction, so
netdev_dma_alloc_netmems() falls back to __page_pool_alloc_netmems_slow()
while priv->partial remains empty.

With no cooldown or backoff, every subsequent slow-path refill re-enters
netdev_dma_reclaim_orphans() and scans up to NETDEV_DMA_RECLAIM_MAX chunks
under spin_lock_bh(&priv->lock).

For high-order pools (pool->p.order > 0), __page_pool_alloc_netmems_slow()
returns one page via __page_pool_alloc_page_order() without refilling
pool->alloc.cache, repeating the 8-chunk scan on every slow-path allocation.

That causes NAPI latency spikes and priv->lock contention with remote CPUs =
in
netdev_dma_release_netmem().  Adding a backoff or cooldown after an empty
reclaim pass would avoid rescanning on every fallback allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212010810.3436=
586-1-namangulati@google.com?part=3D6

