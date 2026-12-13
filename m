Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5EBC606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 01:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nb4kCp2C
Received: by kanga.kvack.org (Postfix)
	id A426A6B05B2; Sat, 12 Dec 2026 20:12:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F4036B05B4; Sat, 12 Dec 2026 20:12:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90ABC6B05B5; Sat, 12 Dec 2026 20:12:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2286A6B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:12:47 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 91A54404AD
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:12:46 +0000 (UTC)
X-FDA: 85537185132.29.599A5FC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id EF378C000D
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:12:44 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nb4kCp2C;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797124365;
	b=bYT3GygoYwBR0Il28i5BQIZd+NGy5/ORCSroAlWwTRkaGFLwA4KPeXzxHuFQ8h0m9IYY35
	AQjshoD9QjtsHSzKmSKcT+Bm9FK/PaO3ecaJYTHhaBIc2xDB77JcUmt2tz7guZ9gNZoND2
	S4pHaOmoJ5dRFOx8lh+/kMmDX2nfqsI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797124365;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O2AQugIQkGzR/9yPia9BPQzxppI4VbVQww9aX7OY4XE=;
	b=SzBm03Dhs1fWtHWzT/fjGeyE640m70xtNxWyhCjqEKoUFD81Br+WEC25fKGRNLTIE8bwRt
	xvxvOsQfZhL84ntAgWNRysVSRG3EpLQeGdHAs0OQf9gJZO6WuVCrhZM6JBBigF2FZRU9Ra
	p+7PdB3c6FHdcPsE6tQUPWHQ9vZafIs=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nb4kCp2C;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F34B60E25;
	Sun, 13 Dec 2026 01:12:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D30D1F00936;
	Sun, 13 Dec 2026 01:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124364;
	bh=O2AQugIQkGzR/9yPia9BPQzxppI4VbVQww9aX7OY4XE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nb4kCp2CYNUfXJgt+Us1wRbNLyBj1LxbmGQMxc4KSMIpb8anOiVb2Q+KdRfABd2vF
	 hf4TNagUWBJgYNpfrUvvPimLciC4P9IJMVnuYdmt7G+Gl5Zz8jdE9zybgaillnX2+h
	 d98zwf61uPZgGiavBE3vx7INVh0DnkcFU0dHMecdKZioNyO5dv0pcnN0jH6QoeZOc/
	 OEMgVk638jkWH7EQfxRyRKK0TSE6SnqCjcrIQzMyHNzwe/kFSWfdRdbZpqCrXVDz4C
	 JkRxGMvzDdTmBO0EqlwboF7uwYiPaNSay3ZjRHgbhYxXjm2xTzDmgjyY3R5Pij++QK
	 bnipY+rGlznxQ==
Message-ID: <sashiko-outbox-266168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC net-next 7/8] net: netdev_dma: follow the page pool to
 another NUMA node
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
In-Reply-To: <20261212010810.3436586-8-namangulati@google.com>
References: <20261212010810.3436586-1-namangulati@google.com>
 <20261212010810.3436586-8-namangulati@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 01:12:42 +0000
