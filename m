Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E644606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGBst4c7
Received: by kanga.kvack.org (Postfix)
	id 3E7086B00EF; Thu,  3 Dec 2026 12:00:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3BDD76B05B6; Thu,  3 Dec 2026 12:00:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2ADA76B05B8; Thu,  3 Dec 2026 12:00:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F3DD16B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:00:18 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8A58D4079D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:00:18 +0000 (UTC)
X-FDA: 85503284916.10.A21323D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 60DB9C0020
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:00:16 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cGBst4c7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796317216;
	b=nmQIAM+TFIgQTpwch2yOIjqy7eU0BigkHjVxdr0Nbjt2LJxM0e6/utslh8AWcmDtpILh9a
	qknY1T/tzisIfenKaVPFQE5N64VjqncQBUBEQ+hCjRU23dqF5gUzjj0nz5oQwQ6l/WsL7P
	RrsFg/K7xzi4aBB7csPT4PVbMtl+KkY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qcaCo6hdDC++tSavh7DnXkHXCfld0KMuPssZwuCbmxc=;
	b=KE09NcRhN6L2qoc9idLvqB0hVRkM8FwAG+EymzHwiH/pazAaxdA6dyix5AR4zlPPHk2DNj
	zeh0Knqx9qLPefBSly4q9JV80tDS7mCQvDw3i/tmdAv5ClaQfsfZkOOzTKYpO6numYh9OD
	+UZAQGVw7X6bbPT6lFqSP0WFKmXzOZQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cGBst4c7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C809545B17
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:00:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83A411F00931
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317214;
	bh=qcaCo6hdDC++tSavh7DnXkHXCfld0KMuPssZwuCbmxc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cGBst4c72xnDh+pA4I4038Iqe2GPzv2G3IMuGUD4i2j5X5xgfmJvT+VJXVjko6pOA
	 nEcQ3Sgy8MQgcSD/1P3W5fiwUpeD6KntmGezJQqgqSIrnkXSt0Fw7YltMmaxB7oYAI
	 Cus8MfrGt6MB6P8WLmrHZcQT+SHPAs+LaIDwSI+BLuPK1Teo1F5DeRAF0mGyzRWQnX
	 6xV3MbmTP+bmzolv5H9jKLrW90e4NQHNZNFPWliIukHRminfhIqtuf6TzpTFJIvBW2
	 0PoI4CxI0tOkj2smGu6mbiOBO6GN1JHV2vhnqaXr/oITLXCouV7UJfTHJ+Pg9+lGoH
	 To9FdRx0OOxLA==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d28f75d62so16662366b.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 09:00:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHP7scKsTSpdDyJuOeV1M1Yh9QbiuJ77A9texW7tB3wTUzWYcnVQ2hAVjLJ5owL9Pw5wAraUgZCzQ==@kvack.org
X-Gm-Message-State: APuU4Z+8Vt445efLamYgXjcTl8Lc454h8iTogsODmIsYl62p2AlLAxqN
	DEpWvdDwymJ7659MBvnSxpqIW15Xg2FiiUPKdyg/AZlE5fVnnWPfPvVlVEqyWGT1Zx/xZx7rL39
	zmitiEljRmABo6mpl9IKzYiAMENM7U/U=
X-Received: by 2002:a17:906:694f:b0:c50:ff1c:22be with SMTP id
 a640c23a62f3a-c513aace676mr2717568666b.16.1796317213395; Thu, 03 Dec 2026
 09:00:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
 <CAO9r8zOPN4-yxxKKcqB6ArFtS=LRbKfTfZMWv87jKA+wFHMBjA@mail.gmail.com>
 <CACePvbUcTFT0t7nTQ=-RzRQe63Ro9o=qPFwxh=RorDjBaaKRJw@mail.gmail.com>
 <CAO9r8zMAhHU5YH71y6iEo6NoZtGMc3B8sJ02ou+xug8OMM=m-g@mail.gmail.com> <CACePvbUE1FMvTd5Z8=fOqb7REso_GOUfj+wcMkHrdi4fZJQ85A@mail.gmail.com>
