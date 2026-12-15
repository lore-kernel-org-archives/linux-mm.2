Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C5AA606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 00:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IUXXyL7x
Received: by kanga.kvack.org (Postfix)
	id E30916B05B8; Mon, 14 Dec 2026 19:57:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DEA6B6B05B9; Mon, 14 Dec 2026 19:57:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C83716B05BA; Mon, 14 Dec 2026 19:57:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 84BD96B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:57:01 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C7F4740257
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:57:00 +0000 (UTC)
X-FDA: 85544403000.15.D79CBDF
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf08.hostedemail.com (Postfix) with ESMTP id C5675160009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:56:58 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IUXXyL7x;
	spf=pass (imf08.hostedemail.com: domain of namangulati@google.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=namangulati@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797296218;
	b=LVtt+PCOSJUqo2n+Qv68Yss+wZkGH9GqrkCnYF3QDxswmSBGljywj+7avbc8Cu4xxr8Q1e
	zN1ZoH4bBR9l2BjnSFoJa97ixCpsyQ4MhkVYmz/a+51qEfoYctvYlz7/SvhybTG25d+nQc
	kJ8dgcX7TQGY04IuTmtu2yo0lER0+xc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797296218;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BUGjV33tBl2X/BSgvPzWGSWbouBdQBImTYdv5pBgMPk=;
	b=r2SuEqEojYqDTJd0g1CPcsvEGrPBu9lJFIQ7f7EW3o6p3o08XSiwh7W+BcE9+NzXHyi+Ov
	fjGuOFjggqEk+5Uam0RSVI69nSJM8MNbeaS/lQVfMbMEoJbTzb8zknY1eu4Xk2UQselsdY
	eoH2W6fVjsOkBOjBPm+EAak3T3EIUTU=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IUXXyL7x;
	spf=pass (imf08.hostedemail.com: domain of namangulati@google.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=namangulati@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd7ee932ffso28025e9.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:56:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797296217; cv=none;
        d=google.com; s=arc-20260327;
        b=Tf53+sa4UIGa+ezj2bM+GzoEZpP6jIcAKVl9EFpHaSpwNytNSx1NDrWml3wqmcKn4o
         h9O/QR6OoZRkA8u3bwmtZn+qODf3EIgNI8sxzhc+BvgXbms9XD3CeFpgMSCz2SdALkw5
         CGezl0/mcVwY2bQlk5pYU40TAjzHxI+cL5g7zImnF9o5ScXy44uYh6PyBaxrxSdJdhih
         SxYcX4OUpYYXWmvF6fuRkEi3tM5x1LUMswQN8AEF+3IKE4l98fU28ITkFU+AgZyLSlD6
         /q0JGLf32NCEv/mSjC1daDyeuUfemOi8y05Xl1usaVay7Y0QIAWKOZNtQmBi7+3I9ngr
         8Jkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BUGjV33tBl2X/BSgvPzWGSWbouBdQBImTYdv5pBgMPk=;
        fh=IivwXvlNInGE4b3sI0ZCirKlDczFr4Or8J1J5m5mlxM=;
        b=SWApFWq2/NtgrOqNOxpjDx+dSPylSPPPnDjaP6MDjbTsZ97BqiVdrSNtcFpCQ34yja
         trPm2Oz539yKO6vDazOObYWsUX5TLYd0uYiH4O6v7CPqVT+u6r7cg03Ab3YLOKAqfI/D
         FulVMm1Vxj7Z1LslwTc6R92XI00tzrNrfsBa667fvXaxkr9UTvTFE+6/YlQlC+Mkq+AG
         iW3SHh49CeQvbpshxxn3JJ+5H9SXed/Irv+09EJ0jaM//LFklVPU6/GaPnT9NEZV8aID
         Q66XMNFTIsx/4i+Ul5K7QFdTKMPmqg1w2dapZpUE388b1Nx3EbEQpHAl6VfxnEzZNmB9
         Mdbg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797296217; x=1797901017; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUGjV33tBl2X/BSgvPzWGSWbouBdQBImTYdv5pBgMPk=;
        b=IUXXyL7x9BZnJh2audLRmip4kUxp+TOPL/PVYLI0J1xuw7gIZ1xB7MApbCmEt32EHs
         EXmWRzM/HRDON7I/V1wn4ENWkem9EGFnYry8gB9+AcnfYk0DWaVjPoeUYxGSZi+fEQ+d
         v1AlPEmWWFGLaJ/SDqmgVNKg8jvtFAtPniQE4A4Vd877f3Q0m0wxc7vquPlq0dLFvua6
         OLRS2wS/EBaQha6vjmMSqp5v5/y56HgpZr3t/mzXemHjmIqSJrfV0jlykcrwJUdwcEOj
         K8orBVAvIagLXQBANewQY1HYJ9/x27Z719/SNHvwYDbQZ6f2gvf2dOhbqWw4Ar4UpX0X
         27UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296217; x=1797901017;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUGjV33tBl2X/BSgvPzWGSWbouBdQBImTYdv5pBgMPk=;
        b=OUTxuBx+EXF+vsQ8m1Iau21P95ntx0ktjPRWeL3yyWPBZaPSNc18qcp1913N4wR3LE
         tq99FrHuhwgj4npd6bhP9pYXLnXqjTdpsKuprgpxfyGRFQ6Mn2BT25KB8PPndr+XU4rp
         shVHKSSQ4hbkEfXeWz9n7oO56GBWfIsf13LQB8GBa0u2Uf8MPg37oO/M9Lfx+srhmNXb
         pZQqQl5iEWfL9mst9XG+/CJ2s4ie5wFGVCh74LKNPVqNeV6j9gsefQv5Ui2ZQNCg/MNW
         jYGgeAKMxK58jjCJWrqhlBekDdlH+B6do/FRuQ5RYkm6fL9Khuw21hRY09fDgkjqWqw/
         vY4A==
X-Forwarded-Encrypted: i=1; AL+hErG1tx9JUL1Zoiz/Zor2ZVZIME8vzBvHc8pYOsgzwYEl+GnXwaO2Pc0cH4ZvOUF1Eh3i4vJ7KDHnQA==@kvack.org
X-Gm-Message-State: APuU4Z8+8vBjD+BJUoLIvjI9vO7RtMzAhXjLbMScxIAoSfAjv3sw6Nxs
	sTajemWutTL+gtL6aiBLwdC5pYExz1gWJIPuyEZGLQB16zFnFOLvh/q1r5vDfFK7EUm3169RO9R
	AiIvLYzhJdqNYPHpitsTbVP/JJZcYlQNbD/b+HTBI
X-Gm-Gg: AZFdTZcrdLwFlxHFEroznadoks3beYs8hlZTDPmvOAQA1YDuHK/bBO/QG15VFdEqrKL
	P61PaNSYXnDmLE/tTXWEVBnqYxVmm++2KD4U7+FjQOJ4isZDrc+gKA8cU7tOG04zYHZyqYanMqZ
	HikVoECLq3a+oVd48DdISpTPczv06zzu0Rvqt5royZcO0Iq74ul/YKZnY/LoDrzbUeXzUnDlkcA
	8sSXblULOFlsopvy3sYz/EX/2UogfEKCGOqdkKfYdIvh2TUnI5rUM47+wZxGBXDifv/pkM1M9i9
	370HbpWJ6ZiIBYUs6RRcTynk3J90noSKD7KJRUyvmKFZw0ERFIS8dJkpgFjd3nsBHYrvQnu5ndm
	0LPnKpJPkfpBJMbKuXLqBd1ZzrNSZdiP2eu00c11HqW14XxeSnKtuiXq4evO8wz+ZShO3vyBGQK
	rFAOM=
X-Received: by 2002:a05:600c:630a:b0:4bb:ead8:fa5b with SMTP id
 5b1f17b1804b1-4bd8aeec096mr169865e9.19.1797296216790; Mon, 14 Dec 2026
 16:56:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
 <20261212010810.3436586-5-namangulati@google.com> <DNIZ4DCVGJ33.3KHOBRO12NLOD@nvidia.com>
In-Reply-To: <DNIZ4DCVGJ33.3KHOBRO12NLOD@nvidia.com>
From: Naman Gulati <namangulati@google.com>
Date: Mon, 14 Dec 2026 16:56:43 -0800
X-Gm-Features: Aa3M54pbx3IQLwhWi9_F2LOja_AjWWUN3aapEEaHBkJZl39hlLdVIEWcCzQ9PyY
Message-ID: <CAMP57yW1Z9y3LaC_XSdCkxKWe1Z2E-8iqXpb080DuiyYg=8-Yw@mail.gmail.com>
Subject: Re: [RFC net-next 4/8] mm: add split_page_compound()
To: Zi Yan <ziy@nvidia.com>
Cc: netdev@vger.kernel.org, linux-mm@kvack.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Mina Almasry <almasrymina@google.com>, 
	Willem de Bruijn <willemb@google.com>, Luigi Rizzo <lrizzo@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C5675160009
X-Stat-Signature: wn83bgmhjzm386yxytbs7ojadh3upkne
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797296218-16880
X-HE-Meta: U2FsdGVkX1+lB0UFQgRmIND8d/70UCl3i0fpHJHSNKFKUUyJi0R3Cb7P9TsCOP4PqPDhoCD37QORPeR69TzAUHaTwx7JmKAsHvjWtUGOENxFYx1eEMDMOsUm80omGPJ/rJUo58/X1krRQlfhvRMHwbMVDVJhWasuZDjr81RnfTVGYU5NiMBNhqzQ6BK0ZlrOCKGs9ok+Ys588nzdMFhNg7iv3dXNQ/Gvknyg24ZS9+YuuNOTVHJHObuwooYAbmAemlY1jT5oAJ5i3Fmteul41TpWnYnZvSoO8rnLUM/4kbnz6GMtK5eDdiR8K1lV4DZQcScc61RXRX7glnKADSsrs4D0yCTzJyeLdEzTrbQpctyB1+A3NR9a94g4Nz/yyRb1ZrVf1R9YaC8ktZ4BbB6hxSxrX2yAgpmsYh3fqsodNcYEMI2AMe/U/vDP9nR9f75fWlzK0CUy5CFLQFvtN17+NyulcvQlids6CJ4QGb5NznHerNgYMs1amE1lXnkn5Lm0Nnr6QxpND06T74/BcRuC7E/bzuIFlv4Xx5qKTnI7l/kmRO5yI9UCGIME5pElyLXHZ2nQs7QrKEAyxPaA2kOJZZmf4+eDdjse00Gl6DE2oPQLX//eKghHksEGeOB3WZOb1ffck/TZ9HkWutbmqvz+1VHEZiZO/qqy2QLeIP847FHigE2m2ylGOiV5IY6boEzXSk3uFiOYrR6GGEi3B118VJ8JCZfXu5qu4lgsgqiiQ/7rV7oAxP50acW8xJOJnqWLSQKlLtTRUrSBxzSIU1DOhaBAjR5KguHiAFmvhmTBVWmP8Mp29iA/mBETkCKK0LTC39KmbVL/0Pmv1uSKqO7hzt7LRO/POyXtSwoMAc4OmOkipQvL5DeohwQ3Y6QeDgzfUU0QrxSO8hQ55F3svOzedGO0nJTK1xS1jYje6mnPhJig/cMJ+mhgjQefRqNSK51kl0cq5Pye6fFXvEDFSgq
 rae7uNQ5
 ZYBWumlQEv8zBFbV4i1HnOIs5B+6bRGGV1uPiBS0/HcJfYLOtZxicEh6LtI94HUW8jSIudlw79fSLFc9phhIpHKIiZMD8fQgGLOzylB2tBgba5y5CGIfiDI9dXdkZMw9UG4YXFtLe/7VKp1fJYugKNrR/GLENjKAUUFiuGWsC9EotYFID4v6r7Usf0ufGaYNCD8pO8gfI/PuvUDab7+zJq/B9WoUUhTMiRVNWy2OMYiD7S6x9W8Tiq0m5dSKc8sxfT4rfvi58DCYH4tvyqhMME0Gf9vhnXrbh7XC7qpjriTCrdEwXxEx+2RZuoMqLXwE0xTB36STcUaOrFytT494kUsiEXksZhLt4WyIk4LQnPP0U74jjSCK3bTY5ttiunp+v5Wsdy+4twZQvALEd/21crIgCOm65lamHHkpSPWRLxkFsKQKw4Z7ag7CMMP8qnDvgXNVL6Q4vcrYMNnbumQh6IiPHYJZAalTy6GBpuad6X1en0RENoKPl0z1fSo9BrSl5MB9HH4WiEiAD5PgR6uJGLwJjdTptjZkLh29OPkvrK8Le7M69MTbmHhRD61YUoN/eqdjEkU1fkJvMWO4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 10:42=E2=80=AFAM Zi Yan <ziy@nvidia.com> wrote:
>
> On Fri Dec 11, 2026 at 8:08 PM EST, Naman Gulati wrote:
> > From: Luigi Rizzo <lrizzo@google.com>
> >
> > split_page() turns a non-compound high-order page into independent
> > order-0 pages. There is no counterpart that splits such a page into
> > smaller compound pages, which a caller needs when it allocates one larg=
e,
> > naturally aligned block and hands it out in pieces that get_page(),
> > put_page() and friends must treat as independent compound pages.
> >
> > Add split_page_compound(), which splits an order-@old_order page into
> > 1 << (@old_order - @new_order) compound pages of order @new_order, or
> > into order-0 pages when @new_order is 0. All pieces are returned frozen=
,
> > with a zero refcount, so that the caller can keep them in a pool and
> > publish each piece with page_ref_unfreeze() when it hands it out.
> > Memcg-charged pages are rejected, and a page that someone else holds a
> > reference to fails with -EBUSY.
> >
> > The page_pool memory provider added later in this series uses it to cut
> > a 2 MiB block, which is DMA-mapped once, into compound pages of the
> > order that a page pool asks for.
> >
> > Signed-off-by: Luigi Rizzo <lrizzo@google.com>
> > Signed-off-by: Naman Gulati <namangulati@google.com>
> > ---
> >  include/linux/mm.h |  2 ++
> >  mm/page_alloc.c    | 71 ++++++++++++++++++++++++++++++++++++++++++++++
> >  2 files changed, 73 insertions(+)
> >
> > diff --git a/include/linux/mm.h b/include/linux/mm.h
> > index 040cff64381bf..eef6543c03810 100644
> > --- a/include/linux/mm.h
> > +++ b/include/linux/mm.h
> > @@ -2129,6 +2129,8 @@ static inline struct folio *virt_to_folio(const v=
oid *x)
> >  void __folio_put(struct folio *folio);
> >
> >  void split_page(struct page *page, unsigned int order);
> > +int split_page_compound(struct page *page, unsigned int old_order,
> > +                     unsigned int new_order);
> >  void folio_copy(struct folio *dst, struct folio *src);
> >  int folio_mc_copy(struct folio *dst, struct folio *src);
> >
> > diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> > index 2fef4092c913c..c7cc8501d604e 100644
> > --- a/mm/page_alloc.c
> > +++ b/mm/page_alloc.c
> > @@ -3138,6 +3138,77 @@ void split_page(struct page *page, unsigned int =
order)
> >  }
> >  EXPORT_SYMBOL_GPL(split_page);
> >
> > +/**
> > + * split_page_compound() - split a page into compound pages of a lower=
 order
> > + * @page: the page to split
> > + * @old_order: the current order of @page
> > + * @new_order: the order of the resulting pages
> > + *
> > + * Unlike split_page(), which produces order-0 pages, this produces
> > + * 1 << (@old_order - @new_order) compound pages, each with its own he=
ad.
> > + * @page must not be compound, and the caller must hold the only refer=
ence to
> > + * it: the block is frozen while the new heads are built.
> > + *
> > + * All pieces (including @page at index 0) are returned frozen, with a=
 zero
> > + * refcount. Publish each piece with page_ref_unfreeze(piece, 1) befor=
e
> > + * handing it out: its release store orders the compound layout built =
here
> > + * against anyone who then observes the refcount. A relaxed set_page_c=
ount()
> > + * would not, and on a weakly ordered machine a PFN walker could see a=
 live
> > + * refcount on a head whose layout is not visible yet.
> > + *
> > + * Memcg-charged pages are rejected: the accounting helpers assume a s=
plit
> > + * produces order-0 pages and would mis-attribute the new compound hea=
ds.
> > + *
> > + * Return: 0 on success, -EINVAL if @page cannot be split or if @new_o=
rder is
> > + * larger than @old_order, -EBUSY if anyone but the caller holds a ref=
erence
> > + * to it.
> > + */
> > +int split_page_compound(struct page *page, unsigned int old_order,
> > +                     unsigned int new_order)
> > +{
>
> This function is a complete hack. It will not work well.
>
> > +     unsigned int i, step =3D 1U << new_order, nr =3D 1U << old_order;
> > +
> > +     if (WARN_ON_ONCE(PageCompound(page) || !page_count(page)))
> > +             return -EINVAL;
> > +
> > +     if (WARN_ON_ONCE(new_order > old_order))
> > +             return -EINVAL;
> > +
> > +     if (WARN_ON_ONCE(folio_memcg_charged(page_folio(page))))
> > +             return -EINVAL;
> > +
> > +     /*
> > +      * Shape the new compound pages while the block is frozen, which =
is
> > +      * the order __alloc_pages_noprof() itself uses: prep_new_page()
> > +      * builds the page with a zero refcount and the set_page_refcount=
ed()
> > +      * that follows is what makes it visible.
> > +      *
> > +      * Freezing stops a speculative PFN walker from resolving a compo=
und
> > +      * page that is only half built: get_page_unless_zero() fails for=
 as
> > +      * long as the layout below is being written.
> > +      *
> > +      * A failed freeze means that someone, in practice only the hwpoi=
son
> > +      * code, holds a speculative reference. That is not a bug, so ret=
urn
> > +      * -EBUSY without a warning and let the caller fall back.
> > +      */
> > +     if (!page_ref_freeze(page, 1))
> > +             return -EBUSY;
>
> There are other sources of speculative references, e.g., GUP-fast. More
> details on in [1].
>
> [1] https://lore.kernel.org/all/20261209-set_page_refcounted-v1-1-9608eeb=
c4f7d@kernel.org/

Right, thanks for the pointer.

>
> > +
> > +     if (new_order < old_order) {
> > +             split_page_owner(page, old_order, new_order);
> > +             pgalloc_tag_split(page_folio(page), old_order, new_order)=
;
> > +     }
>
> pfmemalloc bit in page->lru.next is not adjusted. It seems that the next
> patch is trying to fix it.
>
> > +
> > +     /* Subpages of a non-compound block are already order-0 pages. */
> > +     if (!new_order)
> > +             return 0;
> > +
> > +     for (i =3D 0; i < nr; i +=3D step)
> > +             prep_compound_page(page + i, new_order);
> > +
> > +     return 0;
> > +}
> > +
> >  int __isolate_free_page(struct page *page, unsigned int order)
> >  {
> >       struct zone *zone =3D page_zone(page);
>
> Can you explain why not just allocate 2MB compound pages and manage sub
> ranges in net layer? It seems that struct net_iov is supposed to be used
> to achieve what you want to do. Is that true?

net_iov in the network layer is used to represent memory that the
kernel must not read and an skb carrying a net_iov is marked
unreadable. My series looks to hand regular pages to the kernel
network stack so it can read and manipulate them to hold and process
data received from the NIC.

The subregions of the hugepage must be individual pages themselves as
that is the API that page_pool exposes to the driver and the network
stack - which takes individual references on the buffers carved from
the 2MB page. Allocating it as a single 2MB compound page would land
each reference only on the head page.

>
> As a short term solution, the 2MB page should be allocated as frozen,
> then be split into smaller compound ones. But that is just a better
> hack.

Allocating the 2MB as frozen makes sense to me, I guess the result
would be to instead add a helper that allocates a frozen 2MB page, and
splits it as needed before unfreezing and handing out the subpages? I
can update accordingly in the next iteration.

>
> --
> Best Regards,
> Yan, Zi
>

