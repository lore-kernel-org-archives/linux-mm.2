Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AF2B606A321
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VNEht9RJ
Received: by kanga.kvack.org (Postfix)
	id A75F76B05B6; Wed, 16 Dec 2026 23:13:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A29196B05B7; Wed, 16 Dec 2026 23:13:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EFE46B05B8; Wed, 16 Dec 2026 23:13:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 44E896B05B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:13:30 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 12C0CA01BE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:13:28 +0000 (UTC)
X-FDA: 85552155696.07.D7824E0
Received: from mta0.migadu.com (out-196.mta0.migadu.com [91.218.175.196])
	by imf16.hostedemail.com (Postfix) with ESMTP id 0014F180005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:13:25 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=VNEht9RJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.196 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797480806;
	b=F6hjWpOdV3z7Dh+edqv41pGJTziycTzWOFNJ+DV6GhUO1vYDjjFQRa9qjFUyrQaVgX5r6p
	OmLumgLbqVYJdaEmxaiyB4zlTNrpn7zz+wEvLtZlt2bjWrMaUscTa3mSNGoftRy6ha0EkG
	EoNM441NpQrZLUsNTtohd/sJwVOAYbw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797480806;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LgtpfHHhIFbwzhMamil49XNpXfK1GQN1kunROjlsWw4=;
	b=Tjov11fMRMe1t5ByZkCOZgGB9ZJLii5kiE9m5iL7WEBjfcN9T6zLjPv+PDVhHaCKh20kbq
	monFz9TyGDpC0Mk0sKbpJDYJ8QLbSxXuV3pPmYPEP82bSJG0zFIPLqeFUArT/cn9A9x64Y
	2Mo8sZjtKKTRsoLDW2+I7vgfvQVcCiQ=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=VNEht9RJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.196 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=LgtpfHHhIFbwzhMamil49XNpXfK1GQN1kunROjlsWw4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797480804; v=1; x=1798085604;
 b=VNEht9RJVvSDxZpXJ9nTCORkwPighlRSqoYf1oEW7hsZQmm/yF7O45DMML+0z1qOu6/GUo3o
 4AEbYucT2/ksL2jXeHRFjb7lIL0KaiC3OA8RbVKLSpOX+bnWb7AtcU+az8YKcwpjf2N/+4M5Zvh
 u9ScctVvsW2D0EuXuF2GBvqk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 931437447141a998;
	Thu, 17 Dec 2026 04:13:23 +0000
X-Mizu-Trace-ID: 931437447141a998
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <4857F316-E9B3-406E-83AA-4A1155890D09@nvidia.com>
Date: Thu, 17 Dec 2026 12:12:45 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>,
 Oscar Salvador <osalvador@suse.de>,
 Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>,
 Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>,
 Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>,
 Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>,
 Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org,
 amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev,
 linux-mips@vger.kernel.org,
 linux-sh@vger.kernel.org,
 linux-doc@vger.kernel.org,
 Phillip Lougher <phillip@squashfs.org.uk>,
 Pratyush Yadav <pratyush@kernel.org>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>,
 David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Dan Williams <djbw@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>,
 Jan Kara <jack@suse.cz>,
 Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Yoshinori Sato <ysato@users.sourceforge.jp>,
 Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Pasha Tatashin <tatashin@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>
Content-Transfer-Encoding: quoted-printable
Message-Id: <D28F2AEA-B037-433B-9A2A-D189089805E0@linux.dev>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <0F796BAD-D4C2-4857-BCAE-B134D5E780BB@linux.dev>
 <4857F316-E9B3-406E-83AA-4A1155890D09@nvidia.com>