In-Reply-To: <CACePvbUE1FMvTd5Z8=fOqb7REso_GOUfj+wcMkHrdi4fZJQ85A@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 09:00:01 -0800
X-Gmail-Original-Message-ID: <CAO9r8zN=zqhBRZc3rTDKWqOcS202Wd=twUxrDW-mzAwk2rbXwA@mail.gmail.com>
X-Gm-Features: Aa3M54q_SLO9PnUFj0HZNSIeU0yqwsA4E1cDsqc8F6_e5Hh8WvLvN5iRkqdOOgk
Message-ID: <CAO9r8zN=zqhBRZc3rTDKWqOcS202Wd=twUxrDW-mzAwk2rbXwA@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Chris Li <chrisl@kernel.org>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: 7ufyie8ib18xfrdjd558aufzkpadkxb6
X-Rspam-User:
X-Rspamd-Queue-Id: 60DB9C0020
X-HE-Tag: 1796317216-108180
X-HE-Meta: U2FsdGVkX18Y3g/EBd2LqptpzgNlrtwKocnYSj2r+p2R2t6IZdjwDb2PZ9CMkSZh/Nodxh0l8VUMyRtzIAUBFlbBcqcPwAZ54V38aYAHWGrIe10yYHa+vV19RIR/DZnE7X1TZE5WEKj6FsIuJOOmJrEZJ/1UwCk7so+PCY0/8m6Xm+fHQa55GY+xN6IjttxAosyQLDIrH1nEB0xRW7CPxB6a+/Ynt0j7nRV90CIr4EvDHkg+l8SbSyO3sDsW/4hdFUE4bwqIr2AVANKZLSHQk4cNVEvLUXcUvVDfllQxkpOe1FuMku/OHBDf0EIkVfzZuRTmtxru3yuFgU52mvZgVE2Ib34I1vyfuoYq79QPBw24oefrSfzgGwwrTPHScw1yJBzsDVjJTcNMtv0COuAbHoY7N3EvSb/pxBMCpZtdyiZ+5+auuVndOKrgjxgO/R0sNdcQzmjCJ3dC2cgTfBq4zfD2hm6Ruld2OcWu9EfFB6+Au65ocOsXcaIZzpOqYaDjeATPqGj6XW8KINPESHAxOe5+jRyJPfRcF25aiOhkunH0uJ6IgXRzxIcw9Um1RaNPanoEGHy8GrT85B1ozu/t+doXTDSIVYQfjGDrGAagqNGY5dYsaWKKQQmAY+XgLuePcnjLdNbs/0CsG5sPEkhthw770wbYGS6ZHgg4cUzQk9wVKwuaIlErNf+5MJ/KQemOdpVmK8eO+U8TSGZXKxH1Ie52dgjCUtoxkremRQQcV1cL7HoGFisfOWVUgHzn170tD2ZuJy5HG24LjNUSHAZn5ELZTGjYLRFI6NwJvC3SQzgkECcjQ2JRjrZ7xq2TIr2cGn66UutbbFKNEGpW8esqj4wQothA8ADdVHcNMUdUfIeUDoUvsfsaH6ODipZvtYh4wig2P++PeoCLlTkL75NNTEKsKEO1hxHK1Iu16wSzKazvNVvP30eQn7AeMVZW1rDoQMFv1VHHIZHL8PRLR4p
 2Ym0V5T5
 CZLARt/tqLDSax4VOlLj01QQuTvUidWBV3UNKOc8jHndhoFt5UUAeBV5ZQ5QcqiIYy23hDP2XzNg7jAVXyNsH8lShy/YBqEjJNb5M4MVj4eYlgwRr2Ue5M7VhyGSICMLnYKxsZe7eQiZrqp8G9TZAnQUkxWCnrnOVdl3NmwXOYnyVbRENwk6K9yBrEmI4avWMqK+bc7V2td6Bz4HOnt7qlpC5KdTKwK3QmjYtWmZ+X2y3lqOODR//aUvf6G5t9EcwV7quxUzOJhi6WlpTuWu0mp53a55mTQKycv6+lSCbZUXgbm1biLIP3wuYVI9h4FybBmV6HAvpsrm3foFYMnvMRt3+9dgkPIa3PgQNAjI4f+07WL4Fba7j1UrsZyX6e9QUa6yYpOSPtX4B+eBFH26PEl/tQHf0Iv+eyZVP3PHtMVxrNz31GvY2gjbA84GzQO3ad+2Hy5OIOhLbEVEwComgpKV5afRo00HAszBJmV8cpsMMZBP+VBTL21W3t8LAF4mxW+b2NQHAa51HmF202yd9p/TXDuT8F0Dz/GKmgj5KTNTUELnKFVajdrZ1o9mhCEMyOhSt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 8:54=E2=80=AFAM Chris Li <chrisl@kernel.org> wrote:
