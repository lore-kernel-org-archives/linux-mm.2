Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11473606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C4UBa3K2
Received: by kanga.kvack.org (Postfix)
	id 2779C6B05B6; Tue, 15 Dec 2026 03:11:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 228716B05B7; Tue, 15 Dec 2026 03:11:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 119886B05B8; Tue, 15 Dec 2026 03:11:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DC0436B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:11:38 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 682A480EEB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:11:38 +0000 (UTC)
X-FDA: 85545498276.16.F678B11
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf24.hostedemail.com (Postfix) with ESMTP id 776B3180015
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:11:36 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=C4UBa3K2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of namangulati@google.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=namangulati@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797322296;
	b=3pdhxammXZ1xWt13D+3fl8dPVrHfv9rsF7y2D+FEU6uquqlXDfN4nTMdRzJU5zX/hHjBv8
	HYCE13DKtYt7QgVCsl38q+o/J6PAAqV4UwEfm5XS9IDYbZk1nUSARD03p8Xx2CqzMhPrLK
	wZprA6T/CnmmcM7T+hbuEXn+HKptKPY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797322296;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oVYeg2FSOivEKaU0amXO375RpNZZDtWvMUB4T7GvUzI=;
	b=AspBuZR/zETj3xiMIwCV35LEXESTG0R+vacEdkFGIacZkiaOCI0ZMASmGLIjVoowl+I6WE
	icEsR4dUXVcz1fWXIXXVRnh7EdKsDzgDdpSiqLWaqbpTL+gXTlcZspBtZoimTrjn34/ALz
	XaAwHE1LfvJ2XyNCaRL1X2spvicJHmM=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=C4UBa3K2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of namangulati@google.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=namangulati@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd82ab7a80so32795e9.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:11:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322295; cv=none;
        d=google.com; s=arc-20260327;
        b=P5pKv3kAVbY0Hs/BDEA/hEQRbfYHbZIJGZdQhECkKsXNGfIqv+KJObELBDdd9QYsk+
         vEpxL7t0kJwuVjoOEEZyrgP0SwMu0IBM4TFrv7FHRzwv5gr/01u9noe2V1Bjqg1Sv+qE
         guh8Fglmj7DhqGZXq6NcnCsvWewNM9lD9zxChGwX2DGj/aAIfax4W7V35TT81cXVWFV1
         J2IVytm1lexEWCZwX7W+daSpjMPofJ3854WMgF8ab8OWFVs6FKYEjgetAubG4ciIMKAJ
         bztYe6AW2hklfcRtoisbD04gOWSNm2IoGzsYPSNz4EghHbAm9pIfWJly6AJM8XSh0JxT
         0L7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oVYeg2FSOivEKaU0amXO375RpNZZDtWvMUB4T7GvUzI=;
        fh=fkqWaVmoqWWS6TKQ1ZDQwqMAcuRqmpkpmIVpGLcFNc8=;
        b=djVXpq10uvqETYGTrNz5olF5RAFP0xrOvxgKV79/i5UnL6JTf3bCdtKoQ58zpPNJLq
         Ch8WCYwEkR7b/pF9/Ku35U0QW7RR+TDP1A/IuJ6L6SGJrgOI32rR9C19Xq3gUr08L+SX
         guD/FMzpH3K7mBpdP/GEVjzEVg2sXtxMaKnehcaIlSgwijnKx8y9dxywTUEKTFpuTcN6
         xDxEyi+AphVyoBEogzkhw/qeOwBGTDx3qC/pg6Dow9KXxQzX3vJ3ZPIua/heUPA6V2WC
         EQFN+A8MAaxeliGC4z4l5i6faw/U0tTI9Kx2Gb4siQM6mROXp3VeLxjAIWxqmAS9CrwG
         U/ug==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797322295; x=1797927095; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oVYeg2FSOivEKaU0amXO375RpNZZDtWvMUB4T7GvUzI=;
        b=C4UBa3K2FfusSn7Mzvlr87noDQzsWaTPMsWxUjUd/HYcmELF62a/Li21b82E0PT8Fj
         rSgU+sE0pv7H9Zg6uIqaccvPunF/2fBP1OEzQrJC+IoGZKC8I47xCAiXE46cfgqn6I4B
         b8uYmwetGX/FVDWwhnDR7/Y2qc6ur1mv4rm59gI/RLEVrlvovzTV0R98Htj4aPAWgJZs
         DwEq72z5pumC+yVPLQqPKGmOTzRT0pt2sBCpeJG2Jo/xFVX0LRQ5SH9gweHTud1EEq6r
         NfbvsIQtcLM72dFTn3bZIU/aDqRFCV6K0eMVBI4GcnXCRisGMEfOyZY40vYOGzHCProa
         Q1tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322295; x=1797927095;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVYeg2FSOivEKaU0amXO375RpNZZDtWvMUB4T7GvUzI=;
        b=IWN7BrxSzW05qOqfE/KIsgvtvfNYllT8MZCWWe8HQEtcWaBJ8IDSMYbpwX5z/6j/JN
         nBSvqSXyu4/emgfVPskv8bS8tbEBUDuMqfqha7Hts6DElxKvr8/ABDrX0Ssu/E6M52XE
         ZJdce9uypmHIh3iq51rLYWjTtPnof3zbolcDZBRsM08UBWbkAA13LDyFa2FbdfpCuLkL
         bAhI/zxGNzRglnb0IRxw+AKBflzxlxpg5HOS+RD/THts3W2JIWCxYJyNMXaoEs43cqHt
         5B/FajluFLWMKn+lb7XdETa4N4VNwHCmm6lh4BtjuGF9vAoxSzJ2zPx1vB0zQzs5pIBU
         eE3Q==