To: Zi Yan <ziy@nvidia.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: ewxgokdrafxbt1cwdkfxpga3xmzx5gb3
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0014F180005
X-HE-Tag: 1797480805-470540
X-HE-Meta: U2FsdGVkX1+2cnXGH5dUUJ9QwkpY6rhhl+3BMP2AoFmaLNSIwuXdkD5ncnkvzt5r6C1fGIFzBtC8VddmTUmKFqJJIT7xEeJoi1b7427npFvJgeXyXh/OqDZLnfBv2vGyUW8PDZpvsJfGoIG2n087+uvCFeUZhWeksKyuZLR+cwNWScQAb8nIT+ybHEI/T+eX4Ed8+NJ5Hxq6f9OmKAvXWGU2sSOqO46SOIO1gNBo5MNTvjhX1N1cw78X+28JeUd0nHnBb6X90voNqrutsm3hQkqFNUAlVl5wxV/nXFVVaSCb+2wjPkr7oD5pzoddZlkGhlYZXCdIyDRwanfVBwRU7tONpyfA8mRkUdqYA5glFKRUk3NZgKCMd/jDHD/Kwk+mzw8GNfGovyDxrgK4iQ3qyIEFPFQb7n8st6TNKWMb9dyDe1vfY+JLoTrNWtoqe2d4waCiB5jV0QTKSwEZv3YKn+9P0LUJf/ucxNioc4Vag5oOaMWKaxfArl4kLGu1RKuRUT1x5RveSbfnOD6ea4N29U8vLSEU7xzLaG2Y1HfNlKV8MmzokxOc4w7a9zlCIa4Dj1v4hxSohFkqTbxde4+TAcQhZWqPMcCCOE5rWiaXk0cFXlxvmjkD1aMwtj3goQF5NLu6bmyVHhpeGmVTSH6Df6/sQwhmbVbAwpxy2kdBM6JCEvpGc99UaKQ67Evdwa7m3c9+gYNmZ/RICZLVWf+gca4grf4gMVegl5yuvZiKqAveBfxVznoT6P7K5HYPZmF/b3yZvW2+Ak5w7aqjvJXCiGjdXan+6ZvE1EqNIfxLBj9XLCY3h5pScBS2nyo0sUJv1UV9bQx/ay69+K25kWl2p0YNHfHuV1vS4FnGcpz0XXzcfGK+vnCl2mvUglLOBpAKHVMFFXVcB2jnwMSC8J/kCfH7fPGWmDRMrzgIzbuXIXhkkCd+UmNRAzGpAmUExNK+GCGGD5RrbpCfgDh6+ZL
 FGUUeK72
 K2n3nzPQoKNtlHaN0DEnE3Jq27cLOZlUZKRE/fd/SkaqnoT6pyP/dwO93+5vwoHDNz6xAYqjJPtAgsjujsllqiden+S6Dfyk8Y67kOiX7gFk4In4nzBbGoONi7up5wjv7g/YKkqrKMqC27pDLftz1WrlejgrxKEbBZ+MH4WGMy9y3P2aYi4fK3yy/nQrRYjs3Sbw5+q7wDAzfsUv5R2P4tJsnImKMjeoj0uUuTbe40en7aiEhFo4q7s6V3e6GLxpVch0bOm9CPARpBB6T/wb6fmO0A+alM3ZdD8WyEVYkSDZ0YYmlGHbolRpIHPhlwi6dQrQ+3W2kRS2e8TjqxjKK+EyTOinxfAGxmrekRD3nFQK8NcjiKPZ4bigK4fctL/YmrFhyu181GKcDwjsIf8p+6mhbo16Hw54hCvMec2emoCjhZYpX/1FlgYTlEsAwna0QoMw+S9LnzdYdetiJAGkuL2MP6t4CHydrzzdofskKNxJ1cqQECmpiv2avGXVR2y0NwH8MFCua3kxoDJzyWHr4gbjrsU8goP2c8yB3hFu4WwYMp+hKL2+0mXMLnNYtg/1GDYzDGOsyAnlq+yFMKXavWFhi60yvc6guXfZwGw9D3khw9ynJjB1afxKQtjLzXo0lOuUHDP90emwsy92nyvBrPuUXYU9mWAf2nfMYRzzOsGpLRzs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 17, 2026, at 12:03, Zi Yan <ziy@nvidia.com> wrote:
