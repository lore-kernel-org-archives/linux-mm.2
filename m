Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6D70606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkCADM0X
Received: by kanga.kvack.org (Postfix)
	id 20AAA6B05BC; Tue,  8 Dec 2026 21:26:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1955F6B05BD; Tue,  8 Dec 2026 21:26:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03EA56B05BE; Tue,  8 Dec 2026 21:26:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 640BD6B05BC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:26:27 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B68191C3273
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:26:26 +0000 (UTC)
X-FDA: 85522855572.12.9AEB245
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 0EC7EC000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:26:24 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VkCADM0X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796783185;
	b=GFdYi9KlZyq3bzDAhZsCrO4Zmr7pSIO/uR82USMOPdKgKGndcrRHUGx/NyTcBp4ZdzI2iT
	3Z89jMGs4ZeXpjv4GlY4CVHzvlfyTLn3qvKsx7R5P7TPeoTiUIo41orAWOyoQtdDHJQKwz
	hwnfqAlDpic5iC8IUauRDYhjeiHxN6s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796783185;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bQNe3BpxnoKv3n3p2A0rirHtf/UFjlJZLHyjU8nP2Gs=;
	b=urf1KrAXhioBDaEeYq4Y3MPYi6/ta3zl3JyZ8A9hyySxmP5NO4zw4fqySaRgE8pgdh5nRe
	Y6tis9V3AOXjNJDkg4lifIiTyx45nk3d5Aq2moQnzTvnc9W43WGSonG6j7vPG6CdL3885J
	c0N63RLeqFf7hOzHx2G4K9qFcxxovWI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VkCADM0X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 476F540484;
	Wed,  9 Dec 2026 02:26:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EC0B1F00A06;
	Wed,  9 Dec 2026 02:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783184;
	bh=bQNe3BpxnoKv3n3p2A0rirHtf/UFjlJZLHyjU8nP2Gs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VkCADM0XqXKAm4HiMSsuiAcTZIf6NkO7wYeM3wp+GboJwuzND3t/DyJjiRVK+MXVu
	 Yq3mZKyLqSMhtZh4uZKstwnK6YsD1chVY9yXYn7Ji7rGJe4gyvn5bzhXd6Ruq3nW/C
	 Ev9BC3jtT9+UDxi0yGN6xSYPmHCoErzzcifxeKxEjixILVxwh5Ascf9RZUgnjVLzzo
	 TkEsueuNnswcdfj2BKbQy43lssUOPI6vkFhIDDNTdz2PoFwBoAQBTrMVoQoIP/GCcZ
	 dykRQXBXE8yRoyBB0qB8KxuKviUDY1eS9fENwGNvd85w5Rtxaoulscf5R5gKFLC6T0
	 H9nlipc0v0ScQ==
Message-ID: <sashiko-outbox-257869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 20/33] mm/hugetlb: check EOF for UFFDIO_COPY and
 UFFDIO_POISON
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-20-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-20-c58829b0625c@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:26:19 +0000
X-Stat-Signature: 8qhqtztp8mfb87g951yt9ui4khnwhw9t
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0EC7EC000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796783184-761425
X-HE-Meta: U2FsdGVkX1/dGV7GuVVIULEzLme1Z6AJ5uq77iqWBYgrFWBabuP9J5UuEvapPquD3VYH9uJkzUVoJZWMSrSTmQgaSBBGM1uHQ0Kwj40KponYHMZGM/BUJQVKaN7qjzJDsxbEu65ml2DxzW4J2Y7/n9k7P8X+LolEG/2vZqH3QfT1grceKgVRoz1rvFavIRjQgt+OM37nNhvEgnn0NEJTyP8eoHFY2+5jxwKOcTuhr46CsSq+8H5KRVOPzTislQxnXvGV/kDCzFrmNAm2QtmYbHbn/Zxcc9UuHfnUBAEaK3/SlTW9G+ZAtWk2nCOzOq+FeWa1fxBkmC/nsIXt0/NK8AWnxfU4ryh+85SiZaIBqjIqAdQ6jueKDQRZqwSXXR0P3nYK9qRkKYVdwzxJRJHVotIi1nvvq7D02RDR0vz4LMAdjdPF5MKRKyvPGzxRNoOfljgEF7Q0JMV0+m49GJ39gV/OGvmkSaoO/3EbB5JGXvhAtP5Ltj4GUB+gEtvaiPCuwt42EYmB1cY1SXod23RhDbpivQ1VL9DnPLdqa30u5C/OtkxyiSKeuixnOkEguCKhsUwMfEL0pf9SYjG6ffAcGG0lS37Rr+pNHrOpk1UNUk0usOW4Z9K6EbSYMDCRWu8cA7QlEd3mouyfCG2Wa+UAI7z3Z1m6opqSbvHZua57Y6S1rsv1q0RwY1fIkikDPvQu7Rf8NQ8dWdqNDBlC4G31u1zweZixFIYZ4v+SiF3b5vX1yUIO0iRt8ZoNg1BsbYBwFoDiZXxxlb/RxhElg8vP2uHuNjotoUjthCuG2KebNGTIsvAhnH47FsOQsSukTaRuy62WdTRzgGyFywAWaCbYhHl818ANeDvvm5PTALblt/V7kSRjbnMWSFzwFHbU1q3AcywVRRkENetkEkup4kgdGC3UwBf1ObTqSpaAId9aAkdetZfHWwNY/rJhz0kbUgdhEx9bw9iRDznsCr08VqL
 C4JvkQAI
 YJdch3rlUjhMURiTwow7oevECYhQaS6pbAHswYRnasUXDI8OVH7a4xi7teY4FuEBGZlRfB1KrlxkU1Iu0nkFaKQhQ8laYBhIsqffmGq5RSTOcAA6c25DyPrUXjrlF/etO43SybXgfU5xiKAzrJPsRycFY5OvoGARXBqRw6Il9cH3+Olm4gkghPKyuV4K+bGIRBOIerXS+9IXIWDKA3OpFeJ1dZmEDNLoXLgrpO/g1RnP6CQn4FSmFMxJ63aHVnM52x9kBsFtpdThKG8tWtP3H77c3IDBxVotF9AelhZhLOn2ujLtKVupSsn/cdE/rmoWRdXUWY//V36MBcmTYrwGXsgYaD0JJopi4WvbrwPSUx/wFrqRIGMNjAmID0PVZRHLBkpzUUhdrIlBdCeWzJ7+wc74bT5rIEye5gBtA9AnpjNkWUSrjI24AJfPsaZ4WHzKaQy+2X0I8itkHBigTnspKKd7ehDpDmbDsaYpJakuh1wHxQSge+xqyRA+x0q+Hh1pXBztpEgR6+cIwigmmI2DQITlTt7TB7D+N640qH2cVoD8wI4KewiXS4H//aUi4jEG19OIPoWVvxtNSvaasvyHf3XldI9KdtRHzYmUkLIyVea+Zo3jraRDGWqzobF08GWxBLp0Y7gxsOL9NhaGbDrKOJwAxQ0QNfowp3z2QfcZwlUM9ma7oF3GIkk/NeFXE8KK8t7VoPkENeO3sen7ou7ujPdpO18GalT1hoak7KjeAQ09vRiMAk7EcJZVfZpMegpfjYHLZocUbTM9rQJFoDAWXtIP0+72zhSGXETahwarD0yJQ+dUuxiBNSXanEcT7qz/x9eICtzVfUxDhYOKwCHyUDo6W45A5kO+03XXEQUuz74iwj7UkuYbZNoN7P9CUAlOE6JcMvbPckyOj/nkkzJQmLN2y779wlg3NlDPhfN0HnHX+cBObO+xslkYEGw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/hugetlb: hugetlb_mfill_atomic_pte() unlocks
  invalidate_lock under vma_lock
--

commit 9803128d869af6dceab8ee2e1c0161c5f4cd3b29
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/hugetlb: check EOF for UFFDIO_COPY and UFFDIO_POISON

This commit extends the filemap_invalidate_lock_shared() EOF check in
hugetlb_mfill_atomic_pte() from MAP_SHARED UFFDIO_COPY to also cover
MAP_PRIVATE UFFDIO_COPY and UFFDIO_POISON, holding the lock until the
PTE is installed.

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index a0fc9e82dcb51..827b480894ee3 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -6556,13 +6556,31 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
>  	bool folio_in_pagecache =3D false;
>  	pte_t dst_ptep;
> =20
> +	/*
> +	 * Check EOF and keep truncation out until we mapped the new folio or
> +	 * installed the poison marker: truncation unmaps or removes it
> +	 * afterwards.
> +	 */
> +	if (!is_continue) {
> +		filemap_invalidate_lock_shared(mapping);
> +		if (!hugetlb_pgoff_valid(mapping, idx, /* partial=3D */ false)) {

[ ... ]

> @@ -6754,7 +6761,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
>  	spin_unlock(ptl);
>  	ret =3D 0;
>  out:
> -	if (alloc_pagecache_folio)
> +	if (!is_continue)
>  		filemap_invalidate_unlock_shared(mapping);
>  	return ret;
>  out_release_unlock:

[Severity: Medium]
Can a concurrent ftruncate() still leave a newly mapped MAP_PRIVATE folio
or poison marker mapped beyond EOF?

mfill_atomic_hugetlb() holds hugetlb_vma_lock_read(dst_vma) across
hugetlb_mfill_atomic_pte().  Releasing mapping->invalidate_lock before
hugetlb_vma_unlock_read(dst_vma) wakes hugetlb_vmtruncate() while the VMA
read lock is still held:

CPU0                                  CPU1
mfill_atomic_hugetlb()
  hugetlb_vma_lock_read(dst_vma)
  hugetlb_mfill_atomic_pte()
    filemap_invalidate_lock_shared()
    hugetlb_pgoff_valid() -> true
                                      hugetlb_vmtruncate()
                                        filemap_invalidate_lock()
    set_huge_pte_at(...)
    filemap_invalidate_unlock_shared()
                                        i_size_write(inode, offset)
                                        filemap_invalidate_unlock()
                                        i_mmap_lock_write(mapping)
                                        hugetlb_vmdelete_list()
                                          hugetlb_vma_trylock_write()
                                            <-- fails, skips dst_vma
                                        remove_inode_hugepages()
  hugetlb_vma_unlock_read(dst_vma)

hugetlb_vma_trylock_write() calls down_write_trylock() on both
vma_lock->rw_sema (MAP_SHARED) and resv_map->rw_sema (MAP_PRIVATE owner
VMAs).  When it fails, hugetlb_vmdelete_list() skips dst_vma without
retrying.

Unlike MAP_SHARED UFFDIO_COPY, neither a MAP_PRIVATE folio nor a
PTE_MARKER_POISONED entry is in the page cache, so
remove_inode_hugepages() never unmaps it.

Accessing the truncated range then returns stale data or a poison fault
instead of SIGBUS, and extending the file later leaves the stale entry
mapped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-hugetlb_fi=
xes_2-v3-0-c58829b0625c@kernel.org?part=3D20

