Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCB98606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pOcQiGnr
Received: by kanga.kvack.org (Postfix)
	id C68046B05B4; Tue, 15 Dec 2026 03:14:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C41BA6B05B5; Tue, 15 Dec 2026 03:14:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B577C6B05BB; Tue, 15 Dec 2026 03:14:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 836FC6B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:14:20 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 17BC8A0432
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:14:20 +0000 (UTC)
X-FDA: 85545505080.17.41E4EC1
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf25.hostedemail.com (Postfix) with ESMTP id 2FD3BA000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:14:18 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pOcQiGnr;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of namangulati@google.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=namangulati@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797322458;
	b=3bjJ3d1PZlC59T/O+44aldCaXPQRClswVOzTlCQCxpQSFyi/7XSKGIV9AOzBvt3nwuPdlm
	KeKDMtJFrkoXcD3KAbWxAnrc9MzYl6A3DpG8bMup9O1z69fYJZoBjO/LT7vT0r17DinPLZ
	nG7qKuTz6KdOlEb5yC6/S/n8o0xobGk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797322458;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BFt1Tlq3amOT+gfLUxSuphnCOEdRxEMjWezXDBy4dyg=;
	b=y+2WwhYqkYAZB1q9P+YJ15s7d1LeJRoncGrh1EvlVDNTWBjOJUfJ63PwglyC/q+etuX7y8
	N4ALsX3DRg3JzUKI741tce2Ah+teLm+Xv9URUQn9FXMJsokMFqbvCyHncY7sMadS948v/r
	1/G53rU6Kw0XyAzLTw8Zj3FQfbA7QIU=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pOcQiGnr;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of namangulati@google.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=namangulati@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso35345e9.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:14:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322457; cv=none;
        d=google.com; s=arc-20260327;
        b=Fbjh5Q2bHVzIcyQ9cMG0kHhJk6XuUsjSs3DLTqQvstbqOen2GxHh2uRzNcPhoFs8b+
         PT+QkLOSrHdn7gKGuHVfGAIRM/E7caVhXX68Fp9r0e2RP1ic8zP0Kz02qyzEeYjMEyuH
         O80x2r8rjYaefNnpo1+WlZul5MsQs06Fl3LL3UZBTR1VpIqVCc6OI+PsD/7pcbJHiwUm
         slzXqZsLB0K0RYdNgVmvPyZkDKgqT5HuC9JdBntmD5siLMRVPzhp411iE11e6pN8UGGt
         GCcNyuF/PKVKtQCV99Uw21RVIB7RVordWCEaEtZrJfrW3TQBpbPUFBn0KY9pbyxrUv3p
         V2EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BFt1Tlq3amOT+gfLUxSuphnCOEdRxEMjWezXDBy4dyg=;
        fh=fkqWaVmoqWWS6TKQ1ZDQwqMAcuRqmpkpmIVpGLcFNc8=;
        b=GNpLM1BAxXOUvfPze8wncEzrn4GjiR933b8o9n24CbY4EaAYSKvofeLCN6G0s6l6K/
         fAGCQfKA06KEGugJagvk/J0i25lVh786fngw6LMS2ZnJEQKjTBDz6TeHsbtgzasF1n+l
         wAC2L/LfmpBSqGdZTXdTMsUMSaXT5mpWMy1GGtn2+paNyxh3Dn9tp4lRsEHDT9r1zaDs
         kwlUCBfw5hjaecOVOQ/71bgZGZciO757XF5G0Q4qj+yhU8DF16LwwIV7EE+hLw5dtwXn
         arie1EpQdP1VcgvcDw0Glz+vfZ5Rn7W1tkvRFLoKeqCOUmBkqHWrFEz1+r+rXYz/mR7b
         i9UA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797322457; x=1797927257; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BFt1Tlq3amOT+gfLUxSuphnCOEdRxEMjWezXDBy4dyg=;
        b=pOcQiGnrL8nT49pjdd2C6DcfIDoK1Eaqna8bKAfhtYNa4J6q2xLdTJno/aHvzfGosZ
         6Jz0XA+bJPNgQKezQnKxYFDiaEvNO4Mj/Nkq/bwJvMkxIX9OQprSz1C5Lp1b0fgV4BIK
         XKgiA/7Ex+TcrGnXtaAXVLW+yWnsv/oW3MZaIOKn+7d9GehLPyhozk63foq1RtIQyc4M
         3GQJElAFliYG6KDoDJqo5+0lK4lRxMly1kOMxVgFggHGbH8BgGddil+/3wsm98iboeTK
         dxc96rVxP9JcU129ScIY0EFoIvnvIcBLmoVcx7syzUqKllSIiBN7L6aVQ/2gCnclbRqx
         JYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322457; x=1797927257;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BFt1Tlq3amOT+gfLUxSuphnCOEdRxEMjWezXDBy4dyg=;
        b=j3pd8HxDePrKl6u+7QkVGu72aCQGsfSdJl4z48LEYdzAQrDBcTB2uDRcSGgDRNIr6O
         DJim/iuFEIuT7Zod6C5Zi3YJ6SBLWli3su8BBBmJQdwiHuQBM1Y4kQP7NcyYmNI02gRY
         bv2Gobbtah4ybLtcN9XPzhJWGbnYsEUAfSv/K2KwU3CRXjUVIS4wpHFekAJt/Ok3G6Rr
         Fl8zuEaGOP9jGbzS3VVWsbGvMbIo9bGyvw0U4SCjcg0vu5l99jKETyiAG1YaiAcrRiyP
         SmHuXsftMi2gB3BP4byHHOYPbX2VcH30McS+CTtUie6Hd3wcPc87IUGoblEiwNzRt91d
         ReFQ==
