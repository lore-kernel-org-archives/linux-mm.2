Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76406606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcirwxX0
Received: by kanga.kvack.org (Postfix)
	id 8D0756B05C8; Wed,  2 Dec 2026 14:25:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 880D66B0630; Wed,  2 Dec 2026 14:25:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76F596B0632; Wed,  2 Dec 2026 14:25:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 53BAC6B05C8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:25:48 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D478E16046B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:25:47 +0000 (UTC)
X-FDA: 85500022734.15.A4AF7AB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2BAC810000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:25:46 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RcirwxX0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796239546;
	b=dgc2m3CC6JwWcBqUETxdPwEnt37zTdQTMaFcYmRyo8cRPF20tbbeayC2ozA+wWbiDjzOl9
	2k3H7HGREVazSYKSMfYFdbSrcicIbJjGUQFGywKLkv+H6ZjJDrQKB1qYLJwrkuKHoJeE+K
	DOyfhTGnv2KiziKPjK/FIA0A0O6YC/I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796239546;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GKc50hBeFHEVHekZcCXdTqQ5Q86dGjVmVSKgv5AFDJA=;
	b=q+BYNm1rY20MnCnSb1EZkBEw/6aR40lnp0ETGzPXuA8vvhiKNTlVe5dioZ3js3BnEI0UGL
	fEuPi3zw5spIowWLzbEJNE0tZfbLtGCFBQx9MQaEA1UH2FBe4ovFQPApMP3imhygaGx5qi
	KhJg2j7gipr3qcD6aSJvsMeP19gjxIY=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RcirwxX0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 55DC743F87;
	Wed,  2 Dec 2026 19:25:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB581F000C1;
	Wed,  2 Dec 2026 19:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796239545;
	bh=GKc50hBeFHEVHekZcCXdTqQ5Q86dGjVmVSKgv5AFDJA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RcirwxX07RjemeS9nn2Pya8fpW1JksawZ0bVRs4urrKeDwo+20RjzVgrDl2U1kjDo
	 Ce0PjbS8BbHYziS93soUJA5UPtp0RyoVBvN1WrgSASXO+gQoOmxRu1H+Df6PRNp43+
	 Psv/3ByEFzhfVRRxaON8lfBm+8DuXxbetJl8ITTnNC7wOCmxqAL0qyODVeaB3jVOCK
	 X6NCC+abl0P8EkWrbFiy32YsGTznGY09vR6NJL5LgCc3TWSS/t8yEuiSUaDabTlQFO
	 hllqZxBhxBd446461M/FHGy1odTHC98PppTEcaXkXpb3YZPSdLbYQ57HQwHCT62DeB
	 lIv0wWY+IKZbQ==
Date: Wed, 2 Dec 2026 19:25:27 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Jinmeng Zhou <jinmengzhou22@gmail.com>, 
	Hongfu Li <lihongfu@kylinos.cn>, Andrea Arcangeli <aarcange@redhat.com>, 
	Mike Kravetz <mike.kravetz@oracle.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Dave Airlie <airlied@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Mike Rapoport <rppt@kernel.org>, Mel Gorman <mel@csn.ul.ie>, 
	Dave McCracken <dave.mccracken@oracle.com>, Andy Whitcroft <apw@shadowen.org>, Adam Litke <agl@us.ibm.com>, 
	Rik van Riel <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
	Lance Yang <lance.yang@linux.dev>, James Houghton <jthoughton@google.com>, 
	Yang Shi <shy828301@gmail.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Alistair Popple <apopple@nvidia.com>, 
	Wanpeng Li <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>, 
	Kenneth W Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>, Michal Hocko <mhocko@suse.com>, 
	David Rientjes <rientjes@google.com>, Joern Engel <joern@logfs.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Michal Hocko <mhocko@suse.cz>, "Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>, 
	KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>, "Kirill A. Shutemov" <kirill@shutemov.name>, 
	Sasha Levin <sasha.levin@oracle.com>, Guillaume Morin <guillaume@morinfr.org>, 
	Wanpeng Li <liwp.linux@gmail.com>, linux-mm@kvack.org, Jason Gunthorpe <jgg@ziepe.ca>, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Andrew Morton <akpm@osdl.org>, 
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags
 for PMD sharing
Message-ID: <axBwH0Pjt7kyHr4D@gremlin>
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org>
 <aw7zsnRt4sNq3Hqn@gremlin>
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
 <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org>
 <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
 <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org>
 <CAJuCfpFz9MjKQc_Ogf3gZF6NUYGvbvJBQiG_3oqZVDMztoNnMw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJuCfpFz9MjKQc_Ogf3gZF6NUYGvbvJBQiG_3oqZVDMztoNnMw@mail.gmail.com>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 2BAC810000F
