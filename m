Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17D51606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbzHQjdf
Received: by kanga.kvack.org (Postfix)
	id D8D7C6B05B3; Thu, 10 Dec 2026 22:26:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D636E6B05B5; Thu, 10 Dec 2026 22:26:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA0E96B05B6; Thu, 10 Dec 2026 22:26:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4A1056B05B3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:26:26 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B51E31A08A5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:25 +0000 (UTC)
X-FDA: 85530264330.01.F9843F3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 04E45140004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:23 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JbzHQjdf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959584;
	b=qG8cCkEdffxq+BDoTL5qpMhkBMXVHnrGKQQJT+bD25hdcuAV94E5W+AYg8Dn1D6Enty8E8
	QJuViR0oeUFp2WWgt9/HKk6vU5f1Vy3TiuJblHXb83qezarOEDvJVQB1CZjaivdfwqJV27
	3DkaGgx3733OkCzbs31TuMFyEbr9DYM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959584;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MS0gT82sPQTVzom3jJVjJe41epfA6pccNTrw+F7GJ0Y=;
	b=qqmNkULjyIALnt+kyEVXrA7N1AkbjO8rMsyVNStCCqiLk7XPN5n7WvFRRdxFUA0cG7Ba/P
	aqm/HLW9OmiC9V6tmBKyfNWtav6179viDBYA8kBthk28DiyUUIxMWDencm31yr4gQ1ITbm
	WltKkdMxc0se3M4aAru3W4Pwu8xZP28=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JbzHQjdf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 48A894198C;
	Fri, 11 Dec 2026 03:26:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CAB11F0092B;
	Fri, 11 Dec 2026 03:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959583;
	bh=MS0gT82sPQTVzom3jJVjJe41epfA6pccNTrw+F7GJ0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JbzHQjdfNs+/EndHB9QaXzFp0Dubm4r2ad20tq8mCEQfZP++yvbH1I0yrDUpveOs3
	 MN30mCT8U5xTJ2cnzV5MM7j3PKbwvtXFsdzF5LuQxArs/URvEmdSSqRPi6ONr56aeK
	 rV54OonoVGqZNt2dGvZs3eU5R+N6a3ULqENZyWNe9K73SrBYSFg25B684+v6KERoRY
	 2WduuUE35ijF2fygBHQOTJCPtzD/hErXuNN9fpvWNAamPtRD8UN7jjmd9X5oac0Dal
	 GynxtKOKsN3bXxXA1MJvIcZD8K8wIf+Y9hh+SJef0tu1s9V6tisZ4NVkdO49gzUNOd
	 3bnC83lOqZTvQ==
Message-ID: <sashiko-outbox-262486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/18] hugetlb_vmemmap: Always flush TLB if needed
 upon PTE remapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Will Deacon" <will@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Nikos Nikoleris" <nikos.nikoleris@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Nanyong
 Sun" <sunnanyong@huawei.com>, "Yu Zhao" <yuzhao@google.com>, "Frank van der
 Linden" <fvdl@google.com>, "David Rientjes" <rientjes@google.com>, linux-mm@kvack.org
