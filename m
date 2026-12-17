Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 171C8606A681
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhW2wv7x
Received: by kanga.kvack.org (Postfix)
	id A2D976B05B8; Thu, 17 Dec 2026 03:54:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A04AB6B05BA; Thu, 17 Dec 2026 03:54:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D2A56B05B8; Thu, 17 Dec 2026 03:54:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 33BB16B05B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:54:10 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C2F52A79BF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:54:09 +0000 (UTC)
X-FDA: 85552863018.05.BBDBCEA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 2177440007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:54:07 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UhW2wv7x;
	spf=pass (imf27.hostedemail.com: domain of osalvador@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=osalvador@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797497648;
	b=aetzUeuR33pRMTsUnl7kIq9R+G4hWPnlGiEyifd3LqjOdi8TIgdx3LNKjyhHvVCCa0pUCG
	OGSVifNUdNuT+ad3orgVuXiiBQyFMB7737bEBp5MYb3aY6gzEyzXkjOC3tWZsPkw/BKnmC
	OdBtTFWXm5J6cPkGXerif/qfVRHX4g0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797497648;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YJ5xkpI7xF1mLv2/8UqlbSQc1stmu8zv+KK5J0+HnI0=;
	b=2piKpLw7HsS3BzZaYG/ss1QrGvv91c664vvXhQeuIxyZU3pInjMSqR9pruztfyqjFV0M0D
	FHkI/qPhDXrgP4h8aisunycRS8k17fLWgBRsla9BAFDVcZ1dFC611FTLv/SXTLuURGrenG
	fR4e73pq8U7c+4DJwz7uwbKEWjoYejc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UhW2wv7x;
	spf=pass (imf27.hostedemail.com: domain of osalvador@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=osalvador@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9157560D43;
	Thu, 17 Dec 2026 08:54:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AD2A1F01565;
	Thu, 17 Dec 2026 08:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497647;
	bh=YJ5xkpI7xF1mLv2/8UqlbSQc1stmu8zv+KK5J0+HnI0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UhW2wv7x0fz8yCAZrVVeANkIf2bR4Zax98MHuRrKIFFsE/NdOs4ny3MOqO+DEstMF
	 Pgmnq3RX6PtuP2xHknvePZWOrun9ajqxRGVj2M7HzWJuCG0J3Njz7CX/0+LfoHoO0w
	 gQz3tJTjJ+Ywq8AWssChAd6uzGFWS6xpAW9OQPmRT8G4VXHcL47p7FM060nWNzwZeA
	 bvODBp97uA2dG6eLnaJ/NOXiVXjaiedQ831dXLVkP5f9ZgR/JIZyH81SN1CJJMqZ56
	 c30Joo00yt45z17qTBY0hVFzYx5aGw9v1N5bFgnwJbR8IZPNSWfYnjwbVBhgRJe44u
	 luOCk4MoLq3Kw==
Date: Thu, 17 Dec 2026 09:53:50 +0100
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
Subject: Re: [PATCH v3 21/33] hugetlbfs: seal SHM_HUGETLB files against growth
Message-ID: <ayOjHh1nQCVdbKVM@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-21-c58829b0625c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-hugetlb_fixes_2-v3-21-c58829b0625c@kernel.org>
X-Stat-Signature: wu3q48g1jyz39j6ssqsxm3e14g3yybp9
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2177440007
X-Rspamd-Server: rspam01
X-HE-Tag: 1797497647-975749
X-HE-Meta: U2FsdGVkX1/e1Zn+An6/KqKXqzhIM9Q9ZwtXjrnaxO2YktIQ3M/LyXit/mNwAUXeiDmaKWi487AR9TG3gvLeCPpAj60KbGzvxNm5Ac03le9gCZqJo1VNEpS2U85O0bA+T7B7mktVPnLmiDrtXioZM0B7ETpflPTU0CuGnaoN5bMKLQotiuaO/0g5QYGX2sDD6XyDUdLh9MsUxQbPsmsnyXULmYlLETteXHBCjOyp8l8gZsWQDWRfW/L8mqe23fZgyHJctqNERRMC9qHfGLijJ9DFz0UelUE8WvD5VFokS8xCHkXKYmowbNyexi5K/kXfvBQmzf8AAiLXigjZJImjZls2zay1R+RoiNUftIeLVo+Ud5DO0r4MIzZ6veR+oB8WZPzQBzKUZIdkXlVWC5O2FvBvhJ51HZ5liHQnwrnYLJ7a2NuO9ZVbnS/qqX/Hkjp/gJB6XDmabAEwA4uNk639Z7kaHQ2/oLL4Oh72gGvzitokk9v4HSYQrxZp8/oXWeCBDDf6bgBeaPBE0kd3yViBP5BPYqzN+ZRAYumvom3hlkDtmoBQyttZP4SxLRyy7C8cwbqcx34irxrNpnAUdCWdjevJA/YRjuPsgOVQ0mSge2yiscAaFHP/foSaIv1ydsJLJQRtwzyI29yHicQWKBYTvoUtJOhKhuHH7YHDlporDkRSYOzZ2WHxP16xw0Ht/7Jvmv76lpcBih2XyIjfruGYInOxwebeocTDO+dROnBwLFAt7Lrxf1uW5Kqk2NnJbHaE20UStIl5ntPpz7dzBXwTEd7UZZ1wQa/Diz0mTDVqoqtWfAV2/Z//HQsgUFl0CQZ8wZyc7JgFxzGM0PRW/NzCiMWUREF84KriKWyxfsMhQ/HnGlpSBv3Q0IGVDX91QZVaxY5KhYhP3K2nPWCjWGu9qO3S9VIiDgrAVVoEBw/hJCNEHHnHkfZNOzSGaNWgMXGzg0v1wejtqKTzVNagQkG
 IjkqT39T
 mksIIjb9drankpA8azCGNP1u26RQdguls1uIzr0EuP12NKApZNW/tkALNarbvRANPDyLkM5u2qURLBBtx678JbszdiQtQKz+kZe2ClCWwzRYyoH3OHWTtGXUpDbZVpmLkFv7G+6u+c0cPIexCm0qFBOXAbIALUEwdsld19bZ6ohNw+34q0pm5ZbQudpYjcoW85Ijc7iNsbifuezsnx3t7NzwKtbrm0im7p10A3Ts0NNb3B+G6cj8mX6B1ZbMQEdl7yLTO6o9O1Ido/7MqzGlEVzFp0I3GIZ5qkQ2qYectghtuKz/Ag1ZSF94yXaGwDUslXjqidtWPVF73qQbasCZ6gIg9T5O7cuMZ6wwZOe7F/ieEEJuH7KUm1aL1xIg3eSstYHMqd3j0hALn+SodTp3Kg1Kv5JLNR/SYsQN8ExEnN551jWAFWBCbJJXvuEf++Jo8Rc0FXfvnYMn81jA0SyduokiQvgyyQ59h6Wv8nPdGBf7GKGIWCHlJ86ct9FcRmw5wAmco2HwfzHXUo7twqVk4ycXZ7rLonSvjAmtjsSZtDyoVCC+DKufZgJJaDh2g/o0Qo4Q2SoWyvfuEiXMVCCbwWhFYY8m65fIcGh5M
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:50:13PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The size of a SysV shared memory segment is fixed at shmget(), and
> do_shmat() relies on that by mapping i_size bytes of the backing file.
> 
> However, with SHM_HUGETLB, the hugetlbfs file can be grown through an
> fd obtained from /proc/<pid>/map_files with ftruncate() or fallocate().
> Also, remap_file_pages() with a pgoff beyond the segment can grow it,
> because hugetlbfs_file_mmap() grows the file to the end of a writable
> mapping:
> 
>     shmget(key, 4M, SHM_HUGETLB)            i_size = 4M
>     addr = shmat(id, NULL, 0)
>     remap_file_pages(addr, 2M, 0, 6M >> PAGE_SHIFT, 0)
>                                             i_size = 8M
>     shmat(id, NULL, 0)                      maps 8M
> 
> Later calls to shmat() will map the bigger size.
> 
> Using /proc/<pid>/map_files requires CAP_CHECKPOINT_RESTORE, but
> remap_file_pages() does not require any privileges, so we focus on the
> latter.
> 
> Let's fix it by setting F_SEAL_GROW on the inode when creating it for a
> segment. remap_file_pages() beyond the segment still succeeds, like for
> shmem segments, but accessing pages there now correctly results in
> SIGBUS.
> 
> This has low urgency, and likely nobody ever ran into this in practice.
> Let's not CC stable.
> 
> Fixes: c8d78c1823f4 ("mm: replace remap_file_pages() syscall with emulation")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description ]
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs

