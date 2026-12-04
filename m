Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F9F0606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FEF+VUb3
Received: by kanga.kvack.org (Postfix)
	id 12D2D6B05B2; Fri,  4 Dec 2026 02:17:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0DE096B05B4; Fri,  4 Dec 2026 02:17:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F0E196B05B5; Fri,  4 Dec 2026 02:17:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8D1036B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:17:33 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 16DC0160288
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:17:33 +0000 (UTC)
X-FDA: 85505445186.14.9517590
Received: from mta1.migadu.com (out-23.mta1.migadu.com [95.215.58.23])
	by imf27.hostedemail.com (Postfix) with ESMTP id CBD504000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:17:30 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FEF+VUb3;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.23 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796368651;
	b=5SygI6JxBrjGDhbzGjRTp1zlUz16CTsJwsJcFM8CX2FfwYekzPtOcDfvbIQlSzrUsqVeKr
	MUlspXn1AJN+mi4STMiw2XwHzEN9mceCgzyEQ9BtpNsb0ruIZHyEL5DcztzdN4NNzDxzdY
	NoDMjDtxZ3sx60IIhhtaSit6QpKUwFU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796368651;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HgXCGfPHFZjPNO550o4+lWwmmsoly34pmY0FCbgCJBk=;
	b=MR3Glm9VwoIwSwSItDRDGI1Q5xizv3N4nPlDooNYjWjydWPJzM3+fDrD41qefaA6boufdu
	yvNHvx32oBsnmAkBITPvFciX5QwBjIL127uh2uRseNi6Csvq+0xGLhh9Qwz8YrwYh5Jx7U
	ahtYl+FabA+uf78uAvjsspMP4ML8fVM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FEF+VUb3;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.23 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=QOxW3WtFmljPTMMcJ/UTYh12gOqp3Pa8r3WUsmixwRI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796368649; v=1; x=1796973449;
 b=FEF+VUb3Pe9C8Dz9DiuKYCNhzJ+eRD9iCKsOUwrvHpTh40xknwbcE3GLeCCE6G7o7OH8A2Ur
 IDW4Aq/Skh+jpYQiLs5fDJCPnCpCIK3nNr886mp/FZtOVMEvjYdt5obcHj6VKJjsTN4swAJ9x+w
 0qRLS3ZSXFwJUkiXxB8nbtx8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 727cc1638c2b8086;
	Fri, 04 Dec 2026 07:17:28 +0000
X-Mizu-Trace-ID: 727cc1638c2b8086
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 18/35] hugetlbfs: don't overflow the end of the unmap
 range on 32-bit
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203231317.a373d18fa27198137ea0e61b@linux-foundation.org>
Date: Fri, 4 Dec 2026 15:16:55 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Oscar Salvador <osalvador@kernel.org>,
 Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Mina Almasry <almasrymina@google.com>,
 Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>,
 James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>,
 Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 linux-mm@kvack.org,
 linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <4E14E5C3-3E90-4170-A2CF-55389448BD88@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
 <9CB3DC39-869D-484B-AAD2-D38432CAE612@linux.dev>
 <20261203231317.a373d18fa27198137ea0e61b@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CBD504000F
