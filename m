Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63066606A337
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jZEm6MT5
Received: by kanga.kvack.org (Postfix)
	id 249ED6B05B2; Fri,  4 Dec 2026 01:29:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2219E6B05B3; Fri,  4 Dec 2026 01:29:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1386E6B05B4; Fri,  4 Dec 2026 01:29:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DF1C76B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:29:25 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8228F402A0
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:29:24 +0000 (UTC)
X-FDA: 85505323848.04.16C691A
Received: from mta1.migadu.com (out-207.mta1.migadu.com [95.215.58.207])
	by imf12.hostedemail.com (Postfix) with ESMTP id 6095A4000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:29:22 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jZEm6MT5;
	spf=pass (imf12.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.207 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796365762;
	b=KRYFTGVcnQNSKgakARZIcnJeIg8GPMuEwGr2Xrjq4kMFN7cQVzaH791W4syzAxuAX5Hbrh
	vfdKbLh5HZ/poXfH6if4VE4kFGEhaAhrmnnYXxk6JHSp25tg22EZYHgWVrCNwvzMBV0jx4
	CgmsW0R12rn3yU2cgFF0+Wla+YudjMo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796365762;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LT/0deorTJha7HXAptIh8U7ecnVRiuyLAM0mxP43slw=;
	b=YZEemYNqAVh2FFs070/C+jldQx9DqyNfk1SVXvfqeRh3nx4UbAi+I2TxGTszfAoyhNa3Vu
	T3WF+FmxNsCvBIJnrUjHWqCVDekDCSmAQiJRieyVKMUMY0ulasqVgbUNUTzOHIQ5djemD8
	RF7gtYlEzorSJ/aItjK6wEtmuE+OOo0=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jZEm6MT5;
	spf=pass (imf12.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.207 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=MBmBEHl1ZIPLPZGRUaaUyeKJNnoQbDmXzi6ns9GsAKA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796365760; v=1; x=1796970560;
 b=jZEm6MT579tCBd5xzNVv8VRr0psZZYfu42zgoLGkXBYTFThNpAXlVNgdd7UDKGL61JAwNp/q
 6XVc2pa+tYHnCmcYmrhFxa+8jtZyWV5LHU7E6dIYqkR8iPodV2vDnnBxqM91ka7GQTu0PNZqSrP
 p0hGufwBNxlRs65lklSN1Ats=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d2756b9cdd82d3d3;
	Fri, 04 Dec 2026 06:29:19 +0000
X-Mizu-Trace-ID: d2756b9cdd82d3d3
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 24/35] hugetlbfs: seal SHM_HUGETLB files against growth
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-24-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:28:53 +0800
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
 Jiaqi Yan <jiaqiyan@google.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <F1B6EA18-215F-44A8-B450-C71635B0EACC@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-24-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: ceq47imcwoptryawopf1dzw6t3huc7wd
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6095A4000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1796365762-945287
X-HE-Meta: U2FsdGVkX18lPd3+VWzrvsGj79jTA168tY1ybJVZh3vV0gxDF3QhxP6THGBxNyQxAszHP5PU3ymJK1Vku1NvkQ7iaTplf9uiIuAhFrMIDirKQk6UA+8SUQkVvUNC5phHT9UPPxzzd8/11VA016AbMBjV7Oj5BrczizRnsDxxphos7Mt+8fd1HB+vUoaW6pPcdjgfdxVgznrXSiRyu3M/U0Wtc9J+Wk/DvjIusnkRYGiBnILwmvTBofgDZZlaTtxM/ZwmmZEhurUJmt8PlXUKUbLbSG5yl4roaTGqAp0Sd7l5VzUBYDevgj3WQSs3ExO1Pe9Tm2jc2n+TQj7DMY8hf+FSeNLyL4hMN/7cohP57WCgTZk39F38DF1XWmGstpVamjaagfEtKPdbbuunQFKtKL1cuCn1Da7G01LbUDk5Xq7Xe5bvD3ubf1+8gHVDkJBc7Pr92Fzti4iDHXMFhwUrHj4k89J0NltrNOMnPRHTvXir+4DHe4459z6SJXyTqG8afdh9qKVp+6q88pJfu8gHSh1769ZJIUiWzTE0tU4nYXSwn6m7AeJpXykvn9eMFWqLBoekcMhmAwAaM0Bo9beqqJ+6CfpJjbiFvOVPZJ21KVtkX1BOcUcl2SRP/0ggSUtJ+rKIadfK4gi7xto9FpbEpjfjAKzAbTM78OwNHgBqR2lBu7CVstfRsdF4s0e/HzZvtsrl8a6VA5fsoHnBLSPkguGjXzPOQj5c0RpBRbXqLT1NyglsPXJw55ykoNGfEnQvAmm+qzgyVIR+JecxO7OtJeIsvzJjM2YHu4T4DOrJgBdnusaYG1YulRVHCBVM4neXPsCLj6QXp3kj3zOOAi4hOKjnph3EG6BdEuMy4xsEsv6/akC7cPq99nfqyOvR6/6KtJ/QK/vkCahG0s+O+x8wMsc3wuqvlPpg3MIxRnwr4GVXlPLluF3UhgnxYNImrPnWk/q6WSM0ORzAa90uBgN
 xIuNuy6H
 6ygHMWZsQiSahhhQg+4RAZq1x2edCCS5jpLGgyAC2TXrRMdjgvsE7Ke57OxSzJMkjZs9W8tqZgrQ5/WBgt1xQH60TGp10I62p0JT1Jmnj/KqvVSmxM69lukUwok2Rm6PsAC7mTpm2NazA0VlcRv/MflRc6DaUQ4C2Koq8BzgQBDMjawstaeCYRHB+lHAJP7HLE8PUKiFcEHnZ1LA1als13cfl2aP8NEBcUFIYYHOXxCrBvPX8TV4jAHEKp7NUXgymkbtpTFslSjF+Th+4t5YhYN6daijNquIcrFPla6L2Jrx7gdREdv+d4S5n3nWx20/IaTFR3fGEvKk+CPN7gqlrxSuLRE2DExcVecsEdFN2yCWORUwjxQW3fk7VPNDU0s+Qj7KFT09z1ciE319jE438q+VW955mb4QTpnh0JtOG0OYz4U6zSKklJ3EZ4z3+Dep/EyOGbhQIAqCJoSEeIOGwcjqdSf/oCE7RzyOdzoe43u6poSLunfg6g02fRBA4/P1v0pJHiHtLzXL2mvW3a4z3GvPr6MvNHDfTNit7DUjIzOMPsMVFAvK/S+O+EStQLeegf9R0nAZcgq/Ad20Aq4gCprjAokyDowIDzje5lR+IC/CoR7P75/zTRSa3jI/vO6fbcjI6izig0/UI180gS39+mJ99Xw==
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
> The size of a SysV shared memory segment is fixed at shmget(), and
> do_shmat() relies on that by mapping i_size bytes of the backing file.
>=20
> However, with SHM_HUGETLB, the hugetlbfs file can be grown through an
> fd obtained from /proc/<pid>/map_files with ftruncate() or =
fallocate().
> Also, remap_file_pages() with a pgoff beyond the segment can grow it,
> because hugetlbfs_file_mmap() grows the file to the end of a writable
> mapping:
>=20
>    shmget(key, 4M, SHM_HUGETLB)            i_size =3D 4M
>    addr =3D shmat(id, NULL, 0)
>    remap_file_pages(addr, 2M, 0, 6M >> PAGE_SHIFT, 0)
>                                            i_size =3D 8M
>    shmat(id, NULL, 0)                      maps 8M
>=20
> Later calls to shmat() will map the bigger size.
>=20
> Using /proc/<pid>/map_files requires CAP_CHECKPOINT_RESTORE, but
> remap_file_pages() does not require any privileges, so we focus on the
> latter.
>=20
> Let's fix it by setting F_SEAL_GROW on the inode when creating it for =
a
> segment. remap_file_pages() beyond the segment still succeeds, like =
for
> shmem segments, but accessing pages there now correctly results in
> SIGBUS.
>=20
> This has low urgency, and likely nobody ever ran into this in =
practice.
> Let's not CC stable.
>=20
> Fixes: c8d78c1823f4 ("mm: replace remap_file_pages() syscall with =
emulation")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


