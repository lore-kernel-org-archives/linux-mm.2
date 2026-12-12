Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7001D606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 06:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UALsBf1n
Received: by kanga.kvack.org (Postfix)
	id 5F85D6B00EF; Sat, 12 Dec 2026 01:56:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A1D96B05B1; Sat, 12 Dec 2026 01:56:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4914D6B05B2; Sat, 12 Dec 2026 01:56:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D67366B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:56:20 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C30E41A03E6
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:56:19 +0000 (UTC)
X-FDA: 85534422078.03.ED808C6
Received: from mta1.migadu.com (out-4.mta1.migadu.com [95.215.58.4])
	by imf31.hostedemail.com (Postfix) with ESMTP id 0F27E20005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:56:15 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UALsBf1n;
	spf=pass (imf31.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.4 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797058578;
	b=UP9GUwBbxvPSqdRlV6MYP3zZxpk2p3zCn02u3YyEMU7bHNHE940ymQJP5h8/ZnKnd34YZe
	p4+YlpQAB3bAuceJf92+KGlEzv70u2rImqcp9fXX707kqlVuwCC1qj/1T8h95Frz80EN/R
	oAqv64kiBeHLSTYJcI/eXCxUNY1ltmI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797058578;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lg135GLZDVhix4Lf8z3Z2vXVwmU7x45E6wV/ttqwaeE=;
	b=dbrBQivz6gweiVCta5kjdguHjAIJiVOegqgJPOXA8q0pHbzdB7vnh8ykdCvgo7eIZfknyW
	foaHoGm8LW8a6ZluLPskRstVDoKMjmFDSPSu0OaU9r1hZDBsK3efO76WlitI/V4SnNCiMp
	ruea1ADn9n+GB3BOQZwPtVep00p9paA=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UALsBf1n;
	spf=pass (imf31.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.4 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=GD++WwVGYw/+948jnZAJ+jUR10oikQlBzqqdprf8ZzI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797058573; v=1; x=1797663373;
 b=UALsBf1nPIc0yFka9QgZczN9Au1IbYOxu5gTbTm2AeHGeZxjV8ZSIkNmfoERRViji7eFKSGm
 Zt3wuuI2KfUVJoP6OWJEvXsu4OQnT8VkJCgVa4M4dIKDwRzDJUo2ZpANbIf73oPewuEQfHxdNKb
 W6BxlFpBS3Fq8Zximn+/Zt+o=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 409433ee95fdb656;
	Sat, 12 Dec 2026 06:56:12 +0000
X-Mizu-Trace-ID: 409433ee95fdb656
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 5/7] mm/page_ext: allocate page extensions early for
 SPARSEMEM
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <CAG_fn=XB=yx4R_Jj5b+MCWjpZUCizRddGKKo9wa2wGj9g58W7Q@mail.gmail.com>
Date: Sat, 12 Dec 2026 14:55:51 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>,
 Chris Down <chris@chrisdown.name>,
 David Hildenbrand <david@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>,
 Joerg Roedel <joerg.roedel@amd.com>,
 Lu Baolu <baolu.lu@linux.intel.com>,
 Pranjal Shrivastava <praan@google.com>,
 Ketan <ketan.kishore@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Sang-Heon Jeon <ekffu200098@gmail.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Sashiko <sashiko-bot@kernel.org>,
 kasan-dev@googlegroups.com,
 workflows@vger.kernel.org,
 linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <316CDD17-C6D8-4152-81D1-E892563A39A1@linux.dev>
References: <20261119065812.89959-1-songmuchun@bytedance.com>
 <20261119065812.89959-6-songmuchun@bytedance.com>
 <CAG_fn=XB=yx4R_Jj5b+MCWjpZUCizRddGKKo9wa2wGj9g58W7Q@mail.gmail.com>
To: Alexander Potapenko <glider@google.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Queue-Id: 0F27E20005
X-Rspamd-Server: rspam03
X-Stat-Signature: 7ptmx3fhatzbjpkiqthm5mi4ysihm18k
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797058575-447550
X-HE-Meta: U2FsdGVkX18E5v27DxCZyFtNXEF4Sk6jXD96IdiyXNF2UkPVmZLLLU4EYLtY07Oh8dyRU170oiI8XOmFnZuYnIpcqpCv0Jw/ugQIzhS8kBcrxEDPqwi09du07q9x7/jlrVj1tV6TT/XJ8fwb0oi6ddWKuRRy16Tlf1mpCdSXYvO6qBK8nn45CMThz05G4ktjGboEm19Jxv1RI3u3vBXUSh5wpDb4PfVHjW7Yt1Gh3e7kbrrgZsSys3oTrEV/1JaQQUZPqPT2+caXRRcSO9FGwY1ZnrZKvOsj92bex1pV1K+aBF0m1gEe792MEWzgI16tsKocRUyZSJJ2dmF9WXKCC/GNdYyaxoHRjTliXTbFDKYTBnR0PnPa9FFn2DOBHg+G6e+64xsfTjjGJGmlmbrWvygeoUZS77dAwLPpNJ/JMHR8Xb3nJ32NCfmkelydwRV82mZv0WxUJG54IE9dIYzx1eDHUDXvn0Gz0TruwYuNbxFhY9yJiegZ2oY7ulVfJEwK8LxsgOIP023l4neMld6cuY7LPvXd71nOyeyjXYyBInzJw9GnY2Ysc0dtQfryp0yDvTDiGd/9HW+hCoNsQUGV5gRwTFUgm/ejPUFQZMq+0QV9PrwKiEF/fwhq1A9wGROPTo+pzsQJRUyGky0CS9vn4lfhIg/Nlr5OJ5j4bkLe0BB5Hmif7vBRLaVRTV3BA0RAjpBKtZgR3J/j6cUyp9Wbml39FtNw8HL+R0qgeavOFip8fjV3GtJ4+R+P+BBfVd/3Q1Go1aq5BkT6PldVBq7uQEL3zmyV2RhOG+0ozvjDk2LDhoe1EqupQ5iFQ4yQOjwYrXPjNbv8Unwryc3EuZ15u7K/B9WgRqSHQZLP5QpUF21MSAGrIon8nl4XzNT4e1AnnCUQk2Sc5VF12a/lx4CY2cmF+B0evbtOcoApWB+bqnQG1X+yc6rOACLsgHV120U6CyTIz9qeRjeTWlS1Uts
 rj2WsWQP
 1nw/fK7n2m+Rnku+Gr6b3S59L7OCsiHNhEajBe1gCDZwQgDAFoPLIqY4qr6B/gd6cnIjYZyFgcrSAEApXcMOjO8ugt4Ht4Pt850P/hmR4vEcM2OwY6FvK0Gu4mkGjj61joXDammmX3s14npE27rxV78ivtyzJTqMBw64MtBTGkXGdgwgiCOgSm+p87KqZNH4knVt2CHfP8buphcNtV9ogNIDOZcvyLwy9Yg0TgGHZaZubXFC4oM0YLyRiw376XLyQB1D21CxKSUZfIJaOBrwZscqepvO5sSZ/wtGjHvEXI3W3H3sS5s7Q4CGdpydxe4kw6lzJ3eJzlCss8Z9EAx666MJqcVYS7ny3+luM23ep8PnDqRakZJctascvHeEbYVBuSdVxNG4Z/c6BN9BKhGWXKygRHYecuhqBlGENc2HZngnENiBK93gKBwggv6qt+gjqKjlLNeRLhilWEASpX22m5k6qQCaA6VS9Ffv62C+p688GRjjYHMwNqpfp8LeS/zomaP/9SkY/u3JerDk3Vz8hKIqScrUJsyTgai/N102a0hoDNHG8IkXkDMTa32H8rO7V6aw00ReqNS3S4K71StBBbn2aSW0PGts0mVd1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 11, 2026, at 21:45, Alexander Potapenko <glider@google.com> =
wrote:
>=20
>> --- a/mm/mm_init.c
>> +++ b/mm/mm_init.c
>> @@ -2705,10 +2705,6 @@ void __init mm_core_init(void)
>>        build_all_zonelists(NULL);
>>        page_alloc_init_cpuhp();
>>        alloc_tag_sec_init();
>> -       /*
>> -        * page_ext requires contiguous pages,
>> -        * bigger than MAX_PAGE_ORDER unless SPARSEMEM.
>> -        */
> We probably need a comment here noting that page_ext_alloc() must run
> before kmsan_init_shadow() and memblock_free_all()
> Otherwise KMSAN will silently lose per-page metadata if someone
> reorders this later.

Will do.

>=20
> This patch also obsoletes some comments:
> https://elixir.bootlin.com/linux/v7.3.4/source/mm/page_ext.c#L55
> (boot-time SPARSEMEM page_ext is now allocated early, before
> memblock_free_all())
> =
https://elixir.bootlin.com/linux/v7.3.4/source/include/linux/page_ext.h#L1=
4
> (@offset is now computed in page_ext_alloc())
> https://elixir.bootlin.com/linux/v7.3.4/source/mm/mm_init.c#L2683
> (page_ext_init() no longer allocates tables via vmalloc)

I'll fix all the outdated comments here. Thanks for your report.

>=20
>=20
>>=20
>> -static void *__meminit alloc_page_ext(size_t size, int nid)
>> +static __ref void *alloc_page_ext(size_t size, int nid)
>> {
>>        void *addr;
>>=20
>> +       if (!slab_is_available()) {
>> +               addr =3D memblock_alloc_try_nid(size, PAGE_SIZE, =
__pa(MAX_DMA_ADDRESS),
>> +                                             =
MEMBLOCK_ALLOC_ACCESSIBLE, nid);
>=20
> This now runs before kmemleak_init(), so MEMBLOCK_ALLOC_ACCESSIBLE
> calls kmemleak_alloc_phys() for every 128 MiB section and takes an
> entry from kmemleak's static mem_pool (default 16000 entries).
>=20
> On a machine with ~2 TiB of RAM, that is enough to exhaust the pool
> and disable kmemleak permanently.

Make sense.

> I think we should use MEMBLOCK_ALLOC_NOLEAKTRACE here (matching
> memmap_alloc() in mm/mm_init.c) and drop kmemleak_free_part_phys() in
> free_page_ext().
>=20
>=20
>> +               if (addr)
>> +                       memmap_boot_pages_add(DIV_ROUND_UP(size, =
PAGE_SIZE));
>> +               return addr;
>> +       }
>> +
>>        addr =3D vzalloc_node(size, nid);
>>        if (addr)
>>                memmap_pages_add(DIV_ROUND_UP(size, PAGE_SIZE));
>> @@ -309,7 +305,7 @@ static int __meminit =
init_section_page_ext(unsigned long pfn, int nid)
>>        if (section->page_ext)
>>                return 0;
>>=20
>> -       table_size =3D page_ext_size * PAGES_PER_SECTION;
>> +       table_size =3D PAGE_ALIGN(page_ext_size * PAGES_PER_SECTION);
>>        base =3D alloc_page_ext(table_size, nid);
>=20
> We are unconditionally calling kmemleak_not_leak(base) right below.
> If we go with MEMBLOCK_ALLOC_NOLEAKTRACE above, we won't need it for
> `base` allocated in alloc_page_ext() on the memblock_alloc_try_nid()
> path - only on the vzalloc_node() path.

This could simplify the code a bit.

Thanks,
Muchun


