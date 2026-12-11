Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E592606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPquxiE/
Received: by kanga.kvack.org (Postfix)
	id 228D16B05CF; Fri, 11 Dec 2026 10:55:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FFB56B05D0; Fri, 11 Dec 2026 10:55:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1155E6B05D1; Fri, 11 Dec 2026 10:55:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E78F86B05CF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:55:18 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E76531609AA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:55:17 +0000 (UTC)
X-FDA: 85532151474.14.1FE76AB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id EA76FA001B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:55:15 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="dPquxiE/";
	spf=pass (imf15.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797004516;
	b=CQnDiKH56KJXIfqnCRgv4IPMJ+yx+tva5Yo9T2FYvgxrbmybKA+xooxKhQlt7lGA3YWuR0
	c+vqpLVicE3Cph3oGHIhBzNpAa+1SQ5DEV7k1Xg8ia8YcllGXNEGe9gyKaVMHROObNjxTO
	AuvRvLXwhZ/f3KC9sj8SpWlnEyIlukM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797004516;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h+cOeEdmqf6KFSj0lW2+9o0pJjGYO2N0PjDD/D0S4dY=;
	b=J9ZTWXbQtIz9RMgxAw0cBByDnrfoBeO6g306lOpcYKLU4lfLj/K6KvTMON9ivjqIuLNurf
	lG6hC68EpdzLEoeTmongoQcklKyWpj7goWqFCjQS8WkARfRXYgCuGXXwoDv648Rr2aSnL/
	lAFlh8vD6Z/rGteUCJVbgm3diavjVzw=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="dPquxiE/";
	spf=pass (imf15.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3A73245A5C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:55:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6A91F01576
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004515;
	bh=h+cOeEdmqf6KFSj0lW2+9o0pJjGYO2N0PjDD/D0S4dY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dPquxiE/CpAmE1mFttc09L55eKkgrjAUhyXKMV8lOWkDEQ6aB8UrY/5TVbSMa1Gr+
	 Ryc7JgDQhxciJfsYms6pitj/sd7+rtSkgpsXPjPLO8iTaKyiEajlUyiWDVXlz1Cj+l
	 hloPMVPJOCJOnePiqhpwhp6HYee38ESwmdutD3+RAGdM9JyFDNTU8x2uHWkWA95goJ
	 aTcXvtdF/1o6/o2tIDHO7PPdkbdTctJ6jGM8O0VqkxUZ3PI6Ci5AEqqRQb6i0mgbsF
	 hCn2kZAWV3+Zvl8aM4GF8YH13fBV7nLnkGAN6npnNAKjklinvw3lEHktC6/KdzPfAS
	 SSM4KqdEc5Vow==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5552e47aa3so124209966b.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:55:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFm+w4vRSTiU7SaCZO7R2sEolF3T8WZdP31mVUVlJ4oPnRKiHL+s/FJVHtfHXPiIqHMdG6gl121Hw==@kvack.org
X-Gm-Message-State: AB4q+uGErIPKPJqBcRnEmgR9NIvuJd67giTIcLCgd4yeL6+RfXWDxHGG
	EdH4l8h4YQYPOTYRmWAQGSfmOJQ6X+vaKNyuMQX5aWGAvXFj3UIwvh5QGF3dnMo6Ypto3xWuzVf
	VqMkYw9UBlq7UaVGnAUuFRg+J12FoD80=
X-Received: by 2002:a17:907:3f28:b0:c51:8c15:7eba with SMTP id
 a640c23a62f3a-c55d10f84cemr232914566b.16.1797004514013; Fri, 11 Dec 2026
 07:55:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 07:55:01 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
X-Gm-Features: Aa3M54ptjuLp7k0dAZK40Wq9CcYleD7NxH2ngWEuIvybDxhOa0ff3SnvXBwaQEw
Message-ID: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Barry Song <baohua@kernel.org>, 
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
X-Stat-Signature: fe5og4jmexcoom4gefqikyibys7pok43
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EA76FA001B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797004515-26305
X-HE-Meta: U2FsdGVkX19kf6Di4NgjtCi5JNkkBGSC1mPZu3GFaf9bIiIunJzvTw/7bCSjuXKhQKShCGrdGdmITPWRBbJJXHWEIqssaZYqTjCkaJEeLZxF8DzxJnxL2MfMO0a8P/pI3QZGulYSMhRWgmAmYS0mWM/HV9Fnpx6zuPu4ktcMQuTjZ1tVYu22eKLsq027apT1lpcCqen5ys27SBa7kztk2A3eAgbm2zDEvU8I+rk9jP0HC5nj1HuUPNdGycJdDbGQya4rgW4GXv9W6ejJbeMhonAk9r6+W+0PBSCZ2sB8h6B/QHyALU1e54xLCNaCi4B6Mn78kYgERi8FhVuPpwE5azD7eZMrx9CaQBhoutp8o1xE8FEZgp+31h/KwnGUTZlf9q0u1f61Zrh/yLi16L4I2aZQzUVnXBf0f0SHL9F/2Swjgck/P+akK3P59K8wcgoVTr0vqj+mqZegbEhssAaX/x6lGuGGxKAyTmrRNGLoY+PoVBF3QXfJHLoOC3upMqTNrxr9DNBpuCwdnpAXxONSy/f1FYmglp7+lQdavFUufB6TBgBaO40snOiXFlRAs4zfbHJxj9VCg+BJF+iapcCpe6Xs76ZA/nBE55dP8XPHsETryubaoPOKRvXFnPyS5SCIUrQmm17S3dZqm1aNvtOyLbJxIoH7DSaiyKDJAj7st/p1afMr9BxLTZgLJzF3Y+QlXlpx3GbEgVEFgKQwkjl0x/ALcDqK9ekzc2M/NwGg2PRaD1BeSiGoBwO28H32o+LtozSagnREmJVOMrnDYNIwJuWi8se+lBoMT41R14qm/cBfDf8BxUWsT8FO1LBYOfBVUZR7Czcsc/rywyTG22j/Txx2XPyOrCUMkZ4Q42gmRBlLM5U/S5xcCxbwMr99hSpEDM8qeLhxcKN/tpOO2j3mt6I12kpHM3M6MJbYnQAbPbrDGZ5qf+qTcEVeDxHdb6Mv6EkgGb6CfDQsbT+m9So
 IBrZTYKK
 xs2dWbU5IqB3MSWPmNBm3GW3Hn8Fr8EZngfeTXVrpLFY3c3xBLuajnQA/5ubeD2YRa1MRQDaHJUY/O6yrEPY32W8Dmc1GR12sGErge++YK/WBcJ1XSlBr6W4gG5gSnb7CeBfTICR3JcAlj9CML0CkbDj5ujTHQT06kxp20YWTBUkYRwGimGVn65bpi+cQE6tUXvhCR1m/GDnDVKg54hv/UQr9iXYtneXv+gDCqYwBsOKC68gj7d2//ZKqYhiPkS/tnzGPm5mT5oIm05aRQwYzxjvVDY5jaS9/Nqm61N8BGcj808+i1PAT5rlSYaHBk/VvLvSBXUuGs/dS3PMymn9QrAbljodZTUBIP7ps1I7tjmqLL3njn28DZZOxSfH5/qW9evsQj93hQQoM8ifPg4smLYrzkERFt37SgeMC/eLvbne525+iD7iUn96G4HdI6K88hmydACu0EtgBahh/9OecbmLxOBILTkekCxY3AqiUm8RV8d4M9YFb4W/ENKGGjRdd2GExg+bjeFFLvLkmF9SxntNmDbKx1yaSwcygPRvhR699oSMISwJkUDe1qg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:21=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> From: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> Freeing swap entries is expensive when unmapping a VMA that holds many of
> them. swap_range_free() already has the freed slots as one contiguous
> range, but it notifies zram one slot at a time, and zram calls zs_free()
> for each slot. Every zs_free() takes the class lock, frees an emptied
> zspage on its own, and updates pool->pages_allocated, and zram updates
> its statistics per slot as well.
>
> This series frees a range of slots together, so the unmapping path does
> less work.
>
> Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
> handles in one call, frees the emptied zspages after the last class
> lock is dropped, and updates pool->pages_allocated once.

Hi Hongfeng, I have an RFC series that optimizes zswap invalidations
that I am getting ready to send out. It does a few optimizations (also
batching) on the zswap side, followed by something very similar to
zs_free_batch() on the zsmalloc side. I also try to batch class lock
holding on top. I was hoping to send it out earlier this week, but
life happens, I will try to send it out today or early next week.

I think our series can be combined. Your patches 2-4 (and any
remaining part of 1) on top of my series would basically give you the
zsmalloc batching as well class lock batching.

If you're interested, I can send the RFC and we can go from there,
either land them on top of one another or combine into one large
series. WDYT?

>
> Patch2 passes the freed slot range to swap_slot_free_notify(), and zram
> frees the handles of the range with zs_free_batch().
>
> Patch3 makes zram update its statistics once per range instead of once
> per slot.
>
> Patch4 does the same for the MTE tags on arm64: swap_range_free() erases
> the tags of a range in one walk instead of one xa_erase() per slot.

