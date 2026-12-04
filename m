Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CFB2606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHpvYyqT
Received: by kanga.kvack.org (Postfix)
	id 8ACBC6B05BC; Fri,  4 Dec 2026 05:46:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85DC76B05BD; Fri,  4 Dec 2026 05:46:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74DAB6B05BE; Fri,  4 Dec 2026 05:46:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 157336B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:46:30 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8F8031402FE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:46:29 +0000 (UTC)
X-FDA: 85505971698.12.CB56AF3
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf31.hostedemail.com (Postfix) with ESMTP id AE7692000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:46:27 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DHpvYyqT;
	spf=pass (imf31.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796381187;
	b=jfahAZciPuIQyuKe/NttDBCNhy1peak447pNfpjxh6Mobtfe1P5bDHSJYV4LJgu4rzf4+m
	c0i6bowUgDe4YOFME5P0pkvi7Cs95Ve881+kwnjku6+aVFI8exD8CdWP4VsGjOUHocWfOg
	sUeYVaS384LSu7VpFswsvn5x2VhzjqM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381187;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aP6RHGx/CPiCxWLIgvTPyhQadUZD9Abh/sHODw3QLco=;
	b=lkzBcaElVoSQykXMnWd5NxHcG3/ImDoFxlMUxgWB0SQivIswjA+apaDaWsSxyqDFn3yHc5
	JjivjPXOszgcLaueJEiP5OIGqoSlON3qcrAjwkMnKzc+3D+DTKa6t2zvfrlcUmdRf3Pzkq
	+mEyxLep6mQcRXvH3egacin6B++XRms=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DHpvYyqT;
	spf=pass (imf31.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso15965605e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381186; x=1796985986; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aP6RHGx/CPiCxWLIgvTPyhQadUZD9Abh/sHODw3QLco=;
        b=DHpvYyqTUgOrKECKCxW9MkOvGaMbH3SkQqJQ9ZhxaRaddgD3LvCFkGKVi8PMVkSh89
         HMeSB+8mDMZQJCPhakcRcZsNPer0PctjBoCGl2RcY0KjdoNAYzTGJU33P19f7yIis09c
         Q1wNSBx1ts0M586WucXzH6uO8Ax4ef+abqQlmCm+TnDtMyfotiGKIkfb9kNpUmhLRY7G
         Gj7XhLwLu23vb9rA2B4e/BIzI7tpbIuBxk/w6t+UeDt90+ygwq7nregZSSNY3AEOv1Mc
         LDWH3cLLqBp1w37ecwaVuN6jCHnB1zCJGOu+u0cYEpQZrU3DJVTtYcUvbuvmG+gdj7hb
         m0GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381186; x=1796985986;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aP6RHGx/CPiCxWLIgvTPyhQadUZD9Abh/sHODw3QLco=;
        b=TFJsf8Fs/I2fN8eDLivKr2cQKExnyyyBiaW+FVBX/OL8mHHgeYMksaBr0o8M3miQhn
         NOK+Hgd6b94UIG1Y/SAbmc1vMB/UW5UdCclmfXzgC0do58UOCaDRUqFFLOzMS0QvP/L1
         vjdYg1EKfPkyaKBow4mcR/SuVDCAWGvqeREt788WU6lJkIxLtI5tdY7downNHFzz1XMN
         OOUyiM6rmYWO3xFrVuVuah9xr4E43Kmmby8KVKRO6rpGPk+nBK4Q3+DBaS944bF0VwhT
         Z19tOJRUmWOFmHMA+/Bto6i/UNipNLiNu46nz0XR7jqiWW1RX4aEPp683I0ARtl9I98F
         rXzg==
X-Gm-Message-State: APuU4Z9H7UL57bvj+NZgYlUNpuVk35H8eO56foov0plIt0EjCJZe81FE
	QDAtb2of1RtYGJAYfLoqZDyFHxQc15a+2ooOc3Z0pCH80DYzgrg6O9JX
X-Gm-Gg: AZFdTZejGNXLhfaGUePH9yYg+ckAlo4k+jNJpy8YHYUFZzZqDngLMAU/QbFOS2mJWXW
	rTHpz5qb4LR/EH6h/Bsj+PeKMPYUH0sFoxw5MrejBhnet9htXsM4DvTvCh9+6PrpMoy+rDHoPd8
	4ZV8Ac2t9+LOv+9BgMNsbnYq3CjSjdIfTqp78UGnlaGrEkCZ+p7WWkoGC7gnzIikCtdBeP3Vgve
	RAHEvPVzjenkMRrB/QQmfouVBnjCSKjiWRjHzAzHAmIZdhOKJCRHiMKCNSBXOg2A6zmCeFVDiIv
	A/iGrbsjcbsU6IJp/W36ib/SzwhQ0Zyx6uhIOlcFXFmX2CbGD+kOngxt+aO/0CbkmmmTw3kDPBB
	Ss+AncKxdInuViFaQxDptYBk+IRPQlGsn45jMEekFlJsTShFpnUWumMQkrbHcS4sY2/wd1LTsJ1
	Z/pkTLkh6SaAWhYncLT1wtOVUEWyTD8VU5RyzUy5l/xjwXidkWhQHd/Hjf/B+j1IF0VgJmXW6CU
	6Gmv5oW4Zu6ShAbIA3aSxwx9/qzJHr0VeRWiQo1OWPEF0ZLBei6pD6M+Zw5byyV0f133q+hDPb5
	uO/XWV9w4MhiKTlOOaMtfgup4bB/fJ3oVJmNWxHeSjRkdlqvVlTAPFf8
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr27208375e9.4.1796381186066;
        Fri, 04 Dec 2026 02:46:26 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6bb90bsm28592495e9.2.2026.12.04.02.46.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:46:25 -0800 (PST)
Message-ID: <5685aff7-3c37-4316-a3af-fcfe59b6e2bf@gmail.com>
Date: Fri, 4 Dec 2026 11:46:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/35] mm/hugetlb: free surplus folios of other nodes
 on free
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-9-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-9-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: AE7692000A
X-Stat-Signature: heye9q6ria491chx9xtzuxnba7x3sum7
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796381187-132886
X-HE-Meta: U2FsdGVkX19bHit/pawUQuJzq52QJjU6SBy4rbTMRDebAaour1bsle23ycgn8go3cSoTYw5U+AWGalQJ3+SNDoXV49CrJyVal7waK/SLauCEVCCO+YD6o4hsxduqIMATGDufDBPn7bIQjl9olRSHUK8lvqVEaSiaguR8KI5oUam4VqGL5CaE+hgO1cKImYWZ7Yh91hhretA5+pbP54YD2fyumZFpwFYCoApEY23SGoBiB5CBfSO/WY5q+TajsvtDPR61qHTpQOFqv+PfKaMTsJiwwJ2DNTVTepp7pu5GJ/XCpi93HbnfuBqpYIMvYh2HubKDcARAepdpgOWe8AN+DLGa3wAZXWsTUUGN/thTzS1IcHe8XcnCEXKwHhKfhPv2DTY60wlRmGFgTQ9YOaDqkzSrir/DRymdy4c6TlkWMC5SGGc1n/USxTxSrJ/tdfSZCphdQCq0rhgqwKjw/s8MD9UlD6wl/mqpGowm4a5v9y5/mdqIWq9FGgDRtwo3epfmG8U8bG03FvW1/lrTS9wCybptCkPJa86iTDCB5ec6kpUPhSWeDMAz1aVIJSp3QVO6VItMnxg6ylS1Sq5W2g8nfj3bZlYvt5+BSvEOYlZK2d0KSYIZPjyT5GTtrCkK3HofT2WPHV8dN3k7y6wmkTZxZLxZ0yJrjNLqsdctxXbe+U9rIzBsPm0pZx0IbO8UcVS/voxUwMMFHvOsMkbn7LXwHPXXWONMUbR+NnnWQP65OIf5A68cQXXbfxi5oqRsQOlzUzXdaHTuUHEquga9aPdJjlyq3f669AgT119FiT5olqXuH53fH+MvXGCF+HPsLCnjmAaytgEJQv0R2ihJEQ/N/b9TJuYjh9v/mnzGMiYgPn8wT5ROgFOEvRdHe+vwi4SK6qh+6aJFk4md7RAZZQc65/WI8w274/zg0vxAMeQnIGi43bKI8Xbgy5BvStlxEdpsK7QmWo1Tw4quN99x0TB
 V/nl7utW
 5go4NeefEwAkVOc9M/918gH3qRUmSjbbm3/Bv9uwJw51rGDoVkMvFgPEYmWlLMYlMDBvfpokufgDnPLi31NHPu8IdMzyj4AeTRnWkYNKJ7kAZ8t+F4xqgGCooCnPi8xE/j2XiaBq6c252+jhv4h14+pPxRlNlwXHbIwiunBUvoYZn+6w7Bhap/cFV38ZKQcVBcgZCOgYvqmP2BAtsgyorDqjbvldLuShgNturx7BjzLyr1LrZsLxIHDs+RG6Haf0T4Hygo4Rf/Fmv1YfwcRaX0Tvimf7q7iNLM5s35VpGFeXLHozPjCeMXQRbA49p8mRsRsKt7meha2wEAqOeZj2aYNXlny0HRj5EEjwZC3j3cDnjR3oRkYthP5lepq2eAOU5QEYsAd4Cu6p04gjF5Vf1goyck/05AjxXxplWiKnjZ+xImqJKuDd47IRcHJSDIjetujzd8xbAKfmVMKF4fu4cyGjsEXrXYMXjTyGOOy0eE8V4oAccJCaiYDo94idE7BmnsO895bnzf0fZljNm7JVhOu3MzePRyihHLzyGGJwiO1wylJ2fp6IIMH7IuAVZHYZOo20O5OzFH7fIt9PAd5ABIjZKm4Z0d9hbvrnkXoIGGHnnwWMVAFVPlGLXCWwSs4yUn9WUlFkjxEB/H8DzRi7QSBIOtTRfxaC9huQqCXnDgvXRlVRJ0pAtX+DkiCScOHvFVyx51tH7kXapMQ1YvPXd87PjCHNIK/S3Y5GNuTqklpG2NoPSKZLFWmbesyeG8T51dWYM/CZQ3hpBktRUH8Kg3h1+ug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Surplus hugetlb folios are accounted per node, but reservations are
> global. When free_huge_folio() frees a hugetlb folio whose node doesn't
> have any surplus folios, we currently keep it as a free hugetlb folio.
> 
> However, we might then have surplus folios on other nodes that are no
> longer required for the global reservations.
> 
> This can be reproduced with two NUMA nodes, nr_hugepages=1 on node 0 and
> nr_overcommit_hugepages=1:
> 
>  (1) Allocate the single hugetlb folio on node 0 from the pool.
>  (2) With MPOL_BIND to node 1, mmap(MAP_SHARED) a hugetlb memfd that
>      needs a single folio. This will reserve + allocate a surplus folio
>      on node 1.
>  (3) Free the folio from (1).
>  (4) With MPOL_BIND to node 0, fault in the folio of the memfd, which
>      consumes the reservation and allocates node 0's free folio, and
>      immediately punch a hole, freeing the folio without restoring the
>      reservation. Node 0 has no surplus folios, so the folio is kept.
> 
> The pool ends up with a free surplus folio on node 1 that nobody
> reserved:
> 
>   HugePages_Total:       2
>   HugePages_Free:        2
>   HugePages_Rsvd:        0
>   HugePages_Surp:        1
> 
> Let's fix it by freeing a surplus folio of another node when
> free_huge_folio() keeps a folio whose node has no surplus folios, using
> the same rule as for the folio's own node: the free folios cover all
> reservations without it.
> 
> With this fix, the surplus folio is already freed in (3), as the two
> free folios then exceed the single reservation, and we correctly end up
> with a single free folio on node 0 and no surplus folios.
> 
> Note that the freed surplus folio might have been required by a task
> that was bound to that node. But we don't care about that: reservations
> are inherently not NUMA aware, and anybody who needs guarantees on
> specific nodes has to preallocate, like QEMU does, for example.
> 
> This has low urgency.
> 
> Fixes: 7893d1d505d5 ("hugetlb: Try to grow hugetlb pool for MAP_PRIVATE mappings")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Tested-by: Hongfu Li <lihongfu@kylinos.cn>
> Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/hugetlb.c | 31 +++++++++++++++++++++++++------
>  1 file changed, 25 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 662cb87fe740a..5984377160d37 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -142,6 +142,8 @@ static void hugetlb_unmap_range(struct mmu_gather *tlb,
>  				unsigned long end, struct folio *folio,
>  				zap_flags_t zap_flags);
>  static struct resv_map *vma_resv_map(struct vm_area_struct *vma);
> +static struct folio *remove_pool_hugetlb_folio(struct hstate *h,
> +		nodemask_t *nodes_allowed, bool acct_surplus);
>  
>  static inline bool subpool_is_free(struct hugepage_subpool *spool)
>  {
> @@ -1767,6 +1769,7 @@ void free_huge_folio(struct folio *folio)
>  	struct hstate *h = folio_hstate(folio);
>  	int nid = folio_nid(folio);
>  	struct hugepage_subpool *spool = hugetlb_folio_subpool(folio);
> +	struct folio *surplus_folio = NULL;
>  	bool restore_reserve;
>  	unsigned long flags;
>  
> @@ -1815,19 +1818,35 @@ void free_huge_folio(struct folio *folio)
>  		folio_clear_hugetlb_temporary(folio);
>  		spin_unlock_irqrestore(&hugetlb_lock, flags);
>  		update_and_free_hugetlb_folio(h, folio, true);
> +		return;
>  	} else if (h->surplus_huge_pages_node[nid] &&
>  		   h->free_huge_pages >= h->resv_huge_pages) {
>  		/* Free this surplus folio that is not required globally. */
>  		remove_hugetlb_folio(h, folio, true);
>  		spin_unlock_irqrestore(&hugetlb_lock, flags);
>  		update_and_free_hugetlb_folio(h, folio, true);
> -	} else {
> -		mod_node_page_state(folio_pgdat(folio), NR_HUGETLB,
> -				    -(long)pages_per_huge_page(h));
> -		arch_clear_hugetlb_flags(folio);
> -		enqueue_hugetlb_folio(h, folio);
> -		spin_unlock_irqrestore(&hugetlb_lock, flags);
> +		return;
>  	}
> +
> +	mod_node_page_state(folio_pgdat(folio), NR_HUGETLB,
> +			    -(long)pages_per_huge_page(h));
> +	arch_clear_hugetlb_flags(folio);
> +	enqueue_hugetlb_folio(h, folio);
> +
> +	/*
> +	 * This is not a surplus folio on this node, but we might have surplus
> +	 * folios on other nodes that are no longer required, as reservations
> +	 * are global and surplus folios are per node. So free another folio
> +	 * instead.
> +	 */
> +	if (h->surplus_huge_pages &&
> +	    h->free_huge_pages > h->resv_huge_pages)
> +		surplus_folio = remove_pool_hugetlb_folio(h, &node_states[N_MEMORY],
> +							  /* acct_surplus= */ true);

with Chris's hwpoison check folded in here:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

