Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9479D606A338
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoOeAS14
Received: by kanga.kvack.org (Postfix)
	id B27D66B05CD; Tue,  1 Dec 2026 11:53:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD9246B0609; Tue,  1 Dec 2026 11:53:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C7436B063F; Tue,  1 Dec 2026 11:53:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 72CEA6B05CD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:53:18 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0D8F1A8E3E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:53:18 +0000 (UTC)
X-FDA: 85496009676.01.6631170
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 20BC7C0015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:53:15 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CoOeAS14;
	spf=pass (imf28.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796143996;
	b=QDhxxqBSUvkjRui+7yQFaOUuHq6ouuTSz6zdu+tYUieIBB8P5hcwX84D7pbrZsPIY4bn+G
	wrJhsmQ7SpEZq5KOnupnVRp8H+dhx7xzFnj0K7eq0bkMij4VY6ZyUwR42iwitE02R3xjfR
	qtVd/MPpRWlJUt1FWaMTSI8mtsZvEKg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143996;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8tjlMQ617/F3nwJVujRyRsetgiuT0FvtiliKbmtGt1Y=;
	b=M+dOwt8fCkpNr2Cj60nRwtXcr9yptO8cI6rHI9D1cbLMqL4but/oZwBM3vUmOqBRmqnnsL
	q7fxn1Ol0GJrkMTO2QkgcigaO7PhK2pAFcHRffCiwP57KxsfxC+EuGHcOJ+aefcsd105Ux
	pPunOcpVRcvqomY2bzLu2vqU2zMcEz4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CoOeAS14;
	spf=pass (imf28.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3C8544517A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:53:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E494E1F00930
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796143994;
	bh=8tjlMQ617/F3nwJVujRyRsetgiuT0FvtiliKbmtGt1Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CoOeAS144Nfz0iCRYEbf76LBeKW/iHZILzPzKa0CkjAXVGbfg8QFVEbZuSEP4ZIIG
	 //cIZF3OvX0/QHRnZVimykMWY4swn5swcEBUhbrn534xTSfYKLygIaOFNJsvL6cxRf
	 8bLQ9hovCb7s0NUGAWS4uJO9+/P82/3g8Ci2owM4wOd+3RLOoNtCP8yQ5dxKegg0rv
	 Pt56JGIy4PwNnBzRXGPBCzpg6/8RGARHVAE2Qk1b8JQt3Q0hgyn0JHRkNZS6IqJ9/C
	 h3utiP2T9fKPVyvrTx7jbEShTxXNLsXH4dhH1Flo2knjsV/eIR/8q9NndrVQrjgLAi
	 0J4Mc8f81oWGg==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4395d31228so2088382866b.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:53:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF6YFNBex6SdRspG0I3g/HNYA2zeh9pXE0CTXlF0ilCXoA20tUqrAGRBmSyF0JCk/tJdz4l33lqvg==@kvack.org
X-Gm-Message-State: APuU4Z8P9eOUafK4g1hwcMZD333mPuZ1/lrOPXG0zsTVucbjz1c860TZ
	5/BbHXXcbCtBLi0TEzM4MPQhIu8aGzizeu28ZXmkmtukZgiTlW1oDPyYXwp2uliUyZS7CPJrd2F
	ZU4yaJdjzS323exEUCpGiWOqhtB2Sk78=
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2449017966b.37.1796143993750; Tue, 01 Dec 2026
 08:53:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
In-Reply-To: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 08:53:02 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOgAGu+HYEmZWyC9v6_-=4QMxc3rmevEBZPGHuT9encTA@mail.gmail.com>
X-Gm-Features: Aa3M54pxy70Ls18GrJkRO9apGA5qh8UiwDu9CkvZ0WcxAGg8mDaobIlGZwfHau8
Message-ID: <CAO9r8zOgAGu+HYEmZWyC9v6_-=4QMxc3rmevEBZPGHuT9encTA@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Chris Wiseman <chriswiseman@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 20BC7C0015
X-Rspam-User:
X-Stat-Signature: kq8yhkop9ffis99rbmzug4d89cmh3qt4
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796143995-489981
X-HE-Meta: U2FsdGVkX1/AyctpL5zZup41q6JY2OzeBVxGiJ2hvi7tPs77XmFLEXr8/mJyGNv9Ztd4e7I4+Hzve7mhELlesWs0eI7sTz5Dp+F2tpCed7TlylduBgWc3cMiaY5lWrV9Lsg4FPYe01DXMGLe7TPAB8/bdQbSQOnjPg6sQNKEBFNrGuVYOgJg38eYFJ07t6lqyybifGdYgqkQ/VBMqeNixpS4GDLL6nAHQu0Trh5iRHeWdsPtU1FqpBLUMja4yQigj2DzdbIIOOLMNyRzH0wKt9NP1RtNRPqGrRyFCZbh5IB1+bVuFpyGJIKWpL4NoKkUVsXzOh5f1+wBEHTN9NrLbscbLYk/EwraN8TUwyI5nu1paOBRSGykRg3rr0YF95T3sujvORmezOykQLGLuKHT7+ElMCVXzg+SURs5JpurNiU1xZu8W7/7ffo/NBuZLijUY1MkN8RLwlwr4dLtrwqNuhkGbgFA5gk38rVanJqfvyqctyTH3gDfqQ5h/suEQ/6KyWXTb6uIRCmuR27wpxaAiEFS2PpvwCqtDNxBQ7tavascnaIfxnjjddNFVhtjUOhIK+WLAqR2tzGPlE1ILALF5te3J7y8vEi72TT3PhZ3LTLIk9IFR89EHaa/BNihOvwrOQ+si//LAyUR8MiC7+mfGqNMBTkFuyDLxstyAwrEfFoo2f4TlX541LGs0UXI95cm5D5ziQhZsb3u3BP9L5fn/kdXEIMioLA0rvQ5NpcSUOOLjJe7uVFVBpCXM7YlNnFuPYF1KXoxW9ZNfBj70fbYKAy0gpl+P+AvIPhfImOjthiCpkWtFmqa5FKKgWlTHUkAAcd5CQHeNCg6T3SPGyoBAcpyU+1HqNfrkdgKWvcpfBJOUP/IDNlJuqc24f4cTiiyYs8JkOArHiD2qf6gL083si8XnwOy2beINlnFs6lwyKrXseiGsHyqhExXiTLfMK69+gzRmHAN1/orJ7fti6B
 atZ2cY5J
 MR+Q259PYsqDab7o07lETw3ATtuxO6C69B/2QEAn2rbTzRpFrTphJMwgJJ2Bc5PiE10Azr/XAcelIbXyUSlxbnHEO42v/+ZiBOwdvZg4oaPcwOKiNlTEHorjgpiPWIwXb/MotXLsHY2JZSEX01EHWMnl/aFOHa0X0HH7xI+tHznUbpIR0YmQ82bwxo9kM23WjUOvhk3F+Xg2o5oC2ze8FhPbYAjm9SO/w2NYLn/VSF4+nZzvWJ+xQBlT1az0CnG19/okCSyhOy7+ZYNCjo6J0pQW0ZqIAsyeCP65P4ljHsc7ddoVuzRgKS6UzA+XrO9imc2tJpaTG/vL/QOgXI5ABZ0FZha1tFRGLm94IcrMO8mFR1Z+rwmWocMz9u6Itr1R1m5rrBj6NeCzbYwXFK/n73C/8uZBWtQxrasNKVF/raU7Q1m8IZukn4ABAd07i9b8vudlMeuVdvD6z/nNsSOdXXuhCV+Wg8x/B8yBq33gL2aknJODdWyXj5lByznEZcWsyShJutLUra/DhDNaYgW/XI6UWN0afpSpLRGxtHmZnqWXex1vHZtPKtjKqsPqHTdCUS7Jn9hMO2Ql0LXQV/72Hlu76oa65sRZmo3LeO7Woj8Qngd1IgmbfSEmwovhncSmlFr3HgjHa1HvpjIc97iAlGHwx4e0PCOQs+c/5gnIzC3o0t8U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 7:02=E2=80=AFAM Chris Wiseman <chriswiseman@google.c=
om> wrote:
>
> zsmalloc registers a shrinker to run automatic pool compaction under
> memory pressure.  Because zs_shrinker_scan() calls zs_compact(), it
> ignores sc->nr_to_scan and compacts every size class, taking
> write_lock(&pool->lock) and per-class locks (dropping them only when a
> destination zspage fills or pool->lock is contended).  During active
> memory pressure, swap-out allocates concurrently from the same size
> classes, so physical pages freed by mid-swap compaction are immediately
> reallocated.  Incoming swap-out refills free slots on its own, while
> shrinker compaction contends with page faults and swap-out.
>
> In the RFC discussion, Xueyuan Chen reported compaction stalls up to
> 269.68 ms (p95 38.86 ms) on a 12 GB Android device.  Testing on ARM64
> QEMU shows that removing the shrinker eliminates mid-swap compaction
> churn without increasing active pool memory usage for either zram or
> zswap, and cuts zswap page-fault latency under active swap-out:
>
> ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-out):
>
>                                        Before      After
>   Pages compacted mid-swap              2,218          0
>   zram mem_used_total (mid-swap)     121.0 MB   120.9 MB
>   zram mem_used_total (post-compact) 111.2 MB   110.9 MB
>
> ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):
>
>                                        Before      After
>   Active swap-out pool size           95.9 MB    95.1 MB
>   Active swap-out p50 fault          3,262 us   2,414 us (-26%)
>   After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)
>
> For zram, userspace can still trigger compaction explicitly via
> /sys/block/zram<id>/compact (zs_compact()), and mm_stat's
> pages_compacted now reflects manual compaction only.  For zswap, the
> shrinker only reduced pool size after new swap-outs stopped; as
> discussed on the RFC thread, reclaim-time compaction hurts active fault
> latency without reducing active pool size, and any proactive compaction
> interface for zswap can be evaluated separately.
>
> Remove the zsmalloc shrinker callbacks, registration, and header
> include.  Because zs_register_shrinker() was the only remaining reader
> of pool->name (zs_pool_stat_create() passes the name parameter directly
> to debugfs), also remove pool->name and its kstrdup()/kfree()
> allocation.
>
> On arm64 defconfig (4K pages, Clang), this shrinks struct zs_pool from
> 2128 bytes (34 cachelines) to 2112 bytes (33 cachelines) via pahole and
> reduces mm/zsmalloc.o object size (scripts/bloat-o-meter):
>
>   arm64 defconfig (Clang):   30684 -> 30127 bytes (-557 bytes, -1.82%)
>   x86_64 minimal (GCC):      12584 -> 12169 bytes (-415 bytes, -3.30%)
>
> Link: https://lore.kernel.org/cover.1786003779.git.xueyuan.chen@vivo.com
> Suggested-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Signed-off-by: Chris Wiseman <chriswiseman@google.com>

Acked-by: Yosry Ahmed <yosry@kernel.org>

