Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41AC2606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WsGT0ouy
Received: by kanga.kvack.org (Postfix)
	id D907B6B05B4; Fri,  4 Dec 2026 01:09:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D19C46B05B5; Fri,  4 Dec 2026 01:09:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBA396B05B6; Fri,  4 Dec 2026 01:09:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8CEBC6B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:09:08 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 19EDEC027C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:09:08 +0000 (UTC)
X-FDA: 85505272776.27.D31D1D1
Received: from mta0.migadu.com (out-222.mta0.migadu.com [91.218.175.222])
	by imf19.hostedemail.com (Postfix) with ESMTP id DC6541A000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:09:05 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=WsGT0ouy;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.222 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796364546;
	b=VK2LEGIHfhI+mfb2ELtUWc3IvC1dnkYkZY18aljKQ31OTAqPwHaJLTwLz32bvBjtk7P39T
	MdMKtAFJOX3/yeOnoJgsyCFuRLvPaJA9+YEHGjSGdzCyZzcE+vp7vyuUVbJo38yZiWCwnj
	503a72pMT1dv8LjeDDDI9nulkeboVJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796364546;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IaOzCnKCkzv3IMjGZye/03ZRfdKziSQwqPI4hTHuG5o=;
	b=DNDldDlqC3YVj5b2LEgYBDJ+KQzpQOvZtGlVT+9505RCihR+HiqwyfnXIJinQI58X/MIw3
	3CLNhArIKCyuzqLljlAty8zS5KeXHQH3HoYOAQzlWslG49McRM2P8mRCwVXh4v+kla1V+Q
	C0Uk0bpL3UwaTXb9aJAuMoBLT5pTmTI=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=WsGT0ouy;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.222 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=HSS15Gom3XJ9Q9BwxFm9HJkkF6nlYEMC74kmeekzf2I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796364544; v=1; x=1796969344;
 b=WsGT0ouyBfRLZn0/nEhreKJjP/bVwBTTHnk3NNuFbghI/UZoj3JfBiFQ/NmLAJPv0IUmG7t2
 BKsDW1kWE2xKeA+rDnXR4RRaUsuhYHzE/1BO7+2/br3KPmsJrNRyx3XkcLZM5vcxoX0RJ86udWE
 Rq4IFvUUE9Rd3ZDgFVDDGFXg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 77fc720296ff5aa5;
	Fri, 04 Dec 2026 06:09:03 +0000
