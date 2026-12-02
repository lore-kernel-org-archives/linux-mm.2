Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA446606A32A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VfspAXQW
Received: by kanga.kvack.org (Postfix)
	id D748A6B0633; Wed,  2 Dec 2026 04:42:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D25356B0652; Wed,  2 Dec 2026 04:42:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C13D56B0653; Wed,  2 Dec 2026 04:42:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9286B6B0633
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:42:35 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 244AB8022F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:42:35 +0000 (UTC)
X-FDA: 85498553070.30.3019EAF
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7218F120003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:42:31 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=VfspAXQW;
	spf=pass (imf29.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796204553;
	b=G4JHvIIWFSiLJR2zXqMgyZWkP9uJ6MronLq3W2o3tiIpeH4EPN1tNGimKAQ7/6xgwN4E86
	Mdo22h8ksTEQwFk4eiIN2ilAu2Iv970T0/lbTNXwzuggPjpf8mglQ0BR2OG/Uk4oVANq69
	9T2HKwdiG/jmvx33hOuzyoXth7pOwZw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796204553;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6x1YPe8o5YcqKC9fFHwZdJR0V2GcLuVx+7FtSHovUnM=;
	b=ISp+0TC02XwkYuDX8mImYA6rXC24r4WqYzdVkNKow79zRkI6ffbvVIzVPGLMrn/q64HhFt
	Dxcv6ovCtXMNyehaGOWg7BJV7wXfwP64Y3KnAXf/p9QTqnv5vd93rXUppPlmVFgJfT1wFL
	anLU9thCwhT667oTXj0KG8GtqxnBQq0=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=VfspAXQW;
	spf=pass (imf29.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796204547; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=6x1YPe8o5YcqKC9fFHwZdJR0V2GcLuVx+7FtSHovUnM=;
	b=VfspAXQWdyzmfFzspu+4SyScUPKRYFMHsVzh4lwqTggNKl23spQ+pHMLHYNR1z3sHMUcW3eEyisRMPvg5yZKi6KYrBMK/wZJoRkwUtHP+PmFNelxnNh2/HCRrUM/CAw90JIGAuLNMS3qGmIpGS6bzpjkwM7viV/eYJkfVW3R11E=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R311e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=81;SR=0;TI=SMTPD_---0XG9R0E._1796204540;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG9R0E._1796204540 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 17:42:24 +0800
Message-ID: <c627f633-f922-4b8c-ad90-78e0fcb825fb@linux.alibaba.com>
Date: Wed, 2 Dec 2026 17:42:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/32] mm/khugepaged: check PMD support with the folios
 locked
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 7218F120003
X-Rspam-User:
X-Stat-Signature: oq5oc77kp8iqd5qcjicinqkzuw4r1xs6
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796204551-565815
X-HE-Meta: U2FsdGVkX183R24b4gZaIdDUvDP2cIOEu3CCWRH5MkAbd2OkzjYLI3R7BOIcZrI5HWd3GfR8DpxUSdljG/QdHf4P5a0qimgHjtf4W3a9f7NH1dEeA2Td8QfSOYgkOm12J/9WlMtrFZ2FTD/4DSsHms9wmkZe9vyz5t4HC2nxPC6RLrqH0JnyZsBsgg1XKywSOHFGDhnhz/ilftA4nz1bkCRWoUWJT+DqGOln4jzE0EOPc7tDvJBLqO4WkGCndfePvfCg9o14WLtk8y1fuW9CNPnDLYsq06DdL8WvSpzL0FvHdsyUNvFXYJraXKFjz5OFsGgCL5VKpTNRs6DV7A9SOac4gNb4Auxk3vaVxmUl725Ur5Klkn7Ypf0t3iWEKWRANfDLPOazNMK+PGS0+IpTZ/StIYIkL/xVOPc9ycGEDDwKekQjPA/m7vAgofvdp4ONGUBmMn+ru3cUzDqiWm36MwIr9MCbHwI/ual4CYINkjICOKY7MX5zhmLotwulTTqo2qqRk8SpaugjhVbJoAAC65KtMIY0yQULkacB8XBDEl6sDyg9f1xpojHOZqpzb7n83uxPtHgi7ORLG8TqzK98LUOabo+iaCxfnD93EH9SjZ1h8jLkhupu6wV0n4aVduJKU8rQh7y2Gxq0DFjEin6BZLuUKoVVxy6JLH9HjUCJdEVdFzRoRcOahEL/+Dk3x2SaKh9JoON/Y3JyGHy0ofZgmUIc/Gme3LiKT4yHuw80tmXAcNW4Xhjxwb0LYx2zAL1bcXkZfY0k7+z8fJlUj18/vFYgALfy0dv6oKgKOCn5TFyTmTWzwWYCDUrx3dWbkj0nWs2UE5oqOZdkFD88UxWA0+Fan9PBORZZHAD7f0wwVCi70dKWWLuMA+FfXuFcDvx1YzzT7bUX+jXvB/TXFhpWl5dcTBuhyNbarh2RYzmpqY5rZPMG9HnMrQymaA2+qaqsGARDOKhdipBESctZsIi
 bewnfmtg
 mk5bzHztgzyGOoGHBS075XfhjKJh+6mSe571VJyPbAJhPqx20y8Ev+XRO/XqDu0rHIp0JT2Z8ySalJ+Nx3UHWg+/jVZhuBLuelUB+W1RpoaIUw+tiEMBFXeatpRnlSdqnLUTTQqwhbK8Fd8MN2kv39LeXGUO2JKKVbSC6mCaunhCG38EE/jK4tpT4Bs6nXtHZtfD/5o20807Jo7csZvL9EZb4XNMPMEF5RSf4Vbew3w7EjWkA8fT2EW9WIzJV6soXJvPZFP62c1/ZXWooJoW04zG0UqODbez+vBdcIePR8Tpn0lsxYitINDKxT1QBlaxkFLwW721GiXGLoipAMsAEBsYLFfdvxJs5W9eAJf7ESr/tcDPIl8KkBiAnKwyHeEh+zGageOofNLrkfwYq3yD4zGT2CmQiANhWSyO6PYy3HJ52FPDwTM6mv2q15WyTRGyCK00PYeGokyVpp3mU5IJksdX1MHrSKTg29V0nemB7ldMYihL76CT78MobulGYAaoqMFgiiVB8h1SABkxqHda5Vj777JXoBrVcYsfCvEruvKDNLSY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> A collapse that races with chattr +j on an ext4 file can store a PMD
> folio in a mapping whose maximum folio order no longer allows it, as
> the maximum folio order can change once the page cache is empty.
> 
> ext4_change_inode_journal_flag() empties the page cache and then lowers
> the maximum folio order under the invalidate_lock. But collapsing only
> checks early, in file_thp_enabled() under the mmap_lock, and
> collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
> triggers:
> 
>      madvise_collapse()                ext4_change_inode_journal_flag()
>      ==================                ================================
>      mmap_read_lock()
>      file_thp_enabled()
>      mmap_read_unlock()
>                                        filemap_invalidate_lock()
>                                        truncate_pagecache()
>                                        ext4_set_inode_mapping_order()
>                                        filemap_invalidate_unlock()
>      collapse_file()
>        page_cache_sync_readahead()
>        xas_store(new_folio)
> 
> Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
> out of journal credits, resulting in SIGBUS and an ext4 file system error.
> 
> Let's fix it by checking again once we have the page cache folios locked,
> stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
> the race now fails with -EINVAL, like one that starts after the chattr.
> 
> This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.
> 
> Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>   mm/khugepaged.c | 26 ++++++++++++++++----------
>   1 file changed, 16 insertions(+), 10 deletions(-)
> 
> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index c25f732f2bf84..091e4136ba037 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c
> @@ -2300,13 +2300,6 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
>   	bool readahead_done = false;
>   	bool any_non_shmem_dirty = false;
>   
> -	/*
> -	 * MADV_COLLAPSE ignores shmem huge config, so do not check shmem
> -	 *
> -	 * TODO: once shmem always calls mapping_set_large_folios() on its
> -	 * mapping, the shmem check can be removed.
> -	 */
> -	VM_WARN_ON_ONCE(!is_shmem && !mapping_pmd_folio_support(mapping));
>   	VM_WARN_ON_ONCE(start & (HPAGE_PMD_NR - 1));
>   
>   	result = alloc_charge_folio(&new_folio, mm, cc, HPAGE_PMD_ORDER);
> @@ -2542,9 +2535,22 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
>   	 */
>   	try_to_unmap_flush();
>   
> -	if (result == SCAN_SUCCEED && nr_none &&
> -	    !shmem_charge(mapping->host, nr_none))
> -		result = SCAN_FAIL;
> +	if (result == SCAN_SUCCEED) {
> +		/*
> +		 * A filesystem can lower the maximum folio order only once the
> +		 * page cache is empty. Recheck now that all old folios are
> +		 * locked and still in the page cache.
> +		 *
> +		 * MADV_COLLAPSE ignores shmem huge config, so do not check shmem.
> +		 *
> +		 * TODO: once shmem always calls mapping_set_large_folios() on its
> +		 * mapping, the shmem check can be removed.
> +		 */
> +		if (!is_shmem && !mapping_pmd_folio_support(mapping))
> +			result = SCAN_FAIL;

I sent a patch[1] earlier to clean up the shmem comments. While you are 
touching this part, could you remove those obsolete comments and check 
for shmem?

[1] 
https://lore.kernel.org/all/12bac4614aa4b37490e92051d484f4f2cb215076.1789701677.git.baolin.wang@linux.alibaba.com/

