Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA0CA606A334
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2pyoHY2
Received: by kanga.kvack.org (Postfix)
	id D6FA16B0645; Tue,  1 Dec 2026 13:34:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D46F16B064D; Tue,  1 Dec 2026 13:34:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C35EB6B0690; Tue,  1 Dec 2026 13:34:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5827A6B0645
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:34:01 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DFDF6140FA6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:34:00 +0000 (UTC)
X-FDA: 85496263440.27.88DA3A9
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	by imf17.hostedemail.com (Postfix) with ESMTP id DDC154000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:33:58 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=f2pyoHY2;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 209.85.128.178 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796150039;
	b=8KgsHNwyu4Fb8Mr8TQ3ZxqWIuJ/oeSxTHMmdVCfP3ZZph1xuwKK2N3GCTeqCugUCGiuiZH
	l6Su3FNqJP+rwktwfp4fNFPMhoeEKz1DkAsCc6/2AVeYDNNTKGbWkg26/N6LMM0uZH/Bwo
	gscw2qbHPwxKjf+FOBvEbmzvwnB4aWg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796150039;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
	b=bBAvrrxV2zPQ9So7f2RqGWZZStoVkXq5LTf7Jb90euJacCOJKwhp8Fx73UyWzD71atQrPN
	be8pSAeu3zf+qsHwyDAmc8sciN1bZ3KLBXmDpqh2U/vzmbpyCuw/LcsbYEMH4PEYNs5kML
	xkeLA3ovkBayRJl567C2qYXED6Bw3UY=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=f2pyoHY2;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 209.85.128.178 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4dcc54ed3so6337317b3.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 10:33:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150038; cv=none;
        d=google.com; s=arc-20260327;
        b=lCgjLb16VVR7RxCExegf4AMNUfU5A63uNhEafNQ6NKbmliFEiu2ouEynoX2mF3lZc5
         CyTokODgNfQP0dJmqxNZQXMMwYo2u4xNUHRcgqXdSQVVv0dbrlzdqu7CA4MtTaK6bTeg
         fmJnGASm8E9rzakPPtlsl8eEhn5doTJJuUdaltmc2Tyq60jiocWTiU5rl8z64OIBN24u
         qwTWEhRHKcbjmDcAFJkK/jRVZnXSdNpkQPrg+u997m58HFCVT50IZkgFDIV7se+jmdvN
         pini+uNq7eG/8zrKKu+jUtf9sdNPzgGMpuxudSnw1Es4qhRirnZqRXLphMoKou8OYi2O
         sXFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        fh=o3tP4omFXMCex3+3Rv1QG15e0VrDamTUrvVKTNlzhuM=;
        b=IDS8hTtDx+GHM3d01UvB+29PnQoIQrfUOMF53HuCV79GhswLRzeuV6kEDx3IOi33LL
         /lzKF5HaPfzxLRCFM12jpjBchzcg0WupesMj8a5UOTg4yB5mJ/wDic6LYAzTBKxYyRWp
         1Dj8co9t9Hulflz8zDBCscsicpYrw9ZUI0B23H/xNTbD8bbC5qSLGWbuR5MBgmF+WCS0
         suMSd9s1kP2/6/zNO+Fv1bzpmb9jVBWU9c5XCml8wMHpGjHx8jjyr1DLlTF/iSJx8vEi
         +j+/3L9Zq5JR+VJ3QHL4yuclBLGawZniR5NWD1igw0uqA1AwHGa7vnUue+FH8Pp7+qx9
         vWLw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796150038; x=1796754838; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        b=f2pyoHY2a4s8XVV6swsm3PpxnubiJOYFjG6Qk3QUXWgW3KbpCoBKhFPPxsmdfDvAPZ
         OWWcYHcILMoerDAhiLqkbP0ao0VXP3royc2eGBQ1DYHI2AlVWWLZLt5j9kNlnHOWKdy+
         vPCY6DlhgAyAJQt1EpOgIS7q8orIpTfuX50lD0oC6Z7+aUzkfTwQZ7fhvAuPwe/n2qI3
         bTpoQe+Rk+T646j16NJzayDDfRwMwuM8+Qpf6NjQUXXBzr5Id952P/EOR449n/E0J20o
         k34THFcTUi5eVo8gi7aYn7AKVg0KdOp4NgmNbK3UjQCf4KH7nUJXFO0AMdzqe+SibkJS
         vAJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150038; x=1796754838;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        b=iYIHCr4xAr7zO8rdq3/CpPQlMZwetLYpqmProLg149ZYXG8Yiu61T/JwR8aR0IBEs9
         C+So/5iQPQSFEWNg2ctMDH3hV1uKc5c21KgEmK826S4YjLoW5TdjD0hSg5prWgWMtZSF
         UCQmEit9YopkaUps7Qk41GbKu/OdzlvQfHm38q5xhJPVV4BfiNhgDU4Zjzk+Sk3c28x1
         Q3Z6rR+sGuic623IHBQtBMOPPtZgtHB2+CeVQJLkv7nH9UUa5+YMpkfC4DYr3Fw0pQQg
         Q4NfX03SI6WuG1V0twlA5XLTtVbdnvrMBLufo5Lj4nsSjqR5jHtCuC9C+iUM39glNC92
         Y6Gw==
X-Forwarded-Encrypted: i=1; AL+hErF8gCX7qMT+Znay1LZzpPPTIDJCbUuqyOrnmJ0VcAxAWup841A9611zkH9QEZiE32l8J1KCPp+YnA==@kvack.org
X-Gm-Message-State: APuU4Z8YpeLQ5kt4unHL0hmXs9ugIlG9gdwPqNBWCa4+8UZloAisPwXh
	Erhid3WamuesqHA71HGcnjgFsPfCDy9p2mHPuozTjbrJCIsuE+xctYPKsftTcwo1fWOMlDv3WY6
	559wJBTyvMtDHUjohG2eUfsqdimCoMj4=
X-Gm-Gg: AZFdTZfXWvlpTmqC9CBVvcXUwGdNzPx3lnqF0LogrJ2jAexTNaZwGGggTQczKyM18ud
	ztobX2qeQotHG4AR6o3RWSxACndr3+SPgWyVFXyzWavFn/hGATHzBMTR+DXRK0XCEI6Pmf93rMq
	abDc514yrS4nqAL0ENzbFVzfmHDseLAk8wktHnbBJJTvLYE+z5m+e+WzjlbBTUIPqkDjWaN/bm/
	fX+0AXAfuiQWS1BCsuTNwO2LaGbnxpa/IGJuDwkGXFrF3LOfGTrJ0z2EN9vQWy9TKbOchalbvGS
	cIPeZqvJiCJbRLgR2XlEw0TGgRhB06hC7jxqkr6vtson/lop8I3Av3Wp3u2TsdeU1OZtkTCzdFl
	z6SXe98IRkcdv4cG6YisFXrq+G2okikcEsZs=
X-Received: by 2002:a05:690c:e1d2:10b0:8b5:35e0:62f4 with SMTP id
 00721157ae682-8b5d1dd6f08mr21146217b3.3.1796150037624; Tue, 01 Dec 2026
 10:33:57 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:33:56 -0600
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261123033111.2349160-2-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 12:33:56 -0600
X-Gm-Features: Aa3M54p9br_xuffLYcZkUrnlvOgLyTJH_Cfg95cLx74BsMwT563Q-xAgLwfuMK4
Message-ID: <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: DDC154000F
X-Stat-Signature: wp5aaxh74jugp93k5nz1kczafe34kx3t
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796150038-679045
X-HE-Meta: U2FsdGVkX1+D/P9vPi2j5JoXogZe+5uSAcguQwjwlFd4yLcnrr3Ph1QQcyke1Fs/NT71ILAEdejhEWPskTWLnLSr1PhIaMnXaQip2h9xzGo9qqwoU9WVAPZB3QBYllBczSVWEKv3oDcq7nvGF2BbmPJhRaxoRQZBGmR83dx3lRQNrbiVjxqWxEm2eB3+VNOWm7qCBABizvPhMTSZ744pHAxQ2vcu+X3VlDfSQuuTUV5zI3+ndIu9Tm9Ncg5Qp3kPWbiCvTHAtdvlojDwMnARytKeoDWtI/d99WmjG6lU2mbRO6b6PqqOb9WG2sXwQyCVV4qC7sEBeFOv46l3JO9GLiI7Kort6VhF5DpNlhfvOg7v72lKtgPwaHG6+8h4ikMIQiynRS38nQwUGzzQFSnvNnCh8OFaAYyr4EyTfrUngSkXNxkUB6BMs9GHkMs1ns8ifWapDk9rCYr+GInXJu8yfgBr11msiSYW18NVQgraHLxcHsj7aSoyj1VPjAzUTbpx1sQvPEWmCe/akkVXmqnspQ0cXKLSvlPyjF+mdT+ltXFcKX3Q1WzTKlkOJpB1MlwhJcAHr7lD7o7/ZHS/YpYlV6bgo7pbw7CLEZI1/6BDNnNYs6GqkIUYlx+wdeT9K+3ez4j8tnjQl6mDboEjChZf1PxpQe1Mp0k3jpsGTrmNuC6ZbY2xNwOrbKbMfpLcdsex4TrbzQa4tQy8XJbwK0xFE6yLNGECDYtmmejBrBttpAwaEW413/c44bYmZc5Hz0FsjiQpJdvfd+0J/7v1KdDGe5NZW/77ItY0k/dMqxBOIYTBtDOB1UGupjG3ZiHC5rgC/kxwSNeFpCNrLkWJfYhDGh2wYV0211Q91C4ViWEUWbApiN9cbY8K9TOaCEqEcBjT0sPocO3I0k6ID+70xQT1Dq3AukRJwqx1jZAKWuAEH4l9es4ecb8Er2nOh6JtLx5b2bePp77aBVmknLNNwsw
 1HgOdQxD
 xfsrlGhdBS3grlujjpFlzDII8BJRy1FsGjLNxPP5z1Jc2e89q1QCbD8TfvyDbw2lnt6WyjFzqQanPkxNT2DTu90UPwPrh+Ip3+/+Svckb2MrACVdwCO5IlXF8b3vndDedEAPaXUETx68q7/rNcQWDq55QFTbiIBhhaEKHlO2o8RwKrN1gVAWqzSRNo5d7PEPyRsri/+pRKN3UhfgecHLvRj7N7U4LAG2QQfZnpH8YpdxG458RnoUvB6AWRXmR5DIa5mFIdmRYsNjTLDNu9AqMUPSr7rBZ5ROEwGX3S31sHZEwgXabWNg94JGdfGHZmNOCq8VY5NJ60Aqix7Ls85fN4QTPYrdDEMXDE6+th9uLc8ihAvd7OWV4tRLQjMUs+I2TUi2r/dc8U1MePqzBgb2yWZuLj4ojAFzgGWdN69oXVtLDF54dEP0yb/tvzX81vxTY6g7yaO3aWVIb3OGZOFj7Z9n57h6OEwLS2DumokZJCkHximyTG7GYhDbnZTVheWd4C6duwCiriOISoLa4VsVJZV6xjmkZ73XkuFYB9jVO8bSmXSaGBKuITbCxIUTIQKsR9/NiCbtUcFTKumEFEgl7kkhtRqtIuDWtFVptU5rFmr5D9HDZj0Kb7jHgJsyXyzJu3unJ2+p9+NUyXS+cSvv1UzLxUFiXZnzNl7ItUZtIi5Ig8UCttUD+3EShqM4kf51z5ghhhSEer/ZXmx5zI2Ot3dBxBu6+CaTllzwSQxMbjc8fb58xG9tzWrUcn2j0QgzKU4kPae0DAlJK41WHdbHRXi4YDh4ts3yQkbpc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable userspace page allocations also skip KASAN tagging on
