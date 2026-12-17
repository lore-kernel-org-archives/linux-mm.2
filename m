Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A38CC606A6A5
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dws+JVn+
Received: by kanga.kvack.org (Postfix)
	id 785176B00EF; Thu, 17 Dec 2026 03:47:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75CD26B05B6; Thu, 17 Dec 2026 03:47:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6731A6B05B7; Thu, 17 Dec 2026 03:47:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3CF976B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:47:18 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 458F71C2A0F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:47:17 +0000 (UTC)
X-FDA: 85552845714.17.1920459
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 90634180005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:47:15 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dws+JVn+;
	spf=pass (imf06.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797497235;
	b=NoU5iO+37cPez3jgJeStACDPiP59Xg7Mix3T4YKgwzn/2Bm05E7CAvRGGJOn8J+FltbYgv
	jGb67UtqbUm/Uvb5H1y7AtKSjEAzXPKdifS4msFFMSI8BGru069L3G0Wu/Lmmy2tW4TWtC
	pkXEvYueP65sQRa++y7OT1meWyiwHGg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797497235;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/dJT2CHCnug5VEjuuvwWqK00hecgrkzJX3RvHS3B3wI=;
	b=Gxzxfo0SMOU4ichwF57EM1R2uGvDhUM5Ur0JX1N0qrBe6m50rrs++RLIGudCJvygSpBvqM
	CpvuwgfG0TACT3g3R/DiATUpmMscMxdte5R2uOoJqu/xsaXx0p+rd0r4nk3QS0fr9zhV4T
	+mi3zmde7mK/8q0f0SyM9tITswQUy7s=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dws+JVn+;
	spf=pass (imf06.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 66B0843F9F;
	Thu, 17 Dec 2026 08:47:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2268B1F00936;
	Thu, 17 Dec 2026 08:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497234;
	bh=/dJT2CHCnug5VEjuuvwWqK00hecgrkzJX3RvHS3B3wI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dws+JVn++zLpdF4ff1nBLAIGnij+rHzH5nmtgG1MNzmE+UzjR4wlpLPHzS4508Rhy
	 3bb6mgyPV0fw2KtF/jYf7KDdB/MvwMxF9NpqGe13eTNCXMD7KvpS07mi4XcIwf6XHS
	 eJnmEN/6Cxpv3nJrT5bU1yL34IZXy5xCuo9HbH8GwOswT5aypYrrWNpcUax6IkOTdd
	 gKN/iwbvFAslUGgCnbXjKJv2QHUbaN8vsO8yPexLsJpJ0Fi4XFtDOpEpBhzI0SE/5E
	 bmKPl/z2NwCBqoXS6DV167gqga4W0e29tguP4Dwn2ieWC52b4debWthD4U8M0V5udf
	 LIIuWQl3BO0aw==
Date: Thu, 17 Dec 2026 09:46:58 +0100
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
Subject: Re: [PATCH v3 17/33] hugetlbfs: don't overflow the end of the unmap
 range on 32-bit
Message-ID: <ayOhglQnosbZMmuR@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-17-c58829b0625c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-hugetlb_fixes_2-v3-17-c58829b0625c@kernel.org>
X-Stat-Signature: cppud9i1zz168qyrt87akisuc595p1ys
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 90634180005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797497235-834316
X-HE-Meta: U2FsdGVkX19g4Ps5yIxUeDhAnXCnbavXPl67sgFhqPaQiE/zfZqb/d+4UH4YHzsY2zwZqU3leOzwgcxoVyyyEsPlKsc7UoqE/vRVoyJ53XRgP77q/XBvLn0vQYxgNlANdyLH/FtJeaFkW+wJCWJdKRZLGJZhzsNgbW/Iq7qssHOQZ22hrvOfvArFFqelC0gHiks9UCQMV66+d5FqmXLyriyQVCRKSl5m4/tfYOHy/dkypqv0kmrvmrq1vbhKOPPsApgINqp4dhiE3kQHwTtubQ2ApIOoQjVtMBzYMFkfapbzkfdvv3Zjo1gdVaPHVh/3olzF1s7orgOU8PukD4ZTgbo5+FdDBkPoi+NzpnMKQ7XCFk+T7xAq45np+3xMRv6VzFNCQ6j+bITfhSkH+yBUXbkFNxzAXQjzdRyydXafI/mfWOjLjfLQq9uFV4jMbMOMek40Z3v11X85Mw6dw2EfD5ZCmGRJv9X2ZJIhqL83FnIVDGaWaAqggbujyA/wydKtSNXUYB5WVOUE/sFkqVJCCuaEiQwNr6SSAh6NZUAb2AMzeCEMuliNMKKZWG5iPtMmdVdaDpPZjO9vtQGRdi/YfyZPfL+djbRzuuVTuzUhtMFA7wF0CERkKi3rmAwYjYsQY+VCKct6BubRx2mN4QacXC07BZ65aC/FntKo8vTM7RsPA6Www6viekPegasJJvoegL9IR3yn4MslkpZHgv2/BFdHHh8PyjbMY5fzCn3FqZ9mFvx/gwLrXbEbedE8UJdgC7lfHZWCQENzEGlEhek6MR0Jm35rXilbJs22d2rDNYqGyEJZAUeHwy3UD6VXxRDDdlJFiIwj5Mp2mAa47bEgJOZKRMltJILim3ZkuDjLod40atBkc5ifI8UbOrwk7lhp+ykVE6wHfRqxwCtuCbnKLmEkT29Z3x9/6FkItGLovbWbewQZVhPovS3C74zVOcNdQncrHu7BsavdrGcn8Ds
 GKiVxTBw
 BH6ZOM9nM1GlBlzL+d6NZY3RoIqLCGM8wUOY41gDVSUnjlMbBtTygo+0MVE/GpOdnQmsaTBwpAtO2w8ALby6g8yV1exn6tIuVWbBFn4kr6d2HPlvzwT03+yE04el0HGRnZi5wbdUkM3GPeMVmbvKxa0BxnYXeNUSbcRDPvcWSaMbQl5b0juf7J7Zypa8Z5/1Pbt9MZAOCUbKAuxFhdBNzzNa0f+MQa0jL1iBZ4Am5GP1MtL/qKm1xmAPB8crlhnRI08s+1eIoABtZMcTaRn0qME52uX2T8daAuKaUzFJSBK5GRx01zlwA48ggxMd5IFn6KqiABL9APqmq+3dM1sIIf1gKrEiM42FVVKB3a2QcNlIH9m973tV+srCZAkeQQ2Y75ayMSZHXzbyPzuGDZFong6FLhotMeEdZOA2xZStj00LUHbk/p8jNlEx/N3ECn3m/BLgYa5rA+EK304raz6HaHPdmPW+SeR6bUUfhLB5KwC7cyMUtGKzQpVxqQGVuYyRH03DLsLhlXjEj+r5HAmMqCucJKxLD5qUSkBPhUWqjpfZRSShbLge/nS5M/g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:50:09PM +0100, David Hildenbrand (Arm) wrote:
> When truncating a file or punching a hole, hugetlb_vmdelete_list() uses
> vma_offset_end() to translate the end of the range in the file to an
> address in the VMA, limited to the end of the VMA.
> 
> However, the end of the range can lie far beyond the end of the VMA, and
> on 32-bit, calculating the address can overflow before we limit it.
> 
> Consequently, we might unmap only part of the VMA, or nothing at all. For
> example, when punching a hole covering the first 4.5 GiB of a file that
> is mapped by a 1 GiB VMA, we only unmap the first 512 MiB of that VMA.
> hugetlb_unmap_file_folio() later unmaps the page cache folios, but
> anonymous folios in private mappings, and for example poison markers,
> stay in the hole.
> 
> Let's fix it by checking whether the range ends beyond the VMA before
> calculating the address, which also simplifies the code.
> 
> This has low urgency, as it requires 32-bit and punching a hole that
> extends 4 GiB or more past the start of a mapping. No need to CC stable.
> 
> Fixes: 1bfad99ab425 ("hugetlbfs: hugetlb_vmtruncate_list() needs to take a range to delete")
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs

