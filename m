Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C5AF606A32E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFLNk6tq
Received: by kanga.kvack.org (Postfix)
	id 39DBC6B05B8; Mon, 14 Dec 2026 05:04:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 34E816B05B9; Mon, 14 Dec 2026 05:04:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 263256B05BA; Mon, 14 Dec 2026 05:04:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B5D8F6B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:04:38 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4FB8E160278
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:04:38 +0000 (UTC)
X-FDA: 85542154236.14.223FDB8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 97EFD40014
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:04:36 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SFLNk6tq;
	spf=pass (imf12.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797242676;
	b=JtG2jSHv9GGScElj5Pp7y6mi+RYl8pzGowiizLqxdz7/Uax0rpslWxsnOvL8kVOqbNKHF3
	uVcpJ5sdoJ8QVpDn/ENbzfew2pkLuIPjGKwKt3WlykccAN0BUihhDO2+TfKY2D1TnxtOo8
	TKHPDFDXX0R+tJtvJk6AgAWWsm+Xeok=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797242676;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FoxjKtqV8uf2ttjNAV5xQvylAHIIDuwuUUvAv7pHJu4=;
	b=Fka/ATJf1YwNapJ5Z1Z2o8s81nUtPDYpylBs0X+OG81Y8kSaX8nxaSbiWy2jOld8mP05Oq
	ZfQn3l0SOFFycOZIuZ4iPIC72nCzfFcEIDLdAKMcamZDPjvKd5M9yAsvyOcegRhpF/GztO
	idCxf+D00lgILfnS9pckZuuyqZoFRtg=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SFLNk6tq;
	spf=pass (imf12.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C5E3A43C77;
	Mon, 14 Dec 2026 10:04:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDFC41F01563;
	Mon, 14 Dec 2026 10:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242675;
	bh=FoxjKtqV8uf2ttjNAV5xQvylAHIIDuwuUUvAv7pHJu4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SFLNk6tqvN9cYTn92W2ngRb71EXJX4AYLi+UyAC22DjXwEo1UdYM813MpTby6JA1Y
	 jEx6bjLSi/NeXW7YoVKoppF+LMRJGfYUsIhx66Sij2FxuYRTFHBRGPjgZSAWNOV72P
	 pVlebgon9APKGy4WokaMQO1ekhurwsSxhSsylhKN5ItzEwsO/Pd++X94GcDpElhrGF
	 ojDhf5OZZok2Cj1mBxFXv7T6pp7fRfsaoDlYANfoUi4GpbcA4XpCWsQbUVEou0obZB
	 7OfWN+IfdNbv7amRXAtf6ZW1+RLQIZmjiThJ6BSebT1OhJT3osHXiau3fUU/rjfM6J
	 hPW2y93+1cy3g==
Date: Mon, 14 Dec 2026 11:04:13 +0100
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
	stable@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v3 15/33] hugetlbfs: fix deadlock between hole punching
 and memory failure
Message-ID: <ax-_HY3AeTX4uSQ4@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-15-c58829b0625c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-hugetlb_fixes_2-v3-15-c58829b0625c@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 97EFD40014
X-Rspam-User:
X-Stat-Signature: t676j1fschscqritf4m3xh7dcdcn6mst
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797242676-151255
X-HE-Meta: U2FsdGVkX18YiadbmrmMenu7NtCxuouPNx3Sq9GZGHVY7Hx86jCnb/mA8bJDVu9zUd6QDZREzR576pBOwDnAFJjEgURKtyER/oOGWjYhs2p82z1d6g0ycmRQhdo+isnZ9dMgDGi1kmGTJCKIFUd7gwV9Y5lYF7Am4cMpFAUGHyY/AbycKBx+g6jjVPcXlbwoShQZQPaj1PfZo7LA9zIZYGJUJEHkuHrWum99G1gWxvhezB5c18MpZKORLgETmbzlyPUUz5mI6+933loXDpDOWXRbCRdv9qXXulFa+RuHHxjskEo6GaamWgz3D1smY+0ZM9IHElidV/rcrAHOZg5EezYigSRARyNF1/o29qkD1lmDFCPlRp/kJO4lLucz91478E8LUx7UuviKlnMz4tzr1o+PtlnNE8FldOZ6hsJCZv+QYlenS3dy8zVuP7k/Wq9hq2z08mNIO7xd1LYaGRMB0mfa8s4iG0Z1GRMdxTlf1CpACKWOcEnQy+8vPIGx7UjxwtLeXyxUGZNmKPKzKfWIc6lbnL3qoxlHuUFH7AvtdER8YhKXneoi6DpWXCi9uqEF58APHvAj3v2M/VzMyRk78X1lPQjtOz7EG6r1Xm6n6HOG3ssjw9GZZxCdfPfTWGxAcBTxB/IM2SfISdajnwwNoZMaL18xRrrv/4SmX1LVko9DV+1nbIbGoeCxs28nH1JZP4/51VJLTg05uqa2yxmaSxQkFU0kWi7Nt5TelUYI7jh9kBn/hxJb2l/z4T2auenMR3HjWBDRRDrkrVL95VThLZoCOdw/+MqdadsozlA3fehD+Qovz09x/5psK1bjxKbh/4dqR+NX0196/fnp+do6k7c9me8kft8oPef6+Efc7i2RAF6Azh2IqxyHSH0aRyXXyoDXRYWFNxmHWFq+QOJ36p8uBYb4MRTicrf3iGdwErbTm2Z16VVOn4l7tdi6R8ZyE8YuoFBlr1q8gEdCQ+T
 R/QiHeyV
 kBQRy6IbG6MKrLfD3KjQh9xjvO6cXYLt6G0ARWBKFi7eMNGZ+U2UoDthBdLR195YBGQfNnkQXtAhnt15M8kYvICHr5TFh7xuISlayj08D4V5lqA8MDP00KE7af8/BaM4fHh9skaHO7jLzpbHeSgh5kAZWpOdmLyXUuiV1SLMnmgWKMTJtRxkMS7SUnN/FR01rGe9KMlOxcxpVHIbAqB2nGKJfBe+vslGpnb3g6dPb8Dfa885MHMINIYXa15viEiLZQyjLkXAAUe170fpf22G3qGLMk685Jo04C/GMDf7MDddC8RyYH84lbpgSJN5vV1uAyFyxOfSVTZdeLIHa4Rv6BwT+F7qtyes9GKxFJt1peaNWygWn8bg48LQygfTokGEhSQXD7jnJj2To2ysk3Duh80LD8khMdTtDKWLC2OwMIuzIFkWmjYf1VyDFc/ZOLjzlsa8UdLIZegvf/bkQtwDyNgf02XjRmky6gy3ero6Dk8PjJs7OO1im5tIy7g8eIpdHFJTc4H8fTXqf1efAWepD/4GUpBzknZuKNpjI2O+775eQcDfYp0DunsLSvQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:50:07PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Punching a hole that isn't aligned to the huge page size can deadlock
> against memory_failure() on a mapped folio at the edge of the hole.
> 
> hugetlbfs_punch_hole() locks and zeroes the partial folios with
> i_mmap_rwsem held for write, following the hugetlbfs locking order
> documented in mm/rmap.c: i_mmap_rwsem before the folio lock.
> 
> However, try_memory_failure_hugetlb() locks the folio first, and then
> collects the processes to kill under i_mmap_rwsem:
> 
>     hugetlbfs_punch_hole()              try_memory_failure_hugetlb()
>     ======================              ============================
>     i_mmap_lock_write()
>                                         folio_lock()
>     hugetlbfs_zero_partial_page()       hwpoison_user_mappings()
>       filemap_lock_hugetlb_folio()        collect_procs_file()
>         waits for the folio lock            i_mmap_lock_read()
>                                               waits for the writer
> 
> In fact, the documentation is outdated: hugetlbfs_punch_hole() is the
> *only* one that still takes i_mmap_rwsem before the folio lock. All
> other scenarios always take the folio lock before the i_mmap_rwsem.
> 
> Only memory failure can deadlock with the hole punch:
> 
> * truncation and hole punching of full folios are serialized against it
>   through the inode lock
> * unmap_ref_private() holds the lock of an anon folio, not of a page
>   cache folio that the hole punch zeroes
> * migration only tries to take the i_mmap_rwsem.
> 
> There is no need to zero the partial folios under i_mmap_rwsem. The lock
> only protects the VMA tree and PMD table sharing, nothing about zeroing;
> the inode lock and the folio lock are sufficient.
> 
> Let's fix it by only holding i_mmap_rwsem while unmapping the full
> folios of the hole.
> 
> Update the documented locking order in mm/rmap.c and the function
> comment above hugetlb_folio_mapping_lock_write().
> hugetlb_folio_mapping_lock_write() could now take the lock
> unconditionally, but we leave that for a separate change.
> 
> The order of the folio lock and i_mmap_rwsem now matches the one for
> other folios, which is nice.
> 
> This has low urgency, as the race shouldn't really happen all that often
> in practice (never seen).
> 
> Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs

