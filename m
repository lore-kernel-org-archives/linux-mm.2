Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58337606A33A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koSciiuT
Received: by kanga.kvack.org (Postfix)
	id 358886B0606; Wed,  2 Dec 2026 04:20:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 32F936B0648; Wed,  2 Dec 2026 04:20:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 21E976B0649; Wed,  2 Dec 2026 04:20:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DDBCF6B0606
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:20:35 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7506A40223
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:35 +0000 (UTC)
X-FDA: 85498497630.06.4E12E88
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id C4D45140005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:33 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=koSciiuT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796203234;
	b=JTGKCd7T6ZmL2esz6Hp7APxJOP9OwHVDcxHXZUGW0jLXDWQeGnK69Hpd6b+VnIMzgt1vQI
	N6IPbJ73lokDi321/G4R8nXWBUHcl6+HidTk9SzHQ7RPUDG0Sdk0NnxO6DRhqD80vgx5oD
	NmHkehyBm2s7dVimFAjiPEEXoTbTol8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796203234;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fNwhSSB63zLrvAeYqL3piKEHaIq7VVmNYcM+BjI4F9c=;
	b=ypy5bWSoz9zsvCtBTbfVKoDpWJYpkGEyBzVjOrCZUl5zuR2xr+OK4g9UwqEC+NexiJ2l7E
	w0ze9VOErsTnDECtLHzfSiKnxtJ7KQaLJgNyhtMYYesugtg5+WHwoOZAEbTfpZxuCWNUA8
	bNPu5nENB8ZaGyiefKQKk4xYwry0XdE=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=koSciiuT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 147F6408E2;
	Wed,  2 Dec 2026 09:20:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8A741F00893;
	Wed,  2 Dec 2026 09:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203232;
	bh=fNwhSSB63zLrvAeYqL3piKEHaIq7VVmNYcM+BjI4F9c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=koSciiuTKGvY3swzaX7e5TuCsmxWZS3iVSA5q92/EdV81HfryCTlUdAsa1Eh8maTQ
	 C7Pd0vBfKlJa4Zx9RXpiI0f35tZJGIYpnUgFZrfhNI33fCFpLFEb0slliQy3c/nmnX
	 Mj0LCVqn1ike+QkkC6LRrmxzwZOM0w2Q0fKA6Rv6BKAjaSGiUP7JxrddrtNCOq/ZWI
	 MJU2x+2JdWmxkPrJkI7sL94TsTdA2CzdUbLybwsFmRGy1ZrC0NvTh/3fOX3+moDuaP
	 97mA5QcRPRjfkRviY6F46Lk4g80FgSzdlFNL6k51L3jlic6GSJl3xdv2Ag+IIYgQ53
	 UB/db5H0M4Qvg==
Message-ID: <sashiko-outbox-245274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 06/18] hugetlb: Optimize bootmem folios that were not
 pre-HVOed
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Will Deacon" <will@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Nikos Nikoleris" <nikos.nikoleris@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Nanyong
 Sun" <sunnanyong@huawei.com>, "Yu Zhao" <yuzhao@google.com>, "Frank van der
 Linden" <fvdl@google.com>, "David Rientjes" <rientjes@google.com>, linux-mm@kvack.org
In-Reply-To: <20261201150801.2239894-7-jthoughton@google.com>
References: <20261201150801.2239894-1-jthoughton@google.com>
 <20261201150801.2239894-7-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 09:20:31 +0000
X-Rspamd-Queue-Id: C4D45140005
X-Stat-Signature: axr8xd7t5y4t6wutesz5jrst7u34zsak
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796203233-812876
X-HE-Meta: U2FsdGVkX18BNStnWKW4tQ2k8QgSw4+S4iZCcKpQbWqeLU8BSKxENj9dOYKmtVqvkzvY5Do9qjZGTxG8KTHDvx6I+YqFwld66tzg+59GEMrYvquBR/o0bP+MDN8oio4JzcuyTQhn0JUlQ2KEgrneCIk5r+036zhx9sI2dBPd3iHgzWypn7rqT0XKMNtamF1K3lIpgVGsXroyfB80a9YZ8Bzn/plJQlQURUrzC+N6Ixr0YS85+qhs/hMRVjfNmaPQ+AIaeIyELb7Wp5VIJJouoM6bk9VVeA+G/W+ihvkTS51G+K49H+dmMNCiWT3tbQYP2pZkHPFe8ZvY+mHcwl01u06ZXMrBrqmIC61Dk57qv4w+5Sv243/9NJhAxNUhmF0M5+89XrZOJckLkeEBm59XzrBQ2l3ifBlQuLAfFiB/JqOIbVRDKhe7irK9qkNYKu5cUtY/aLDKXgGgHUokZMWuqSZmQT58s90yGxn7ArVcDAOZdieZ7rALDQfUstI0VTphdYlHUsNsYxNkwRzyxfFA4z08Q8hG8HzBiJf+htGfyXNpNOHisig6v2C/tQD/bDY43m+nKZLYuIiM3veJpEwgOofHuMXFWAfgFXq8OP0LuFuQL12o5UuFXvtK3awzPMViKsrDkkKSDBxJbsgy27TpcH1r7LaIUW3fiONNKm5OoqLk1Aj1dJbpEzwmDx39xhDDSJuj7/byXn4KVb1ojQijpcvFdjRAeOz/awZzheOegDN10TKdGLPKdmp+lTeAqwkuYoHaTrbUXi91SzaiRDX/WHNaIZaQZwKoxBFPp9eDfo6lvtgPRMs/aLxFhUDoPJ7onKOdztJsBZjsdoDxZqFWxR3NKb7RR/CUzgl56q3xnltQPcQ7VzL5Pz6a80Plh5vMvmHuKhdEnieTz5nITh9V0fKlLZ4Dt8kuSKdM8ovgsOwRGkefPwTwevlKIceX7Gkv1WCZAGgk8Ew2535ubWJ
 5n4gAxR1
 kGKGCq3omQmiqfh4oMh5myhNgLIWEToHj1ky09BiH+DmCPum+/Q/eI0DGnZtvEveJK6t43eDBtc68vyzILIUPlr9Uo/5u+W7g1WoVHu8nLgOW5Z6A9rsH8QXNyMPd9PUw3lbV/IlXoL03UpbJZUqLAgOzF5t0HVvaajFYXKjw29NMoCbVdro2bnOrjvY+kSGPZqiY8lBtHyoPHCOfQW5teVm71fTYuoFbKhWnOdWoNER4NXinC8UaA4WoTNgj3DZEL4XZGfzgPQJwtSKuFoCWC1oEDyAiHvQg35RktWUBmg+TJR73lk0unvZrAen83HhAPXmBs+miG6nQ9auWJYoDl5uZfLsTWAQ0TxtDEGRzSPEOI/wV4/nLCmuq27C8B271l4BGpYFdUcfTCM3Cqks8g+H8qTB7E8BTqMZQYAklKpq8TlvJjFTDeFDn9nS3cJJlld2wQsPSICnycGBPp2vST5zNENfrruSE1ObmDyp8QlOXEzRFx8swNyQaPPSEHODcGMqWSCiu1rkNMxzeUm9KVotYQApIOxipu/7mquPwvgdUZyRhbF2fntsMZ77JD73eRRt9BhW4h7K/SdfMaRBHONVw5kOaJXMYcRpgjaBq3UggGL9EWAwJhGuedGbq9SCDMXRAimmtfkYSI49mD6LyqeKGGbUTWB1SYxbQRtkcZAQk4UMhuKdLAvKQ5pS8ucvxTWaIaQQtFm+2ZkSaFFehLgSrvY4lk7BRyGjixzgxVS463IdpaS9LcZNn0fmsfq5mhaPDuLUM9up+ZOquOFctN6kPC+AqZY9knvGFlQIXrschUcpQCuqnWFAoXZ6N5ELjJuod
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
- [Medium] mm: hugetlb_vmemmap_optimize_folios() locks rwsem when no
  folio is optimized
--

commit 871677a9222b058989a147e4c2acde5f983b9645
Author: James Houghton <jthoughton@google.com>

hugetlb: Optimize bootmem folios that were not pre-HVOed

This commit calls hugetlb_vmemmap_optimize_folios() in
prep_and_add_bootmem_folios() so bootmem folios that were not pre-HVOed by
section-based vmemmap optimization get optimized, and adds an early return
when no folio in the list needs optimization.

> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 8ec80f4501234..df145776aa6b8 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c
> @@ -610,6 +610,7 @@ static int hugetlb_vmemmap_pteify_folio(const struct =
hstate *h, struct folio *fo
>  void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head =
*folio_list)
>  {
>  	struct folio *folio;
> +	unsigned long nr_to_optimize =3D 0;
>  	LIST_HEAD(vmemmap_pages);
>  	unsigned long flags =3D VMEMMAP_DEFER_TLB_FLUSH;
> =20
> @@ -618,7 +619,14 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *=
h, struct list_head *folio_l
> =20
>  	down_write(&vmemmap_remap_rwsem);
>  	list_for_each_entry(folio, folio_list, lru) {
> -		int ret =3D hugetlb_vmemmap_pteify_folio(h, folio, flags);
> +		int ret;
> +
> +		if (!vmemmap_should_optimize_folio(h, folio))
> +			continue;
> +
> +		nr_to_optimize++;
> +
> +		ret =3D hugetlb_vmemmap_pteify_folio(h, folio, flags);
> =20
>  		/*
>  		 * Splitting the PMD requires allocating a page, thus let's fail
> @@ -630,6 +638,11 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *=
h, struct list_head *folio_l
>  			break;
>  	}
> =20
> +	if (!nr_to_optimize) {
> +		up_write(&vmemmap_remap_rwsem);
> +		return;
> +	}

[Severity: Medium]
Does hugetlb_vmemmap_optimize_folios() still take vmemmap_remap_rwsem for
write when no folio needs to be optimized?

The commit message notes that this early return avoids taking
vmemmap_remap_rwsem for write when all bootmem folios are already
pre-HVOed or when HVO is disabled.  Because down_write() happens before
the loop, the per-node padata threads in hugetlb_bootmem_struct_page_init()
still serialize on vmemmap_remap_rwsem while walking folio_list.  Checking
vmemmap_optimize_enabled and hugetlb_vmemmap_optimizable(h) upfront (or
taking vmemmap_remap_rwsem lazily on the first optimizable folio) would
avoid the lock acquisition.

Also, hugetlb_vmemmap_pteify_folio() checks vmemmap_should_optimize_folio()
again after the loop has already checked it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201150801.2239=
894-1-jthoughton@google.com?part=3D6