X-Gm-Message-State: APuU4Z9bD8yg7/mdIIU3JI3Jzgb5DTCCegTRIeHnJ/Yt0kCYPgwAVTP7
	CcjkhsBTZZYDwLL9+Xr3NanKdDBy2BhfJAK5MkrzjAUXG7a2mYSjXgx1aCWR+zQk9jJBj+dGSmx
	GGbq5DU7AudLZZuNrM/AbIJSXTXC9Jv+M9FtsCScS
X-Gm-Gg: AZFdTZfABzdf4db8YE0o1WFs9NCYwXGQbMMM+JDkWT6iwkAyiZVXU7cA6eGdFYuWQe0
	N2qTuOMu592PBnRBTKpY+t/EDClUaOPZFdRGf29LmV/r+vjw2Z/JARNEi/7hXhLG4T4TMWyG1Ja
	loOabQ9UQfEWGuBZ4oCmKmle+NxjQMcoDKawnqHVCkg2LdI+zrX2ip2sGyFO/0XMhBfH7yR0tyk
	VY6lhzOpffC9/CgOqG+P4cOM6VMHwglBCdjWSM9ayAN9fAR9S94mOopyhubtkdOaW3rg6fP4X01
	5LyTmq+mS9WSo4sIj5mfu61hXa3O3w9x8LPLdqwWllqvbtkUhvrWyP6F1BZiZG5AXKKWaXDDA6V
	tvreP8nePWbAMHFEInXauvJG1+XgrVjKOqbttk5i96xWXR+qhcm3YscAXVcxJB3rR4z6w3yn8tR
	UK35wuG4Dg6lU4QpA=
X-Received: by 2002:a05:600c:37cb:b0:4a1:e384:5e12 with SMTP id
 5b1f17b1804b1-4bd8aed26c7mr350325e9.7.1797322294092; Tue, 15 Dec 2026
 00:11:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
 <20261212010810.3436586-6-namangulati@google.com> <sashiko-outbox-266166@kernel.org>
