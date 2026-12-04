Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3AD75606A33A
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T0Ft6Hl0
Received: by kanga.kvack.org (Postfix)
	id 54A826B00EF; Fri,  4 Dec 2026 01:40:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4FAD36B05C0; Fri,  4 Dec 2026 01:40:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E8AE6B05CD; Fri,  4 Dec 2026 01:40:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C4BC36B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:40:47 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6B728A7AC7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:40:47 +0000 (UTC)
X-FDA: 85505352534.14.0BE0E79
Received: from mta1.migadu.com (out-197.mta1.migadu.com [95.215.58.197])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6D100A000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:40:45 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=T0Ft6Hl0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.197 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366445;
	b=3TjJniOgOzvMhUORCNHXg4RBG4FvSOzMSzlIZfgjKOh0JwYXVSB44NmG7RP59S0eWuQ7LW
	xmAMkCFp/i9B/A5kb2iRxUyTt6hJ25j/dQifncEUU4DmoM5q5dOzRl1Dbw+c0uSgKfu8Cm
	UQfcIKeg0WTXEUj281/IZFNeR2mkmz0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366445;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wSkCZ9ZzOSPsW/VcTHD3+dANl64QHLisB++o0dg9p24=;
	b=ExgaKgEwmmHU9atK+coEs/6/eOqzi1RufpFbiL0ZNCZLF4uZWZrYlev6z20mOIayiFiYxC
	Cz8uXRmup4KTFXglfw9y/EMF2F1x+31RA8XMWbTK1oiZX5M/IDRDMp5Wl3+gcWhuyv3TNL
	eP564WblkJAd+MAhmDk1XU8X3pqqfRI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=T0Ft6Hl0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.197 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0TjfBM4eSq6WHc2m3ZDDr2kzaIBFNyAVWZwOqAFOInM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796366444; v=1; x=1796971244;
 b=T0Ft6Hl0kLIKKBinhryyi3lcNtKj/fzy+bRIRUEPJ62WDKvi5uauonRsZL1+BOXP/lap163W
 gd2e0+LkviD/6jwEEYBr0QqKxQ/U09Ce2gbL8J67Y/ZWJ1XK8SAUZyayQXobIWmZ214N2PHlst+
 PcQAEI2G0Pcp7H3NALz8qrMs=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 15280984329fc7a8;
	Fri, 04 Dec 2026 06:40:42 +0000
X-Mizu-Trace-ID: 15280984329fc7a8
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 16/35] hugetlbfs: fix deadlock between hole punching
 and memory failure
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-16-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:17:51 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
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
 Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <6055BAF3-0936-4442-95DC-C93F83DF98C9@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-16-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: sis33k664esw1xqhb7cyzmdd67sy9noc
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6D100A000B
X-HE-Tag: 1796366445-267701
X-HE-Meta: U2FsdGVkX1/6HxMXoinKCcbG5MY2CcFSDd4jxECeWBHoaiPRBPIn6PKvbe3aC2nPwS4HtXIk2V/cHgdsPfboYGskjNLmBtYS2+Hz7/lHM29HeUIdZpWcZ/9mcuBhcjqpC6YCAwJAVgwij/rGLANJf92u1nFRZw3NhuKq+bLyKf4tW3L1VVGA6qdt4rtbTmTclo/rA5Y/uPvDii/QDJb87Ha+SlDqd22YMgvsfdu+Snc0yWQVBhvrSlQL6ntSbv+VRP0gzwb+wf/Bd9vJta3XIv5zjtACl9VWlVx+bIa8gt9AxEvIeAln/ijOnJ63SkY/CK+C52wgAzW8LdFsT4rX30L8BmfayOboySHH3AD0Cifw8jtiCMzIUyiVZwoBLFeYq2TZdwNyGf8JqbEFxk5reTLBs9lA8LCimwEaeUeOqeUcxUBBLvhUUlSNROmHQv4QAKFWOjsTo+cRXoG2YwdgQxyyQFiyzgqecdUQKPTyKCDGEakMlut2FFDTB4njdjS1PcamDcMnYZWue0YJFxJo5fZCus5IC7h63A/gEF7A+wLA9+wMEhmGACUi1jFCV3iMVpBSLXGtcQBRS2JtJS/jJc0ZpNdDRtN9UCMBMF1Fp/joZcn5YjGy0JSn2IEdwmJREf1zC0XkZfdXfMCnyrYDrCEfQldQbHsENunKx08VxHu10yrAcaFuKtDbIE7wYZJ74AQAcDvAIKDMhiuKVrbt0YGZSbwRx8V/O4P9m+pVdrNh8iKFL9cWpwRi8LfwQCRWzefAYPsZzNFw9VxWpFXlc0y3IGfwWe7+kTlyqN+CG+Cs2iyW4rAH+oVvxFhAUn063Iyf1tarbDQqCjzAzQgBI9Igxi6d91g1kc5R40Qjd74hkiNz57UMRbKnX/C3rOURIBghwH7m3ELd2/uEnxcqh+IU3OtvYbvxZ/e0wiZDYCfYYi2UfjhBtb+oWNuqUvv5qb+CCiwRU7UqUqdeNPJ
 1VRupTv9
 SoQ2kC/kG31PKCUR3i9Gbhb45FxzcJfN1TDzbQdNoiGPF9ILZpy+8bApnOcie2/7COwHS0VxpXqovtNwhIGsLHN6AziKChBcZRwLEM77ek8Zz9xf29ui1Fo2UM3DZ4+0p8+5wGfFsUt4rDfB4xWKIOtjsLOv/eBIQoM0hSQ31qQNPUlr0f0U0nQ+mOLjXS5fI40rytBBA5fE3En/Yy3vPdFNsva1BmPAxk6DoVHpY9An8Nz8N2LJQodunhM1G9A5kC2cP4ON7HZpLr5ltFAAOzBat3foKnFo0lg/1MVCbewl9aS4UUNZw0iYalR/FmdP4WshGKtrBXmYlL6PGojk9+Sdo9GdGa5FJ4V5JJSCGYtGuhTdC6+CC3DJMiaAaeqyw3pCj2PnojN5ovXL8H5m91Z+4sTroxoUiwsa3tg5QG85BBY0b06jIEvtDlmnbHWbsCmpvzwgGrDmtLa6jgCQwi4EqKWiARhiLUn4JV7TE9Z+SCBN3EyKrsFxDBoMiR9/W5C1nndKSJQQL5ieogPeBhkzayoyHefbR1xkU+PFZFSXWw96h7qAZvmeMYK5AvXPOGL2qGdoIL/Wvrl6aAWlwCo3jigbDmJ1cLwErWd2kWiQjGSA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> From: Chris Mason <mason@kernel.org>
>=20
> Punching a hole that isn't aligned to the huge page size can deadlock
> against memory_failure() on a mapped folio at the edge of the hole.
>=20
> hugetlbfs_punch_hole() locks and zeroes the partial folios with
> i_mmap_rwsem held for write, following the hugetlbfs locking order
> documented in mm/rmap.c: i_mmap_rwsem before the folio lock.
>=20
> However, try_memory_failure_hugetlb() locks the folio first, and then
> collects the processes to kill under i_mmap_rwsem:
>=20
>    hugetlbfs_punch_hole()              try_memory_failure_hugetlb()
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =
            =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>    i_mmap_lock_write()
>                                        folio_lock()
>    hugetlbfs_zero_partial_page()       hwpoison_user_mappings()
>      filemap_lock_hugetlb_folio()        collect_procs_file()
>        waits for the folio lock            i_mmap_lock_read()
>                                              waits for the writer
>=20
> In fact, the documentation is outdated: hugetlbfs_punch_hole() is the
> *only* one that still takes i_mmap_rwsem before the folio lock. All
> other scenarios always take the folio lock before the i_mmap_rwsem.
>=20
> Only memory failure can deadlock with the hole punch:
>=20
> * truncation and hole punching of full folios are serialized against =
it
>  through the inode lock
> * unmap_ref_private() holds the lock of an anon folio, not of a page
>  cache folio that the hole punch zeroes
> * migration only tries to take the i_mmap_rwsem.
>=20
> There is no need to zero the partial folios under i_mmap_rwsem. The =
lock
> only protects the VMA tree and PMD table sharing, nothing about =
zeroing;
> the inode lock and the folio lock are sufficient.
>=20
> Let's fix it by only holding i_mmap_rwsem while unmapping the full
> folios of the hole.
>=20
> Update the documented locking order in mm/rmap.c and the function
> comment above hugetlb_folio_mapping_lock_write().
> hugetlb_folio_mapping_lock_write() could now take the lock
> unconditionally, but we leave that for a separate change.
>=20
> The order of the folio lock and i_mmap_rwsem now matches the one for
> other folios, which is nice.
>=20
> This has low urgency, as the race shouldn't really happen all that =
often
> in practice (never seen).
>=20
> Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate =
hole punch")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

THanks.