X-Stat-Signature: 8iha1wyyx384b75a88czo4qtqinnac8q
X-Rspam-User:
X-Rspamd-Queue-Id: EF378C000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797124364-493828
X-HE-Meta: U2FsdGVkX18A+ilhM89Uv3PxwKkQzb2NIvSNhBbZ5FnRNmsa6netzxPyHQ7qX43LxN779oycvgm7uYjHrqGg1uIRS0Gb2Dw/+lm5tIaS4cetb47A4Lton40irVKouA+TlQY2hvCwIia42cf3NPXqI1btjDSlKV9dwXUES17ymZTP3jLx7wbKnwbCNHZ2T2TobrnFyfzZEOMIkLGq/zNFGdIm26xc1xmdMMh/kJHVKYHN9VuVHCxUXDs3vMvmsHbxa+RQp0O3ykHhMDIOAJ/2L+cZjuwDdO3XgpfLS3XVXA+215DarmuovwzzaPI9m7v/6HbUoE00rcaBJGb2TQxx8QySKxAkbVEG3U8IKs6n0Z2+NYyKhmG+oEbg6vKuQOwt3HlA+4aBBa2tw7hquMrsd04oXZJT0GiXHVzaUsoyfJkVD7yp/VZNaeV9ZQEDRpG0fJUiDaLIZNilWVEw+V91q5Ek6nZWaF0XDaHFyMZ9uT03C7OQXlHFdS0sUpexF0OfDXHQM5am11uvqr/BLgjk4kBQo08+UoXnYKPXzAHGTZ/aLhkxYogHRG4lYts4dO8UYlzY1yMic4Y3xkBwr+Y++A2WPVZb7NYFFtLuGwWCblVlYMTyyOd70YpX+5OUiX68xfQ489HfA3sx7rM1upm/8l9Lg7ZQobixW6XP9Tv2SbEBPhES8T3jXUFlGISfk4ueABoHOoTlzFLVFwxH5wd7rwZ6CdqBxYnFH5KCzTcNnZGrG+XriyqMGVr32nf9Q1LSKcrCFABCDRgw2V/8tHfjrS2FugHhlxSNIze4oyd/WIcbNUPcmDT+bDU2zd/nIHSU2lylaKhdD/bGAKY9bf59ZWBDTRybEynUSiP2m7l/qtBZF7y/IN6IPsAGP5fMGHBWsjdnSZLQlHXYY46cZdVGHbiISOp748DWhYJv6z9O5elbUFgilcRNgtD8MV04J2+R7SxL9+jrcCtEEiLBsNP
 aNhw8pAg
 FQdukX6aXFiMSyLT+7rQf3sUwP7kakV236fR5xbSu3umwWMeKcHXbWDYnazjCbsHSoKiTZompCqzWom03DuoxI2jKzijV+nnpQuRIDLuwqAtiiDTzdFZoL7ncCDuxguGzWsIncvr/JIMGhCGnmCxqyjbFzBsWJXT7ecSRzvqq8zTiABvh4TAdTddoOo6AxBq8U/R+APDH9tJRNtK5glx/Lvbvs7jAcxBtQstFdNSVqCJ1bEF/Nrb11d6YJxyuEXFn+GsCmXBMKvI6b2GY5NZa9tWHWDkkxwU+/zAQk+qhEKZEkZ3ueHdUgJ9IvhYJMB/17mz9I7MznSc1MzGzwAbkoOkY99M2VMnYIq2IpiKC6DqoiG0s56Fi//LQgozxz4/f3JgfQW5YXRKw3yhHsRetPkPYPEQcwQ4bl/VWJPTIAQV5PleeOlgzSU24EXHga1x5BZcv+vujqTokMuaBUN9lvpGJtv3S2EYq+TaoT7Yc+JzX6qO1cTGm2rvWUTOMmOgjI4LLvxUgheisxuROeB0f3HcBkItpQsTdGRYVD9lr+oMzwgUhxZpIXrZCfE/zgWhS2G/BFL2+rSnydgsQ5m2UkTfPOcwkw6pfeIBJdYu6tGHVxwdel+LUtnqshjAJkysCTsoKOeA3jsUsSY3jXp0MVWMpGw+ONFu6A2jiTYQQHEiXDPN6hxzHHkXHtBUZpdNfJXuirsoI9i4kXd1jWB7nNfbQWJqofBJkTZ9eD3Du33ySH3pn3xtawbY+tn7/uEhtR8YMpzfVVURlkS4vSWr1AA+29hKMOmFXIEO7mvdsmc22IuXZrxocUiqzjzUwY7F3u+YB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: netdev_dma: old-node chunks remain on orphaned list
  after node change
--

commit c5448850b960f74fb1eeb265fd2ac96aad6e06d8
Author: Naman Gulati <namangulati@google.com>

net: netdev_dma: follow the page pool to another NUMA node

This commit records the NUMA node on each netdev_dma chunk and on
netdev_dma_priv, and removes old-node chunks from the partial list when the
pool moves to a new node so they are unmapped and freed once unused.

> diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
> index 3d3cea1e8f0dc..544b6e775ce84 100644
> --- a/net/core/netdev_dma.c
> +++ b/net/core/netdev_dma.c

[ ... ]

> @@ -278,7 +290,7 @@ static noinline void netdev_dma_reclaim_orphans(struc=
t netdev_dma_priv *priv)
>  		if (!first)
>  			first =3D chunk;
>  		list_move_tail(&chunk->orphan_list, &priv->orphaned);
> -		if (!chunk->mapped)
> +		if (!netdev_dma_chunk_usable(priv, chunk))
>  			continue;
>  		for_each_set_bit(idx, chunk->orphan,
>  				 netdev_dma_chunk_pages(chunk)) {

[Severity: Medium]
Can unusable old-node chunks on priv->orphaned starve orphan reclamation on
the new node?

netdev_dma_change_node() takes old-node chunks off priv->partial but leaves
them on priv->orphaned, and netdev_dma_release_netmem() keeps appending them
without checking netdev_dma_chunk_usable().  Each skipped chunk in
netdev_dma_reclaim_orphans() still counts against NETDEV_DMA_RECLAIM_MAX (8=
).

With 8 or more old-node chunks ahead of new-node chunks, a reclaim pass
scans no usable chunk and leaves priv->partial empty.  Because
page_pool_refill_alloc_cache() waives only one mismatched-node page per
refill, this forces repeated 2 MiB chunk allocations and DMA mappings.

Detaching old-node chunks from priv->orphaned in netdev_dma_change_node()
and gating priv->orphaned insertion in netdev_dma_release_netmem() on
netdev_dma_chunk_usable() would keep priv->orphaned limited to usable chunk=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212010810.3436=
586-1-namangulati@google.com?part=3D7

