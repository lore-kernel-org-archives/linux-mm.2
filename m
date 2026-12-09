Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52A83606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 00:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeRYDxp5
Received: by kanga.kvack.org (Postfix)
	id E9C316B00EF; Tue,  8 Dec 2026 19:08:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4CBD6B05B0; Tue,  8 Dec 2026 19:08:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D631D6B05B1; Tue,  8 Dec 2026 19:08:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A9AB16B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:08:52 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 375531C3216
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:08:52 +0000 (UTC)
X-FDA: 85522508904.30.3343EC3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 43A4BC0005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:08:50 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VeRYDxp5;
	spf=pass (imf28.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796774930;
	b=mBBk3RGCyFmg5f1Ea4B0elvbYbpnDDZSH+lkmF2ZtHH9/nYHHeCsxCSBaLsnPSv1zLsGEt
	Lz77Y8whVqkbYPuNXZBgwwtQibbNV0L22ybmp7Etz6as95NajHWv2F0HY8t+9wUhwYXe/H
	6yjVur4v5Nh7FxvGfavfQxUQUOC1T+4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796774930;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UZDFAs9VH3z/hWstxjq7qGw8Mi8nTpuPjbdvw7psD1M=;
	b=tWdlQ2Rttu+d2JJr1Z75Zb/FAzvmsrCA+H0JYV3DyZJCodA+xdQoJmFDt/6PzZdmQa/XsN
	UTq7nrUtWkvuWP/s+k3Xt4FjKW7dOlku+X54/4v90uL3RFiVJRDEE3DXQGu+XI3EqxyjgD
	EAKOW+vnUyeml/epIPEbtbLzNrxaYz0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VeRYDxp5;
	spf=pass (imf28.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8AC0C458AB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:08:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724171F00A15
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:08:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796774928;
	bh=UZDFAs9VH3z/hWstxjq7qGw8Mi8nTpuPjbdvw7psD1M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VeRYDxp5XV+oZlWt0wB9F7M/dnCNFrKGXHMKhwWaMfZY2wbWzS3ERfocCRjdD/OgK
	 o8pxfyJ8JNNPQvfwR/5twC6oWcRahZG4koRsOuTY4PBlqWlBppEn2tFj6iJ5NcePA7
	 2CqeKYx2j09asjRUf4olQYpFZaQHznLJoJUA3/5Y8O2F9BZqXYrbGrIr7dkzLjGhNq
	 t+fV/8voKK4Ou3JIqlekBiIlhuTxptbhGj+uoFRAX0tedrUm/rA5KUUnlb9oNsJVdj
	 FLLYDThiI1UJ2XkgPOoMiRRbvlFfAXFmeGfqPUIiXxl6ozdM8IRKeolWu+nhOh5Xbw
	 qiV4UMbSMe5aQ==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c54f99933e8so46427266b.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 16:08:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFz/NGE5KBCWYgi7hGVFf4bAJYAxT/M/ua1GQ9DaKV05rDIfUCb4jwBU7BKf5qhR0NPZCA5OHdNaw==@kvack.org
X-Gm-Message-State: APuU4Z/HWJw0tdy3MuSmoiZkYfsqy8QNf8DrzNUBs+hahJS9p/OspLkp
	qmk7fzXhVfB5M/KfkNHmLHox0VxZNv9hsopV9/Tf5+OwkWv5Hr0nbh3yYwaptoJZUgcqFIr1XNd
	jRa6ESaViw1gtSjkMhnVyBJ3dz0KWjtM=
X-Received: by 2002:a17:906:e297:b0:c50:4b7a:de71 with SMTP id
 a640c23a62f3a-c55961cde80mr73223166b.28.1796774927298; Tue, 08 Dec 2026
 16:08:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208214248.2212252-1-usama.arif@linux.dev>
 <CAO9r8zOAnMyTrCjTEv-b8S54GE7p6OFUJKHzAcV-P9hFMLT3VQ@mail.gmail.com> <4028ff94-14a4-4952-a579-d4e146fd239c@linux.dev>
In-Reply-To: <4028ff94-14a4-4952-a579-d4e146fd239c@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 8 Dec 2026 16:08:35 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNMr8uE425s3EmLSbwOcFp1Mht0yenO-_eDsPr2T4Kkkw@mail.gmail.com>
X-Gm-Features: Aa3M54qZsFldCT-IrOBKjk4eRcJ8rc4jmYcgC34odJzBzlH7iyX5MUj_C8xjgxc
Message-ID: <CAO9r8zNMr8uE425s3EmLSbwOcFp1Mht0yenO-_eDsPr2T4Kkkw@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 43A4BC0005
X-Rspam-User:
X-Stat-Signature: o889dzr6e6ko374hnsmgmmo4h58arpg6
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796774930-675252
X-HE-Meta: U2FsdGVkX18yGcMDaXkLzlX4A2KsgLP7QuhYnDckpWNDutOqm91LK5vHeKAjDslF9iewnbbeVnW1i51zb3rcnM556HXcuhWI8Zk1U9RWdKVpXB4tjI+wfvZ6W7wbeghTmmHz7BVhNxp3d1HRPV+RSkVVN7H9DWfICNQT4xQuDncYfVmD4IGWA3jk+R7TzUV2kkkeaKy1FtHrARvQNZYmMlUoDJbA8/2QjfLlRgUcy93FMC3Sv2Wkx4eRF+TggBFjJIrWxd04d+w6YfrX/CaO1w3nIDZ4c+F6TuQ3XVFsmGPCPQsjLmn9jOwj3397O1EZAk82cRPSmUbVsNaUfzkRJyX8qTUjLG4XbOR0JvfVKGA9vG/fb4chcyMtPkS56IPjuB1BqtADdFPWGuPAykfaGfKO1eb3OYc/BuuVFqHMwSgleI4nBAchzWA4foGDJ0u9vVxZDx19VOmsFrkGqk+jymKs89oMJ9C1ygmNRLNsPssyWhWzpvmKhio2wa0va9hHVAX3mJ15GEdHN289r7ivozurJiS9G8H0jVQBPCRRFGqpQ9H3cnnpeRzyKeZc2f4y28NZycw8rOGgUxnTOyQY1KchTOBiUJiZudZ54WAp8JOlzPdDkLOBBSkM2LG8sSATzIqlLLihAsdmZaCnwII5skgoC0SZLwoO580kgrXJhfiG0neolmuUebsWIKuQGNhiciPPRuRXOyCvQAGPdARwiibPx4+hbojpWCYIODT1zjpXNW8vqmcRHqS+/E7MOMKhi2GVHIAUDbg3Bcr4yMJAVxxfoSy6psRnQ97a7IA15RaqKWQzwNcF8o5qyj7bIjv67Hsvh9z4im0GwYM6PMpufh6j/SAUcUrarrAtJ1pjOdZnY2NWj4/IhKc54P4TnVyBcYiOwAyGl01F48+PGWSFEjgABl7C3iKLJSdRAgyeAgHj6/6dSF9sxArDmDFcQhN1crkYjp2Rl9cQNZDxpGY
 m9L02ezX
 +TT2PXGDMqA9oSZKLsGWWlThJZdM0jwesK4vJKNEwfAdn3/mhEgshFWfmn+RKc81/l0MZHpxzPSekHwqtlRUYbLP9wSPcCnZEB4VDE/l7xVHlTiIXbIlnVkIx70f5buL/018OwhLoCB3tAHp6MnAzvFuJjlfRWpVyJRvACXr0oo6Hc6JUbG4q2AXV6Mf80VLAzfOCW7u6/PnFrCQgCRkQkP18P6ddwEeL7C7eq1eHY/5t9U/H+XD9SD7m/V/wguxqElo9sYywin5rOjHkYWlvfGFIP4B4To9+N0JbU5ezUvUt9HkzH1ica6TtCKow6WD4qPtAJ1Vc6OuMFO5mc0YpkDfGNBysrTdM0/bL3rtQi2kgtB9DbsYCJ0XnMTEEFnFFScX1DTFOhn77A1J6f2H1VEJa8H83eJJW/zlxU6h0/z16ord5p5v9bLrwqhPb7Ew2wLB3Dl+7vV2g0acWPcWU/ksgwtqi7uBhre9qVBjR3r1H8BsCl1S5Fb+c2yJAMDqSwGoH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 2:55=E2=80=AFPM Usama Arif <usama.arif@linux.dev> wr=
ote:
>
>
>
> On 08/12/2026 14:00, Yosry Ahmed wrote:
> >> +/**
> >> + * mem_cgroup_zswap_max_is_zero - check whether memory.zswap.max disa=
bles zswap
> >> + * @memcg: memcg to check, or NULL
> >> + *
> >> + * Unlike obj_cgroup_may_zswap(), this ignores current usage.
> >> + *
> >> + * Context: RCU or a reference must keep @memcg alive.
> >> + * Return: true if memory.zswap.max is 0 for @memcg or one of its anc=
estors.
> >> + */
> >> +bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg)
> >
> > mem_cgroup_zswap_enabled() (with reverse polarity)?
> >
>
> Sure, will rename it in v3.
>
> >> +{
> >> +       for (; memcg && !mem_cgroup_is_root(memcg);
> >> +            memcg =3D parent_mem_cgroup(memcg))
> >> +               if (!READ_ONCE(memcg->zswap_max))
> >> +                       return true;
> >> +
> >> +       return false;
> >> +}
> >> +
> > [..]
> >> +/**
> >> + * zswap_folio_skips_device - check whether a folio will stay off the=
 device
> >> + * @folio: folio about to be swapped out
> >> + *
> >> + * This is a hint: zswap_store() can still reject the folio for other=
 reasons.
> >> + *
> >> + * Context: @folio must be locked. Does not sleep.
> >> + * Return: true if zswap is enabled and either writeback is disabled =
for the
> >> + * folio's cgroup, or the zswap pool isn't full and memory.zswap.max =
isn't 0
> >> + * for the cgroup or an ancestor.
> >> + */
> >> +bool zswap_folio_skips_device(const struct folio *folio)
> >
> > I don't like the name tbh. I want it to be clear that this is a hint.
> > Have 'likely or 'unlikely' in the name. I am also not sure if 'device'
> > is the correct terminology, maybe 'writeback'?
> >
> > I can't put together a good name though :/
> >
> > folio_swap_writeback_likely()?
> > folio_swap_to_device_likely()?
> >
> > Better suggestions are welcome :)
>
> Agreed that the name should say it's a hint. I wouldd go with
> folio_swap_to_device_likely(), returning true when swapout will
> likely write the folio to the swap device. I would rather avoid
> "writeback" here: to avoid confusion with zswap writeback as
> here it is about where the folio goes at swapout.

I mentioned writeback because:
1. The zswap.writeback knob also controls writing to disk when zswap
is disabled.
2. Writeback is also the terminology used for writing swap pages to
disk (e.g. __swap_writeout()->folio_start_writeback()).

In retrospect, zswap.writeback is not a great knob, maybe we can
deprecate it when zswap lands in favor of setting swap.max=3D0. Anyway,
if you wanna avoid writeback, I understand.

