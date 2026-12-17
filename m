Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27B7C606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=I08PE3ch
Received: by kanga.kvack.org (Postfix)
	id C84C56B00EF; Thu, 17 Dec 2026 00:31:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C35A26B05B4; Thu, 17 Dec 2026 00:31:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFD336B05B5; Thu, 17 Dec 2026 00:31:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3E0156B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:31:25 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C841AA7509
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:31:24 +0000 (UTC)
X-FDA: 85552352088.07.83558BE
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf17.hostedemail.com (Postfix) with ESMTP id 4E1B84000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:31:21 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=I08PE3ch;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf17.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797485483;
	b=DIg8kktnKRC9KkcBcwccawRug+nXcsTkliO73UCrauXTBcF/bDx8UTwWyhib+MCnEePRaP
	gjoFErfPmW0I5nAW/bpdnIBovZVX1uQzttsLaBDv6+ZC8cN907HYMyxhIk1oePtGz7if/R
	5NMZHXMikok2DVBfDy8aUmWpogEMQtc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797485483;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FEDR6k+ae8rGiwfLuXTDXlgsoYnXbni2/7rZeTAUw5Y=;
	b=SKmmZZzY8vaqFZYkoy0/yMiLVzW63BHNjwiQgzlhq9+i+xA3Hm2BVYIPwMs59YSAFRRKFh
	TQGixsgiRxV9Arrk8MljPmmbyHp5koqlLQwc+uhrXLRLvp87YyMO+ZybWTLDidx9VnBUla
	hlS8cvYrriB/iXlBN+skRK6ap4KpX/M=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=I08PE3ch;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf17.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6E4021476;
	Wed, 16 Dec 2026 21:31:17 -0800 (PST)
Received: from [10.164.148.74] (MacBook-Pro-3.blr.arm.com [10.164.148.74])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C174E3F86F;
	Wed, 16 Dec 2026 21:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797485480; bh=fa6WhJQnxuDvPxyKLytCbQqUqYC4Bm6OiYPsIbqBbZo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=I08PE3chgmSht5oMMmSNkQOslK8h2+dL+5me6LWXPmwahGDF6gazlyysl87+Sno4d
	 Y68fc0WhKJHTbx4Jnv0I+CXLDDnbrIOAJ6gPgQjPYVa/cop1Iau4hQTk+o41l4tkKv
	 ZM6qXjBtvVs3uTfs0eBh3suX7K5+NrKeLUVejBPY=
Message-ID: <b6e66229-d6f5-42cc-a00c-edcde66a4248@arm.com>
Date: Thu, 17 Dec 2026 11:01:00 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 14/28] mm/khugepaged: don't collapse anonymous memory in a
 reaped mm
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: f55oyaci3n9qxqx494u1zouuhiurn876
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 4E1B84000A
X-HE-Tag: 1797485481-852748
X-HE-Meta: U2FsdGVkX1/3lK6StLyHtRCJMPC6NFvpdy4g8qdt8A1KQhZQcb0iHMT5W7lCbrtozgCo46LfqYmmrbRFkU5C0MJMOaK8Jlqj5S5xiOkHqt0BY/2iZgeKs2vXk+WKvOsyOR8yh37WhhbdEL6oooFvyjFnWHVpfJVtKH3TxobAxNAwvb7JJx48YSHVXby4ieSxKSfRTIajAXsKU65C/6pFX3xkPiqU/exHXTQnx0vA4BJhk0WaozwnH4pDtP4BjJNwuuvOoZkRCLuf7R6fQzWgEoZLJ0RR82A6Lta6mzfpDY+kBqU4OMI5e2VbVHEBewfQIOa5DAY1SztjbmVLo32Swr7WvnBDBfi4U93FvgaITxBiq523mpyC5hD4A64TSITJ2j+YQhk2ks4P2uK+2jGGECUlCMXfpm2ej1msZbdYbqqOjuQBVeLb76Tdwic8kmmapfFgOaHgOLfkkS+uTtQUqcgDJlF706ECsdWYeO2KSm+92/5TclxiGKnxfNphghZ2L7sFpgEP2QPwrqHoqpdi7rs3QvzKe8Td2XYiUzIJB/kfMs7J+qQg47jPY5Qrlx8wQC/91wPGeOapqe0MiusxEkl/BgrGIGMBvCxfdtBEYzJrvu7FCkuKa9d5SThBAP2hZn5p5WilEMyFR3gYS9P/AIg6lvX2HkElH6WoPZc/cJBjzGpRKijIPU+eONHCLuIqmLhvmqkKvQR598MSBML9d2Uq6E/3Mwf3qwUZMZZ1lLLHnf6FatO+aAGZdT0VMndSj1barIKZlG2BVvi1Z0omSGfFirbairHqb+rWe957rzBaSm/yeWAhao9W6klNdnUp5yA1ofQYUcjwYZr9CX5aJLpJ2yToBQdJqRMLt8Bvv5g6HUhBVDlUBbdQgUJLOoaA1pa6RXY74kUB2/YseX3zY9/dnQggMvPWNQulDUEMrMFbx8vJq1vZzDdyorv8w2erB96it2+5+lH+h4LxFzU
 NUhG6W2a
 EfxtkBtZwQUEqbG1Hcy3A2EQo0eLJcU4C0HIbjsIVRvA3O/TZaN8M0hPaHBTsz3vNgtiXa2aqvKJgWqi881P93jCamuAzuxAoxKN6oaaqxpNkQv+j8WkhBq+7GuqdggG3DQ4PSyGJMEFm/rj44m1SN9LRDzhrQZEE2Ye/vdltQ4yqXRNa1LsczU2t785kzccx2R7nRFYSF1YbtgHyJs23j9d0yOX+y4S3Iqve8xTpCWMFLhyj2FMaoybmebcB7vdQr5DuEFfcU/HXMF7OLCh0PM0Du4MP/t+wfJvrpKdQoaHSCsv7TSsO03NQ/G6yvPb4n0yQrmqBvDnCCq4CGvs9tjsVsioE5tsmGKC8FoaHUcGWXVbC5mUTcQnQmCmcT660b0Gl+VYZs+Pxgs/2+jmJI/UVTHF8aMQQWRvAuZDvZnqMIpYHnogMsdvq3OeJbojKCwYAaf484eEGgx5unTzL9rKyzYlI7z2O+bkcuQbE2LjsajaOyisIChOpseYT8fFMbSXrUjvkNtXFwgRK7zOSSaZpApqJwMzrglXN95xSNFp0zVqYhjA/1V5vEq6w/k0s/HjfHeMHd/8q5XISAs2/OA02fubSRNdGcgj7Isb33Hxxm7t45UZS7UPEiw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 17/12/26 1:33 am, David Hildenbrand (Arm) wrote:
> We recently taught various places to check for unstable address spaces
> before populating empty page table entries in CoW mappings.
> 
> However, collapse_huge_page() doesn't check MMF_UNSTABLE yet.
> MADV_COLLAPSE can currently collapse in a completely empty PTE table,
> effectively placing a zeroed THP. Consequently, anybody still accessing the
> MM reads zeroes instead of failing.
> 
> Let's fix it by checking vma_may_populate_pgtable() in
> hugepage_vma_revalidate().
> 
> Note that checking under the mmap lock in write mode is sufficient.
> Collapsing file mappings already checks under the PMD table lock in
> do_set_pmd().
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: 62b98015d988 ("mm: enable khugepaged anonymous collapse on non-writable regions")

So before this, an empty pgtable got writable = false and the region
got skipped. After this, you could collapse an empty pgtable, which
became empty due to reaper zap, and read in zeroes.

Reviewed-by: Dev Jain <dev.jain@arm.com>


> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/khugepaged.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index 1c9fb79abd627..3a43063077ad5 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c
> @@ -26,6 +26,7 @@
>  #include <linux/pgalloc.h>
>  #include <linux/backing-dev.h>
>  #include <linux/cleanup.h>
> +#include <linux/oom.h>
>  
>  #include <asm/tlb.h>
>  #include "collapse.h"
> @@ -1053,6 +1054,8 @@ static enum scan_result hugepage_vma_revalidate(struct mm_struct *mm, unsigned l
>  	*vmap = vma = find_vma(mm, address);
>  	if (!vma)
>  		return SCAN_VMA_NULL;
> +	if (!vma_may_populate_pgtable(vma))
> +		return SCAN_ANY_PROCESS;
>  
>  	/*
>  	 * We cannot collapse VMA regions that do not span the full PMD. This is
> 


