Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D949A606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDYHsCge
Received: by kanga.kvack.org (Postfix)
	id 1431B6B05B7; Thu, 17 Dec 2026 08:55:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0EE046B05B8; Thu, 17 Dec 2026 08:55:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 002F56B05BB; Thu, 17 Dec 2026 08:55:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CCB1F6B05B7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:55:38 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6CF484020B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:55:38 +0000 (UTC)
X-FDA: 85553622756.25.182BE8B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id A066A14000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:55:36 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JDYHsCge;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797515736;
	b=QWSfvTqsix8qsfYtDGAbFsM2kiv69BA/o/Zq6dyRena7dVb1n96i/1F6e4RteRoiXoBGM8
	IAbq7Ds9CggjWwgAVqGnPtuk+s/AaQiwyuYjIbFeHsxA4W6vKXakOISaRGlWggwjMytw3s
	LJjN17/vg5JXYRhOYMbB1A3LHp5ygH8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797515736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2IGLOODRMNvg9ZMNUKK6IQ1OesfNrjd+MmHMGOlQrcY=;
	b=gDibyR8Tqb9w5jQVjIW+3KQDWmiQWzkB2zzag7MbgggEyNmoz8KNTbFIXtD/lvTiJsakxI
	pkU7Le8sW54jkfXTZ0htJzF2NH4tGt0DAXpPZsV2IBPY6bmhQVEM5ZYA7qr6tefwOJaXwB
	vjpK0Xd3ULejKZ8EIguX555y2rPFI1w=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JDYHsCge;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BDB0B43C29;
	Thu, 17 Dec 2026 13:55:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449DA1F00936;
	Thu, 17 Dec 2026 13:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515735;
	bh=2IGLOODRMNvg9ZMNUKK6IQ1OesfNrjd+MmHMGOlQrcY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JDYHsCgercmTEf1dyFga0UbiJsME6EzMI/uSOac6h7BY61qJd7WpayR4N41KnztdT
	 l6e07DwtAnx4BJDG/dwEBbKKswkEWyjhNVGbmtf460cFN7AFTxjw6dl+M/zKDrnhZG
	 THS4RIFMmxf1I/ZYyJEghrGV6A67vKFKPN4flVmIxGMlBXxM3izumptz/4CmIUCPlj
	 s0Ub9RqVvPWqDca7/X7vSfb9RXTnaG1RORX2l4B8sCG4D1dKpTDNjMA7dSv1E1B8sa
	 axlV3yAEuHx5wB2HbVyemckvaTW5Marb9lLQ9PHKUYZZSPJFPsHicgnfeouW4ABw3Z
	 wlVdAB2/b2KXA==
Date: Thu, 17 Dec 2026 15:55:29 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Suseendran Bhaskaran <suseendranb@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Mukesh Pilaniya <mpilaniy@redhat.com>, kexec@lists.infradead.org,
	kernel-team@meta.com
Subject: Re: [PATCH] memblock: keep KHO preserved memory out of free range
 walks
Message-ID: <ayPp0TtJqktNFyEa@kernel.org>
References: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 3yar6js9yu9rgsixdw9ou84g64kiu7db
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A066A14000F
X-HE-Tag: 1797515736-806285
X-HE-Meta: U2FsdGVkX1+B7SIdhVQFb11I+ZWqT8Sn+rr7sX42WMVoqNAXRxbtugN8r9w9mpVDGVVhhMgSBFhRT0Wb2kMK2U/THnZ1nZZONp7xc2Xa/Tvom4bPHhC7L17uqp8cFuTE9SUOOSIqVp4ICFfrnA8ZH+nfWsZJXm1ntYp2wXpLGFOgQi9bFzdWy1+uGg7cTHMOCw8yyo/1o/F6BW43bh7gfy8SVGrRFu2WHQmyX20UmZDWxYXlXzkvf9y7NVaw9Xfb8cYqxrlFoK70+XdxcLoVm0G5JkJFspt8XQK+jijh+tahVS//acM0X3M8YEqG1oc8G9/3blPK1uxzlChsLix9Mrb4oN0+IBrOXzzH1U2g30bJW9V4wpkElW154kbl2+y3LQzZqDzKT/oleuTh6tVBOjIbWEzgU6wasZMg/BzyyaNyGC/06qXB/0Kh3V+ldxECom92lDayVVaY7CSb44WJY1ochh5y5SYpkOJx8K5fO09IEOqKDbJLZA9ASVWTXL86NNhZw8mPOuA9DOuCZxDR1M6P4Q9gkcddQ5waFJDdndfZJCoW6TiQSld0GqQtbDPFmAjq65KQ2S4czGN33elXu/oX1Q6SIgvPjI7q6lKVJHGh0WBDGNy92lTps5Dhxyhm6r4v7sVDAZc5CU0vyMATQcPRX/eSE/4Y3m/gCSjNFH72tNJdTV9LYSxXWEZsiqp4PbGIaN5wkxVOvne25q1mNNttuMKxY12T7mMNRodzA0v1qGI6aAqB81jWYs4/3gIGOf5j72b7BxsWsb+/CjlPLjoWhA2+OXsmdvopYP8dgznJhct9SzdCmA7B+kYcYdBtN14T8fp4iIPvssU9A/rXSgQUVo1t7bfU78bERY4hZ6ko0ccSC4ex9jPenW/cVavTwtxPvRpUU9oYxprakfT1H/r1z1n+HY0Nlgon9xh8/AZFeY7EsBvcY2U4Ze4VZEqW8KgpclX0hrLhuQcxgr+
 d6qRv045
 jEoF5sOCphFlaVdE5mMKCbxtJ0Dz+EEq+GDxnvXFg1vdb9g9G6sEpIEUp3nhut9Sb+mXUi32IWZHFTN1gESuDXWAjSslbT7tJe+6dD6ImMJSXsD9AQog7uOclmLWhbf+6/qkATzlFG42DP2TOLauogsH6V/q1td8EoT+GDvu+tPUoBM46WcV4lQBBHiwdohiAdZFd4SrJzl4QCQlB5mRwgPzz4LZXdaEdDkZYYjC1AVgdq+3fK3EV6CU3d7xopNBxrpRnKin9+wYNDanaldslXdif6cMn13B/HYe+Jm4fMuSL8vGv0qVHJmVLK3YwfeChVWjpik1yf/LDyo7ENlaH//NQgcV3c8Q73rr20mg3NX3tpmfMFVNK1afw6VZBLt1NCyfg/YVqdzR4MzWPKwD/tA6lXYf0pAq0nWffPxTjjtyLF4hJSzcUor5idO03QuB8KUnuFoX87DKdjhXktsVtu/UL/kiRs+/WoCJb2IChdsKm5lbRPVDelfi25chn4Ehsx9/zjRcC4/5CBDvSyBM6rlfbCg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On Fri, Dec 11, 2026 at 12:18:45AM -0500, Chris Down wrote:
> After a KHO kexec, the memory that the previous kernel preserved isn't
> reserved in memblock until kho_memory_init(). Until then memblock only
> allocates MEMBLOCK_KHO_NOPRSRV memory. for_each_free_mem_range() and co
> are not constrained to that however, so code walking free memory also
> gets this listed.
> 
> This happens for example in cma_declare_contiguous_multi(), which
> Suseendran found [0]. When the hugetlb_cma area doesn't fit in one
> range, the fallback can build it on top of preserved memory, and the
> pages are then handed out as HugeTLB or movable pages. For example with
> a 2G reservation and test_kho's test ranges:
> 
>     hugetlb_cma: reserve 2048 MiB, up to 2048 MiB per node
>     cma: Reserved 2048 MiB in 2 ranges
>     hugetlb_cma: reserved 2048 MiB on node 0
>     [...]
>     WARNING: kernel/liveupdate/kexec_handover.c:529 at kho_restore_page+0x137/0x150, CPU#0: swapper/0/1
>     test_kho: KHO restore failed
> 
> early_memtest() is another such case, and with memtest= it writes its
> patterns over the preserved memory before any of it has been restored.
> 
> Let's try to fix this more systemically than previous patches by having
> both iterators only walk what memblock considers allocatable.
> 
> Note that calc_nr_kernel_pages() is an exception since it needs the
> whole list of ranges, otherwise the hash tables will come out too small.
> 
> With this applied the reservation above correctly fails (because the
> fallback no longer finds 2G free), and test_kho restores its data.

I ranted a lot about related stuff here:

https://lore.kernel.org/linux-mm/ayPnKKOKxFps9886@kernel.org/

so let's have a link for completeness :)

> Link: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com [0]
> Fixes: d59f43b57480 ("memblock: add support for scratch memory")
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
> This is the memblock change that I asked about in [0]. If we go this
> way then "mm/memtest: don't overwrite KHO preserved memory" [1] isn't
> needed any more, since memtest= on a KHO boot then tests the KHO bootmem
> instead of being skipped.
> 
> [0]: https://lore.kernel.org/r/axmdfizO_6qL_Hgy@chrisdown.name
> [1]: https://lore.kernel.org/r/c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name
> 
>  include/linux/memblock.h | 16 ++++++++++++++--
>  mm/memblock.c            |  9 +++++++++
>  mm/mm_init.c             |  4 +++-
>  3 files changed, 26 insertions(+), 3 deletions(-)
> 
> diff --git a/include/linux/memblock.h b/include/linux/memblock.h
> index 40e6e0aa2f8d..d3a5c3779d0f 100644
> --- a/include/linux/memblock.h
> +++ b/include/linux/memblock.h
> @@ -336,10 +336,14 @@ void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
>   *
>   * Walks over free (memory && !reserved) areas of memblock.  Available as
>   * soon as memblock is initialized.
> + *
> + * The walk only covers memory that memblock itself can allocate.
>   */
>  #define for_each_free_mem_range(i, nid, flags, p_start, p_end, p_nid)	\
>  	__for_each_mem_range(i, &memblock.memory, &memblock.reserved,	\
> -			     nid, flags, p_start, p_end, p_nid)
> +			     nid,					\
> +			     (flags) | memblock_free_range_flags(),	\

I don't like this.
I really hope we can hide these details inside memblock.c.

> +			     p_start, p_end, p_nid)

...
  
> diff --git a/mm/mm_init.c b/mm/mm_init.c
> index 0744c433cfd2..0609ec6b46a8 100644
> --- a/mm/mm_init.c
> +++ b/mm/mm_init.c
> @@ -1342,7 +1342,9 @@ static void __init calc_nr_kernel_pages(void)
>  	unsigned long high_zone_low = arch_zone_lowest_possible_pfn[ZONE_HIGHMEM];
>  #endif
>  
> -	for_each_free_mem_range(u, NUMA_NO_NODE, MEMBLOCK_NONE, &start_addr, &end_addr, NULL) {
> +	__for_each_mem_range(u, &memblock.memory, &memblock.reserved,
> +			     NUMA_NO_NODE, MEMBLOCK_NONE, &start_addr,
> +			     &end_addr, NULL) {

As I said in another thread, I'm not sure calc_nr_kernel_pages() should
rely on for_each_free_mem_range() at all.

>  		start_pfn = PFN_UP(start_addr);
>  		end_pfn   = PFN_DOWN(end_addr);
>  
> 
> base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.

