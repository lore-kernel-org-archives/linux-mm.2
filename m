Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9631A606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XL/qsVnm
Received: by kanga.kvack.org (Postfix)
	id 37A486B05B1; Tue,  8 Dec 2026 09:20:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 356C56B05B2; Tue,  8 Dec 2026 09:20:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2666B6B05B4; Tue,  8 Dec 2026 09:20:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E84486B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:20:10 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 75C7D408FC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:20:10 +0000 (UTC)
X-FDA: 85521025380.24.1020594
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id B0AED20006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:20:08 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="XL/qsVnm";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796739608;
	b=W9w4SQ5NTUcA7jgn+1pqlaU8snzsRiX2HX1WYft1IVnQSEhyjmfhcQVc1VOgcRdv4maVOs
	GNlT1EYriFSm1bbWSBNYeOIwB3FWFbaVstMbpSbH8SIdYfDVTicfxHonYSmzUmU4LAipwG
	Jksceyr129FCFj6whMny7fZ/Uua707I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796739608;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FXFSKL5y80bib2LP7ZELVC+B1FSKOsXNEQQX5h4h11E=;
	b=U9X1tuKiijP9UL2OUQ6sX3pdiYOq6R4RLRi/sCZp1Oj8OXFGRybZAznDk9BH8ZG2PdF1II
	DCu/PO3IK+NNr/EUU6NrrlrTka1PdsVjE2rXzuuM1NjSr4QAoskRIlsd5MSLJ4k6DPr6fy
	qHjXY4IehRc47XReskUaPrzoVWchzvI=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="XL/qsVnm";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2273362393;
	Tue,  8 Dec 2026 14:20:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE60D1F00A04;
	Tue,  8 Dec 2026 14:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739607;
	bh=FXFSKL5y80bib2LP7ZELVC+B1FSKOsXNEQQX5h4h11E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XL/qsVnmVOBlzA8pynwSn6fMhX0OWht/wzuMuzDzvMf02byx48hRWbwP8Ufz+yIlq
	 kCtl/t+BRLygwh0Te7Byevxf8FGCupKSBi9zqfI35nP6HzJ1/GGjkq9PHXMI7GrgzP
	 9edPwQjO2p6jwPc18A5El5xfB8/gF5yRJ3S6Yhbmb33apd0tgdtcwBnPQVIGo4som5
	 3coyXByNe9UZr+Jx2lF5ht8RMxP9/4Tk4dBbJszCtR9YN3zV1Lnix7KqitKIxF5TgE
	 OtgXbBDzPYheqmHtnOKSC+Lxwb2+7qM9yqQbNRjGOwAsTTCnY8VJajvdxQ8Qkd5YnH
	 nA1zgLyneJwqQ==
Message-ID: <sashiko-outbox-256729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 RESEND 5/7] mm/memcontrol: move memory stock to page
 counters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Michal Hocko" <mhocko@kernel.org>,
 =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>
Cc: "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Kuniyuki Iwashima" <kuniyu@google.com>, "Harry
 Yoo" <harry@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Maarten Lankhorst" <dev@lankhorst.se>, "Maxime
 Ripard" <mripard@kernel.org>, "Natalie Vock" <nat@pixelcluster.dev>, "Tejun
 Heo" <tj@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, "Balbir Singh" <balbirs@nvidia.com>, linux-mm@kvack.org, kernel-team@meta.com