X-Gm-Message-State: APuU4Z9gI5QZoeAGdS30h11RCpl1vgJQcSa9V+61QittW4xv1YrLiVr8
	oDhCRsUQ6I1vStkZEtf2g/6t3N6II9WujWo0Oia/cz39cw1X9CU/EQ7cDYMOQpMHRb4I7yYBlLn
	ZkGHm3OLLHKX63V5hfCufXs9JMdsuQFj8QYR9ysSp
X-Gm-Gg: AZFdTZc6jU94ouzyXfh/g4xbxVPr08z4UOtXt86L4YNk6cQarO7PhPGRhm9sy0/hoBj
	we8J+ghKrxYe7a2WR+Pqr0yDJ56pSp0DM5Ag4j5Icl2gwidn/Z8KaZ8GzXOBm/vKlm6fOHeKNBM
	/MlpmMELid+oCrdWwH5VjVWcFqv2nZoE05vPLiot8FHvISQXJrNYKcnnbDSIDaoZtRRdjz52rtY
	+iiz2zBgWLq+eMzUws/9PkAyYzJitHIVIG2wwnyiJcC06U6tzky0ldJKY1l8Kqomc1Rvoy7Dmzh
	S8xCNyU6EXQe9eZmO5S/G6SlnszAnSLZVhJ3YqGeTv3BL1P6a+1AehvuP0Fx/X9DfOwOADg0qk8
	nPnvEJRTdh3OFrR2RRlvmx+Qe5ahDqj+oFC9jp61DLbWNycK/tZ1lNj7FeBxqbXo0zUl0uzrOZN
	2o+pXfMwFnJ/2i4T9MMnwJ3SRyitkFURuWE84=
X-Received: by 2002:a7b:cb43:0:b0:4bc:2104:45a0 with SMTP id
 5b1f17b1804b1-4bd8aefc82emr209445e9.23.1797322456300; Tue, 15 Dec 2026
 00:14:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
 <20261212010810.3436586-8-namangulati@google.com> <sashiko-outbox-266168@kernel.org>
In-Reply-To: <sashiko-outbox-266168@kernel.org>
From: Naman Gulati <namangulati@google.com>
Date: Tue, 15 Dec 2026 00:14:03 -0800
X-Gm-Features: Aa3M54rHcriTiCPKP0rigJVQE9GcNFpbmtp64Pn6a38vyV9KtIs0d6pFIb_qBMM
Message-ID: <CAMP57yUAVWU5qdffMTsya8PvBVjpSvRESPoYcTcw3KKft3aXTA@mail.gmail.com>
Subject: Re: [RFC net-next 7/8] net: netdev_dma: follow the page pool to
 another NUMA node
