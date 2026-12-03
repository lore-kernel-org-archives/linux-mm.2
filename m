Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC60F606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnWP1Q2S
Received: by kanga.kvack.org (Postfix)
	id CEDE86B05B3; Thu,  3 Dec 2026 14:59:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C77B76B05B9; Thu,  3 Dec 2026 14:59:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3E686B05BA; Thu,  3 Dec 2026 14:59:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8393D6B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:59:40 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 160158012B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:59:40 +0000 (UTC)
X-FDA: 85503736920.15.E7CB381
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 5794B140011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:59:38 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TnWP1Q2S;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796327978;
	b=mVsqd1Z95L8XbTdfA2pl5G1Ofv0J2/q4ZZYwrBI9Y8Oek+ni8LZ5QDZk62aQo8s7O76Skh
	D2sXDEvgP7xMb2ju9on9ugZEkqg/I2f78owIbgv0eMINwBIDTp8RY6eZxwvrtECHhcqEA2
	dx5XWKjVbQ2qSZoVxwJze3jR5yIQo5s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796327978;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hrcunNP2X0A8th46QJjtdd73Rwi6ValIIpf9ocgJzw0=;
	b=z3peD4tOagjkx5IUVrr3Mzx1z3494hVi6NJBj1LMfD9O6WQIb8rhQDS9A2AkDvr3yTwhS0
	6xrFwi/tndOrAZYJJSnty0rTK4zzDNoP4fmHBagVgjB2iEVc/3uvYRZJhx9UGOKH06tMQu
	ZLiWpqdEeTbdWg5dM4nSalgLenf16Qk=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TnWP1Q2S;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7495E41E47;
	Thu,  3 Dec 2026 19:59:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9F301F00933;
	Thu,  3 Dec 2026 19:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327977;
	bh=hrcunNP2X0A8th46QJjtdd73Rwi6ValIIpf9ocgJzw0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TnWP1Q2S3/TMDmSfuJzanxlmFgtyQ48b28vQ3KE05t/soCQin1aigOvh5AhUDbwWh
	 TI/JbuNq5gqkN0j0yjlmvyY5Je4FvehQl5B87i9HD2D8HYrnRBT7Fft6wZmYRuDC0a
	 o6/+qJagS20Qijn+/+EbhILmYwmiQC0XYUV+tIxTKPX/5IJrG9iLXPBPipc6zKlUAe
	 wv4ufhtgFmaZ6Qo8iOq+UQ3K/P2/IuiM+IK5GvDWUwx/yjIYhvmsDAwP+pfll7OMnv
	 bBRj8WZmo1J//bkIcJosoyt40DycZhahiXlaKPPQsMbtKZrzojkpw40ekc+irBZPs3
	 UCLLPTlZXwa8Q==
Message-ID: <sashiko-outbox-248582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/19] mm/mglru: frequency guided workingset
 promotion (MGLRU-FG)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Chris
 Li" <chrisl@kernel.org>, "Baoquan He" <baoquan.he@linux.dev>, "Nico Pache" <nico.pache@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, "Zi Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "SJ Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Yu
 Zhao" <yuzhao@google.com>, "Vernon Yang" <vernon2gm@gmail.com>, "Zicheng
 Wang" <wangzicheng@honor.com>, "Tal Zussman" <tz2294@columbia.edu>, "Kairui
 Song" <ryncsn@gmail.com>, "Xiang Liu" <liuxiang.277@bytedance.com>, "Ehab
 Ababneh" <ehab.ababneh@intel.com>, "Zhao Zhengzhuo" <zhaozhengzhuo@uniontech.com>, "Lian
 Wang" <lianux.mm@gmail.com>, "Joanne Koong" <joannelkoong@gmail.com>, "Kunwu
 Chan" <kunwu.chan@gmail.com>, "Hui Zhu" <hui.zhu@linux.dev>, "Maxim
 Muzafarov" <maxmuzaf@gmail.com>, "Tianyi Chen" <hi@tychen.cc>, "Aveline
 Noir" <jm5905938@gmail.com>, damon@lists.linux.dev, "Ridong Chen" <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261204-mglru-fg-v8-7-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-7-64f81c876c15@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:59:33 +0000
X-Rspamd-Queue-Id: 5794B140011
X-Stat-Signature: hgtcspirr6ndgt6twd86rehgwt63kjey
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796327978-802387
X-HE-Meta: U2FsdGVkX18DBFNJ26k6cSOuQGhAnSBpvCLGdrmTP0qDKgYDtxSisUwHYT0h+7PVPkNRjUWsfpQkwBZX749Q//WBO/mzX89bFx7i79RoNts6DBGT2yZ0HS4nxNDhjm7fxlZmcpnWVrGHpCnq9XXXxROOgzqY+Ur2xH4aPr0fXremVSsyH8feRLHfFsVhZpwvBpwB15Og3s0viIuCdORt8KWb6XpFGMi4Ih+gMr7AtwySsgKtiSevnAl+kJi5yb7QEALaSryxFO2JPbkf7F1K6ojysyC8d085gqKGdg72Vp8j5Py3qv5XMdBBCqOF47wo4X56xE4nxMN3oBhmy+Spdpd+SFlhIdg4D1ZX/qED6GrKt5n15CnTV7YI7tqU07ClmLdFNmNaox2X1w5/IkHwZ01sDvcrCrpQW7e7t0R2VEMMz+Q8Qn3pMA1QXIv+tHSvjGvZvok+r5QwySl5oov/TzUBPRQz11wo+vkiff9+hq/NIFALrxs8WgrCCxmomLsQIEGSj4dNI3t6RzS2jQf+lKiD65PpEaEklqmjcrRE6OoJmntyasFYxh/OZHui8XAuQFZgBjdNOpXDS0/0GXCl/7ckq9XIpJPKBfJrejdcTOkfRws4sKEV0LBI/1xuP6wJE6g2Tzj0P3f1BdwW0MaSZrmH9m/jMcBb66vr11jZ2/yBhoy8S2ybXgk/tRhl9UJJOSXAFd2H99ZucbaxOM43Ydld5D1I+kczUpVehumND+fC9Z5jPEfmWd4aJs9lN0TAUjsmubFhEvjtsOGXbCnArwmFk3s5V8Az4z5g1JnXSMcOemY5rAEquJ2wEeGoEIw9W2dgbNxoIcvyrhwHoL5JPsy2Iw2STrn8Le+VZS7Eed2mlIYkSHMsNKgTBjY5VuSpSdMYi8tQ1oMn/WaX0UNVX6AJpk7aj8SHQtNdcJahdJNHyMpxh87OnR7Curnrh1sYrTbRhyz0lZwXYarGEUt
 y7+Blpfp
 hQoJVvef/yJkWY6Kqmn9njT5F7KId/2z54+Zkhul2+Vy5Q5dj6WLxMA5mCDDE74xt/1pxP3fTrXg12b4C88IazZMajuj4k65tABP6KzYJQZi7tGiOczdK0UNK2CKJn1yarJsec+XDevU3u0gTxG4yAu29fp2vfcXI6muh2+sQFmHEMcsFlqwui3z/bwu2HePjIWc49JjRgFT1uWwyyYGX/93tKGxxmn6zy5WsTPUsWq9G1N5ZzHaS2rSdMCG9HrZAbLFzlnHYposZS4tXWGFsQA2c/HMS+CkCEY03lKfJBnrhG5AHMFNK2eMDXw99WuoMXJ5JolsPlFb1tx9uRB0iJCjUyEMyRI85Zg8oL627pL71Hr81Q64VjBMVG4lWx5vJSqwoM8T0ohsrfOTXabsOzbKnx5jG3wAXNw+4QOj0PSFPJukFqK4eUXlXVcfC8vGWuO3+1oG1IFnPkheabPXnFg24LZuZ1WC9x1gvUHjWOxshEnD9C456ij8hUaSYUWgZlf/1jJW4+9QwO3ED9YffZ1J9WLf13dyw48I+n/stAe2BIU7tPShxTIRuxriXyfShutfIPxu1LvvspXSyMW5W1vmHNcrxcejyjsYRbQulaERaMfSfwxr1LAWbaVDABSm2V2cGhS5enqRNaINWpSoSWt865z1nG61O+NzWiK8K0qJGoxqLRdS0CKChW57H1tBxp7AGLr4QNZBTZvjQbeBrSTxqAlNe2OMMXIvZ1MQSynzBH0hxNLs5uDcT06EGxDP1OvzguZoJwweIx+6zckRiX0cmQM51o8Rt6LXjLcJlb8Q1lvbgMrpcgUblWmvSf4R0gm1f+ddam4WAApl/qSEFyuIH/PX+79IW1UjINmlWfcizKuRJWX46uFGnysiDQr4O7sKOy7HcsVfmUriOrUvjZfUiNlBF1G64kRQsIVrAkdT94oS2Jy8kEViiCLd3BjPxwjTkKxWB1LaDHaPtccFv5aapQ1xX
 9Cbo9ipV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] mm: folio_inc_lru_refs() splits nr_pages on dying memcg
  during MGLRU disable
- [Medium] mm: missing barrier and max_seq recheck in
  folio_inc_lru_refs_walk()
- [Low] mm/mglru: non-atomic refs cap in evict_folios() can clobber
  concurrent access
- [Low] mm/mglru: folio_inc_lru_refs_isolated() cap overwritten in
  evict_folios()
- [Low] mm: folio_inc_lru_refs() loses promotion hysteresis when
  LRU_REFS_WIDTH is 0
- [Low] mm/mglru: mislabeled generation columns in lru_gen_folio_seq()
  comment
--

commit f60ab4b20362a3e3a11b61fa80e017171cf6f339
Author: Kairui Song <kasong@tencent.com>

mm/mglru: frequency guided workingset promotion (MGLRU-FG)

This commit introduces frequency-guided workingset promotion for MGLRU,
encoding PG_referenced and PG_workingset as the low two bits of the
folio refs count and adding unified folio_inc_lru_refs*() helpers to
lazily promote hot folios across generations.

> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index a86f680f12571..3cdad5765b58d 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h

[ ... ]

> @@ -325,27 +351,28 @@ static inline unsigned long lru_gen_folio_seq(const=
 struct lruvec *lruvec,
>  	int age;
>  	int type =3D folio_is_file_lru(folio);
>  	const struct lru_gen_folio *lrugen =3D &lruvec->lrugen;
> +	bool workingset =3D lru_refs_is_workingset(folio_lru_refs(folio));
> =20
>  	/*
> -	 * +-----------------------------------+-------------------------------=
----+
> -	 * | Accessed through page tables and  | Accessed through file descript=
ors |
> -	 * | promoted by folio_update_gen()    | and protected by folio_inc_gen=
()  |
> -	 * +-----------------------------------+-------------------------------=
----+
> -	 * | PG_active (set while isolated)    |                               =
    |
> -	 * +-----------------+-----------------+-----------------+-------------=
----+
> -	 * |  PG_workingset  |  PG_referenced  |  PG_workingset  |  LRU_REFS_FL=
AGS |
> -	 * +-----------------------------------+-------------------------------=
----+
> -	 * |<---------- MIN_NR_GENS ---------->|                               =
    |
> -	 * |<---------------------------- MAX_NR_GENS -------------------------=
--->|
> +	 * +------------------------------------------+------------------------=
------------------+
> +	 * |     Accessed through page tables and     |     Accessed through fi=
le descriptors    |
> +	 * | promoted by folio_inc_lru_refs_walk()    | protected by folio_inc_=
lru_refs/inc_gen  |
> +	 * +------------------------------------------+------------------------=
------------------+
> +	 * | PG_active (set at isolation or refault)  |                        =
                  |
> +	 * +--------------------+---------------------+--------------------+---=
------------------+
> +	 * |     LRU_REFS_MAX   | LRU_REFS_WORKINGSET |    LRU_REFS_MAX    | LR=
U_REFS_WORKINGSET |
> +	 * +------------------------------------------+------------------------=
------------------+
> +	 * |<-------------- MIN_NR_GENS ------------->|                        =
                  |
> +	 * |<----------------------------------- MAX_NR_GENS ------------------=
----------------->|
>  	 */
>  	if (folio_test_active(folio))
> -		age =3D MIN_NR_GENS - folio_test_workingset(folio);
> +		age =3D MIN_NR_GENS - workingset;
>  	else if ((!folio_is_file_lru(folio) && !folio_test_swapcache(folio)) ||
>  		 (folio_test_reclaim(folio) &&
>  		  (folio_test_dirty(folio) || folio_test_writeback(folio))))
>  		age =3D MIN_NR_GENS;
>  	else
> -		age =3D MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_refe=
renced(folio));
> +		age =3D MAX_NR_GENS - workingset;

[Severity: Low]
Are the four generation columns in this diagram mislabeled?

The code branches on workingset (refs >=3D LRU_REFS_WORKINGSET), placing
folios with refs >=3D LRU_REFS_WORKINGSET into the 1st and 3rd columns
(age 1 and 3) and folios with refs < LRU_REFS_WORKINGSET into the 2nd
and 4th columns (age 2 and 4).  Labeling those columns LRU_REFS_MAX and
LRU_REFS_WORKINGSET suggests that LRU_REFS_WORKINGSET goes into columns
2 and 4 instead of 1 and 3.

[ ... ]

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index c1b24e4029e2b..d0cc88bb9e085 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -818,38 +818,207 @@ enum folio_references {

[ ... ]

> +		if (!lruvec) {
> +			lruvec =3D folio_lruvec_live_get(folio);
> +			spin_lock_irq(&lruvec->lru_lock);
> +			lrugen =3D &lruvec->lrugen;
>  		}
> +		max_seq =3D READ_ONCE(lrugen->max_seq);
> +		max_gen =3D lru_gen_from_seq(max_seq);
> +		if (old_gen =3D=3D max_gen)
> +			goto out;
> =20
> -		folio_set_lru_refs(folio, 1);
> -		return false;
> -	}
> +		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
> +			/* Promote second page table access or executable */
> +			if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
> +				gen =3D max_gen;
> +			/* First access only defers eviction of an old generation */
> +			else if (lru_gen_is_old(lruvec, type, old_gen))
> +				gen =3D (old_gen + 1) % MAX_NR_GENS;
> +			refs =3D min(refs, LRU_REFS_PROTECTED);
> +		} else if (refs > LRU_REFS_MAX) {
> +			/* LRU refs counting overflow, bump the gen */
> +			gen =3D (old_gen + 1) % MAX_NR_GENS;
> +			refs =3D LRU_REFS_PROTECTED;

[Severity: Low]
Can this lose promotion hysteresis when LRU_REFS_WIDTH clamps to 0?

In include/linux/page-flags-layout.h, LAST_CPUPID_WIDTH is allocated
before LRU_REFS_WIDTH.  On 64-bit arm64 configs combining CONFIG_LRU_GEN,
CONFIG_NUMA_BALANCING, and KASAN tags (for example CONFIG_KASAN_HW_TAGS
with CONFIG_NODES_SHIFT=3D8 and CONFIG_NR_CPUS=3D4096), LAST_CPUPID_WIDTH
can consume all remaining page-flag bits, clamping LRU_REFS_WIDTH to 0.

When LRU_REFS_WIDTH is 0, LRU_REFS_MAX evaluates to 3, which equals
LRU_REFS_PROTECTED.  Once a non-newest-generation folio reaches refs 3,
every single FD access overflows refs > LRU_REFS_MAX, advances gen by
one, and writes back refs =3D 3, promoting the folio straight to max_gen
at one access per generation.  Reserving __LRU_REFS_WIDTH ahead of
LAST_CPUPID_WIDTH in include/linux/page-flags-layout.h would prevent
LRU_REFS_WIDTH from collapsing to 0.

> +		} else if (lru_gen_is_old(lruvec, type, old_gen) &&
> +			   lru_refs_is_workingset(refs)) {
> +			/* Defer eviction of just accessed workingset */
> +			gen =3D (old_gen + 1) % MAX_NR_GENS;
> +			refs =3D min(refs, LRU_REFS_PROTECTED);
> +		}
> +out:
> +		refs =3D min(refs, LRU_REFS_MAX);
> +		lru_set_refs_flags(&new_flags, refs);
> +		if (gen !=3D old_gen)
> +			lru_set_gen_flags(&new_flags, gen);
> +		if (new_flags =3D=3D old_flags)
> +			break;
> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> =20
> -	/* Promote on second access */
> -	if (folio_lru_refs(folio) > 1) {
> -		folio_set_workingset(folio);
> -		folio_set_lru_refs(folio, 0);
> -	} else {
> -		folio_mark_accessed(folio);
> +	if (gen !=3D old_gen)
> +		lru_gen_update_size(lruvec, folio, old_gen, gen);

[Severity: Medium]
Can folio_inc_lru_refs() permanently corrupt lrugen.nr_pages[] on a
dying child memcg and its parent when MGLRU is disabled?

While a child memcg C has CSS_DYING set after kill_css_sync() but before
mem_cgroup_css_offline() runs, its folios still sit on C's lruvec.
folio_lruvec_live_get() redirects to the live ancestor P, and
folio_inc_lru_refs() never checks lrugen->enabled, so it applies the
-delta/+delta generation shift to P while the folio stays on C:

CPU0                              CPU1
rmdir(C) -> kill_css_sync(C)
  (sets CSS_DYING, queues offline)
folio_mark_accessed(folio)
  folio_inc_lru_refs()
    folio_lruvec_live_get() -> P
    updates folio gen: old -> new
    lru_gen_update_size(P, old, new)
                                  lru_gen_change_state(false)
                                    cgroup_lock()
                                    disable LRU_GEN_CORE
                                    drain_evictable(C)
                                      lru_gen_del_folio(C) (subtracts new)
                                    cgroup_unlock()
css_killed_work_fn()
  mem_cgroup_css_offline(C)
    memcg_reparent_objcgs(C)
      !lru_gen_enabled() -> skips lru_gen_reparent_memcg()
mem_cgroup_free(C)
  lru_gen_exit_memcg(C)  <-- VM_WARN_ON_ONCE on non-zero nr_pages[]

Because drain_evictable(C) debits the post-promotion gen from C and
memcg_reparent_objcgs() skips lru_gen_reparent_memcg() once MGLRU is
disabled, C is left with +delta/-delta balances that fire the
VM_WARN_ON_ONCE in lru_gen_exit_memcg(), and P keeps the opposing skewed
nr_pages[] counts permanently.

[ ... ]

> +static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *l=
ruvec,
> +				   const vma_flags_t *vma_flags,
> +				   int *new_gen, int *type)
> +{
> +	unsigned long new_flags, old_flags =3D READ_ONCE(*folio_flags(folio, 0)=
);
> +	int refs, gen, max_gen, ret;
> +	unsigned long max_seq;
> +
> +	do {
> +		max_seq =3D READ_ONCE(lruvec->lrugen.max_seq);
> +		max_gen =3D lru_gen_from_seq(max_seq);
> +		gen =3D lru_get_gen_flags(old_flags);
> +		refs =3D lru_get_refs_flags(old_flags) + 1;
> +		*type =3D folio_flags_is_file_lru(&old_flags);
> +		new_flags =3D old_flags;
> +
> +		if (gen >=3D 0 && gen !=3D max_gen) {
> +			ret =3D gen;
> +			/* Promote second page table access or executable */
> +			if (lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_fla=
gs))
> +				*new_gen =3D max_gen;
> +			/* First access only defers eviction of an old generation */
> +			else if (lru_gen_is_old(lruvec, *type, gen))
> +				*new_gen =3D (gen + 1) % MAX_NR_GENS;
> +			else
> +				*new_gen =3D gen;
> +			lru_set_gen_flags(&new_flags, *new_gen);
> +			lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> +		} else {
> +			ret =3D -1;
> +			lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_MAX));
> +		}
> +		if (new_flags =3D=3D old_flags)
> +			break;
> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> +
> +	return ret;
> +}

[Severity: Medium]
Can folio_inc_lru_refs_walk() promote a folio into an unborn generation
or demote it to a stale one when racing with inc_max_seq()?

This helper runs without lruvec->lru_lock and has neither an smp_rmb()
between reading folio->flags and lruvec->lrugen.max_seq nor a post-CAS
recheck of max_seq:

CPU0                              CPU1
folio_inc_lru_refs_walk()
  old_flags =3D READ_ONCE(...)
    (gen=3D1, refs=3D0)
  max_seq =3D READ_ONCE(max_seq)
    (max_seq=3D2, *new_gen=3D2)
                                  inc_max_seq() ... -> max_seq=3D5
                                  inc_min_seq() ... -> min_seq=3D4
                                    (swappiness skips flag update,
                                     valid gens: 0, 1; unborn: 2, 3)
  try_cmpxchg(flags, new_flags)
    <-- writes unborn gen 2

On weakly ordered architectures, missing smp_rmb() also allows loading
a stale max_seq before observing a folio freshly placed in the new
max_gen, letting the (gen + 1) % MAX_NR_GENS branch write the unborn
generation or letting the workingset/exec branch demote it back to the
stale max_gen.

Once a folio holds the unborn generation, sort_folio() moves it onto
the unborn list instead of isolating it even when min_gen =3D=3D max_gen.
Adding an smp_rmb() before reading max_seq and rechecking max_seq after
the CAS (as done for folio_inc_lru_refs() in commit "mm/mglru: make
folio_inc_lru_refs lruvec lockless") would close both windows.

[ ... ]

> +static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_f=
lags_t *vma_flags)
> +{
> +	unsigned long new_flags, old_flags =3D READ_ONCE(*folio_flags(folio, 0)=
);
> +	unsigned int refs;
> +
> +	do {
> +		new_flags =3D old_flags;
> +		refs =3D lru_get_refs_flags(old_flags) + 1;
> +		lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> +	/* Promote second page table access or executable */
> +	return lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_fl=
ags);
>  }

[Severity: Low]
As reported by Barry Song on v4 [1], does folio_inc_lru_refs_isolated()
need to cap refs at LRU_REFS_PROTECTED when evict_folios() immediately
caps all surviving folios back to LRU_REFS_WORKINGSET?

Under MGLRU, evict_folios() is the only reachable caller of
shrink_folio_list() -> folio_check_references() ->
folio_inc_lru_refs_isolated(), and nothing in between distinguishes
LRU_REFS_PROTECTED from LRU_REFS_WORKINGSET.  A referenced workingset
folio with refs =3D=3D 2 therefore performs a try_cmpxchg() from 2 to 3
here only to be lowered back from 3 to 2 right after shrink_folio_list()
returns.

[ ... ]

> @@ -5122,12 +5245,11 @@ static int evict_folios(unsigned long nr_to_scan,=
 struct lruvec *lruvec,
>  		}
> =20
>  		/*
> -		 * See the comments on LRU_REFS_FLAGS.
> -		 *
> -		 * The rejected folios are never added to the oldest generation,
> -		 * so this effectively promotes them by at least one generation.
> +		 * Putback keeps rejected folios beyond scanned_seq when possible.
> +		 * PG_active and refs are placement hints; cap refs to retain
> +		 * workingset history without carrying a high tier into the new gen.
>  		 */
> -		folio_set_lru_refs(folio, 0);
> +		folio_set_lru_refs(folio, min(folio_lru_refs(folio), LRU_REFS_WORKINGS=
ET));
>  	}

[Severity: Low]
Can this non-atomic read-then-set clobber a concurrent
folio_mark_accessed() increment?

Rejected folios on list are isolated and unlocked, so another CPU can
call folio_mark_accessed() -> folio_inc_lru_refs() and bump refs (for
example from 1 to LRU_REFS_WORKINGSET) between folio_lru_refs() and
folio_set_lru_refs().  folio_set_lru_refs() then writes back the stale
lower count, losing the concurrent access and causing
lru_gen_folio_seq() in move_folios_to_lru() to place the folio in an
older generation than intended.  Computing the min() inside the
try_cmpxchg() loop avoids overwriting concurrent increments at or below
LRU_REFS_WORKINGSET.

[1] https://lore.kernel.org/r/CAGsJ_4z3q_q-qyWdj85ZkMZvKOsXu7eO6qkiuQcppnd2=
oE3dTQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mglru-fg-v=
8-0-64f81c876c15@tencent.com?part=3D7