In-Reply-To: <sashiko-outbox-266166@kernel.org>
From: Naman Gulati <namangulati@google.com>
Date: Tue, 15 Dec 2026 00:11:21 -0800
X-Gm-Features: Aa3M54rv5WZQc3u0bhsRStAuh2UA9zE6Nd2gBcJY6MlB1FLd7ggFYArWC0-Dp5E
Message-ID: <CAMP57yUKzFCg_1hM8RUuQuQzoJxiM=esmFOEagbCFxhaxqkbRA@mail.gmail.com>
Subject: Re: [RFC net-next 5/8] net: netdev_dma: Add the netdev_dma page-pool
 hugepage memory provider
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
X-Stat-Signature: i6upx3jn5tae7ka1js91nfiqcwwd58xr
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 776B3180015
X-HE-Tag: 1797322296-99408
X-HE-Meta: U2FsdGVkX1+S1L6OEir7Ta7rNsWa0V4gvDmfMw71D8EW7bC90lJUqqFP5JPpMTIUn30mm2OGsmB+SwcpHu9x9YIkLaNlxZpg+vZZZDW8tDFjAah5lvnM9AzPSjo+J61WHbSYjmEdVWeTOMdahwIvXFaoXAR1IYmVO5BASEEU6Io/YiQW0c7gDmy6f9b7yjv2arakWWgGFUm6t/plI+8Nwhnf1pIWCaoMr1ErfMdbPEmmGWaAhb6WC8nzDWyCFdlNnFLHBjMAKQ3ZSiUbwidRMb8OdlgFJZ76OCPN5+o6/k5gewE244tWaSeBCGuL1C2Gv1a1ZVEvLniK6T18B715hkIOtz1VqxPh5yVigG7ob+MyIBKMSXX4mVcmj4f8zqhj067Py9JRKAm1JB5EQ2nRvxCygTkZAH+moTuVxl/C6QSmJ1+Vrf3ObCS14qMVi8LPYPeLk9r6naAWzg2W0wIBbhW5A2nn8s5nfJm4LK56vTJ/rEj0A2Pa2JyVruOOGiAC1e1DjLTI6PL7iK5pm03pecJHHWrq97+VORenRYukv8s32p4lcR/qvkvCvud1ZP9tRGIoaya43hnt7By19/7nKBGagfdf4i39lX5HDMWDkTOKxvrky2V/Gqn2outmMDG8z0M0nvgRMYlCj7sISjtJXOaFk6zwiFsVVlSHj9MeZVmMcP1xt+bXTehFF9NDP3VWAUQrgPkrY8HD0LMwKSySd1+1f2JjMqXubSES16d4ly4TOJrVNDaW0ydIG7wQbYlJh/2qX5/AMY52TVTPn3wPddE8Z2OcTOh10pGyxOnLfhi6RZDtYSPfkGT6uHEAi0cwDlUPeTjrdbMI/ruCJkdl5UkOrV9bZxtAoJDSakguzj94suSSskH8ndVdCe0RHJ8egXuxRa5jjfdP4UnxQcegTDFX7zi++TL7JJvwEfNH05ynD0Cjoz+Oy4/W4UaP/zB0Om8/ns7TTUtn/xRdRl1
 0oIgpLpF
 YbEZ4tEbr7SSU36DXYqQAiazJMdIZ3c7h+8+/sEhU5UUbqt7RxY2NJKZhadjD9QdWcMH6IrYt9DsaylGlizbM1WI+I/xFFCT+qrmGRTWnkxUaLxOAHBu2pEMTQxs1W6kpvky622vcPmdhjK9O51yPBqKtT3QgS8GFogtqOpA2dckhzM1A4M+/rV+PdStByCixqOgupEL9MJhl94t7sxpfVHAIfBBHPqoTXEr85LUdrFasV7LXNrE9NhYeiUp6B6xd1nwwB3BRG9v9Yws/IKlGAFnLCjwfaJ/c/cqDKHWRBLp0kfaVc+PV1cTiEUlNorBn/4tiAwDnm9fSJidhHsQrM4B+DtdunUKRqIIPfPOO7yeRPsVgGVZIJpeUUT9ZiZfQ1wCfL3IhtqOu+oS5Q0OZ+5gkFbsGYoc46XnsaxPMuDtyn5jIQld582kATKWHzTYqf+M5ymRrEuiIPLVOkuXM8oqzZVcvRQo8Y+k9KVEKPcG6Totp1Dbqef9N5oTaLy6LRW4LMcaU2W7KtpEDaA+5ABNykPWY8gYgu2/eq50HYUQUGze/kCSWlzrmd1BCMLJie8LRcreBILPouw9iMbl3kXmr/njBUFI9rP57mjE418a3CNg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 5:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] net: netdev_dma: orphaned chunks stay pinned and bypass reclaim
