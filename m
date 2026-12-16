Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0E62606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFwiz3Dy
Received: by kanga.kvack.org (Postfix)
	id 831906B05B2; Wed, 16 Dec 2026 11:46:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E1FD6B05B4; Wed, 16 Dec 2026 11:46:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F8496B05B6; Wed, 16 Dec 2026 11:46:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0D60D6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:46:45 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A38AD1C233C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:46:44 +0000 (UTC)
X-FDA: 85550425128.21.F5937B5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id BEF1C140012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:46:42 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DFwiz3Dy;
	spf=pass (imf26.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797439602;
	b=LSnqLqD16RiOBzH/9JsCe1jFJOLkovXbGu4frz3rfsEvaYFT+gCtxwVCMUS7TgldEDznEs
	j2J+oo7GDtm7Qu4ULhHk6KNNH2ppGt7d5d+F56ddlSD4kI+zASVMBFQfyRQII8DqLlD3gT
	ulmwbSBDReNosZyYuPHlovyYITN6XBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797439602;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N9lgHjcYJ6BPE5j531BNj4LaVkrwgT0pPgoHKaQGbFk=;
	b=D0Lc8tRYzfko6VhF1ijggMOl1e2RCZCQYtzxnvCGAZsvL2LTrb67L5KeWW6mRtSg6fcn6+
	cP2IOJKLoHHkbwU9Yh7/wEwevgMz7YbjJQcIIPdoyd4ZdsS0Y+2ZTiFk8HqZ4WpJcJiRxn
	6ecou9OU1d02aDpzyYjGxQGaWR5qzrM=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DFwiz3Dy;
	spf=pass (imf26.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5027162C83
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:46:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 005D11F0156E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439601;
	bh=N9lgHjcYJ6BPE5j531BNj4LaVkrwgT0pPgoHKaQGbFk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DFwiz3DyxeWMDbD4xZD4gSstRAqh1OB0H7K9OoksRu4P9HyMpQzYh2eZGSq+ttanw
	 jwOmwvljj+kTwv/Rq1cENONMG7/A9ejhNw/sfi6M/VDJk+h8oohIF+psTNtIiz+LR4
	 QaAkvSkKCwBDNQvJ+SieIJBd0hlUqjVwQo1DdZ+3QhFl4OOleZwtAf3lbmgE253WbE
	 O6+kLOcGUAwwVzfSIhCy4dk5lNH8Hxjb5ac5QwdznUqU2WN7vg7cSpHfPMZmQehtrF
	 CLT+prgloj39KS5MNx5u85i04Qh6r0eJWfZ6ijVSBBC7s4g/3NNA7WCJwJWVaSDUpy
	 fAyqNMu4jMjMw==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55ceef2408so321907366b.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:46:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHODuKMVD1o1k54FOSZ+ky3gwXyx4myFDpbmhJ6Fw898B52rDEJ/KAQ7foeJ4OsFQtrMK55GJqMsw==@kvack.org
X-Gm-Message-State: AB4q+uEkhDXd7aRHdPOLQblwPjUwrUEZIin3TV1Nf1CEIueOxgnpQ3th
	4o6QpezhSWDbh6M/mRmQz4PPpddkYEphj1feJ8x7i19aehEpH8nXBJsuDk4Oe7nU2uVULnEk4HB
	8+I4KShhJwefTIjBIsG8MmIvJ8M23ExU=
X-Received: by 2002:a17:907:7284:b0:c40:5ee3:8698 with SMTP id
 a640c23a62f3a-c5675154ac3mr233746066b.31.1797439599941; Wed, 16 Dec 2026
 08:46:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
 <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
 <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com> <20261216043617.1294972-1-chenhongfeng0212@gmail.com>
In-Reply-To: <20261216043617.1294972-1-chenhongfeng0212@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 08:46:25 -0800
X-Gmail-Original-Message-ID: <CAO9r8zN1EGuhX0ZemqXr1dZsZM-RMizgnJUJoQ_n_ZRfCpADkw@mail.gmail.com>
X-Gm-Features: Aa3M54oh0kvsrce6jYMLuoaq9Epvz06KlShWxEI3_bEFqjUnieqUpU1ENaG1-WM
Message-ID: <CAO9r8zN1EGuhX0ZemqXr1dZsZM-RMizgnJUJoQ_n_ZRfCpADkw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Barry Song <baohua@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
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
X-Rspamd-Queue-Id: BEF1C140012
X-Rspam-User:
X-Stat-Signature: 7xz3hshb3utdz3cd4ertcdmik1ynff5c
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797439602-810565
X-HE-Meta: U2FsdGVkX194JhY+N/9DeJwUIGPlACD6R2BdAasXDUcUQMhFsJewbTV2Bv1+n0fS0tdeUu9PjhbncqIqrk7rX36idcP03wjWroHMugOVGNdSmGmPu69bF+IeLHS7kTP+xsS1VNa4wF0IQxOhrHD6LhyyKWlpvewFHBUuSACidKFc2PPeYOHjs5llyoEAGL/YAXhpaP1/A7tRH0IoN+3Gulj6VrBM7Wy61ajfLba4IRIc7qgwD9VTBRoQA1adesiLrFACuWmdvke0UD+5g9u4OixFjsmnKBcesxodw6qxBVJLnMpwUng0G4tTzpuo0wYxR7EOeKS58gi83rAcSXrA01H3RjyXLzHEFIy7pnd8Rabp5WDtXdeBqcHcNrbO3J/oiba29mt4n38odHYZSS2h0Og87kdBzYqZoMZiiKSouxHdjzaMx87jNHHTnCqtxnZrZ+VX7xM1jOYcmlwsg/q7o24sF8KVdvYE6pNRt93+Lfu0Y455kksGit0zlQy4lMY756IHXXrEi1ioKbYgupTBK1OxhRk+cgrPkES9uo8NENA7p76sIalo6eJGDGdaYviMOGuaAX+H4s0D06ktG/iLbvVpYsc1JHBGP3oTQ9we9n9Ns+c6pDFtg+iXECyStJhxGhjudn3SIzv977NPqHvU4O8boYL6ynZf9GDRxPvDy9jlSUmeZ60B0AqL4BUpagrp13ZUkYKIKpSTOYGWoXzrZiWIB+FcK8lIy1pOJo2sAvypIEgmUi87G1dP48dxXRPVpnZKhs1JdrwBWkpD42F+dao+DE/+PqW5UxCJvpqlVx9qVfSGB0FTNQg+JuUlcKMk7E/1j3y7wOnJ1oapm0ArxDsl2/1KcGjlHf+UT+DWVpwy6y7ZPXkgyLy/CeEi0noYhhuie6DouBy4EWSLwX1Dsr1s5bxV02mWKin+7k19RgFnsVnrvhlTiq/8MDfpbN4/BDdEQ+88PKudAmyJjPZ
 P4R1MX2G
 i4xSy5marG23GRSBh3o+Zc7bfkd5g6XgXXZBFQw5+Q9A6Ss5o1i3mE4vOW1o/0kmpxenGGK1Vy6l3PW1/itM8MtyyEdgeSEDtFB+02sm+K0xbJzLm0r5PFJAGnVnDgsQMvUuWlmT17bh4SAF9/JXLZB7zeG0ds98BIm3gIlVJemPQwCPsSEg/Mh6sDblXLfkUh3aRLeKnf68n1beH26Zjpo9KuSMtZyl9EJamvdd7fM35wvuMPG/8CF3amK9TyDvfGQMfbQNPS3OL2dObEcYq2uHI8j7GrQf6c+87NNn+VlFaLSaYZcGzhfidq0nlTsxDDiKCREoODKoAxPV66rCSjx+bwya73kk2OoXeYYTMkqIH9eKEc5H62YXU3T+Tmst7vlsTxnMEy/SpGjEvn9ck6lqsJGPW9WjlZ0v+1LKhHazOySRF4wp9mQ+YfZVSBNpSzP0j8GMRYvZhvufhsKTN7s9pY5g75s3CbpHb5uzwuIPt1/4fQ9E/+vkIDRNURzOOsNskV1iTrk2lfuc71E0j6g6iGgXRtZh6ed5fIJpILF+Frhc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 8:36=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> On Wed, Dec 16, 2026 at 4:51 AM Barry Song <baohua@kernel.org> wrote:
> >
> > Having reviewed both patchsets, I think the following three patches
> > should go in first:
> >
> >   [RFC PATCH 01/10] mm: zswap: support basic batched entry freeing
> >   [RFC PATCH 02/10] mm: zswap: batch entry freeing on invalidation
> >   [RFC PATCH 03/10] mm: zswap: batch LRU deletion when freeing entries
> >
> > Then, the remaining patches in Yosry's series:
> >
> >   [RFC PATCH 04/10] mm: zsmalloc: avoid nesting class->lock under pool-=
>lock
> >   [RFC PATCH 05/10] mm: zsmalloc: unify size class lookup helpers
> >   [RFC PATCH 06/10] mm: zsmalloc: factor out locked object resolution h=
elper
> >   [RFC PATCH 07/10] mm: zsmalloc: factor out locked object freeing help=
er
> >   [RFC PATCH 08/10] mm: zsmalloc: support batched object freeing
> >   [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
> >   [RFC PATCH 10/10] mm: zswap: batch zsmalloc frees when freeing entrie=
s
> >
> > and Hongfeng's series:
> >
> >   [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
> >   [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to
> > swap_slot_free_notify()
> >   [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
> >   [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()
> >
> > could be combined into a single series.
>
> Hi Barry, Yosry,
>
> I appreciate that. This plan works for me.
>
> I will combine the rest of Yosry's series with mine into one series, on
> top of the three zswap patches once Yosry resends them. Yosry's patches
> keep his authorship.

I don't think you need to block on those patches, the only conflict
will be in patch 10, and it should be easy to sort it out or drop it
until the zsmalloc changes land. I will probably wait for the new year
before I resend the first 3 patches.

>
> > I noticed quite a bit of overlap between Yosry's patch 8/10
> > ("mm: zsmalloc: support batched object freeing") and Hongfeng's
> > patch 1/4 ("mm/zsmalloc: add zs_free_batch()").
> >
> > I think Hongfeng could use Yosry's implementation, perhaps with
> > a Co-developed-by tag for Hongfeng if appropriate.
>
> Agreed. I will use Yosry's implementation for the overlapping part, and
> move the prefetch into a separate patch with its own data.
>
> > As for Yosry's patch 9/10 ("mm: zsmalloc: batch size class locking
> > when freeing"), I think we still need more data from real-world
> > workloads. We could collect some data on Android to help decide
> > whether to keep this optimization in the series or drop it.
>
> I will collect data on Android phones and report back before deciding
> on patch 9/10.

Thanks!

