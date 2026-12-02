Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 915D1606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 05:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bP6UTyuX
Received: by kanga.kvack.org (Postfix)
	id 88C276B0622; Wed,  2 Dec 2026 00:19:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83C666B0624; Wed,  2 Dec 2026 00:19:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 72B6B6B0625; Wed,  2 Dec 2026 00:19:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 49E186B0622
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:19:07 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3D2FE1601C5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:19:04 +0000 (UTC)
X-FDA: 85497889008.15.A3CDB26
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf27.hostedemail.com (Postfix) with ESMTP id 1E06840004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:19:01 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bP6UTyuX;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf27.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796188742;
	b=3L4lwPzmTKVYzlbN3egNKiBTimMr/aJ3a1E0puoguheP90sstLTeBoY2dMWZRqej6GI45j
	ATU57FL+X4BBHSYAw53iWjqNXQ7xUpJb6WRUDAKJxlIGpcHYEFQjjkd7CLGYQ9VckHP/Sr
	6ToCmwtLF23/QEst4/3JgcBr4POnDe8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796188742;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NJQmqdHuUdDhDr0frRGhOW1roy4JICMoYUMvJ3jtmB0=;
	b=gwb3h51dtoZ2OL1GLcs9f0lyBA+wcaGaBvAG/F3IGPI4IZxbGK6esB+uNdN6tca0PMDkOr
	wOSyxRzNovPk5dkG5VBm0LONldpmyIsC8qpOhfaEtOWbglOZ8gTaC9Yvu5AGdafddNkKOv
	s0o/S2XvNNbJJdDtZ0TVq1TEy+qQCws=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bP6UTyuX;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf27.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2FF6D1570;
	Tue,  1 Dec 2026 21:18:58 -0800 (PST)
Received: from [10.164.148.53] (MacBook-Pro-3.blr.arm.com [10.164.148.53])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F01723F632;
	Tue,  1 Dec 2026 21:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796188741; bh=ZnnpoR5Ggt1GFRvs2Q6LMkFAidHEex8WkhFDMrHDdGw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=bP6UTyuX3DRJ7rsWzmqM5gN7jbsZlfuDYtIO6+v9yVBB3S8CUHufs2WrVYAGFC+6k
	 1kAOug1ZYhCOc4iTEwNkE4iYLz1j0+8MuFobG5f6QDg+bpeL8UgleECL4Zf+2K40Of
	 Lgs+lQEfk1aGP/Px/MvY4ZWkpD33WEipDZ4vU2L4=
Message-ID: <adf6227a-cd3b-4e08-9aab-a321b4de215b@arm.com>
Date: Wed, 2 Dec 2026 10:48:34 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>,
 Song Liu <song@kernel.org>, David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 1dhg879bo77h8nhoz51rp1ou8bcm38g1
X-Rspamd-Queue-Id: 1E06840004
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796188741-458788
X-HE-Meta: U2FsdGVkX19C5inA/d/bciuGGuEUObm6TlHPcomomb4h62F85tZ9A2ahBxleiTrR1VBauq1VRXVgXbbksmEbCu9cZ9oeJrwEvhpc+yMRYbP8sZ9nkVsUPZAroM9P7ne21LHBGt3w6O6dgjPZCI5Lw+fWyuiL+CEz9YrU4oti6AewEyYx+ZMkxwqHcVA+hZQSwnZvYjnEZDXzMGGW3VvSuZZvAZWWlSsvJ8vda2Vl4m+hBgj9zIuGxgp/FigvIbD0P6XzRMk76cQdFfCYbfnFjj3nEGiyfvOx9CeVs8Q7xAI02KsGBwXj427uzoRntVhJ8/NMLtUyUCYIObtuaHShdXJHZenkWurfgWb7LeU+KaGg/XmhGT756cfYOSNQdmmTaEEXnEqZYQuyEC48nPsY0aI0eAPayJxFd9RN9gXs2m4/v62T34kD1AbcWNbNbDcI67H79HipajEjH5AQjy0uW/DN4IWZMgbXI1q6uaGZhFYjfLsnOoZWv1wy++0hPkiGkvtTXkbgEtke3pkghKPRwzuXaVvwqpXQWDYdIaRl/BISsl5W91yYAEChIs2Wd708lRYXxVA35iAjUTYPbhZN1jmH6a0YpHHd/VWeyG8TTkf2K8gEKqDJ7LDs1TWiG1+qk3G+4L8BX5HaRkTOthAXoMva5Nkol70qi+LltA5E648BkbAFBFS2snm6gLj4CwWq1J5kN9V+wmtFYKaUnCEgiJFTEBAPNKS7d2wgbu/pl1KwDhDuYi4nzt014m6hw65Cdyc4qOx/QdAskqfcuf98UyUOFhcBn7zRx5abtB4yTNltv9vSNR4lf0gHXaLPxW0qE9quq5goj0zX5OKF07dUkiCEaAO+rs029LaR795QTDVJCZW4UCzyVXOlv6hMw1Z/I8cwtQq+dQJj0u/nE0SaejJDT9iv+V0vBIPToXCXpEBgbWjX14diac/q2/CTns/CMzxo+3Uw5buYXqk5VHd
 J9/8Fi1F
 QdECxT1iQs8dQj/Vh5MGr5xb+qFGDRtCPL5tKtbOT98A7tENPvURqieHzRjLR/h8QlWAqaXCwJK89D7drYHLMfULN4kPoGCM98x5zyvLHHQQ+filLnp1MPI8ApHZUwXLedcjBrDfYE6XIj5tf/2TCBRFQHCszlj/l3o0WQ4dqHn+/jdaQkaNqnsEuKs1xgm4AVoe3usKMlah+CL1F3HHBUaB3V8pB2GyGkyTehazUkiaUJdcFLRIoYH2/l6S/kGgjPPoyjAiF8rbKZz6hpHBD7Xn7dYUIsYahTvDGE4/qt/efaxkcXqLJqajmlatQleHn4ZB6MqNCLTrExwMEZ40J18uhXggZ8h+66GUsP5r3HRhFeFaa7/Ckb12ATfX4Yp9bzgGHptKhAdTmWGody0pGdQ4/DeWdOfIX3ubqfv6tAfg8oICuGxy2uv4aAcUTt0suUFvC1UtY8WnUf5oxM5bQmcZIfn6VyrxPJ5SfxQ8BKfuUgxVhM2Rh8tYHQ6Y7Kmzg+QLTRiNePXL+GZsKvmIEYrbovzknubFhqRUt+6NoJfJtfT1YTx/OSWXQLudX7NDc+a///mxAMw630i8NjU0q7uAPvPHmST1vpWL4pu8T08YSY3SVHocGNHIkfQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 29/11/26 3:36 pm, David Hildenbrand (Arm) wrote:
> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
> through find_pmd_or_thp_or_none() before verifying that the VMA is still
> as expected.
> 
> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
> a pointer to a PMD table.
> 
> Consequently, we can end up interpreting the memory mapped by a PUD leaf
> as a PMD table.
> 
> Let's fix it by performing the thp_vma_allowable_order() check before
> the page table walk.
> 
> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
> by rejecting any pgd/p4d/pud leaves.
> 
> This has high urgency, as unprivileged users can trigger it, although
> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
> in most setups.
> 
> Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed pte-mapped THPs by pmds")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

So for retract_page_tables(), when we use the struct address_space to traverse
the VMAs, we cannot get a hugetlb or DAX VMA.

But for the case described here, vma_lookup() can perhaps get a completely new
VMA.

Reviewed-by: Dev Jain <dev.jain@arm.com>


>  mm/khugepaged.c | 10 +++++-----
>  mm/rmap.c       |  6 +++---
>  2 files changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index 93d4a6f159e81..b133c378dac72 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c
> @@ -1894,11 +1894,6 @@ static enum scan_result try_collapse_pte_mapped_thp(struct mm_struct *mm, unsign
>  	    !range_in_vma(vma, haddr, haddr + HPAGE_PMD_SIZE))
>  		return SCAN_VMA_CHECK;
>  
> -	/* Fast check before locking page if already PMD-mapped */
> -	result = find_pmd_or_thp_or_none(mm, haddr, &pmd);
> -	if (result == SCAN_PMD_MAPPED)
> -		return result;
> -
>  	/*
>  	 * If we are here, we've succeeded in replacing all the native pages
>  	 * in the page cache with a single hugepage. If a mm were to fault-in
> @@ -1909,6 +1904,11 @@ static enum scan_result try_collapse_pte_mapped_thp(struct mm_struct *mm, unsign
>  	if (!thp_vma_allowable_order(vma, vma->vm_flags, TVA_FORCED_COLLAPSE, PMD_ORDER))
>  		return SCAN_VMA_CHECK;
>  
> +	/* Quick check if already PMD-mapped before locking the folio. */
> +	result = find_pmd_or_thp_or_none(mm, haddr, &pmd);
> +	if (result == SCAN_PMD_MAPPED)
> +		return result;
> +
>  	/*
>  	 * Keep pmd pgtable while the uffd bit is in use; see comment in
>  	 * retract_page_tables().
> diff --git a/mm/rmap.c b/mm/rmap.c
> index 81a97b94ca4b9..e7e2a0df1780b 100644
> --- a/mm/rmap.c
> +++ b/mm/rmap.c
> @@ -883,15 +883,15 @@ pmd_t *mm_find_pmd(struct mm_struct *mm, unsigned long address)
>  	pmd_t *pmd = NULL;
>  
>  	pgd = pgd_offset(mm, address);
> -	if (!pgd_present(*pgd))
> +	if (!pgd_present(*pgd) || pgd_leaf(*pgd))
>  		goto out;
>  
>  	p4d = p4d_offset(pgd, address);
> -	if (!p4d_present(*p4d))
> +	if (!p4d_present(*p4d) || p4d_leaf(*p4d))
>  		goto out;
>  
>  	pud = pud_offset(p4d, address);
> -	if (!pud_present(*pud))
> +	if (!pud_present(*pud) || pud_leaf(*pud))
>  		goto out;
>  
>  	pmd = pmd_offset(pud, address);
> 


