Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37A1C606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJyP931W
Received: by kanga.kvack.org (Postfix)
	id 5A6AA6B05C8; Tue, 15 Dec 2026 15:56:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5591A6B05C9; Tue, 15 Dec 2026 15:56:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 449F36B05CA; Tue, 15 Dec 2026 15:56:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1864D6B05C8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:56:26 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 93CB5120825
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:56:25 +0000 (UTC)
X-FDA: 85547425530.19.1E8171E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id A3017180012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:56:23 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TJyP931W;
	spf=pass (imf24.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797368183;
	b=5CVKiiMrmWXZasike9M2ILEURK+8YMV5NBpuUHQ5IngYgR3wnwa8hWoTjHocBgjD+ppcB9
	e0TGm87FkW5e2Y7f7HgItlBkCCgnBLCN+YUVd19Q+iTeCUZXgOKRbgGSUo0InbAK39Gkb3
	3KBQheR+BjlQrvvhV+RTYVHR8n/v8oM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797368183;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CdtVB8R30OIojJwUurO8E+Jw/XrNBVuj895CoP8qO4Q=;
	b=h+lZZZEDu648HgwEe8ITQicbZM9T2/u0rkKyahZHHFihAkDa75OC8s3mwVlv/WRr9wTKZJ
	jCKe8SPGRfqF2SDud1UVmDUZhCx7xGVHTRvEG5wpWWdZf80xD7AukHu0D5X8gozMJi1Nnh
	jTcO6PvogLwIi4RsqsrI/6rWeenQlUI=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TJyP931W;
	spf=pass (imf24.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D072F45718
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:56:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2C001F0157A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368182;
	bh=CdtVB8R30OIojJwUurO8E+Jw/XrNBVuj895CoP8qO4Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TJyP931WsDH1UmZc6vTOpPX7XuR6CMXx4UPxxrIb+btp9LEArNUJMDwmNx54TKC8R
	 0OtpDts7tsr0kpFhbHdJd2GaEc7DWnfQ8X2Gd1MSaJXJNWyjj6FVSIlK7sFDe1MxH3
	 VYoUe1VF+zUkW0TtdDpO/I/qboIGa9SdbvtnRyIIu9txfxkOVRDKrRuJyzvJCXIC+p
	 hd/2KjcOqOl8v+VzMY61GtSekN+z5ZCV5x72dCmMKex4/5x7lJfqhJgV4bwBj8tA2Q
	 AuvAWS9O07RoTINWEcTuQTxFwy1gzQQ9I58IerwMAXaTyUkWZWwemHvuLcHrSTgcEw
	 8M4rJB4xW+uxw==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c527383d51eso211501266b.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:56:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHZKHpMraix8NcFCvyq0OZeXnY0POlszLTKTEVcC1kUWEEBsg5nZGgCd3s4nxHlwMUblrCgW5ee5w==@kvack.org
X-Gm-Message-State: AB4q+uFuYGg393GDSdOOIVecwAj2xautM0Gt5LrmLC2GiGlWNlClpYvz
	Sla3mU4fJAoK+kMydDtnqiDaJa1rsbOFyZwTCTNSWeM2f7YZuEM0zV9oa6OsNmKsE25prKhgbVw
	QmVzH4QkxRApp5Gx2WgwuGBCWGc+fnvk=
X-Received: by 2002:a17:907:3f09:b0:c52:7255:54b5 with SMTP id
 a640c23a62f3a-c56752d731bmr2221566b.9.1797368181519; Tue, 15 Dec 2026
 12:56:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
 <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com> <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
In-Reply-To: <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 15 Dec 2026 12:56:09 -0800
X-Gmail-Original-Message-ID: <CAO9r8zP_ukoRgA0tjAxq3zW7+wOMyHL0Lz=zjXvbGroj3oSWWQ@mail.gmail.com>
X-Gm-Features: Aa3M54qCWFH6qmD0HpEgs33VIUVarsZA-LPbw6SRht6kMQVwwTGr85lm_4sIcVo
Message-ID: <CAO9r8zP_ukoRgA0tjAxq3zW7+wOMyHL0Lz=zjXvbGroj3oSWWQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
To: Barry Song <baohua@kernel.org>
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
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A3017180012
X-Rspam-User:
X-Stat-Signature: cn8khpd3xa7em1dh9n7n3b5kjc3b1boy
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797368183-455028
X-HE-Meta: U2FsdGVkX19pajUeHqse/zeSizZLQWKAOx007N3yPReKAjdk4pMDrzLkztkgKfrZwBhrgmReDb11Axp0RgKF9nqsJAO2WxfIGTnvIZylnCp1/u29TxDdDZAz786jzEoOe9N6ca1qheOuVI7bXQFF6VCHYT+1qWSFwdoGSjrzVHpCVe5XnCU2Q5+wkuCdhZ7lcWaG+Ab3vzgWu90So9JKU3i3vSI7xcaGrTW7vjV7CWQeADStb+PNB9kxtdiEjg347Yl18pwfvFJv+S9YRqxY0l5RiEfMQEdxF8xTLIxTD00wxPTluQSiFS4eiUvLGSOE5x6b4xp6L6xztMdkmvZxrEe3OXoLqKykOKunpXSJVx2ChUGVpboxoWVVkOuTzZYpnyd//XUDkV42Yit470FZbLa/DY6vtODi2iBSesC2p3COMH1MlE7jL6Yn2/mIoxBcowXW7CMEZEfw+/9tN82d3Cx285YA0QBfWmZrrzqeoaGYMpUZ8vIsjglL0sYOlDsGS8/D07P0QIh2YgW0ZLmuvPPlRfXDUZz1WtCQSd8DGIjFmnrHldZf4kjwMWBk2yepd/rEqeumnZwGHyHTPrwUHZ9hBn9lgWh11c7oaUz+baSqY2ODkhXT+tcOve4Q7ArX7qdSXM3PqBaSnbvyaOvaWgxMxld9HS3WPxWOgmtsdQjLELoaQL0ZA2aHDK7FopJDfcWoGF8WdpeP3shyJKKQtJzabfXGmgCvyg56DSLAge0TwxAvi0c4fO4P8rYyP2TTcwf8aPOnxsYf8hw8JloPvOb/NlDX9xHT80vEYkLMBxN/KakABzbBiLXs78P0NwWv73bDmjp65WpaQridEJM7/lYb3INB6c/b26n5R1pjhjWwqA+yPjDTZeAOTQajBsHl+4lWqtdmXy1Rs9NO1Jfq3Fi7QBolYQjbgRBkjgWqHMPkHgX9Vud6W4bUDMJ6/lhdAOyxXKgMGlQ9V5xHC1I
 wGk/5yWA
 2gOLE40l8m4eOnoLWUAgMsbmf3y7/New+JrgfYI9HmvqpKYgvGD0XisEt+GlXh1BkExzG4rXaAML/qkf/bCW1nljtvQWNjB7poW6B2pCJ+JHCS2tR4RgfTjL6/fdKSgIKpMwTAZsG4VIkyDtQymR+u8gXqCU4kTG+aeEnqlokEsm+3S2CBWBXfkhucTGQGCz0rGQRGgbEG/xlt6NX991xoJxWnctKjivPSUVeeDZky9AcB7vO7Daruaz/B0qoELlN8zBhS+r1XBRDTHqqt/CQy4FuoaLTAnrS3sXpnQBhnMpOLWT8je0EVLAzRhOmypxsloa4dgDwWBOyaTlY+RPGAeU3Xvn9cCl9D2H1lQXNbL17QbT45TzFqppyw+WQ+OAN8CCHfW6ircwb1HITXMSK9uCk10ZLll7fIRJdCZuRV5/4X0k61krnO7bvWE1w5ggqHcwF0NAKOLzzlmaoskr0wVeGo5wf1aOqc/3+V1T43UaGpQiLxdF1PwaYXlbiiINKpxu5qDJwPT2nqBZh5qN/S/gHEzPrj6ldb7buraCb1ya8w27TZpLLIfYFCgeinEdhHTybSx1EYXq4tYw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:51=E2=80=AFPM Barry Song <baohua@kernel.org> wro=
te:
>
> On Fri, Dec 11, 2026 at 11:55=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> w=
rote:
> >
> > On Thu, Dec 10, 2026 at 11:21=E2=80=AFPM Hongfeng Chen
> > <chenhongfeng0212@gmail.com> wrote:
> > >
> > > From: Hongfeng Chen <hongfengchen@xiaomi.com>
> > >
> > > Freeing swap entries is expensive when unmapping a VMA that holds man=
y of
> > > them. swap_range_free() already has the freed slots as one contiguous
> > > range, but it notifies zram one slot at a time, and zram calls zs_fre=
e()
> > > for each slot. Every zs_free() takes the class lock, frees an emptied
> > > zspage on its own, and updates pool->pages_allocated, and zram update=
s
> > > its statistics per slot as well.
> > >
> > > This series frees a range of slots together, so the unmapping path do=
es
> > > less work.
> > >
> > > Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
> > > handles in one call, frees the emptied zspages after the last class
> > > lock is dropped, and updates pool->pages_allocated once.
> >
> > Hi Hongfeng, I have an RFC series that optimizes zswap invalidations
> > that I am getting ready to send out. It does a few optimizations (also
> > batching) on the zswap side, followed by something very similar to
> > zs_free_batch() on the zsmalloc side. I also try to batch class lock
> > holding on top. I was hoping to send it out earlier this week, but
> > life happens, I will try to send it out today or early next week.
> >
> > I think our series can be combined. Your patches 2-4 (and any
> > remaining part of 1) on top of my series would basically give you the
> > zsmalloc batching as well class lock batching.
> >
> > If you're interested, I can send the RFC and we can go from there,
> > either land them on top of one another or combine into one large
> > series. WDYT?
>
>
> Having reviewed both patchsets, I think the following three patches
> should go in first:
>
>   [RFC PATCH 01/10] mm: zswap: support basic batched entry freeing
>   [RFC PATCH 02/10] mm: zswap: batch entry freeing on invalidation
>   [RFC PATCH 03/10] mm: zswap: batch LRU deletion when freeing entries
>
> Then, the remaining patches in Yosry's series:
>
>   [RFC PATCH 04/10] mm: zsmalloc: avoid nesting class->lock under pool->l=
ock
>   [RFC PATCH 05/10] mm: zsmalloc: unify size class lookup helpers
>   [RFC PATCH 06/10] mm: zsmalloc: factor out locked object resolution hel=
per
>   [RFC PATCH 07/10] mm: zsmalloc: factor out locked object freeing helper
>   [RFC PATCH 08/10] mm: zsmalloc: support batched object freeing
>   [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
>   [RFC PATCH 10/10] mm: zswap: batch zsmalloc frees when freeing entries
>
> and Hongfeng's series:
>
>   [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
>   [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to
> swap_slot_free_notify()
>   [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
>   [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()
>
> could be combined into a single series.
>
> I noticed quite a bit of overlap between Yosry's patch 8/10
> ("mm: zsmalloc: support batched object freeing") and Hongfeng's
> patch 1/4 ("mm/zsmalloc: add zs_free_batch()").
>
> I think Hongfeng could use Yosry's implementation, perhaps with
> a Co-developed-by tag for Hongfeng if appropriate.
>
> Hongfeng's patch also includes a prefetch optimization. If it
> does provide a measurable benefit, it should be a separate patch
> with its own performance data.
>
> As for Yosry's patch 9/10 ("mm: zsmalloc: batch size class locking
> when freeing"), I think we still need more data from real-world
> workloads. We could collect some data on Android to help decide
> whether to keep this optimization in the series or drop it.
>
> Does this approach make sense to both of you, Yosry and Hongfeng?

I am fine with whatever. I can resend the first 3 patches separately,
and Hongfeng can take over the rest of my series if he is okay with
it, and update tags/authorship as appropriate.

I imagine patch 1 in Hongfeng's series can be dropped and any missing
parts added separately, I share your concern about the prefetch
optimization. I also think Hongfen will be able to get better
measurements about whether class->lock batching makes sense or not.