>   cap
> - [Medium] net: netdev_dma: dma_unmap_page_attrs() called under
>   priv->lock
> - [Medium] net: netdev_dma_get_pages() lacks order-9 backoff and shares
>   priv cacheline
> - [Low] net: idle chunk on priv->partial not retired in
>   netdev_dma_release_netmem()
> --
>
> commit 51528f095e25f151ee20d54ee30402bf8f8699a0
> Author: Naman Gulati <namangulati@google.com>
>
> net: netdev_dma: Add the netdev_dma page-pool hugepage memory provider
>
> This commit adds the netdev_dma page_pool memory provider, which allocate=
s
> and DMA-maps 2 MiB blocks and splits them into pages of the pool's order,
> controlled by the net.core.netdev_dma_provider sysctl.
>
> > diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
> > new file mode 100644
> > index 0000000000000..28ea6b8b3a9d8
> > --- /dev/null
> > +++ b/net/core/netdev_dma.c
> > @@ -0,0 +1,506 @@
>
> [ ... ]
>
> > +static void netdev_dma_retire_chunk(struct page_pool *pool,
> > +                                 struct netdev_dma_chunk *chunk,
> > +                                 struct list_head *dead)
> > +{
> > +     struct netdev_dma_priv *priv =3D pool->mp_priv;
> > +
> > +     lockdep_assert_held(&priv->lock);
> > +     list_move(&chunk->list, dead);
> > +     netdev_dma_unmap_chunk(pool, chunk);
> > +     xa_erase(&priv->chunks, netdev_dma_chunk_key(chunk->base));
> > +}
>
> [Severity: Medium]
> Can calling dma_unmap_page_attrs() on a 2 MiB chunk under priv->lock stal=
l
> NAPI refills and concurrent releases behind IOMMU unmap contention?
>
> In drivers/iommu/iova.c, IOVA_RANGE_CACHE_MAX_SIZE is 6 (128 KiB on 4-KiB
> granules), so a 2 MiB unmap bypasses the per-CPU IOVA rcache and falls
> through to free_iova(), acquiring the domain-wide iovad->iova_rbtree_lock=
;
> in strict IOMMU mode it also runs synchronous hardware IOTLB invalidation=
.
>
> Because netdev_dma_release_netmem() calls netdev_dma_retire_chunk() under
> spin_lock_bh(&priv->lock) (and netdev_dma_add_chunk() also unmaps under
> priv->lock on failure), NAPI netdev_dma_get_pages() and remote releases
> block with BHs disabled across the unmap.  Could unmapping retired chunks
> be deferred to netdev_dma_free_chunk() outside priv->lock, synchronizing
> with netdev_dma_scrub() via RCU or an in-flight unmap counter?

Yes this is doable; I will address it in a subsequent revision.

>
> [ ... ]
>
> > +static void netdev_dma_put_free_page(struct netdev_dma_priv *priv,
> > +                                  struct netdev_dma_chunk *chunk,
> > +                                  unsigned int idx)
> > +{
> > +     lockdep_assert_held(&priv->lock);
> > +     __set_bit(idx, chunk->free);
> > +     chunk->nr_free++;
> > +     if (!chunk->mapped)
> > +             return;
> > +     if (list_empty(&chunk->list))
> > +             list_add(&chunk->list, &priv->partial);
> > +}
>
> [Severity: High]
> Does unconditionally inserting a chunk at the head of priv->partial via
> list_add() prevent chunks with orphans from draining and retiring?
>
> Because netdev_dma_pop_free_pages() always allocates from the head of
> priv->partial, a heavily orphaned chunk placed ahead of healthy chunks is
> preferentially re-issued instead of reaching netdev_dma_chunk_unused().
> That keeps its pages pinned and keeps the 2 MiB block DMA-mapped over
> externally referenced pages (for example from splice() or
> TCP_ZEROCOPY_RECEIVE).

This is not a bug IMO. Several orphaned pages belonging to the same
chunk will mean fewer stranded chunks overall because of pending
orphaned pages.

>
> In addition, netdev_dma_release_netmem() orphans pages with external
> references without reclaiming them, and even with follow-up commit "net:
> netdev_dma: reclaim orphaned pages", capping each reclaim pass at
> NETDEV_DMA_RECLAIM_MAX (8) chunks lets 8 still-pinned or wrong-node chunk=
s
> at the head of priv->orphaned hide reclaimable chunks behind them.  Each
> time those 8 chunks rotate to the head while priv->partial is empty,
> netdev_dma_get_pages() allocates another 2 MiB chunk, allowing unbounded
> kernel memory retention far past the peak active usage documented in
> Documentation/admin-guide/sysctl/net.rst.

Leaving wrong-node chunks on priv->orphaned after a node change is a
real bug (also flagged on patch 7); I'll detach them in
netdev_dma_change_node() and only insert usable chunks. Also perhaps
switching to a limit on number of orphans checked instead of chunks
would avoid the mentioned scenario while keeping the work bounded.


>
> [ ... ]
>
> > +static unsigned int netdev_dma_get_pages(struct page_pool *pool, int n=
id,
> > +                                      gfp_t gfp, struct page **pages,
> > +                                      unsigned int nr)
> > +{
> > +     struct netdev_dma_priv *priv =3D pool->mp_priv;
> > +     unsigned int n;
> > +
> > +     spin_lock_bh(&priv->lock);
> > +     n =3D netdev_dma_pop_free_pages(priv, pages, nr);
> > +     spin_unlock_bh(&priv->lock);
> > +     if (likely(n))
> > +             return n;
> > +
> > +     return netdev_dma_add_chunk(pool, nid, gfp, pages, nr);
> > +}
>
> [Severity: Medium]
> When a NUMA node is fragmented and 2 MiB allocations fail, can retrying
> netdev_dma_add_chunk() on every refill without backoff degrade the
> fallback path and the buddy allocator?

Yes some backoff might provide relief; I omitted it for simplicity in this =
RFC.

>
> For pools with pool->p.order > 0, __page_pool_alloc_netmems_slow() return=
s
> only one page and leaves pool->alloc.count at zero, so every slow-path
> page allocation re-enters netdev_dma_get_pages(), takes priv->lock, and
> runs up to three zonelist scans in mm/page_alloc.c.  Each failing order-9
> check in get_page_from_freelist() also sets ZONE_BELOW_HIGH on zone->flag=
s
> (adjacent to zone->lock), shrinking pcp->high to high_min across all CPUs
> on that zone even when order-0 memory is plentiful.
>
> Also, struct netdev_dma_priv packs priv->lock and priv->chunks into one
> 64-byte cacheline, so remote CPUs doing the lockless xa_load() for
> fallback pages in netdev_dma_release_netmem() bounce that cacheline
> against NAPI's spin_lock_bh(&priv->lock) in netdev_dma_get_pages().
>
> [ ... ]
>
> > +     if (netdev_dma_chunk_unused(chunk) &&
> > +         (priv->dead || chunk->nr_orphans ||
> > +          !list_is_singular(&priv->partial)))
> > +             netdev_dma_retire_chunk(pool, chunk, &dead);
> > +     spin_unlock_bh(&priv->lock);
>
> [Severity: Low]
> Can a previously retained unused chunk stay pinned on priv->partial once
> another chunk returns to the list?
>
> If chunk C2 becomes unused while C1 is full (not on priv->partial),
> list_is_singular(&priv->partial) keeps C2 as the sole spare.  When a page
> from C1 is later returned, netdev_dma_put_free_page() inserts C1 at the
> head of priv->partial, and netdev_dma_release_netmem() only tests
> netdev_dma_chunk_unused() on C1.  Since netdev_dma_pop_free_pages() takes
> from the head, C2 can sit unused and DMA-mapped at the tail indefinitely
> while steady-state traffic runs out of C1.

Yes possible, minor issue that can leave 1 chunk allocated for longer
than we'd want.


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212010810.34=
36586-1-namangulati@google.com?part=3D5