In-Reply-To: <20261207141943.3506310-6-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-6-joshua.hahnjy@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:20:06 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B0AED20006
X-Stat-Signature: i6n7ooyhqi4sgkwh3kujqm53sjwqwopr
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796739608-54858
X-HE-Meta: U2FsdGVkX19XVsoVJtIih64Lrml45tEbjw/57boeTPSnUr1Ku1UonXy3fxkhWo/F3+zi1Z2aj7CaHzjORSc72K2BW39yUpaMlxXoLN/4nBEozBamy2aHz9uacDJutrxORBu9/PBDAEIfJizS6xYR9X/zQefr6pX8CvkbPhEOOpYPPhMD5IBaRDTBCpY7oARg0VV3i+MF6etNwlU8raU9tgLV73gcysVTTFW+jfRL4CZLZNSoyyyGkjUWk0K/DQQ2iZSpcBCki3ChYSiu1RCyjvLoiOBdhMa9ivSIXYYNXK0fWZbY+NTRRioR9bFn+iQ0rdceaG0Hf0aaWU+vn6z/i4SrhIR801VhQPv6e97e2iaUAwzAubHK5DL1WWljQXX+MnH5tFnUa5Ne44XF0NFTvT9rB7giSknwxWqg2AktSE/F4/I3EynhAF1xSvA3Bh0ZyQSrYJvb02GVUxgPLoZP5z51pYZkmwUuZDmQJcrNRCOajJk4JnA4zm/lkWqtvj+MFD7FxVd0/OwfnT2e5JJz5KeybXq4SylYaIVmYsFTZhVR5W6UlFmMaRXHp4qDjI8dZ0edBu3bdpNizJTcKrlsM2GZ2Lg69tD9R/2Z6US4wA3JN5IoqSVJOTziSQMdaRQtlmKCwmAATy1ALbRzkqStGwoZTVx/EVFG5TEUAe/9jrp0t1uu0SVxwIte0H7rTN01jBlcT7ojnwDUXhGVzVJk3LclmnaMxHj9WUgs4BcDpXsEs9v6Li09OWy8vX0IZQlNEAwqFRdTz5M/HRcuh5WPNbI3wHfHbmRLzLSwuBGZkcyxvaWutWE/aNRGPsMHegAGobIvofiRZptvsrbV87e9gIOrGzrYIKgNBEHmfTzfHaZfkv02rV8zrERit3Y6927INAtFZdxdKs7Rv4iz81gvFxfIu/nyZ/8nRan1d1sQGKRi+kw8ZBpoNTPvIRLsVK/oGQlUF4EFbMg7kTcRYwY
 sKlyMpNb
 z0R4HdQcamenjs+RkSepzTO89Up5Qalsc0UBfLUd3qSWldV63pJ6dD8sasJCPc/RDpDd93RlnWePSkuKg6D9dJKBa4YkFeBA3flgUlXNofwhXs0q2mzD2y8r8Y/6bGkkaLDQTb047A5Gw78zBZRjeQAWa7AyGweXaoLa1v3kTl8W9E4lMbmuV3ctotFPs45YoIDENvHLfzzvPMGvMKx/fYXHGUgnSAbJQQ9KB95YeSVx30GVaI4B2uy6kwO8wiPIrtdI0AzT36EJRXotKgbXaB05iAlSLQ8sqlMuMW24ayRdgRtKCnGGAaujwG83CcST0s02CNNFTGtINNT9dA0d/wUH0DQ3KqjJpz2phxOf+ESYMlulShwPDYH0Pi8EY6Mx5D1QfdjLO5PVnx33I9eqAQhoIitd1J1IwtNDR+Aqy+QeM2Vmk7dWeamO0jbq8e/HD+Bdz+bQqHolf0Z/GcFRaJqN1CHS/sUMvddd1rirl7s5ZOy+sEZS2/bn56YCm8jdP08mTGJBXLDH+DFih7tYQ47seGM9jsApNjNVgPbYBqMZi5DuMYkfdXn41Rj2TO3glzN11yYyHzV56/VDfPlYSRc+ensIHVVShYUb6GTj4BGGdPA7HVZFatfVg55NbmGa7faT73qkCn0kaZ8UnuZwMclib8KRmtTF2xxP6ILXzGeezImE3rSutUHGBREqqfxov8f8aRHL2sicIKZ6vrLIZdHUmjUSoMBeHX+f3xkFCJwns3pUnbueCb9qycsHM6vEVhsrXeJM7+TrZR2x5lcgKuQmEECByFEY3TzbPqJ5kwyCJDakmKqEiuLRw5Bf7fJ3ZZbi9HJkOhQ4l1VsSsQP5SKZ0Yw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: cgroup v1 memory.max_usage_in_bytes can exceed memsw
  watermark
- [Medium] mm/memcg: memcg_charge_reclaim_options() ignores ancestor
  memsw.max limits
--

commit fbd33e92380b3bd9a744e50ac4e319e0d7dd158b
Author: Joshua Hahn <joshua.hahnjy@gmail.com>

mm/memcontrol: move memory stock to page counters

This commit moves the per-CPU memory charge stock from memcg into the
page_counter layer and clamps cgroup v1 memory.usage_in_bytes to the
smaller of the raw memory and memsw counters.  It also adds
memcg_charge_reclaim_options() to avoid swapping when memory fails before
memsw under equal limits.

> diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> index a146e54c6f9f7..2f29315b69fc3 100644
> --- a/mm/memcontrol-v1.c
> +++ b/mm/memcontrol-v1.c
> @@ -122,10 +122,18 @@ static unsigned long mem_cgroup_usage(struct mem_cg=
roup *memcg, bool swap)
>  		if (swap)
>  			val +=3D total_swap_pages - get_nr_swap_pages();
>  	} else {
> -		if (!swap)
> -			val =3D page_counter_read(&memcg->memory);
> -		else
> +		if (!swap) {
> +			/*
> +			 * Both counters remain upper bounds on charged memory,
> +			 * but cached charges can make their raw values drift.
> +			 * Use the smaller value to preserve the user-visible
> +			 * memory <=3D memsw invariant.
> +			 */
> +			val =3D min(page_counter_read(&memcg->memory),
> +				  page_counter_read(&memcg->memsw));
> +		} else {
>  			val =3D page_counter_read(&memcg->memsw);
> +		}
>  	}
>  	return val;
>  }

[Severity: Medium]
Can memory.max_usage_in_bytes now exceed memory.memsw.max_usage_in_bytes?

mem_cgroup_usage() clamps memory.usage_in_bytes, but mem_cgroup_read_u64()
reads raw counter->watermark directly for RES_MAX_USAGE.  On the first
single-page charge in a cgroup v1 memcg, memcg->memory is batch-charged by
64 pages while memcg->memsw is charged 1 page, breaking memory <=3D memsw.

Resetting peaks via mem_cgroup_reset() also sets memory.watermark to the
raw counter value, leaving memory.max_usage_in_bytes higher than both
memory.usage_in_bytes and memory.memsw.max_usage_in_bytes right after
reset.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 692349f70bb66..3d35b80569397 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -2819,13 +2622,33 @@ static void memcg_enforce_high(struct mem_cgroup =
*memcg, unsigned int nr_pages,
>  		__mem_cgroup_handle_over_high(gfp_mask);
>  }
> =20
> +static unsigned int memcg_charge_reclaim_options(struct mem_cgroup *memc=
g,
> +						 struct page_counter *counter)
> +{
> +	if (!do_memsw_account())
> +		return MEMCG_RECLAIM_MAY_SWAP;
> +
> +	if (counter =3D=3D &memcg->memsw)
> +		return 0;
> +
> +	/*
> +	 * With separate stocks, raw memory can exceed raw memsw, so memory can
> +	 * fail first even when equal limits leave no room for swap. Don't swap
> +	 * in that case, as if memsw had failed.
> +	 */
> +	if (READ_ONCE(memcg->memory.max) >=3D READ_ONCE(memcg->memsw.max))
> +		return 0;
> +
> +	return MEMCG_RECLAIM_MAY_SWAP;
> +}

[Severity: Medium]
Should this also check ancestor memsw.max limits instead of only memcg?

Consider a cgroup v1 parent P with P->memory.max =3D=3D P->memsw.max =3D=3D=
 L and
a child C with C->memory.max =3D=3D L and default C->memsw.max
(PAGE_COUNTER_MAX).  Because memory_stock can cache pages not accounted in
memsw, C->memory.usage can reach L while P->memsw.usage is still below L.

In try_charge_memcg(), charging C->memsw succeeds through P while charging
C->memory fails at C, so this check enables swap.  Because reclaim runs
before drain_all_stock(), vmscan swaps out C's anonymous pages and retries
without draining stock until P->memsw.usage reaches L.

Walking up parent_mem_cgroup(iter) from memcg and checking
READ_ONCE(memcg->memory.max) >=3D READ_ONCE(iter->memsw.max) would preserve
the hierarchical equal-limit no-swap behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207141943.3506=
310-1-joshua.hahnjy@gmail.com?part=3D5

