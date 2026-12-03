Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5274606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkCChf6n
Received: by kanga.kvack.org (Postfix)
	id E4CA96B00EF; Thu,  3 Dec 2026 17:14:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DFBF36B05B1; Thu,  3 Dec 2026 17:14:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CEB996B05C6; Thu,  3 Dec 2026 17:14:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5B90D6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:14:48 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E091CA73B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:14:47 +0000 (UTC)
X-FDA: 85504077414.02.23A6D95
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 039D6C0008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:14:45 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hkCChf6n;
	spf=pass (imf22.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796336086;
	b=L1aX9VMDb1cWDrHWwSpe+xqipAFYogxcKIdH70deh894hLVG5v2bHkjv+hUZQtN66Ch83I
	OpaKsplhhvfbOiWOX3eMnZki0twKj/c2RwE+wDjFS2f+JiZkpuKIOFO8xbgr3zB5ggZnSr
	zI9+gTEaodqxfpTCIb0rbza4qlmbD/g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796336086;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K6RtAfQrLKoDLaU/zBvV4op02/vOsrpo/SCi6ICUI1M=;
	b=LNkAeZcfYkc+ECuurkcYRE+kzGqxC61tt9kF6Fqz4Bm/8Lrrln8Nklu+agN6ALd/WMqKvF
	GiR0kYr003hctR4owQaTMxZ9yB2dK3/xQpzklIWuAvCUcpQ7hlxIkn1aJrud2PDQ6YxXbn
	EgawqXPXdPn6rqQjFyEfm9JEqdj0C7I=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hkCChf6n;
	spf=pass (imf22.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3ACFF45A43
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:14:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E7031F000CE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796336085;
	bh=K6RtAfQrLKoDLaU/zBvV4op02/vOsrpo/SCi6ICUI1M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hkCChf6n1GA/ZStEqAPsL1G3iT3XW7VgDQ2e03NqoKN0rqx+EQx4tdAVSuMQr3oa9
	 TgGUqjoRLtLRLQxeKfBuoBzHRBnwVEpzBqeN48AKQxzQ/6CXC+eDs6kQIhDIvhSaBk
	 sQBchvmAf6YQDxa+fT+L3EcUUvnVo0HBDYp+HOVIspENlUe1GId+cDEueZFNuXY67o
	 OHlLjV2waon5uu5/E4L/RyL8WfS7ZykGyOa7US9NRY4meyW6L8LwRAfI3w/u0jBs0D
	 jR2/UDHkTRuooD+u4HMuYces7ocXinuuTdH4RDA9iF7ULfGpNA6wGYIDIdkJyA6TyO
	 jo+k+g70ltgQw==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c523a954b36so56127466b.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:14:45 -0800 (PST)
X-Gm-Message-State: APuU4Z+lEpuuYpcuq6vca7xJInxIdvyEpFvpr/OwQIjNanGhVsdCvvDe
	Wlp487Jxxdkwx4BSd+6+3pJ3bigNp7v7eD+9UqncTt+am+5DVwXsPYRMd77FrVyEpR71OU3/eyu
	o3TyCm5ESUgtXbWFaZLuaCbIC7sTf/jg=
X-Received: by 2002:a17:907:6093:b0:c52:5b03:6224 with SMTP id
 a640c23a62f3a-c52624b581bmr283466b.21.1796336083589; Thu, 03 Dec 2026
 14:14:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203220010.1302207-1-nphamcs@gmail.com>
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 14:14:31 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
X-Gm-Features: Aa3M54r_bI-qhKgyb0xJU4fZxfvxnV0Rm2v4ZaAngFg0HLXFAmFD37sdQacoDzw
Message-ID: <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
Subject: Re: [PATCH v7 00/20] mm: mandatory virtual swap
To: Nhat Pham <nphamcs@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Michal Hocko <mhocko@kernel.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Hugh Dickins <hughd@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Arnd Bergmann <arnd@arndb.de>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Marco Elver <elver@google.com>, Ethan Nelson-Moore <enelsonmoore@gmail.com>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, Jeff Layton <jlayton@kernel.org>, linux-doc@vger.kernel.org, 
	cgroups@vger.kernel.org, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 039D6C0008
X-Stat-Signature: hqqasstzhfe7nqjhdsu1uk5fxqmsjyd5
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796336085-801824
X-HE-Meta: U2FsdGVkX1/52WOpOqc/Q5tZrfaXqiOgnTNiLfmZ7QFY3L6VH2gde2LlfVusGlpqQbgaQpdqAp6u/8IwP2O2tlWzL41vUT8Lo33mwU1ZWAOvsuj/4UFwA2sby1esGGU/6OsQt1v9zvV29vDIpaXR9q76bGf+luaunbLQZPC66RLmR+GsU5R9KF48BFNtDrRmRdoq7m/jhpVC433LQ2dXhWzXkOLBIamEbQWj6YgrjCI4vjBba3BWgoPDfbNkRV5oRFXeMBhuCHmg0b1V05fsWi9UcNPUbPS8ohnhvFxV2UXgZVMQRqU70kQozqKBiEF8nnKCn2og0xIm36FSstCC8a9kjQLmcu/kPvaJ6tx6WI2Le4M7H/E6eJRHQBpBF9AoUaCbMxYhNb1KkuWHWkKafTyxFWXbCCZXGbMaetphHmR/OgZ3Q/Q2JgugQFKP9K80n7tk4wc9h7GEKbon9xBYv4ARYgCFmmSaNldTLMyz/WnhT+SCuZqe9DgAkxdMNXZrEG3J8F6Ky/++n/D7UkBiiV9p9vD2z895wJMn3OsuS9MmMKy0+V4QlFqtfQaTyDABoYYZ0Fc4zXYPa655QHlUQpigEF84M/D/sQUYh31SwcwI+hhJRj+HYh9BYAXxHiIVllmhpNw5lddcvnAUu7Ipr7/snx22mPdmLNguWlErVX0OnIEv2EPuDyCak48tsIa6x6TqAiaXa4UDGeThH72yrFwcx5tqnW+2jTuN1sVK06zt7+RRgR/S9U/3uWTtRVvVcW5dAjLxH62g1xBKPdHWMpC0fy8UY0ZUseqLMv7qbkvK4SF1ss9uwjrRAJylAiC/FTlWlAiar9GwT8VETrxS7aPHJfiFLGuD1/1CSWnVpwwOWoo6xQjMpvidW7YR5xuunHZMohObHBuI/SrnhctPbowkRNzeQo1BBdq4ltKZNDXoWhf53L5y8MUEXVs0WybpLlDGJZmOkPKGMhtEIFb
 R8v/GuPY
 QWwnwS0rAcHRx7WNRcyNEA6ZNojeq6mrWiquHPcG4qZLSWyHH14nD2U8wixvOqu1QPVswpGAByOlYiB8v0OwNGmw13/g4nA8L7wQHBinQoThJvqKBQU3iwsMhKvyhyFoQRgaGcMcruQNqe03zmmVCH/Vd8OkyPFu+pxlvYqPFvcKV+z5A7t/ajUp0MFUvOHZlHuTQa/MrlE75Ls29UkK5arxg4A9fMnVrZrOZ1r1ntzEAKBEudl6APpXjxyfZorUANWVGhkFFyAJQ5ci3KySmx364h1U9OWXuKibkuC3Ssu8nQdU5AukicIvPXTFSBUo+9KKUh+PVSF/Wi1ODCvyNoFuJBw3eVClDnqsQvn/zOzr60LFJ2B9wbwLfvXpRPLU56g0HNguYtCwn6st32VIhx0ajI6t6WNsp2KN2XpYb/4osaceBhfQzSjqkzv4s3bH0NolYpbLNmeMlf8s4XmS/2e/MmIhCZVNDgP5Y1O/YmDYqdmeFcTZK9FD/0TgcoYrRZGEIwriLr6mDwvzn9J2IE2KF7aLh0vT2f4RV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 2:00=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote:
>
> Changelog
>
> * v6 [v6] -> v7
>     * Append five patches that make vswap mandatory after the optional
>       implementation. Keep all swap counts, cache entries and ordinary
>       cgroup ownership at the virtual slot.
>     * The mandatory conversion removes 437 lines net across 19 files.
>       Calls to swap_is_vswap() or is_vswap_entry() fall from 61 to 25,
>       excluding definitions and assertions. Physical cluster metadata
>       shrinks by 16 bytes on x86-64 with CONFIG_MEMCG.
>     * Rebase onto mm-unstable. Keep the cluster XArray in this series;
>       the v7-compatible VM_SPARSE variant is evaluated separately.
>     * Restructure the patches for review. Keep I/O preparation ahead
>       of virtual-entry storage and allocation, and split allocation
>       from the zswap/zero backends.
>     * Split physical backing into allocator, backing-lookup, swapoff
>       preparation and final wiring patches. Register the physical
>       backend with the virtual layer.
>     * Walk PTEs and shmem for physical swapoff. Extend cache-only
>       backing reclaim to allocation-range scans.
>     * Fix cgroup v1 accounting and failed zswap writeback rollback.
>       Register the vswap statistic only in swap builds.
>     * Enable 32-bit with a one-word vtable.
>     * Expand the zswap shrinker benchmarks and add MariaDB read/write
>       results.

Not sure what others prefer, but I usually put the changelog at the
end, and only the most recent one with a link to the previous version.
This avoids the cover letter getting too large.

[..]

> II. Design
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Patches 1-15 build the optional vswap implementation, roughly equivalent
> to v6 in functionality. Patches 16-20 then make it the common layer for
> ordinary swapping.

I assume that if we decide to go this route we will fold these patches
into the series (i.e. start with always-on vswap to begin with)?

[..]

> III. Mandatory vswap
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> In the v6 version, vswap keeps separate virtual and direct physical swap
> paths.
>
> At the last vswap sync, we discussed making vswap mandatory to simplify
> the implementation. Patches 16-20 apply this conversion after the
> optional vswap implementation.
> Anonymous and shmem swapping use virtual entries throughout, with swap
> counts, swapcache and cgroup ownership held at the virtual slot.
>
> Physical swap supplies disk backing and raw hibernation slots. Its swap
> table records reverse mappings to virtual slots, so backing reclaim can
> find the owner directly. Compressed zswap entries live in the vtable,
> removing per-device zswap trees. Initialize vswap automatically when
> CONFIG_SWAP is enabled, and move virtual-only fields out of physical
> clusters.

This section should call out the extra memory overhead when zswap is
not used. More generally, I think the cover letter should call out the
memory overhead for zswap and non-zswap cases (I believe the former is
0?).

>
> IV. Benchmarks
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Highlights
> ----------
>
> The largest gain is with zswap and its shrinker. Host usemem throughput
> rises about 47% and wall time falls about 32%; kernel build wall time
> falls 3.6%. With zswap, usemem free time falls about 10-11%. MariaDB TPS
> rises 11.7% with the shrinker and 6.8% without it. Mean p95 latency
> falls 12.0% and 6.2%, respectively.
>
> Overall wall-time and throughput regressions are mostly a few percent in
> tight-memory microbenchmarks. Some separate costs are larger: cgrouped
> SSD usemem free time rises 3.8% and host-zram free time rises 7.0%.
> These overheads are a tradeoff for simplification: ordinary swapping
> shares the virtual layer, removing separate direct physical paths.

Do we know what the specific cause of regression is? Is it something
that can be optimized later while keeping vswap always-on?

