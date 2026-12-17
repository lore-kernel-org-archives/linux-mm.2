Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64370606A336
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeU/VUfM
Received: by kanga.kvack.org (Postfix)
	id 76A016B05B1; Thu, 17 Dec 2026 03:52:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71A386B05B6; Thu, 17 Dec 2026 03:52:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 609106B05B7; Thu, 17 Dec 2026 03:52:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F3CC86B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:52:22 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8073E801E9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:52:22 +0000 (UTC)
X-FDA: 85552858524.16.546C26A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id E0768C0005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:52:20 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="LeU/VUfM";
	spf=pass (imf28.hostedemail.com: domain of osalvador@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=osalvador@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797497541;
	b=TZN8IUvCnimzYUW1Rm+oP2nFApie8rNysfMAZJ5XbJ2v0eyO/7QwCJLzAB4zLng8lZby3W
	5F3BY+JmmtlETnfp2o1IyhOQxPjNvc0BbYJ19scPX7awknUe5+7XsQ5OyawJi72BUahrQm
	DyzoXwDuWKn7VNjo4uMROGiQOcQMq5U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797497541;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bDx5RZ8rajYJLWmhPgmInnSU2EzSj5UgvOUbzl/RCnI=;
	b=IWHb0OzCxWxPFd+EE3HUxwy+nAMo5Pp5JX28g3SX1Q1HwHVv93VOwJ4A9f2n2vIuhYhGPQ
	4T3fccMCbCXBbxxOqG8vozLkLEm7N0h2G79RIphs7GoHFQzDIDMFT8Ht63NItBszHfJtUM
	vZm0v+5K9l/jkSuVJYK2UmL/iPhHHbY=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="LeU/VUfM";
	spf=pass (imf28.hostedemail.com: domain of osalvador@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=osalvador@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7434960108;
	Thu, 17 Dec 2026 08:52:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB9BE1F00936;
	Thu, 17 Dec 2026 08:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497540;
	bh=bDx5RZ8rajYJLWmhPgmInnSU2EzSj5UgvOUbzl/RCnI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LeU/VUfMErzt92cRzzEMo6jVIo0GYmPJsRJvXmL4rTkA1+oTTcfspz1oN/KgutIZ7
	 NAx0J5uJmc9hSuYPtK2AyMvA08VCDWPe/nZvnkEoAx9Qyn9LPSvBaP6y5Urn++HRRv
	 OHtDSdAUfEFF1qfaM8SlmBpFxNEEn3e9iQFBiBSKA/jW6U0u4YOU4itjO5tuuHnyh3
	 uD8diwmP4wb/ciy4OImbWdCgTsdpJNj6OaKKck9J8nmGA4ttQKDI68ox7ukjx6ibW2
	 AHm0aJIROwXij/3UlbiKk5qXwDxhfvMfWWvlICiwv0siLX4leBf8/TgttLcS87+2b4
	 Z2w8EqAKpv+Og==
Date: Thu, 17 Dec 2026 09:52:03 +0100
From: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Hongfu Li <lihongfu@kylinos.cn>,
	Jinmeng Zhou <jinmengzhou22@gmail.com>,
	Mina Almasry <almasrymina@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Mel Gorman <mgorman@suse.de>, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Andy Whitcroft <apw@canonical.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Andrea Arcangeli <aarcange@redhat.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Guillaume Morin <guillaume@morinfr.org>,
	Yang Shi <shy828301@gmail.com>,
	James Houghton <jthoughton@google.com>,
	Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Peter Xu <peterx@redhat.com>, Sasha Levin <sashal@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	"Steven Rostedt (Google)" <rostedt@goodmis.org>,
	Hongbo Li <lihongbo22@huawei.com>,
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Byungchul Park <byungchul@sk.com>,
	Alistair Popple <apopple@nvidia.com>,
	Andi Kleen <ak@linux.intel.com>,
	David Rientjes <rientjes@google.com>,
	Joern Engel <joern@lazybastard.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-mm@kvack.org,
	linux-doc@vger.kernel.org, Gerd Hoffmann <kraxel@redhat.com>,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v3 19/33] mm/hugetlb: don't zap non-present entries when
 unmapping a folio
Message-ID: <ayOis6w7msA5Hd8M@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-19-c58829b0625c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-hugetlb_fixes_2-v3-19-c58829b0625c@kernel.org>
X-Stat-Signature: g56qqqjimw1qc6k7nnu1muh41s533qdy
X-Rspam-User:
X-Rspamd-Queue-Id: E0768C0005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797497540-774553
X-HE-Meta: U2FsdGVkX19zcK88SXDf090J6iyuDXhXjAkdmF5G6U4MZUwyaFn5iM/BAdd2DbnjromBnCmssXYQG99EMKZ97CCHhc4/5bqkbLDvRee0MlQel17oiksQbsYYvigwYR3GbjCz7Nt2fke2GWm5/70x3UVO+Z0UIGOuLwi8p+RN4eB1ax1myQjadrm1E87UkC5K7L97YRsbdWzVRzr8bEX1JG1fMwiBduApw3yDBqoG4f8Xa3I74Y1/74RkVCBLSxEspDOb5UYemTI2xnQJUOvO3BGtFUYQaqrLAX2ukY2hZyIokW6SpRtWKhnnRDH2Bc6c5REqMuwW8jJga8fvv99hUh7E1cDFR/mQOLMV/Lxtv/BUF18mpA46TvIFq1vAYjlCORkVieWMHN33SqD0nXgNMaC5+xwoyo937B/j0ceJulQxvaOsmXYdAV0+DVdiGAuBiSMMBFO5SeeWLWcPkgkLHNUfkAGTUwkNMeH4wmWGc1ggWU48MvPlJIa9bSCwuY05Ed7mfFWWyMaU0e3lfVjwYlJfohG/T6KEzUqmESw7wbyT1PpUw4YdIG2lbz5Frp9PqQfVZDPZbIo1qbnZTiYEdaVbdt/a/8mJLoOgypECBDTQZbvUOPtfm0JzX0D1hGHazNbLbHLcA4OiKdZbWFkw8ea6AFS2jm17+fPRxR8ieBrxdWPM4WpwIaZzoxPnieb7knMEyUGBWJOCe6YWpFtn1rHfolLUw8qU8ZzeTeNO6NKwlZ8L7xdP09pOfi333LxiDO5W3Zpv9gTz5rATb8PKkkBQXH97msDdC4pTXEsDPepgZhItWDwFJ2iIvLXf81tJC0SRjHU1eaTG/12TtKKsZ20+luqDbu6KGUiHf7ogoeg+iZd2bsHYznOOG+f8ftSKoubdvyHTa1LDZxIEVTHRGbLlphXCccCSIMAF8dSsIxhlBu8nQU7lcg4Q7MX8hGjiU55jI5gsdsraOel2ICO
 HgLj3Lys
 K4vR/y04WOE6nzkpVqLMk3uq4Q+f+VUzwJAimrSJZYIv2TmLgktap2ef4wSMM7XsBfjOSBrGgsozMuoIK9yf51TnSilZpqxx7Ys5ervHOTw/Lq0ZnUpdac+0wYXaPtZC54ifhwvYwlOfwlayxeAOtc6m/PafnrYBl3yPsd7whG2yFOViREqGH8TDPpb0rld0eXqhY8T2hjEGOxf9DZRJM5pznyjvSblZei0zZs52PzZ0WOzLISwK1o00S+8rnjNMBtYk9b5V6KF+I8a/TC1ts0GXs/CGqB/yR16SapgWa+qr4+d/m98USdEPrlBgNIQqZpKAGCMqwwsothcTwRsW6JQ2vne5tTvDJ77rnQoVNUWjHb36HMXdswVOIhPFk6HohxZD4kn8n8ZTk2oebDp3MOu2FRu4w6fGQm96ypbV1GC6suyhvpLCHswLEV0LXav+eJClcx4Q72+69Ag05ZnEWVR3Nyo5i8J2tNHfsj/uAuUNvLP2KCee9uFzLeGnVeD1bekdSpBmqEED7WY57KZN15pw+bGJzRR++l1TqLYR0zGEWX83U8A9ukGI4tQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:50:11PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When the owner of a private hugetlb mapping fails to allocate a folio
> for COW, unmap_ref_private() unmaps the old folio from the forked
> children, and marks them with HPAGE_RESV_UNMAPPED, so they get a SIGBUS
> on their next access.
> 
> hugetlb_unmap_range() is supposed to only unmap that folio, but it
> clears non-present page table entries unconditionally.
> 
> A child can silently lose its COWed folio while it is getting migrated,
> or a hwpoison entry or uffd poison marker, without HPAGE_RESV_UNMAPPED
> getting set. Consequently, it would not SIGBUS on the next access.
> 
> Let's fix it by ignoring non-present entries when unmapping a folio. As
> the folio is locked, migration entries of that folio do not apply.
> 
> This has low urgency, as it requires a failing COW allocation in the
> owner racing with migration or memory failure in the child. Let's not CC
> stable.
> 
> Fixes: 8c4894c6bc79 ("hwpoison, hugetlbfs: fix "bad pmd" warning in unmapping hwpoisoned hugepage")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs

