Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E6FC606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8VCaKrf
Received: by kanga.kvack.org (Postfix)
	id 9D78D6B05B2; Mon,  7 Dec 2026 01:39:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9AF4C6B05B3; Mon,  7 Dec 2026 01:39:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EC6A6B05B4; Mon,  7 Dec 2026 01:39:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 156276B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:39:48 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 920D2A08E3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:39:47 +0000 (UTC)
X-FDA: 85516236414.13.92DC43C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id E8262120005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:39:45 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c8VCaKrf;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796625586;
	b=Nfb4gMFnhJl6SqqfuNDrK5VcR4JmUPA39jMCxOsYlQC/fMofpTetLALGKydzOCplbOGgYJ
	jjlZbWeFHEDmiN7ztngZxLIs+yhVECHMZKllWStoWx8YvDQSRknfmUbVvZzG2u4r4zN2tt
	MKdEGCEH9/aK/3t+vBouPii+1Wrfklo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796625586;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GZ5T45oBoiIDERWvDKbMZyITDN+CuBNrgi8t/QzHfGg=;
	b=3ZEsNMHBCKRvwKFaSjLazUBPsdxjTOHNFqM6H6LGZvw/vZk5/rxdSIAVI95NFWYNs7CP5V
	g4z1Fiyj1grmQUjUrhU6u74uFY4HoUesr7SDQBIPNbvfI8eOqddt175XHSL+sV8fTn6BnC
	JP+t/HcXBTuQRKxQaUkmZn09XkWA7jw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c8VCaKrf;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8302561CF8;
	Mon,  7 Dec 2026 06:39:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFDC51F00936;
	Mon,  7 Dec 2026 06:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625584;
	bh=GZ5T45oBoiIDERWvDKbMZyITDN+CuBNrgi8t/QzHfGg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c8VCaKrfHvk1ztSGROrmsjZ6NNHtFb4slZ+ByF+CQCCpT9BhGTyoHIFMJIxP/zly/
	 S1c9QJEOg1v5ewzXniGoNOR3awc9VUREcRCZm3nDUTo7CmR/2vXxqxJgI648tEKFA2
	 JvZkqFz+GMC50jyb67XK1vtWVV10GxjyWdpakOn1K5KIapsvzHmlfLVQ9IU09i52IU
	 Irsv4L77kezaXNU5Cdcq8OmLMi2x5gPKgeUWWuItBe+qu3B+tor3kpLVQFm1iJe8rV
	 W6g1RS2/MBkHvX/ZLCh6RUhjgsvhsPEnykzGsjdsU21uvJL3FfoNY41BboyBNcw5fM
	 ibj5TgEPPG1pA==
Message-ID: <sashiko-outbox-253412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Lance Yang" <lance.yang@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261207060713.11094-4-songmuchun@bytedance.com>
References: <20261207060713.11094-1-songmuchun@bytedance.com>
 <20261207060713.11094-4-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:39:43 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: E8262120005
X-Rspamd-Server: rspam03
X-Stat-Signature: 9z4ku6x7nnm73shncmxjyt7oe5zhkifz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796625585-514457
X-HE-Meta: U2FsdGVkX1+V28wEWuvkhZYrg6UCnpR/UiYLuqdVDHwNLxuE138Tju3Zz6vlkD3tMvie/PwXi9kUQWu2V1CnDkYcLEiHvJCLjsD3yYnQkmgWCOAmz7tAHr9uurmM6Q789Hkv/rUiWl4wvRV/10VSw4TYBdZaUdYdC4FEHjav011Ztme9cjwUcap+vdEE0O7JAPWtQxXZXJ93ZKd3FVVNai+klud+sC9YQIahPPyzDPcbR2LM2QvCBsS4TCDpIs3kN+fOx3hgy99312EdO+WYXS8OaJ7+9etG8n+NjVTIbAw5yrwHkdwUpZnv1d5Bwihzx6UKAQdEZGwjGZvZw2bzrzfgGRqVHoXAkcGVwHBUxjkXa5yNXaPt/uQuUin6kaRoy6SHrGySs32rdMBOv+RvZpxQpdOR4nXaRve8lY0ctnNkraRki5iAWsi16Af2lcgWmXHGnRFgiTvSm9q76ifOEUGZvv6IY/2DTT/77LzcimkrbSjm8QI45tb9oNDLmiCtKYI0+fhqiaG3oq3WYDmomkWA+JIz7fVSvpBfE+lKIiY62XRTwHdc/BJjxumosZF1sbPu5NcktsO4HQLmPE1Eb2sNh4WzDovGGF4+PLDNcvmDYGluL7gxrShpFJQdlJJFPaKD7S/RqShm5hlm2rTmHmZrxq2sUYeJZII8MbOmFR6ODrd/yK08lb3q5VHmJ2BSxEyi7RIAVuJGQndo0bjdekycxgZUHCfdR/FP/BgK8qBFAvk47AmrZHF5zly3XwrwTYyktcUgXTALCfCHx3U8cuaD/RCpWDUK2EJwc6+MqVe0d74c2+MJeJnNX8wUqcq27LcVIByavRlSI6/M49QK3W94Pl4ZbWX8VInkPuUidWIMRWQLtaqLEJEqYB+tLSTA6/X1g9xczAaatunVKunkrzCb+XlVD3SJ8czXQG6J6dwBnR7xQVlHI25sa2HS2ltziQp16xJg8v+SJnmyBHh
 wAM8HsDo
 9ManQxydg7mqE3mYON1yrc9GzymM2WfNQyLgVzTprB25YnFgn8HiyvanXxbGyIpsN2WxaMnognECUAWDlPZM8DpbIqkTsrLMaDltu4pFxLlTAlyLbqyDh3wXrqbJfepRNOSMMWUH0mNUcmaWMHDS10Yzxl+vYStJvCO+cgOpMDb6M9gnXyRt9qGfbz8LhnvPaP/qDupro2mS9cxjweuscK5t4O8YZv7+r4qqc/uf0As89iRs5rK5xhLOUZiF6QY6H7VLcarSRP84JnsHEApwCB+KGBOIieteButxf0VSwZ2SKHgVnBESZEyVbD7hbgMcLrsokni6HO7ptYhB18e3FzUlQT9Bc7V65LGLQ3BrXbRj5vSaPMu39FMlU3mtHACoENndWWnHe9lpzXav1EnHsk1I9aJ9aeHsXcLuC9V85fyGoB+Po4ZAXEUTbfE54o2oSQ21eJ3xvR+QEQB8vw0uYIaAxVOjiJZsC7Z/7l1Mkhgq/nfjjlHHGt0FbKKLjzjMI+9VXJQ2H0AApDKJJfrjndREYFgyYJ8vNVMHr54xG08Rn7C9ng7dm3CR959WoIzFiu98x0uLNWlt5hZmbzsyL/X6nlILqQr6oYSeo+EaygBhnhA2rGDqWnQHhXvaxTVJB17rEy0n5ffeYng1WwwWGmg7gOGRoqn4TAr6ak9C74vj/EfH1vjBYO/xIrbFRZyOAd6aYjAea0SXmGVNq9ahKYdXCcnbjFWuFti+idBmdHpSuvZpg4ZjLBXILfbzSuejLa50wGWLuW//5Nmm9W873Zm8b78z0/okf94tng5/xsXbuK7K15VAJNxsEZUXQny7hHOWRD6H0xzzI6YGHmjVh4ljb5ON+HgYffKBzGEalS8NzQ9I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: cross-page vmemmap reads in remove_hugetlb_folio() under
  hugetlb_lock
--

commit 9cfff416383af41ac15dd07bf3323510634916db
Author: Muchun Song <muchun.song@linux.dev>

mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized

This commit removes the HPG_vmemmap_optimized hugetlb page flag and
switches callers to derive the vmemmap optimization state via
folio_test_vmemmap_optimized().

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index a0f25fbb1a74a..e5c1f2a7e586c 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -1510,7 +1510,7 @@ void remove_hugetlb_folio(struct hstate *h, struct =
folio *folio,
>  	 * pages.  Otherwise, someone (memory error handling) may try to write
>  	 * to tail struct pages.
>  	 */
> -	if (!folio_test_hugetlb_vmemmap_optimized(folio))
> +	if (!folio_test_vmemmap_optimized(folio))
>  		__folio_clear_hugetlb(folio);
> =20
>  	h->nr_huge_pages--;

[Severity: Medium]
Can replacing the cacheline-0 bit test here with
folio_test_vmemmap_optimized() add cold cross-page vmemmap reads under the
global IRQ-disabled hugetlb_lock?

Previously, remove_hugetlb_folio() only touched cacheline 0 of each folio on
!CONFIG_DEBUG_VM kernels.  folio_test_vmemmap_optimized() instead reads
folio->_flags_1 (cacheline 1, via folio_order()) and performs a volatile
test_bit() on the tail struct page at +PAGE_SIZE in a separate 4KB page.

remove_hugetlb_folio() runs in unbounded O(N) loops under hugetlb_lock with
IRQs disabled, such as set_max_huge_pages().  When HVO is disabled at runti=
me
(the default), that +PAGE_SIZE tail page is cold, adding DRAM misses and dT=
LB
pressure per folio that extend IRQ-off latency and global lock contention.

Similarly, update_and_free_hugetlb_folio() evaluates
!folio_test_vmemmap_optimized(folio) before !atomic, so the volatile
cross-page read cannot be elided for atomic=3Dfalse callers right before
__update_and_free_hugetlb_folio() checks it again.

Gating the hugetlb check on CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP and a stat=
ic
key when HVO is disabled, and checking !atomic first in
update_and_free_hugetlb_folio(), would avoid this overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207060713.1109=
4-1-songmuchun@bytedance.com?part=3D3