In-Reply-To: <20261210032427.1373164-3-jthoughton@google.com>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <20261210032427.1373164-3-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:26:22 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qnu1htg35u97yjq7swwehjizr1mwecqx
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 04E45140004
X-HE-Tag: 1796959583-424593
X-HE-Meta: U2FsdGVkX1+2C9tDriAK65nyJfaFGwJwMLngwFPtAu52PDBbZvg2Tluh/ehUSr3f8URRZmQ95WTK/XzgGoLS96aDoXGtWS6Svtrfn90It6CXI6RUGmkt16iWtgZ1Yg0W/qFDFOnabdt2h+sPXKeY9C/bT1pJ2sQO5XqnetnAIskq8BSlqwDBi8kiEaa3cSruy116kMKc1PgpLXYKULlE4UmkIZApHfajm6/vfG7WJoPsgjjv6nONbB/lUvcOWkim616e1Q5f375toiO26eUNtAoWyb5koD0toYy8P0YnxMO1Ws/Hn45ldWkjrsUOk+ZIQHvroMgLZwcuiQ117LPO7KgYt65D0YGo+11LstWFceuC2b769SdkgFfFvdNGySEYGTn5LzyKIaJLa/B/9tK1DJ3j8D0lJCFrfoztUW4mz0nj323iy6WY8KcxU5NEJfx0uL8LQkW4PDCvHp9NNmolSlPn6kZ5gnDlmS87HbYoN9xoASt6ftww12nb0buHjgt/nlR9WBNRR6/4i18VzJIoJv/jEpcFFaSxTa6InPqDghkob7F3NOB3BtO8qjYSAsSnPqMdHxcwMgp+8pheg5fHDtALrJnYHPq5DqGfaO4d/Xq+3WjYiOuoxFLaK6ngPJ18boRDW5C6lIFAMlCHP1U1aixu9YNwP2Z0nN74+JxZ4JEwPcwE//HwKaGdlQ2h8UV3R8qqBmNKpdit6xefUK80xlgQhQ6phOYhAhbWCq7WqgvU9RC+J1QUjoF38ZDsq4+wEZbCTNSxoZ7cplKYjtXLK0oxIRf8GhiJMjJRywDIcOwrOX3COxIAUxQ6RMjhPlOREkBfGsGd32UOOLfGnO5cl/jmuqL9pWVkiMHZGNGv6DXWqqt2ccziWk20LEszMf+Re/BO9XF5wRAHieI0WQcexsRBTFxoTH4Mg5ZvakC45croXbVRdorVz4N/MpPHNAVn0JeTXk4nNBNC1/hWEac
 HWJJsw6T
 7fUz4W3jhw6GsAAM0/yYK0LM78XRupEfSc51WAc7/c5nC/jwFYVFHa9F+r8jNHRUdgr9NLv9KDS/qK8Vim9DEipSPeiPLnAudPijzgfta675MGz88CFl2gH83DxyQW1tKwixvxx+2uy5VtXjs1H919IOvkKc0DeucVD0moJmvxi274gt66M5kVPvHdn8oypEc8iOI/I1vYz1vYsLwWJcFcwbdK35H6P1QWooeM+nmp330/2aLmyPpxthtncFdn2gWNBLSXBCdp+rjkBj59geCTjEZ3VPrcGsxQEEGeFHHQNBOYpUKnfEjNTv0bFT0lDgZ9/a7tF3EnIlxw6Vxu/jdxOC2PZjej6WIlwieQT+JmbdubIAUKmurvYXTUaeahC50F/4JiBOwn4ensmf8YGVVhwbRfd/eo0lP4EHP1T0ItVEyG3pl7A6dhgsoxUPXuY99wUfERXLCAjkQnrH3NJ2HAKwqnKYMm/wp0VdMLxGI9q180hskcCRPzgZ0otiwIm2lo7fpjPGqotRi/b2j39HglJQCgcOUM9FAA9GK7h++dWmPad1Dw35DwccogN4+A/iqzIgR7mCy+dWjKmiKa7+qTsXBnvXLuzEnJ6v8OWBqBTuCPbKYafPJY34+zQxWk8XmL1J6nVR9fb2s0BH18ddAfp7CxWL2cQsEKtEH1GSHQQ2yzsmnVEeTpmJEGRMWUUbXeUvxGTMYrdbvvd5aIdhWvz2ivcqt2EiVZKt0U6nqKIURKTr9BCejseW7wU7s7vlW+xivWGFQ2j9T7yaKHoVs0xx/X7aRe45VeWYUlOiBhRjxDRct9td7cwh+JiwVe32xBpUeKucYhL0sqC/8twBfQFNnxA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/hugetlb_vmemmap: partial HVO state retained in
  vmemmap_remap_range()
--

commit 161ced9ba7195b7ae01af5c607db2f544d0761d7
Author: James Houghton <jthoughton@google.com>

hugetlb_vmemmap: Always flush TLB if needed upon PTE remapping

This commit updates vmemmap_remap_range() to flush the kernel TLB for the
already-walked PTE range when walk_kernel_page_table_range_lockless()
returns an error, even if VMEMMAP_DEFER_TLB_FLUSH is set.

> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 336b1405cd6a3..15c87c001f40e 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c
> @@ -163,13 +163,13 @@ static int vmemmap_remap_range(unsigned long start,=
 unsigned long end,
> =20
>  	ret =3D walk_kernel_page_table_range_lockless(start, end, &vmemmap_rema=
p_ops,
>  						    NULL, walk);
> -	if (ret)
> -		return ret;
> =20
> -	if (walk->remap_pte && !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
> -		flush_tlb_kernel_range(start, end);
> +	if (walk->remap_pte && walk->nr_walked &&
> +	    (ret || !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH)))
> +		flush_tlb_kernel_range(start,
> +				       start + walk->nr_walked * PAGE_SIZE);
> =20
> -	return 0;
> +	return ret;
>  }

[Severity: Medium]
As reported by Muchun Song on v2 [1], should this change and the follow-up
patches in the series avoid introducing partially optimized HVO states in
favor of all-or-nothing semantics?

Subsequent patches in the series, such as commit "hugetlb_vmemmap: Leave
pages partially HVOed upon restore failure", still cap cmpxchg retries in
vmemmap_update_pte() and vmemmap_update_pmd() at 16 attempts and leave
folios in a partially optimized VMEMMAP_REMAP_INCOMPLETE state on failure.

Muchun Song objected on v2 and v3 to partially optimized vmemmap states
and asked to keep vmemmap_update_pte() infallible, noting that without
fallible in-place PTE updates this partial-flush handling and the
follow-up partial-HVO patches are not needed.

[1] https://lore.kernel.org/r/B8A44041-1516-4405-976D-534AA2412A49@linux.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032427.1373=
164-1-jthoughton@google.com?part=3D2

