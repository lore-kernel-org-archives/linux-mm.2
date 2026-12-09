Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFBDE606A336
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itaNbEWl
Received: by kanga.kvack.org (Postfix)
	id B81566B05B0; Tue,  8 Dec 2026 21:26:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B587E6B05B3; Tue,  8 Dec 2026 21:26:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A95846B05BC; Tue,  8 Dec 2026 21:26:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7975D6B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:26:20 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 13EBD120299
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:26:20 +0000 (UTC)
X-FDA: 85522855320.13.3F446F4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 681CC140002
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:26:18 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=itaNbEWl;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796783178;
	b=fIRR/BPMsA0WOq3T1d+/ehKWUCaNERjvIzRH8ZyRA0T3j6vICZzmUR9Q05rVvpvryCK/nr
	4Ul+6ta/C5BPnVgCS884BLnIxJVbElbKqoGB9lrGXzhRvExF/lt6NOWRRuTo2jUY2rb/oV
	x6uMf7+fh+VRuJyq+4wTGn5j1rbk/mg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796783178;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=344RKzbxQ8vqUul6R2b613ycq0iQQT5fI29Sgugg9eg=;
	b=pk933ll9U8zrLMZMlXchyTkN23QNCP0uhezd0JEY/qemh1UPDnxI0Pq2bpbDtWCV0ELC96
	z7gf8pZA04LJaYWv7h5WTBtnPoWP/0O/UXwP2u0qjUjGK/lj7RKTThkk+ekWiKOYfudMxc
	IrE3gCvygeB72zypQrufv6YRBiTteOw=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=itaNbEWl;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE64345026;
	Wed,  9 Dec 2026 02:26:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51D071F00A04;
	Wed,  9 Dec 2026 02:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783176;
	bh=344RKzbxQ8vqUul6R2b613ycq0iQQT5fI29Sgugg9eg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=itaNbEWl2+IumoeeBg9yuSRUQYKnZ4iRYQFkBttVs4fK/G7DqSE0drH7BrNLfVdq5
	 /VUJ9mnsI5EuZHZGiTr4998ZbrY/6LjuSezvD7EzUOHY/AcowFFW1hTCUMbg2koHvM
	 +lBsrspuRRcEYvE+cHgXHuFjV7ZPoZwbImmciaARJwS29pOnMFHdTpCu4ZcnisM23F
	 k43u7GdpS9rUauUcHcZophVH9tJQy63Zt/2EK+1zd5jgCXtzklKvhv/UhFrwSfQTch
	 xWgWijUZRl3FgeYnnfaoLQCx8q6PnVBtf683OtRVKgh3nrygUD4dwjuLa2V6uJ1PNR
	 yLuFZEQI03HgQ==
Message-ID: <sashiko-outbox-257858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/33] mm/hugetlb: free surplus folios of other nodes
 on free
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Hongfu Li" <lihongfu@kylinos.cn>, "Jinmeng
 Zhou" <jinmengzhou22@gmail.com>, "Mina Almasry" <almasrymina@google.com>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Naoya Horiguchi" <nao.horiguchi@gmail.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Mel
 Gorman" <mgorman@suse.de>, "Hugh Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Dave
 Airlie" <airlied@redhat.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Andy
 Whitcroft" <apw@canonical.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Andrea Arcangeli" <aarcange@redhat.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "Jann
 Horn" <jannh@google.com>, "Guillaume Morin" <guillaume@morinfr.org>, "Yang
 Shi" <shy828301@gmail.com>, "James Houghton" <jthoughton@google.com>, "Rik
 van Riel" <riel@surriel.com>, "Harry Yoo" <harry@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Peter Xu" <peterx@redhat.com>, "Sasha
 Levin" <sashal@kernel.org>, "Kiryl Shutsemau" <kas@kernel.org>, "Christian
 Brauner" <brauner@kernel.org>, =?utf-8?b?U3RldmVuIFJvc3RlZHQgKEdvb2ds?=
 =?utf-8?b?ZSk=?= <rostedt@goodmis.org>, "Hongbo Li" <lihongbo22@huawei.com>, "Gregory
 Price" <gourry@gourry.net>, "Zi Yan" <ziy@nvidia.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Rakie
 Kim" <rakie.kim@sk.com>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Byungchul Park" <byungchul@sk.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andi Kleen" <ak@linux.intel.com>, "David
 Rientjes" <rientjes@google.com>, "Joern Engel" <joern@lazybastard.org>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, "Gerd Hoffmann" <kraxel@redhat.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Chris Mason" <mason@kernel.org>, "Jiaqi Yan" <jiaqiyan@google.com>, "Jose
 A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-9-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-9-c58829b0625c@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:26:13 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 681CC140002