> allocation and poisoning on free under CONFIG_KASAN_HW_TAGS.
>
> GFP_HIGHUSER_MOVABLE already skips KASAN because user pages do not hold
> kernel data structures and tagging every 16-byte MTE granule on
> allocation and free is expensive. GFP_HIGHUSER has the same contract and
> differs only in being non-movable, used mainly by DMA-BUF, DRM/GPU
> buffers, and non-movable HugeTLB.
>
> On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
> 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
> close) and improves an app-loading OpenGL benchmark by 15-23%.
>

The changelog describes this as a performance change, however for at least the
HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
false positive.

Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
mapped with PROT_MTE.
Anything that can be mapped with userspace tags shouldn't have
in-kernel KASAN tags,
otherwise it would lead to false positive.


> Callers that access GFP_HIGHUSER pages through kmap_local_page() or
> page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
> HW_TAGS checking on those pages. None of them store kernel structs
> there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.

I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
because userspace might use tags and has nothing to do with not storing kernel
structs there.

> Generic and SW_TAGS KASAN are unaffected.
>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---
>  include/linux/gfp_types.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/include/linux/gfp_types.h b/include/linux/gfp_types.h
> index c1331bf0b239..bb54c7abfb02 100644
> --- a/include/linux/gfp_types.h
> +++ b/include/linux/gfp_types.h
> @@ -376,8 +376,8 @@ enum {
>  #define GFP_USER	(__GFP_RECLAIM | __GFP_IO | __GFP_FS | __GFP_HARDWALL)
>  #define GFP_DMA		__GFP_DMA
>  #define GFP_DMA32	__GFP_DMA32
> -#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
> -#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
> +#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
> +#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
>  #define GFP_TRANSHUGE_LIGHT	((GFP_HIGHUSER_MOVABLE | __GFP_COMP | \
>  			 __GFP_NOMEMALLOC | __GFP_NOWARN) & ~__GFP_RECLAIM)
>  #define GFP_TRANSHUGE	(GFP_TRANSHUGE_LIGHT | __GFP_DIRECT_RECLAIM)
>
> base-commit: d12eccbcb79a4fa35c3aa588eb79056af62eb859
> --
> 2.56.1.750.gf70dc682cf-goog