>
> On Thu, Dec 3, 2026 at 8:23=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wro=
te:
> >
> > On Wed, Dec 2, 2026 at 5:51=E2=80=AFPM Chris Li <chrisl@kernel.org> wro=
te:
> > >
> > > On Wed, Dec 2, 2026 at 5:12=E2=80=AFPM Yosry Ahmed <yosry@kernel.org>=
 wrote:
> > > >
> > > > On Wed, Dec 2, 2026 at 10:55=E2=80=AFAM Chris Li <chrisl@kernel.org=
> wrote:
> > > > I think we still need to go through the swapcache to synchronize
> > > > incoming page faults on the writeback page, otherwise we could end =
up
> > > > with 2 copies of the page, right?
> > >
> > > The incoming page fault is still using the current swap cache part. S=
o
> > > two page faults are fine there.  The write back is using a different
> > > folio not insert into the swap cache.  However the folio being writte=
n
> > > back is not visible to the process so that is fine. The page fault
> > > data will load from the zswap entry into the swap cache.
> >
> > What happens if they race?
> >
> > - Zswap starts writeback, allocates a folio *not* in the swap cache
> > and swaps in into it. Assuming writeback won't delete the entry from
> > the xarray or free it as it does today.
> Ack.
>
> > - A page fault happens on the same page, now the page fault allocates
> > a new folio in the swap cache, and decompresses the compressed page
> > again into it.
> Ack.
>
> >
> > Now we have two copies of the page in memory at the same time.
>
> Ack.
>
> > Userspace mappings point at one and zswap writeback is swapping out
> > another. You can't have two folios pointing at the same swap slot, at
>
> The folio being written back can be considered a bounce buffer
> belonging to the block device side, it has nothing to do with the
> upper part of swap, PTE etc.
>
> > least not without a lot of special casing, or having the writeback
> > folio just written out directly to the swapfile without getting the
> > slot first. The data can also get out of sync if the mapped folio is
> > written to before the writeback folio is written out.
>
> That is the one byte refcount in the zswap entry we are discussing in
> the other email. We can use some exploration to see exactly how bad
> the change is; now, with LLMs doing most of the heavy lifting of
> validation.

I don't see how the refcount can help with having out of sync copies
of the folio in memory. Also, I don't think the complexity is
warranted here to be honest.

> > Overall, I think it opens a large can of worms if we do not go through
> > the swap cache. A lot of things can break.
>
> Think about writing the compressed data to drive case. It is the same
> set of complexity you need to deal with any way.

Writing compressed data is a different use case that may warrant
additional complexity. But I do imagine that if we do so, we still
won't have multiple competing writes to the same swap slots. We'd
probably carve out an area on disk to write compressed memory, or
multiplex them onto swap slots? Not sure, I didn't think it through.