X-Rspam-User:
X-Stat-Signature: f1xenn9ss8373m14a3p5ddzijngfsrbn
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796783178-66573
X-HE-Meta: U2FsdGVkX18NlG/YFsg9iVc8uVxW6N4VjeexBQrz/UHtSONTCPDgmovq58PehNFFpwynVXbetvqzCFLry6HESiHBLJvGjLVNvOsGG5wPtQloJAw3Z41Uvyy/a2qFheYqEm87Vkd9D2vIPaFX8o5H/5blmkpG7FAdfO8wgcuEexicPJrdSVYTNML2dftpnHxmJ4McInEeOQKTteqIPRMpzfDt6ESZWxIcFleV7R6DYIWRbkNq3Eo+tvkfNq7ws81SCiVzBG+IcoUFsKG4D91b+JSB9PsCmezAlwv41ILcVilXh+4bZuomuwIJachVQRB1nOAiZ6gr61TB0R7eGRNr9hDZBuTgh0uM7CGzAuNvBPRyFIQNuPiJljABIU9EEMJQRUAwiXApqIzC+KK7as7IoHviPNJL8P703WPoa/dV1bJo4T6gIrvdt3teZbXH6ZvMPYRGZ87ujkeCPadCK9kB32XP/2PTbTy1fhC3C6eYQJXxOM+T9SMHpSIasfRNAPwEUo16OCybI/bjzMsKrcQtI9+53IpX4VvICfpwo61BfFlWlrvludzfMTVpMd/k3LGfjmP2/gjSWTBGPaUr713sSbfWWjd0pou08iITaUetiRScMYwYfbJVMTrXqQyN52tpXaPv/XpaCiqfyT7T8zzj9zxdjJvM9h6VBQeroGBvlCUOAo/Qf2RG1pK2T0i6KcU2/4Bz51WMTZdKnmZtihz7xr5ceYZDTBWTv2PrOLX1GN1pOCM9ogfE6pmPSq/YoB10j3blW3pVKlX4Hzza/5izZZecRbPbdepNG7bXqF4DhUgZrECD0TDxPRDVN2smJgZ7rI1FqNPnp+7LGing9QUNDwrqYpvmsnXuqIjl1ouq7SJGinFS6r0OZE/72YUyDXeizD90FqTyuptb2sKPygK2SpUaVDgJ9REIVkH9bGaI9Q5Dxqg+WJ3WmX7hnckqyyJRAKfwNAZIa8qGoIOg9ti
 jNSDCJB2
 FSJBv2e3pt4LM9BLHhHVqOWJgGMUPIC6fJIa54H4xLBPojEk7RAijE8CqqZHlJmQhczdakWiaPo3AavfxvSHtZHOvGrxAnW0LXNfl1h5zSw86fOjFx/PhUa/Ps231F5V3JbR6+s4CnxpwYg0QABHRezTk7/R+Wbgn0k4S6Wk57abai6wqyK6efdKDj7eo5MHZ8mb4pzQuqvlS6Un5lBpwJlaR+0mF6DU8Hfg/PGsavvU4THoQ4W+A7a1MDKfXA87Rx5jZ9lIaeer40BVh/wfaj7B/02S/z3X6bNXB8DngLIL6ApmxOOfPiFyJCqvBulFa5ebxm2ecMmHdBkvrGZBK5F8rulukcWMZ8pPcqJlHZMYdBMAPU6i/n3cpnRe0rh2a28mqQlr8M+sV5fCvR3+NwBZi/LZ/MkS34XcxDAVChQy8PX6HpOuy90AUK+jtWmEpaMA9TTvR9RFmzY8L6IpLyHssuIufd/EGL3H5d9RErWVzu7SQFzDMqeYfj4FWzJaKRoTphNdfESOHIJ3HBZezJ4998prnl7OnuSmtUT64ews87gxdM7CsBgiWyVjhsUAB5s5DubtObCJuryY3uYj1ltFFncNeImg6pNAf3QrmMWxzZfTNamkZ9KpISYj9aA9OMEa0GAGCXW9VhvZTzHcql4a9ZXn/0d6HvplxWAy6v4b1K+ZRy1uZqmgcBVdyx0Aq2/QPhnPeWYSFIiUGlTSIaPZ31srcBUmg/ArqrYVvyXdEPyHhE92mnT4Qb1GJqYZydycONLj0f/R3NAQtjoPAZjLZGJ8cQ0DuNDbNWVqv/4llXFEzkKP9TXs14vLShX598B0rN52PiXH27yxue1NzZJIawufWfejE74IbgMlhIBdVrHpCia3iR6YwudZgwx00Huap
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: repeated O(N_nodes) scan in free_huge_folio() under
  hugetlb_lock