X-Stat-Signature: zpf74im4yjksu5t1r98uq1weeire5qmb
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796368650-517585
X-HE-Meta: U2FsdGVkX19rvig49MILS6VN9XkkpJshkJCRH3Wa5+LlLbyyeNw5JPCKov5IOOfm+nXnxuCVZBXShNQAhMt1py7VfgCsWKR4FoYOrFKBjJP0tk5Jui+43cUgkd3pdpHNdAzmkxbzWefPKj3YzFBUWj7YydOUe3YBoWiT/SQD7ztSUS+5wy28EkpZMe42jT86EfMQ1bF4oPQNBgkwbde9dM8BvE+UIA26DVBsh5r9gc/KHYwHfg1Pe1T0fiYRknGLDd24EMVSBfBsIvfNr9FcUhvjIg+iQckD+xSsN3SdbekLK20YSuWyW9VC8RFS5TVyen2JcFpqflFiKWUGc5y36iohvZRSSBZFnY8Mf+teI/3n7na+jfIMALOGOIBPs4aWZvhY5SumMGIahDYBIIk9z4Hw+5s/xsr/y/08Ilc2bJnm4wCMM5WXl+aNvSF0JSOnC8yFQPADsYQBmCgqzNtsECQW1CC9DeYzdsxs07hdaRbg5TYVNc37ith551LUMA3JUSyaFm1nFEmF2Kn0J8Dl0DOmwJPy1Q52SK3rATUPb8loeN9sGHc1PpCu/Y38CsEcBW3XdB/bs4AZPSYl5H4jXmoVHU13WRwc7sOg61eQKezKw7uL3f+Jy7lidYGWVvVeR93yzmHbF7Lbd0tu7f2DnNaAa3bEBh0vTS6wPstH8CTqY53b1iJKAcr8hsqkk1kl8Tv3jlbF3NQUiGeJrQvGnrBeVbsdfR+7WNjQIKBW/f4CFJxAF59U9IkUlcUMT2pTZLKIJgBakbNHgbAq2P7M/rFtEVdsAqs3Fawjj8CfPcZAzUltcBcT5W/tuNgXZLaWv8No0eRKfsEBLTGHvOfLKRV3J1PDkOEn7aydlscCranKfGNZ0qRZSg/SPTyWnAg6szn/lsEo17IW4tYgb6/dCD82u6i1v5gavPowvci4h6f55vicWyqgxQUDXrsKrcE3g+R8l4H/UBZxPWh8l0m
 BWJMhAUM
 zSw2TISzYo1kZlwtYA0J+2mDYTrhJUYdOMyhju4C7rFGrfhFgJ6oof4cJ+45tYauuG19rDIC9CpD4clCd3XbQQ2X3znP1hUsmDF0R4Iqm7hrJjL6vYQW0RaiAPb17u76WCIOh2MUP1MA5mfLFkuPbptbK2iV1D64aNU3SFIpL0o253LodE++SigGgrJt5OHpoDMlsUNZUWWIIB1LDXWLLNZ1/Mt6Un+tD3YfVwhbdjXgeGCdL1kDWBortBwGu5/5tweM4IZuy06+z9Qjvw/HHA1zdqj7GCygO1Qr9kAvyjfpywWLDOHututxc7tQHlFgPdfiLJJvnzDHUa10RztTeyvQfM3H6V0c7vihR9kO8F2wpYoNabGDhh/eUaYDxIkpP03npaScAfNuQecojQnZAXowwZD1S8vZ4Tlg/Dsmvw/Pwg6IaUEgBz5e6FQtDzM9uWgLxpJXEZp7yJD82Yz6JQWB6RZmJ6+1DVCbwhuZQ00QhyNhHJ9NNcCpQO9tvw7/LrMVlRIAl6+6yclIv8tIR3+NpUTo7ZwS6w3uNfYap4mMugTMh69feSnYFy8q+msS2HxWSLMA3N8e15yWduMoU+Z+ePk50DInE/mWBzl1fGMRifxECfl6Jr5UNircq9TOWYLRL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 4, 2026, at 15:13, Andrew Morton <akpm@linux-foundation.org> =
wrote:
>=20
> On Fri, 4 Dec 2026 14:44:20 +0800 Muchun Song <muchun.song@linux.dev> =
wrote:
>=20
>>=20
>>=20
>>> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>>>=20
>>> When truncating a file or punching a hole, hugetlb_vmdelete_list() =
uses
>>> vma_offset_end() to translate the end of the range in the file to an
>>> address in the VMA, limited to the end of the VMA.
>>>=20
>>> However, the end of the range can lie far beyond the end of the VMA, =
and
>>> on 32-bit, calculating the address can overflow before we limit it.
>>>=20
>>> Consequently, we might unmap only part of the VMA, or nothing at =
all. For
>>> example, when punching a hole covering the first 4.5 GiB of a file =
that
>>> is mapped by a 1 GiB VMA, we only unmap the first 512 MiB of that =
VMA.
>>> hugetlb_unmap_file_folio() later unmaps the page cache folios, but
>>> anonymous folios in private mappings, and for example poison =
markers,
>>> stay in the hole.
>>>=20
>>> Let's fix it by checking whether the range ends beyond the VMA =
before
>>> calculating the address, which also simplifies the code.
>>>=20
>>> This has low urgency, as it requires 32-bit and punching a hole that
>>> extends 4 GiB or more past the start of a mapping. No need to CC =
stable.
>>>=20
>>> Fixes: 1bfad99ab425 ("hugetlbfs: hugetlb_vmtruncate_list() needs to =
take a range to delete")
>>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>>=20
>> With Sashiko's comment resolved:
>=20
> This?

Definitely.

>=20
> --- =
a/fs/hugetlbfs/inode.c~hugetlbfs-dont-overflow-the-end-of-the-unmap-range-=
on-32-bit-fix
> +++ a/fs/hugetlbfs/inode.c
> @@ -346,10 +346,10 @@ static bool hugetlb_vma_maps_pfn(struct
> }
>=20
> /*
> - * Can vma_offset_start/vma_offset_end overflow on 32-bit arches?
> - * No, because the interval tree returns us only those vmas
> - * which overlap the truncated area starting at pgoff,
> - * and no vma on a 32-bit arch can span beyond the 4GB.
> + * The interval tree returns only VMAs that overlap the range =
starting at
> + * start, so vma_offset_start() stays within the VMA on 32-bit.
> + * The end can lie far beyond the VMA.  vma_offset_end() must check =
the
> + * page offset before converting it to an address.
>  */

LGTM.

Thanks.

> static unsigned long vma_offset_start(struct vm_area_struct *vma, =
pgoff_t start)
> {
> _
>=20


