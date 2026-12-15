Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9D0D606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gpB6y9qA
Received: by kanga.kvack.org (Postfix)
	id E212D6B05B6; Tue, 15 Dec 2026 03:19:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD2366B05BD; Tue, 15 Dec 2026 03:19:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC37A6B05BE; Tue, 15 Dec 2026 03:19:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8BF386B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:19:48 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7DF4DA8F15
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:19:47 +0000 (UTC)
X-FDA: 85545518814.25.57F43B8
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf30.hostedemail.com (Postfix) with ESMTP id 92DEE8000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:19:45 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=gpB6y9qA;
	spf=pass (imf30.hostedemail.com: domain of namangulati@google.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=namangulati@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797322785;
	b=LTvCSWJhHb0ByxUOTsCm0gyVQEK+kd5QCvJ7ofUTkInVssa3fLmL8ciPmWiHNCwyXSB50W
	24+UgTdCRrDobKzJKb2P/25Meja0WUchf/9bPgccAeDpO+rM6Ct3d0M56ssjbtaMgK0wx2
	xAMIi5zxQT3kg1gcJSgbIjILo6sEAmk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797322785;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W6v48FtWUP1jKcoff5pLMLAkcfGIZ589WTW1tJ0NDVI=;
	b=Q3EpDCdu5KXYNVmc0CvVtKG2vBjcp4Ed5rshtAFpV7U5QKtuwVeQMdIz4UDC/0WnWI6lRY
	zazKCg/Pl6fKp4EpK388GjJEqdutAWw0bcgvAE2nc4VvMIEubl+8IJGIhbWB1QscPMlCC/
	bF9+k2732Wd17hVP/xbeWmMed+YD7Dg=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=gpB6y9qA;
	spf=pass (imf30.hostedemail.com: domain of namangulati@google.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=namangulati@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a018493d57so43385e9.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:19:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322784; cv=none;
        d=google.com; s=arc-20260327;
        b=i0wGLmVYmAc2jcXrA6w9h7bymSkI1a8pvx2/xcJZlShDk209kofF45RGSnx45rO7xq
         8VZ6z4mFjHiQYYn3SDA35K5/bo9EfndeQa8sYNldguHCXCUF2HoRdZ/okcVs+JNKQNN/
         Gu/vFAaDjj+R0dtVIjCws/ciZ2SSu/MSLW0yVweiOeLAPx8Y/q5wqEyeqhkVc1zCaibi
         jUv6TyQ9YKUaNykwLB7HZsF5Xqrsq7ye52jHQgwlmm/GDatMtwYy+Cl36HY3oJ2ZbLnN
         WM5ipupGN/EHVm9n3IBwb2JmuPGbwq6jRFgSFyOH1vxIgJ2jtoW+/z1FWhNk7xAet8SK
         vYyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W6v48FtWUP1jKcoff5pLMLAkcfGIZ589WTW1tJ0NDVI=;
        fh=fkqWaVmoqWWS6TKQ1ZDQwqMAcuRqmpkpmIVpGLcFNc8=;
        b=dvbnJRhiXZQI4JSH41Uoq1dYY6cfh9+p61cT4P54hgAeKXBispTd4tXArhsJMHugBP
         NbqKFzZHVSr/RiXv7XUuj803IP1Q0p24I47KJmnCc3kfnbImSIgL/XYGovH6RXDSO67r
         /jiBcI0dcGFdtb8by3gxfPXiJPY4Mauesdb2I3/CmNwByWmZOflfPs6N8idCZ1eoonH5
         071DDdOlFAPo4qkwN18XZvRPl23loe6938lI6XgBOd8pS5dKEqnslpKRDNfSR/8dRZfT
         cUDeEeCVeCB5ZA/tmNMRu+XZCOUU90EXMxv7FVUnlA5uphe9pHUPGHaA6/23xSAgNLZC
         ZmWg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797322784; x=1797927584; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W6v48FtWUP1jKcoff5pLMLAkcfGIZ589WTW1tJ0NDVI=;
        b=gpB6y9qABTSFX9meXqprMfvx7w8emsUAH/zLfW9mTbjWdKhl0SARrRPQ44uq/v8zoM
         FxB2/yt/DnNQYF6zvRCE7B/33xC4zYk27BLra//nzZqC2su3vGLe/2IHn048XyA47ehB
         75Fxrna+9ZrqUz6sZq/aycLcU8Hu0hNxjCMOHVfzALdSQBjh6+ttIpgUk/KnrgFQCI1Y
         PBQwRuGQtUwKo8E5zqnt/v5AiufHpwhd+LkmCyHEYukz1+GbD+AmzgUYlvcZ9RBEqPin
         7hT2zDzbMNvJW/OxQoMEJLwqdl5SeBD49R+oVWWarqPpGRin+dzi+/pk4kW3fNhK0tor
         pzjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322784; x=1797927584;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6v48FtWUP1jKcoff5pLMLAkcfGIZ589WTW1tJ0NDVI=;
        b=SaC0rCLnmRY4I0Vs2L4ZxxmBZNglX+klBox+0pzNcahdtccW0B8hxLAc5ViYFwYYZn
         j8Jhk9tQ9OyIfH3I/qxKlWc+1wXgt1NVdIROAgM5yxj6QM8rDOjT/VVkbghnmTaLkft/
         oBYWQ+imEj04Fltsv/myH/GYrjim+lY4q5uuZjo/zzdo/f9ZP8A5G6xHywEC7C9GYbkO
         Eq/6h3GWKM6vfpzk7Td5RvA2+MoXFjcqnZYK6NndmbCA3czqnqe4EWY3FyofCuHW+QV4
         ri2jEiP+DNgskwY38PxOZ9E3PplIO7L22pbDQhLyg/WYMEER0s8wfK9ES09Uqx6XI5Un
         fuUQ==
X-Gm-Message-State: APuU4Z/DxQOm5oQnNiOnh2b+YBSL8bGBI/sCSDMQ+1etj2cChrMm6Hp/
	rJpVdTItrZAC9vtoI/hvRPq7jcIETXZEpNYn6xv8iR6J7M0xGIu8dEJxh4/x5AUMnArsd6rnVXS
	fs29bgrxuZEHnNDD961VCeEV+UoIlH5u4QJW2KAZp
X-Gm-Gg: AZFdTZf1f16ScVdT4yb2TzHgzJXnli7ArU49hnXxczSIgJlFyRSHspIXvGPo4v0lWzX
	8pe7huTx/CbGBrzaLx3AfJKfgdMYXHC+wwwwIYjDCmE6o2kBRSdtrEaT6j5FqZd9On/90H9TLgO
	ruibS+SI/eyjo2PSMgibmCG2JpclSFw+S50IypDCrtjdktm2/9ydIEtC45JJhaTka3n8GPahaK0
	cuidfy8uzO/WAuge8MccvpdSTm7zkkiaobX8L6yxeF37PZuAaGDIZGszBKD0KRkFSb42qteQixd
	bp5rMxVIKYtMO/pOnifE1Fe0AJqLDvSenf1APZ2PijUSZ1uGEZ7nzTlqZ3aMljsOdo9vMyCISFX
	asQ89XPcQtDG/G5DQkR7jZD4RsrzB81F6HUynKxJYRpxMhNUbJjm2OhELPP5InqeoHar8tZXp8r
	dMBRzDPMGBcOKWaQ==
X-Received: by 2002:a7b:cb46:0:b0:4bd:8970:f12b with SMTP id
 5b1f17b1804b1-4bd8aef8d2fmr222035e9.26.1797322783736; Tue, 15 Dec 2026
 00:19:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
 <20261212010810.3436586-7-namangulati@google.com> <sashiko-outbox-266167@kernel.org>
In-Reply-To: <sashiko-outbox-266167@kernel.org>
From: Naman Gulati <namangulati@google.com>
Date: Tue, 15 Dec 2026 00:19:31 -0800
X-Gm-Features: Aa3M54p4XdEBVJ64LnlbtUlAJppCZl7n7Q-Q0H2aGqvEg3RTYEqdxYOQwYCI2Fo
Message-ID: <CAMP57yXHuqD01iXwdqFDpSgYqqWwJVKwSiqJxBMqoXB=ccDAHA@mail.gmail.com>
Subject: Re: [RFC net-next 6/8] net: netdev_dma: reclaim orphaned pages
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
X-Stat-Signature: gt8umtse6caxbk7mximrmsu9163s3x4p
X-Rspam-User:
X-Rspamd-Queue-Id: 92DEE8000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797322785-272491
X-HE-Meta: U2FsdGVkX19uiwQUCxj6tq+/NYKXiuAmjZHU8IppP66r/ng9fdXXovQyU4M5HOqnoqPMnEzT6YS8Cb5LMjHch3b/6RRiLf2B/4VpvO1DlfH2IMr2Oec5Pojv6rkL2aOXWPba9ecsaZFRMFMu3rFOQ+1Ye0Hnb4C1QrbktKnhLFs6sET6055kgyRnqMtYgnXtnDILY9QSGCfsn143xmmPFe0gVKFccoOBSVkhzoc9wxKqInTCgHw0MOBwAwr/LUkLNy3TANz0l8HCJ55Gpb0jdDYHMA87m7O0+24BZC0RhRvAqw2nQrc93j0M83gkaiVqfn5E4qX3Nc5uI/lwANivx0JXHHeYrIxvTe+YEt1Jsbpx2zUlhWxt+oZe4I0OUs9hJN/H8H3B+ZOVSvcJuFC5UjgfU/+b2kt81ori4QoKs21n9cr+omQrsRn15KQid1t7/jtRWbykPzr1Eg9RBv7AlcCsVdcPhFzPZjoyV3gkwyF3EdGj7dylbaNTdwwZOR8JLhYzdUN72QBwI3UoM5aGzA6kIZucXCCgnrkTZVG1zKdh6Qi6HEwYKHQdsZcPj4DjpG73B915I2J7VHOu4dkQlFskn2jM0s7ioqPeI6aZ0AcyckcBn8sijJZ+MRR2EuqUWJcHeiz4kC7eJ76DIy2GtwDep/mVCymla5NYFycU9K11zk7RuXuhh80IHzqrIBgGtDTCmPXQU7lQ2wX5N5naSEYO4748B2Q+Le/h7Wank69IrK+AzV9cTaChjblHQi48tsd8qLWxPEmX4JsAkEc5VfokbvhQ2RZTjiKMqMlQGh2Nnju2LW/SluMWfKDM9n4wYnG43Mmao6JpZudLWyBEB4R6paQGNm8RcNSDEYtOH+GK7m0+4MwAxIKh+6bio1e6ZN78VByk9z3zHdfZoKx/Ntull5MFnfcsYfHe7z9x0YC6xF7djKZ6vn856cOh+10GFwKRm+FzrE4Zli5DZtd
 iSYTPzID
 IiHJqhMBnReypnvT6/kH0QlneiiuVAA3xQHCTczRIY1QU4/Ae5j8uE0sXuijPUehsiOKnKImVjkywk3ETvbZpwpJX0WZSKfu+3bREG4HNtCL/sgdHfPhoWkftGhhpWlxmXZsjNs/28sx+8ouT35CSbG8/cRXahE5sFH+h1NS/Ks7gw6slIvMTTgNxmsYHw+UaQKQk8FfsqxnSiDVXm2TEhwMgzrRzvj/St3S/QlAPEq56+CCa6PWx7hyrLmD2aOcfR5nwByH3RhUkfiEfviEcvV7I1b+hRY+HiAENapniKreq0qOPN+p0ke23I0DlD/oVH4rlmB9vkqbWeRvO3CD96gJ00r5WLHSY3jUS0r9R572/mIQzkgBNbUkgLRwtv0x9y2TJtq2qoHgujvAVLFhisDC1wkMvcrv2RBWY5ABLIci5g/z6qz5znUp2X9x10iPKb6ZL/pLF53JCDbpbK0O+1ysu904bf+8n7Vu3x0zARkNQM2ewnapqKBZ2j3GgEyn1iX63RJNRsrLJ+uj/LKmdeciroI6KR06UjSvoD1DzUvUHK+CoQXZxRk365ta+tjI5d3kkj8DAA2SgNAI437fJt7fL4YB5ylwXpNJL1iMlo3cl1EM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 5:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: netdev_dma: netdev_dma_reclaim_orphans() collapses
>   refill batching
> - [Medium] net: netdev_dma_reclaim_orphans() lacks backoff during
>   fallback refills
> --
>
> commit 500952530a962efa6026e292aa6f51d58cf72594
> Author: Naman Gulati <namangulati@google.com>
>
> net: netdev_dma: reclaim orphaned pages
>
> This patch tracks orphaned pages per chunk and links chunks with orphans =
onto
> a list in netdev_dma_priv.  When priv->partial is empty,
> netdev_dma_pop_free_pages() scans up to eight orphaned chunks under priv-=
>lock
> to reclaim pages whose refcount has dropped back to one.
>
> > diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
> > index 28ea6b8b3a9d8..3d3cea1e8f0dc 100644
> > --- a/net/core/netdev_dma.c
> > +++ b/net/core/netdev_dma.c
>
> [ ... ]
>
> > @@ -242,7 +252,53 @@ static void netdev_dma_put_free_page(struct netdev=
_dma_priv *priv,
> >               list_add(&chunk->list, &priv->partial);
> >  }
> >
> > -/* Take up to @nr free pages, using up the first chunk on @partial fir=
st */
> > +/*
> > + * Reclaim orphans that only the provider still references. Scan a few=
 chunks
> > + * with orphans and stop at the first one that gives a page back.
> > + */
> > +static noinline void netdev_dma_reclaim_orphans(struct netdev_dma_priv=
 *priv)
> > +{
> > +     struct netdev_dma_chunk *chunk, *first =3D NULL;
> > +     bool reclaimed =3D false;
> > +     unsigned int i, idx;
> > +     struct page *page;
> > +
> > +     lockdep_assert_held(&priv->lock);
> > +     /*
> > +      * Go around the list: a chunk that was looked at moves to the ta=
il, so
> > +      * the next pass starts after it, and this pass ends when it is b=
ack at
> > +      * its first chunk.
> > +      */
> > +     for (i =3D 0; i < NETDEV_DMA_RECLAIM_MAX && !reclaimed; i++) {
> > +             chunk =3D list_first_entry_or_null(&priv->orphaned,
> > +                                              struct netdev_dma_chunk,
> > +                                              orphan_list);
> > +             if (!chunk || chunk =3D=3D first)
> > +                     break;
> > +             if (!first)
> > +                     first =3D chunk;
> > +             list_move_tail(&chunk->orphan_list, &priv->orphaned);
> > +             if (!chunk->mapped)
> > +                     continue;
> > +             for_each_set_bit(idx, chunk->orphan,
> > +                              netdev_dma_chunk_pages(chunk)) {
> > +                     page =3D netdev_dma_chunk_page(chunk, idx);
> > +                     if (page_ref_count(page) !=3D 1)
> > +                             continue;
> > +                     __clear_bit(idx, chunk->orphan);
> > +                     chunk->nr_orphans--;
> > +                     netdev_dma_put_free_page(priv, chunk, idx);
> > +                     reclaimed =3D true;
> > +             }
> > +             if (!chunk->nr_orphans)
> > +                     list_del_init(&chunk->orphan_list);
> > +     }
> > +}
>
> [Severity: Medium]
> Can stopping netdev_dma_reclaim_orphans() at the first chunk that yields =
a
> page collapse the PP_ALLOC_CACHE_REFILL batching down to a single page?
>
> When priv->partial is empty and the first scanned chunk on priv->orphaned=
 has
> only one reclaimable orphan, netdev_dma_pop_free_pages() pops that page a=
nd
> returns n =3D 1, leaving priv->partial empty again.
>
> netdev_dma_get_pages() returns on any non-zero n without calling
> netdev_dma_add_chunk(), and netdev_dma_alloc_netmems() consumes that page
> right away, leaving pool->alloc.count at 0.
>
> The next RX allocation then re-acquires priv->lock and rescans priv->orph=
aned,
> multiplying contention with remote CPUs in netdev_dma_release_netmem().
> Passing nr into netdev_dma_reclaim_orphans() and reclaiming across chunks=
 up
> to NETDEV_DMA_RECLAIM_MAX until nr pages are free would preserve batching=
.

This is a valid issue, can be fixed by scanning up to nr orphans. Will
do in a subsequent revision.

>
> [ ... ]
>
> > @@ -253,6 +309,8 @@ static unsigned int netdev_dma_pop_free_pages(struc=
t netdev_dma_priv *priv,
> >       dma_addr_t dma;
> >
> >       lockdep_assert_held(&priv->lock);
> > +     if (unlikely(list_empty(&priv->partial)))
> > +             netdev_dma_reclaim_orphans(priv);
> >       while (n < nr && !list_empty(&priv->partial)) {
>
> [Severity: Medium]
> Should netdev_dma_reclaim_orphans() back off after an unsuccessful scan w=
hen
> chunk allocation is falling back to the slow path?

As flagged in the other patch, a backoff could help in theory and was
left off for simplicty in this revision. I will apply this for a
following revision if I can reproduce these spikes.

>
> Under memory fragmentation, netdev_dma_create_chunk() fails immediately
> because its order-9 allocation omits reclaim and compaction, so
> netdev_dma_alloc_netmems() falls back to __page_pool_alloc_netmems_slow()
> while priv->partial remains empty.
>
> With no cooldown or backoff, every subsequent slow-path refill re-enters
> netdev_dma_reclaim_orphans() and scans up to NETDEV_DMA_RECLAIM_MAX chunk=
s
> under spin_lock_bh(&priv->lock).
>
> For high-order pools (pool->p.order > 0), __page_pool_alloc_netmems_slow(=
)
> returns one page via __page_pool_alloc_page_order() without refilling
> pool->alloc.cache, repeating the 8-chunk scan on every slow-path allocati=
on.
>
> That causes NAPI latency spikes and priv->lock contention with remote CPU=
s in
> netdev_dma_release_netmem().  Adding a backoff or cooldown after an empty
> reclaim pass would avoid rescanning on every fallback allocation.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212010810.34=
36586-1-namangulati@google.com?part=3D6