>=20
> On 16 Dec 2026, at 22:20, Muchun Song wrote:
>=20
>>> On Dec 17, 2026, at 04:02, Zi Yan <ziy@nvidia.com> wrote:
>>>=20
>>> This series uses the PG_folio page flag (reserved by commit =
b26c65bedbff4
>>=20
>> Hi Zi Yan,
>>=20
>> I'd like to understand the semantics of the PG_folio page flag, both
>> currently and in the future.
>>=20
>> Judging by its name, my impression is that it marks whether a page =
(or
>> a contiguous memory block) is part of a folio. I understand that's =
not
>> what it does today =E2=80=94 it seems more narrowly scoped. Is the =
intent that
>> it will become a general "this page belongs to a folio" marker in the
>> future, or will it remain a specialized flag for a specific subset of
>> folios?
>=20
> I want to clarify the definition of =E2=80=9Cfolio=E2=80=9D first. =
folio was added by
> willy to represent a chunk of memory managed as a whole (order-0 or
> compound pages), but as willy converted more and more struct page,
> we discovered that the initial definition of folio is too broad and
> wanted to limit it to only rmappable memory, i.e., anonymous memory
> and pagecache memory and give other kinds of folio different names.
> More details can be found at: =
https://kernelnewbies.org/MatthewWilcox/Memdescs.
>=20
> To answer your question, PG_folio is going to identify rmappable =
memory
> only. For other types of pages, we are planning to have different
> structs for them. For example, we already have struct slab and
> struct ptdesc, where the former can be a compound page. There will be
> more struct page types coming.

Thank you very much for sharing.

>=20
>>=20
>>> "mm/page-flags: remove PG_private") to identify pages belonging to
>>> non-hugetlb rmappable folios, and stops calling into rmap for =
user-mapped
>>> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
>>> remap_vmalloc_range*(), or driver ->fault(), and vDSO).
>>>=20
>>> It is on top of mm-next-2026-12-16.
>>>=20
>>> It is almost the end of the year, but I would like to push this out, =
so
>>> that people are aware of the fundamental changes in MM.
>>>=20
>>> Happy New Year! :)
>>>=20
>>> Background and design
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>=20
>>> User-mapped driver/kernel pages have no anon_vma or page-cache =
mapping for
>>> reverse-mapping walks; calling into rmap only maintains mapcount,
>>> NR_FILE_MAPPED, and per-folio mlock state while preventing enforcing
>>> rmappable-folio invariants in rmap (see the TODO in
>>> __folio_rmap_sanity_checks() in the base tree).
>>>=20
>>> For ordinary buddy-allocated folios, PG_folio is set at allocation =
time in
>>> page_rmappable_folio() on every page of a non-hugetlb rmappable =
folio
>>=20
>> This is really frustrating. HugeTLB is getting singled out for =
special
>> treatment again. I haven't looked deeply into the code =
implementation, so
>> I just wanted to ask: can't we really unify this?
>=20
> It is the other way around. HugeTLB has its own code path in rmap =
code,
> that is why it does not get PG_folio. HugeTLB even does not have
> PG_large_rmappable set in current code base, so a lot more effort will
> be required to bring PG_folio, which can be seen as PG_rmappable for
> any order, to hugetlb.
>=20
> There were discussions on removing hugetlb special code and merging =
hugetlb
> into core-mm, but none got into real code changes. Adding PG_folio

This is a wonderful vision.

> to hugetlb in current code base would add more !folio_test_hugetlb()
> checks in core-mm.

Again, this is really frustrating.

>=20
> Why do you want hugetlb to get PG_folio?

Just curious. Because as you said PG_folio is meant to rmappable memory, =
but
hugetlb is also rmappable.

Thanks.

>=20
>=20
> Best Regards,
> Yan, Zi