To: sashiko-reviews@lists.linux.dev
Cc: linux-mm@kvack.org, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Mina Almasry <almasrymina@google.com>, Willem de Bruijn <willemb@google.com>, 
	Luigi Rizzo <lrizzo@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ftb55r6ke4mai5ie6f8mzpgj8ubp3kp9
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2FD3BA000B
X-HE-Tag: 1797322458-884094
X-HE-Meta: U2FsdGVkX1+Bx22fUdb2nAMOjJDkCPwRL/OZTb7DODYNgW1RkjKp0tkCc09bbbdi+yRtqTSgUQt/2xrYk+IgHaaOQlhxAHYHwqjcKx6xiHLrnxLQKoOqyHmeWzEpXHhGkVlu4nG5zczaJz1VsMOoWWtoYWUngTcmk2lV0LTj1nsoKHAlA5wUYc3HfiOkoWkT+iOfoK9dS1yM/wm1JuzspdjVVXs95Ctqq+7Mhq43qw+voKKi49C2bVDpGUAZmVEwhZD4ylX8l32MbfwQJz0lbFvc1d0cq78Oc3G385UHeoUQB8/ayFB7xbfp3Vi5N4qawyg275ZigYr16il/iQKbHT4wsUEO5FuubSVKs17UmU5Dgl8imnx+1k8TQ7T4DRlGDhf46AaPeSMY2a7fPVuAWazhEj99J2JxJ0raYS2YFcaTh3H7uFJyxa+5DJzR6wwgmc3iac7cv6JYGAQbT7KjVZuTQqL41MxOrhlwTj5MKQwxidJxM+7tBkHH1/CzRbLVUyYIFhp74chMC+kGPjwtEDCW35npHO+5Ae35oF0gGQKWMDZODpoeP+vxkfRbm6eHZ4kQqkClDU2ZIxaTHHp6p3vGmDJHCRNGss8uuhHADIq1LTMLP6pMy5Fz99IyGxtaysv+Q8aKF/PCh/N51fNuxRPZ1lA7th/xTWpb9SlxoLketYWaqiHhj+7n3Q9YVB78+8APY12woB/McdBUvwHAa3lyQRuwsED0q9koPxsNkqJlMvQg9DFsZfKIFd6WBpluydN1jOerQzYGzuEjb/qB0mWs+33pBfbeN90q9GILWohHTFnhuIyWXd7CHNIvhCTIGI/1JG5cE0SDtCyec6QI3oK4SWX7dYSqQfc6a/KZk0MVAOP5MHNyIX3qGWfwO4JledCXFeOYM6ccfFaifzD4igzbiWbnVOhlJrEbuCXla7qQ/Y7eajWH1uJiYSfM497Hoq9vKxtjy+zO5OxcwX+
 1pfCTgjQ
 cnM+qFl8/ovdUvZ1ic6jhkUMOasDYt7iMODb241TnTVtgugvwRTUuMZtb0RyvZ/veo91mdGxEPSaY8plpx/+KE6zp8pXvLbQcPQ+U5cQ/Xb2MFEV2PKt74UZRau1maTEgTjm17RBl/xHa8Daed+QZEqWBd0ayn7mTI4cAsLOieKSxWHrih/tBUvDD3VvzeMINRNr+L6zY+ww3qCbcprfgf8LHKAP1lA7uXnu5n5+3fZe5lVBx7gviQI6Icy7b5Wngll/pzy1zA5BzA1R7qLsNxCT5QucRuQCGtDbCCEB7cy8I8wn/QGjHFc0T7agSEYUdBOq7Cqgh9ljfhlRVCKhkss181mNMGhsPR1j4KLOF3fFBbEjXrYW2hAdI7UL3PykSzniv8BhFON7NxhCPdwIVw0ZpvFrbA7sek9XitDJuDa9gGU06YFOPSgRfSO4N6knqrqxCeGEiXkgC475LO76wAwtvZoqHY5IKnuj0iAYwYCG12wWHXX/mEQpzyaplCAJKyCV01YlQa+8pazJI6Frlvcm+rL8vvtKyMjuKWdWVpMnJA4YYSfgoX2GZ++GXUmbyRs5mUR5ywfr7/oVmHya8g3WFGXBmLATsd3K7cwxVYZPhgIc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 5:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: netdev_dma: old-node chunks remain on orphaned list
>   after node change
> --
>
> commit c5448850b960f74fb1eeb265fd2ac96aad6e06d8
> Author: Naman Gulati <namangulati@google.com>
>
> net: netdev_dma: follow the page pool to another NUMA node
>
> This commit records the NUMA node on each netdev_dma chunk and on
> netdev_dma_priv, and removes old-node chunks from the partial list when t=
he
> pool moves to a new node so they are unmapped and freed once unused.
>
> > diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
> > index 3d3cea1e8f0dc..544b6e775ce84 100644
> > --- a/net/core/netdev_dma.c
> > +++ b/net/core/netdev_dma.c
>
> [ ... ]
>
> > @@ -278,7 +290,7 @@ static noinline void netdev_dma_reclaim_orphans(str=
uct netdev_dma_priv *priv)
> >               if (!first)
> >                       first =3D chunk;
> >               list_move_tail(&chunk->orphan_list, &priv->orphaned);
> > -             if (!chunk->mapped)
> > +             if (!netdev_dma_chunk_usable(priv, chunk))
> >                       continue;
> >               for_each_set_bit(idx, chunk->orphan,
> >                                netdev_dma_chunk_pages(chunk)) {
>
> [Severity: Medium]
> Can unusable old-node chunks on priv->orphaned starve orphan reclamation =
on
> the new node?
>
> netdev_dma_change_node() takes old-node chunks off priv->partial but leav=
es
> them on priv->orphaned, and netdev_dma_release_netmem() keeps appending t=
hem
> without checking netdev_dma_chunk_usable().  Each skipped chunk in
> netdev_dma_reclaim_orphans() still counts against NETDEV_DMA_RECLAIM_MAX =
(8).
>
> With 8 or more old-node chunks ahead of new-node chunks, a reclaim pass
> scans no usable chunk and leaves priv->partial empty.  Because
> page_pool_refill_alloc_cache() waives only one mismatched-node page per
> refill, this forces repeated 2 MiB chunk allocations and DMA mappings.
>
> Detaching old-node chunks from priv->orphaned in netdev_dma_change_node()
> and gating priv->orphaned insertion in netdev_dma_release_netmem() on
> netdev_dma_chunk_usable() would keep priv->orphaned limited to usable chu=
nks.

This is valid, will make this change in a subsequent revision.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212010810.34=
36586-1-namangulati@google.com?part=3D7