- [Medium] mm/hugetlb: free_huge_folio() only checks head pageblock for
  isolation
--

commit 77d1b4bbad5642ce36bbe3044f0929a8959ccb66
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/hugetlb: free surplus folios of other nodes on free

This commit updates free_huge_folio() to free a surplus hugetlb folio from
another NUMA node when keeping a folio on a node without surplus folios, as
long as global free folios exceed reservations and the kept folio is usable.

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 662cb87fe740a..3a6b1af3f5c75 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c

[ ... ]

> @@ -1815,19 +1818,40 @@ void free_huge_folio(struct folio *folio)

[ ... ]

> +	/*
> +	 * This is not a surplus folio on this node, but we might have surplus
> +	 * folios on other nodes that are no longer required, as reservations
> +	 * are global and surplus folios are per node. So free another folio
> +	 * instead.
> +	 *
> +	 * Don't do that if this folio cannot be allocated, because it is
> +	 * hwpoisoned or in an isolated pageblock: we would replace a usable
> +	 * free folio by an unusable one.
> +	 */
> +	if (h->surplus_huge_pages && !folio_test_hwpoison(folio) &&
> +	    !is_migrate_isolate_page(&folio->page) &&
> +	    h->free_huge_pages > h->resv_huge_pages)
> +		surplus_folio =3D remove_pool_hugetlb_folio(h, &node_states[N_MEMORY],
> +							  /* acct_surplus=3D */ true);

[Severity: Medium]
Can this trigger a repeated scan of all memory nodes under hugetlb_lock when
other nodes only hold in-use surplus folios?

When another node has an in-use surplus folio with an empty freelist, and
h->free_huge_pages > h->resv_huge_pages, every persistent folio freed on a
non-surplus node calls remove_pool_hugetlb_folio().  That scans every node =
in
node_states[N_MEMORY] under the IRQ-disabled hugetlb_lock and returns NULL.

During bulk teardown via folios_put_refs() (such as munmap()), this repeats
the futile scan for every freed folio, inflating hugetlb_lock hold time and
contention.

Also, is_migrate_isolate_page() runs before
h->free_huge_pages > h->resv_huge_pages, so the out-of-line
get_pfnblock_migratetype() lookup under CONFIG_MEMORY_ISOLATION happens even
when there are no excess free folios.

Checking h->free_huge_pages > h->resv_huge_pages first and tracking whether
any node has free surplus folios under hugetlb_lock would keep this O(1).

[Severity: Medium]
Does checking only is_migrate_isolate_page(&folio->page) miss isolated tail
pageblocks of a gigantic hugetlb folio?

When offline_pages() offlines a non-head memory block overlapping tail pages
of a gigantic folio on a node with no surplus folios,
start_isolate_page_range() marks only those tail pageblocks as
MIGRATE_ISOLATE while leaving the head pageblock non-isolated.

If that folio is then freed while another node holds a free surplus gigantic
folio backing a global reservation, free_huge_folio() frees the other node's
surplus folio and drops available_huge_pages(h) to zero.

offline_pages() then calls dissolve_free_hugetlb_folios() ->
dissolve_free_hugetlb_folio(), which fails with -EBUSY because
available_huge_pages(h) is zero, aborting memory offlining.

Checking all pageblocks spanned by folio when
folio_order(folio) > pageblock_order would prevent freeing the other node's
surplus folio in this case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-hugetlb_fi=
xes_2-v3-0-c58829b0625c@kernel.org?part=3D9