X-Mizu-Trace-ID: 77fc720296ff5aa5
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 05/35] mm/hugetlb: report reservations that we actually
 added from hugetlb_reserve_pages()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-5-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:08:36 +0800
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
 Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <A554CD6E-22FE-4938-BCEB-9634DE5B5A7B@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-5-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: 4n4gfea6jr41hb493ostkrkefs1axxyu
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DC6541A000B
X-HE-Tag: 1796364545-454256
X-HE-Meta: U2FsdGVkX18waGPUieA0XqosH8mtk41ICJkteI/Bghh/OnBUOdTuX/m+SIWbayVEGO1rAaKZ+a9jksrKoxKL1dJTPPEomq+nGQ9cVKYhxNHC0LgAYuJy7mIvkaxRfr7AMP/DH5NmJiTKToSpYGr1r7fhRB9EyXbY2QEKUvYuyCWbBMBTVQHGzLLLl8+LbRiqyLJ9r6Z1YRoJan15dj4/IPTEeGCOwVpuSo7M1M4Q6LGstaoz7xMolr7vl6KVPFhVrMNglWJlx1aM+SdmEp+lGkD3fmcDzsKzNGe7IHdlNZ6WsHSu+vronKQzlF0/FK417UrqP7YYNsLpgfJxOVhLc8os9ej9/pTG9G1KGboUtj9rdfLWpge1Ea756HObIssoM7Om9JUNFNsG/QtO7T6CcsWCAqMQTebwSkqoLzO+5RisG2seP6UtjOIr2a+lZUXxJP54w/4jwog9sP14zC/szkFTZfwnx56q7Ke3U8TO/zYHICxpl/qbDvAjHbQ9obKw27hzaVyvoYLYDRvgE+VOKvmigv6Bmr7t4bisSgUxYYXdHPeTRVd9jt4StUy5XlgI/aTjmBZXsjDdgR6ZlHxpm65iP7YK1H/3PfISUty3+h5Vd8foU+IN+jijAf2snHCfDQdNT3IbchaJrtEKYg5zlBBVUnZR4pm+bEYFrl/iNvLmpFDVoehZOh/BUIHlWlqEFvyZkkXvP36rnhg9eWEUyAJIPFhNC4sjJvoO0vfSpwHImRCVXTBEE52FWOC97knzwQOPlwF+NXS7pwXaYP6GkVu+zKieeReKYg8v7G3CG3LBjCd6GITqkj7y1QIwfbz2Wex0DyMB1DuA7P3CVKabNKj9ZbIka+xa2ohbYHVH0x4/vaK2bGsXJrbt5o1kK5QpZGb4fDtzILVyg+Ao8Nlg2/fl24gFLH0YoAvTd3vkwQf5Pm6dhyJDZeahlsrC3TLfvNx3VBnwJs/VROZHpx5
 J5J8sg/x
 tR5vh2jXrTnzGUcF/Lpw+2F8TPApP0YCEBBrE8LXQfmLwXUeGbM3BYIqUnw3Ab/Z05QDHB49H5maYglRgD8qz70BCROY/XyL1T544L6/8RFatcN18c4cSZXaS2Hp5uQAC98g3YkTQAYICS6eWhR/9nxNHgBDiJpUZcSnRrJQb8eq5Yt2WQfTDrgxhJ5OgJ/9K8poX/SNOmzTuRJzhCQLoRUZPFzd2HHuqo+j/OwnH4FoUmJ7gel/Iib7fhpWWCfIepRxN62kKxN+07Jq3c/EVGSOm4Ul933p39gCK9Cfc+zuleps5Cg2SdyDrgmomYXTNlYVYnhttkWSRDPfXWnFQcC2aknH6XbCeVX3C5gFUxCrRnZ7Hml89SSU50t82LtaQzSfW5+ulXTyB9mQ+Xo+Hrhb387ZzIkliEOmUS3xnpezzYmACEWGHPji4FPgEwNwrqPGvjurBKyZmsdsfdXg4u4zrShp/wwmAcsWjsa6dHO0tN2H6uvMlwGe+W99lp4GLT4QBFGU50F87fzftN3xKAtm+uuExElsNFENriARaP3p3u/o1f7uOpaJ0QfK3nKS+pRVPICm98lVu0rkQEJsO16lF27ZMOzqDyA561yYFtLLmWCkhvua6fkPwvOJy+nqL2TvoZSiDYpmyD/LNenjSfHnfMA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> wrote:
> 
> memfd_alloc_folio() uses hugetlb_reserve_pages() to reserve the index
> of the folio it is about to allocate. If allocating the folio or adding
> it to the page cache fails, it undoes that reservation, but only if
> hugetlb_reserve_pages() reported that it actually performed the
> reservation.
> 
> If the index was already reserved, for example through an mmap() of the
> same file, memfd_alloc_folio() must not undo that reservation.
> 
> However, if hugetlb_reserve_pages() races with another reservation for
> the same index, region_add_limited() can reserve fewer pages than
> region_chg() counted. hugetlb_reserve_pages() will then hand back the
> surplus charges, but still report the number of pages that region_chg()
> counted.
> 
> Consequently, after racing with hugetlbfs_file_mmap() reserving the same
> index, memfd_alloc_folio() will undo the reservation of the mmap() caller
> on error, and a later fault at that index can fail with SIGBUS.
> 
> Reproduced by artificially delaying hugetlb_reserve_pages() after
> region_chg() during IOMMU_IOAS_MAP_FILE of a hugetlb memfd, while another
> process mmap()s the memfd, and failing the page cache insertion with
> fault injection. Once all unreserved huge pages are in use, the mmap()
> caller gets SIGBUS on fault.
> 
> Let's fix it by only reporting the reservations that we actually added.
> Other callers are not affected, as they only care about error vs.
> success, not the actual number of reserved pages.
> 
> This has low urgency, as it requires an allocation failure after racing
> with an mmap() of the same file.
> 
> Fixes: 717cf9357325 ("mm/memfd: reserve hugetlb folios before allocation")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

