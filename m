Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BD7E606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yz8waYY6
Received: by kanga.kvack.org (Postfix)
	id 6EFFD6B05CD; Thu, 17 Dec 2026 15:07:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A7376B05D0; Thu, 17 Dec 2026 15:07:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5654B6B05CD; Thu, 17 Dec 2026 15:07:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 283B36B05CD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:07:38 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 93829A7B7F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:07:37 +0000 (UTC)
X-FDA: 85554560154.13.806C550
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id D0923A001A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:07:35 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yz8waYY6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797538056;
	b=YLENgyQ/Ma+7DTFw0hPuNGcxByh15X7Gts6IIhdkx60PlI4F8rLcIQhBBJvyIbAaNrvQSl
	JdCXxL9P0DducurFZuLN6lZNS+PbbIRXpZBrMsP5rCSHuIkwytLeLtO8iYjCGjoEq51Ild
	kLdFARRLnFkykKUqsJR2erD++XW0XSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797538056;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f93Ahvu0YtwSLR8nmY6o0dzGY81lvWqo6bfuuO6yhV8=;
	b=u5hDzstiXZbb5YOpj/pwY9kgxU7gGr/4Eea/FLaWANaeGV4takAlo15+MyBLvWW1/qDRHI
	tRQHdxMM7UbojIUFsoYQGcUPo0AeYtIdYR3XlACckPFG5cO8xKDPYV0Sgmkybw6kQMnZ9W
	RkWw+gp4jOtL5fPEU8x7/sAL9QLcK/E=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yz8waYY6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C08143D97;
	Thu, 17 Dec 2026 20:07:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086851F000D9;
	Thu, 17 Dec 2026 20:07:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538054;
	bh=f93Ahvu0YtwSLR8nmY6o0dzGY81lvWqo6bfuuO6yhV8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yz8waYY6yVFAnSf4CFX9ZgmWDPtfOBykMgP1rFgbK7MMqkabnIwDIKvdyqdT3/j+I
	 AspE211jdGgbdLq5VjfdW/ujUnQwMoqGIT98ZpVQgPCtSi7u5ILYjLyj8P5sz5bG3Y
	 ukoftH6pLhZR5XFNo1fzhRnVjyqD7KmoJfJM7r2V/2w5CW0LcuPiRwFf9FckoFvCHS
	 ZlNsoHkJ9vRxtLUhmxnp1h4jS6kquIFOWskOqBBmTc+iOHVaM5G0VH2Q09lw7aHhqp
	 GK+S2eM2zyj+tYzcsRq09F3U6P+MDlXrxibHirKhhOEsdXJxC7EYEL7f7cBuQANnQl
	 5yjCNM2KutGRg==
Message-ID: <sashiko-outbox-276120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 08/26] btrfs: use btrfs_alloc_folio_array() for
 folio allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi Yan" <ziy@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Johannes Weiner" <hannes@cmpxchg.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Alistair Popple" <apopple@nvidia.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Barry
 Song" <baohua@kernel.org>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Byungchul
 Park" <byungchul@sk.com>, "Dev Jain" <dev.jain@arm.com>, "Gregory Price" <gourry@gourry.net>, "Harry
 Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Matthew
 Brost" <matthew.brost@intel.com>, "Nico Pache" <nico.pache@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Rakie Kim" <rakie.kim@sk.com>, "Rik van Riel" <riel@surriel.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Usama Arif" <usama.arif@linux.dev>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, kexec@lists.infradead.org, dri-devel@lists.freedesktop.org, kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org, nvdimm@lists.linux.dev, "David
 Sterba" <dsterba@suse.com>, "Chris Mason" <mason@kernel.org>, dsterba@suse.cz
In-Reply-To: <20261216-add_pg_folio-v1-8-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-8-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:07:32 +0000
X-Rspamd-Queue-Id: D0923A001A
X-Stat-Signature: 7w4aoenzwqzwxrbz44tewgc634586y3u
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797538055-968511
X-HE-Meta: U2FsdGVkX1/i6WW0ElOnZGdSxMKlgB2a6jrkU6UAY+FNcWTxFvJOyoIDKWmykBplU8TPG1VvqG1/s9lncEg8VIvSomMtRkjdUKUAFgsZMAG0YwbIM5gVB2VWvR/kCe8TvL0jiwJ8fkQfw8jdID7cfngyr2vV93tkfQq/UvAUFP6PLw9STs+4KdqjPqnZNBdEuu02zg7fV7R29zlvGCH3/is7DgEnTDcnjZrFWPyVR9jJFdxp1eH+dYl4TPJbCogzERcaThkDBJfUYW7bi4xfE0ZGWsDhAeEBrVYZtTh49AcvRKIoh38xfkX6J59ySiWJz87Z+FREPE09KwQAJZsoyfTz1/DyLnQi3WKHd0NI1ZZunw98fCyl9rvsSscNq/zz+8mKHhBIgJe5TRO6s7PHypZqIEmpI/62rs7F5v+yJ8r9hBwhMjQ0aOqX39WwjQkVHhfbL8wpE7Rkc+tM5q4A17xoh698c0VeoDAErtgvSiHnhbsDGp1FXnSrPCJRM7GzsisW+lsmVL5LZK0v4QvP2XnfZrComHnMDV/OkigwyTnmkJhF/LwKW7eAulcxQxRRJlJWVCcazqhv6o3etn5bKO8FkEZsdDDTHZKCnytgXwd3mCk6evkQx1Wim840HhsBPODt1i0s/xYDA5jIkafR6U6BC6f15Q6xhCSX9jQnrhkxFLj/HmlU10kXcZBSduUJ2kZ9ss3ZOr6Ce2dfOpUAwqdSVixyhnFVNFiXVhGcnN2w6f+eKaUIAIWDWS8iZDifa7XspVw9SG0asH+48qF240rGIlPVAEQQdMAuk7cZr0yaKdZwlksgaZOB14zs72c1KONeDXOFVmKM9ZV2XN1kM8jkuye+SpCNMHCKjUTy297fWWgp+kiFEqkfoOTCXmaZlRIcPL7AlqOJOwjy7mPDFVlITlG4B7mXoBLNL8uq5BSjEO1tLoIhtTNrfZr3krnEOtfkLavk988hRwghqDn
 lSsg/pSQ
 8ejqvPzIkeWTq3Y218SJMobqgvdha33XAoGG1ol+Ul7qi5S10WvNBPgdqdJPPjzDyBcIkbuLeqUkbI/bDyddRaggYmijJngIRNZVlZTddggBTDLlgyKPggEht8b2JOIo7j6TdEs+EdHwZ6Q5ijHgdIFs8a/1Iqb8RQkgD+fm5ITpPnweoOahAcYcUwZoH9Svoq6MghQCccA24IN3qF7YCv5ZVqxhamAceAbqPHm6Jgc3iZuSr4saR3UVrQkG34xy0x2rZ2nyGvP58Wbfhb5NRqsDYm0kXip3EDnSRXHbcOpKteMb7cfbMd8nDeRCsYKVOWJGJ8WJKzCFmIK9GtvkB+jVrElrkGh5ZDOMbqI5W2c4JEsnJqWfHt0vEJcKUr78HTmIzlwqjcffOuUBhKikZYp/ReBUwli521U+gcUOppmeGpuXNZ4cMrDSoEN5ahK37idPN8xtVfTw3z0ilmvMv96+pru8jGi011A40gVw8dt4BoMv4hdS+jBfBqO09235850Udr5AhsT8El1ChJJgRVeNAelYlC0ssCLRSzA9EpMQ68RYiVGI1dujqBj+jaOaL3Pmi102p4aroPNKZnQ5y5nqc6iwhoryjNF+FWU28etZ5JVcvGDr235XQot4HhwpFczkOr4XAe2KWJyytu/JKrbj+kZPSrrTs73IpNJ/zPHVhJPPHNqfh3IZKJY3p7r1YQEpCnwFXH4cpy3QlKc4ev6RMJHybfhgF0DNC64nL9xu5LqFScH2ldNrRv5UDoe5uhkusAaYK1Veexkut3dGswtbV7m1MaDK6VqsWj+MnYAA9JgtvnA5zbBtXPE3jXi8S27QEE+nPvP183p55ibwmrRccMrsgzABWvsV2Va4yaNNppxjHXoMFCJXsmCPZmy5vzxV9vkU5mZFWU81/LsU4uWxJe5vYFvclSEy8vqvj+gD0N3Ru6OaDrSpIqg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] btrfs: alloc_eb_folio_array() drops bulk allocation and
  changes NUMA policy
- [Low] btrfs: redundant stack folio_array and copy loop in
  alloc_eb_folio_array()
--

commit 29c0f887eb8b0ebe6d5a3267496a845fe85746c5
Author: Zi Yan <ziy@nvidia.com>

btrfs: use btrfs_alloc_folio_array() for folio allocation

This commit changes alloc_eb_folio_array() to allocate order-0 folios
directly via btrfs_alloc_folio_array() instead of calling
btrfs_alloc_page_array() and converting pages with page_folio().

> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index b2739838c6462..8b88164c6b48e 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -708,16 +708,16 @@ int btrfs_alloc_page_array(unsigned int nr_pages, s=
truct page **page_array, gfp_
>   */
>  static int alloc_eb_folio_array(struct extent_buffer *eb, gfp_t gfp)
>  {
> -	struct page *page_array[INLINE_EXTENT_BUFFER_PAGES] =3D { 0 };
> +	struct folio *folio_array[INLINE_EXTENT_BUFFER_PAGES] =3D { 0 };
>  	int num_pages =3D num_extent_pages(eb);
>  	int ret;
> =20
> -	ret =3D btrfs_alloc_page_array(num_pages, page_array, gfp);
> +	ret =3D btrfs_alloc_folio_array(num_pages, 0, folio_array, gfp);

[Severity: Medium]
Does switching to btrfs_alloc_folio_array() regress metadata allocation by
dropping bulk allocation?

btrfs_alloc_page_array() uses alloc_pages_bulk() to grab all order-0 pages
under one PCP lock on numa_mem_id().  btrfs_alloc_folio_array() loops over
folio_alloc() per page, repeating mempolicy lookup, watermark checks, and
PCP locking on every uncached multi-page extent buffer.

Because folio_alloc() also honors current->mempolicy per page,
MPOL_INTERLEAVE scatters an extent buffer's pages across NUMA nodes.  That
forces page_contig to false in alloc_extent_buffer(), leaving eb->addr
NULL and disabling the contiguous access fast paths.

Neither change is mentioned in the commit message; preserving bulk
allocation would require a bulk folio allocator.

>  	if (ret < 0)
>  		return ret;
> =20
>  	for (int i =3D 0; i < num_pages; i++)
> -		eb->folios[i] =3D page_folio(page_array[i]);
> +		eb->folios[i] =3D folio_array[i];

[Severity: Low]
Can folio_array and this copy loop be dropped by passing eb->folios
directly to btrfs_alloc_folio_array()?

All callers allocate eb with kmem_cache_zalloc(), so eb->folios is already
zeroed, and btrfs_alloc_folio_array() resets entries to NULL on failure.
Passing eb->folios directly avoids 128 bytes of stack usage on 64-bit
4 KiB-page systems and the redundant copy loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D8