X-Rspam-User:
X-Stat-Signature: mnt7hg39k4mhy3zox3esbhpp1p64o171
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796239545-778240
X-HE-Meta: U2FsdGVkX1/IKpqymQbpH0x9jocp7++NcqSMcsqxoGx47+OxPqqZrnr4Ch92NYA4lT9nZSkebn/G3QFiE3oBURx8ttECbsc4KDXnksVYCf6EpFdfkvdGIEBL2AOaGehnHv4+7Fm9Gzf+HNjvqscXwzhx0yCCHRQ8rCIEFembt0EEZCtaekH/RCsDPqXe1NGYK8fIaJiNsXkjKz5cE9evfA+ZKbZlYabJeb0cM4xvap1rjIBPnyFTBGSnFG51L/TZhSQmIR/vClQLHZQjR9htD6ngRrmIPmngCy6O8LuotjpVcbxwIgx35HGUInUXedTJ9644t5MgXW3vIsGZxqiLOA27Ismg8uio8ocJH6VV04SXA3B2DNdp5W0Q5O1txhjvthuOqMi16o0Yi10KxMy5+3h0eUq2RHOeHqT+1LF4m0W/obnB+9BuzcCUatK01GVyAcHNdWeMz4jLx5H4siKoyNCSwZejuIY2GXAWmJnni4E/7QgOe4SR+Yp6OwTTWK/ibwLHWBE9LVSOzveNggJK/CjQjF+oK+SphsfXlOyFWUUPUhxH2fVEzf8KUsXWLgyt4L5OKLCsB8nI0/bcpX7UHQzddp5namcDOhGgBfIQ6hlVD1sDHunh2WKmo9d1yHLUiJPXaNWLVRXUW3Ga3AvGvq2McMGtJ/Nz2IuQOfXkr2TJV2pi6qNLg6Qj2vM3p+fshiNMtC/U4c/OBPR02BdzxL/Oe3zIBF5YEOourrn+yNfFSU91BEhc0ZqhTq5Mm5tuYbJh4EWdAbz6GgGJhio7L4zLNzFtuNFeJOW1xHGy25TZOUjFHMIkGmtaEyk27erJaNJK6jUF4yM5dU6IQcreCHiQI76TQWgdBhoJQ5MkDUiTxUKCYNosVxIGeZ6g1wV8lUGvoDyBGBzYlmRm96Wx1QhVo4TH8olt+c0PMPDGdtqRG+MxEwoJIL77CFnra+PFPXdrOPscZ+DT3izorLK
 7nE56qqS
 BwbVg/gJmRCKubTIg7mVA72BBzwPe0Wnjuwd/sdLypfuUJ7wWBy9GA2LmziH+QZJSHZokjpu25p/FmTCr2vY1YM30pmLtZBaPuTDvQC0gMQ97HCtv/5T+yGdVe7k/ZaGH1y7uv7PFPs3RtsTOdfsYpsVw3XOlEkPvK4wOozivZW/FMH4IzyTlN9Bhn4ZAIQVnY9GIYhT1QbR0v4uoh0v2MF5XSztkWD+8Nyyrm+O+UDfqIRyYvpyJxFo+TKIXcQJ31Ab78xwQgplKdGwyBZ0flv1DzAvtVKyWBU9eVVppam5aJlbuTtvyNhEIKGyUUegzd/qX6tHfMrild9l3vZ5QfiDMU9QwyeS6EEkloPGna0YjAsqkjQuqe6MEl04QtcO7J6fosFQ4pesWSnmnVDoWiMJDBzdsPKLZWJ8sWOQEHXnDYRotlbNiKETwu+RZzBAJ08f2CxgySucx3cJv7GXm4idIL3N2n5HhOH7sKxZbzct2/SNEUTUqWE+zM2IVkmtuwO1MZQxtLZPa27pxZAtlcjFsKgMwiDPdRStJ+AXZwwYOOrc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 03:03:06PM -0800, Suren Baghdasaryan wrote:
> > It's hard here: we hold the i_mmap lock, which guarantees for hugetlb PMD
> > sharing that the VMA can't go away.
> >
> > That's very very special :(
>
> Indeed, that's quite an unusual way of stabilizing a VMA...
>
> Sounds like this is an outlier and not really a performance-critical
> case (I might be wrong, so feel free to correct me). If we get more
> compelling cases, a dedicated API sounds reasonable. Ideally it would
> include assertions for the proper locks that stabilize the VMA.

We've literally already seen a case with BPF doing something broken that forced
us to change core mm. It's not a theoretical risk :)

And it ends up being VMA people who have to deal with it.

So anything like this would have to be explicit, i.e. a variant of a VMA lock
that takes or at least asserts the required lock.

Hugetlb is obviously not a great example as it's doing a lot of things you're
not supposed to do (their own variety of 'VMA locks' especially) and 'gets away
with it' because it's historical.

--
Cheers, Lorenzo

