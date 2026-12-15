Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1AF0606A332
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSfDYqAV
Received: by kanga.kvack.org (Postfix)
	id 06CD96B00EF; Tue, 15 Dec 2026 15:51:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01E116B05B1; Tue, 15 Dec 2026 15:51:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4ECC6B05B2; Tue, 15 Dec 2026 15:51:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B29086B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:51:39 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3253D12037E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:51:39 +0000 (UTC)
X-FDA: 85547413518.25.DA84B14
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 3863980005
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:51:37 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CSfDYqAV;
	spf=pass (imf30.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797367897;
	b=1XW3zgl6GylLj1JiTQz4DPwcGlJ/5qUKvpEqrB09Mk0CD58ddYs+DCJF2lGzRls1PgbTwP
	KWv5D1f90EcfiOrSeOKGrEJbJgZssFcDv11hKPCYaF/CwNcu0JKZ6E0QonnrOLZgkDWvE+
	0fwLmABI4ukV2a2cMV19VIK6Og3NWO8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797367897;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xLTIgi6xAl7/a8CPPl6ocso8UItui6sFTu/DhHXXSgM=;
	b=70fprzH7Y49UlVaVjK9BfHc/srSdLQ8VOq6h6VL+3K5MEsYgumms8RuzRMC4eSQ1JadUSm
	aIRBh/Mj7sViVjH0JlGmIdtNA8tm1za3B0u7z8oHEGGEcBKfqg9mEwg6chIr3d1eWAGV39
	IHu9Z33yarTsjIfvqEtwqIm3ACIRSH0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CSfDYqAV;
	spf=pass (imf30.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 669A744E24
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:51:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A41E1F01566
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367896;
	bh=xLTIgi6xAl7/a8CPPl6ocso8UItui6sFTu/DhHXXSgM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CSfDYqAVkY0UzUu8DQ/ZMN9UvG2A4Ev2IOo+QV4ZFbcVlAE/eDSsSDcUZHTFQvzgH
	 f51PCc/5CSyeHnDin78bAsQsmI5TOHnaoY+UMIi3ma+A7nfGkhE9NX1OmaOSiqW53O
	 XiJST4BwcgbshiVJqFS86ijgxeoqZw31dGWfAwwLylJ9uVo1ipAyx7xAhogkRECr+t
	 aMedhVJ0IVNORW9vpiHkAVXjsAKn+kNmfnWoQp/VElEd086kDq/nTvFYgUOl5Hb7bT
	 8jVNkjgG6/Or256ljEYmRwA4pcWKGVWf2mTsVsAYCSH6wSwEyve5UGSW5QxiQNiBvl
	 +Mgc75zEWLRVg==
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7db23484485so359458137.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:51:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGRnpHrPFLP/DnYbNiuMBzyo/q5oKlPjZFFNQs+hVNDZ43W3DS5v+CIn8UTUvAmsRtYuxV69AIcZQ==@kvack.org
X-Gm-Message-State: AB4q+uE2rrSNaW5VDk7kICdieXiR+coGhd90ayr3xbfR24mQDBDiJnBD
	38GiNgEvKkPzO5pXUYEu9wm7Tafdo8hu0WPBO5Q/oekoxsAYBXPuDSj488U/iJD3nM4Td01R/Ix
	dcsfMPQ/KENpzLu5D12p9ntvXRPuyJxI=
X-Received: by 2002:a05:6102:2b98:b0:7db:1fa8:e374 with SMTP id
 ada2fe7eead31-7dbcfbad19emr551422137.0.1797367895645; Tue, 15 Dec 2026
 12:51:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
In-Reply-To: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 16 Dec 2026 04:51:24 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
X-Gm-Features: Aa3M54rLjMhxvthqJcJiCpAtA29qwfTu24Kd3SATFl_HGwiDmJUpmBpgL4tQzNc
Message-ID: <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
To: Yosry Ahmed <yosry@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Jens Axboe <axboe@kernel.dk>, 
	Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Wenchao Hao <haowenchao@xiaomi.com>, 
	Wenchao Hao <haowenchao22@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 3863980005
X-Rspamd-Server: rspam03
X-Stat-Signature: a4y8acosj9kjugr6z547dzc1w3pms9ib
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797367897-557752
X-HE-Meta: U2FsdGVkX1+qt8PwLjp2nueWBkCKFStqzv3osw8WTkmOXfyrK3NwwhGd12LT3zmSYoD7SI/dCFnGTc+FY58eSdsKCe2I5fgPn3pu01t4TwjSpKMJll3sV6Ssv2NOVMItTmsqN9Kbufa98sO+ratTjtfyiJ7AW8vdSX/MRNQZELOtoBjp5e/IudTYdcMRmhH3DDxPmpnjbTkFTB9GHc+27bAxep3lX/V+PY/tfMckz1I8DDYMhowceKoK2OgXga4Dt+Ue84VAzrIL9TLFDfumq/hz1dggrUapGmmr/xaz/cc6W2IuHD3NwPQshf1hovDQr3wzm07tDMe+if5BDFBA4sFetp4OP24u/UafmJl3g7IzqZqG8dCcdV8sDAhkaO46MDiJma+WYJsPS5l5uUtUbCJbM4oWoHul5I6opluaIKTmniUG9n0okRjWFgM+n8r8kQNmjXSXZ/bmPVvB9LLiVyf66s2Sr9fIWDBcKAjzvfV2vhN3JTlWxk8oMXDf/1l3SpwNfqprdDn3p2QmA1pgmzPXYTRtPz2ilu/a6fJMxjqNdmmYp5MfOYEIH5gqnbYIGkvt19/zFw+8OoaZQG0iKtjPovzDr2YaUW31ZSS6giSPkRUWjamcQ0F5OPbqR50kSRO6yYINToa4zhf5uQ2IVuCSU9atFJhplmgDBVdXYLpU7682TLIEP401qEp5rzpeXXpn8pmvZYs2+sKV8k5A6RSmv0dqJqG8+Cx7UHrNpAjXM37FavweCRGH4tqf5oUHE8J0j9Gsspy1f/56i84ZwrOz7JM8ZQG57WHa1S5K23C6dRiHlfsxnjmufYTiBd5jsZWsU40JLeQUJCnu9z00WegJOLhmvwzNr16RKMeswKtQ9cso2ztW1ZuCBtWzRIx9cN43pvCm5Oqq1xo6kFXcOSLkKAxPS8KVGlB1BNQGOH9nEgaaXBo5Skz7c34fDEGV9ykKJ0/dBUd+yBxUB8C
 Z5OUmKHA
 pnbyKobCIXyleKo14jxUEfN+9iNKilluY+YV8clSkWum72ORzzDEZYQAlhTCk9L8hGktLZRQzjiAZB81Sb1mivBfbHN6LZ73N6C9Ch2RM7N1BKZY2Q8FsdiCpbNRYDZgIVCPtTaUoJitI29TuLuzzLfVoyXk/OsDZbzy/IMHh4W7SLKNdPCAsYyKi9duF176c1z7X5/wG+xyJV3AF+vVRqcV+KcCl7KaWa4e/rTpqnY/VLO4/GmkJ3YibuaxYMLEpPG98flKPvG4dFq53DcBqTLTwVx81Vi2zheT/usahicW6yRLRpXUy98ehQGWtFi4ojgZpPbmKwdUScOT4a3QN+blTBxIQdahOQHBga5li5rsbsx5p/1WmBX+f57t+FDLX1BIvJDKQggGN7LtW5akhnTeZomyx0o/sgl0WUywjXXwwg8xtRjgp/pTL0eHcpTYjkF8nOrohEDPFrliLDMfeZeuVuZc4UiUZLxtaaUdLezniBDP8pu+07RGgzkNdyovOlVtMk8sv1MYY3qqUDwA9LsaKEcntCC2Dqw7Bf6+fjeWo8y3pZmPVMjUAAmmAg1i0s9rXLvWvm009hy0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:55=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> On Thu, Dec 10, 2026 at 11:21=E2=80=AFPM Hongfeng Chen
> <chenhongfeng0212@gmail.com> wrote:
> >
> > From: Hongfeng Chen <hongfengchen@xiaomi.com>
> >
> > Freeing swap entries is expensive when unmapping a VMA that holds many =
of
> > them. swap_range_free() already has the freed slots as one contiguous
> > range, but it notifies zram one slot at a time, and zram calls zs_free(=
)
> > for each slot. Every zs_free() takes the class lock, frees an emptied
> > zspage on its own, and updates pool->pages_allocated, and zram updates
> > its statistics per slot as well.
> >
> > This series frees a range of slots together, so the unmapping path does
> > less work.
> >
> > Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
> > handles in one call, frees the emptied zspages after the last class
> > lock is dropped, and updates pool->pages_allocated once.
>
> Hi Hongfeng, I have an RFC series that optimizes zswap invalidations
> that I am getting ready to send out. It does a few optimizations (also
> batching) on the zswap side, followed by something very similar to
> zs_free_batch() on the zsmalloc side. I also try to batch class lock
> holding on top. I was hoping to send it out earlier this week, but
> life happens, I will try to send it out today or early next week.
>
> I think our series can be combined. Your patches 2-4 (and any
> remaining part of 1) on top of my series would basically give you the
> zsmalloc batching as well class lock batching.
>
> If you're interested, I can send the RFC and we can go from there,
> either land them on top of one another or combine into one large
> series. WDYT?


Having reviewed both patchsets, I think the following three patches
should go in first:

  [RFC PATCH 01/10] mm: zswap: support basic batched entry freeing
  [RFC PATCH 02/10] mm: zswap: batch entry freeing on invalidation
  [RFC PATCH 03/10] mm: zswap: batch LRU deletion when freeing entries

Then, the remaining patches in Yosry's series:

  [RFC PATCH 04/10] mm: zsmalloc: avoid nesting class->lock under pool->loc=
k
  [RFC PATCH 05/10] mm: zsmalloc: unify size class lookup helpers
  [RFC PATCH 06/10] mm: zsmalloc: factor out locked object resolution helpe=
r
  [RFC PATCH 07/10] mm: zsmalloc: factor out locked object freeing helper
  [RFC PATCH 08/10] mm: zsmalloc: support batched object freeing
  [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
  [RFC PATCH 10/10] mm: zswap: batch zsmalloc frees when freeing entries

and Hongfeng's series:

  [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
  [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to
swap_slot_free_notify()
  [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
  [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()

could be combined into a single series.

I noticed quite a bit of overlap between Yosry's patch 8/10
("mm: zsmalloc: support batched object freeing") and Hongfeng's
patch 1/4 ("mm/zsmalloc: add zs_free_batch()").

I think Hongfeng could use Yosry's implementation, perhaps with
a Co-developed-by tag for Hongfeng if appropriate.

Hongfeng's patch also includes a prefetch optimization. If it
does provide a measurable benefit, it should be a separate patch
with its own performance data.

As for Yosry's patch 9/10 ("mm: zsmalloc: batch size class locking
when freeing"), I think we still need more data from real-world
workloads. We could collect some data on Android to help decide
whether to keep this optimization in the series or drop it.

Does this approach make sense to both of you, Yosry and Hongfeng?

Thanks,
Barry

