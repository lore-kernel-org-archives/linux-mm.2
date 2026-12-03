Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A4B5606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=neM3/zHh
Received: by kanga.kvack.org (Postfix)
	id 785216B05BA; Wed,  2 Dec 2026 21:30:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 736E26B05BB; Wed,  2 Dec 2026 21:30:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 624926B05BC; Wed,  2 Dec 2026 21:30:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4000D6B05BA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:30:39 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C9E22C05A5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:30:38 +0000 (UTC)
X-FDA: 85501093356.22.2C063FA
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1222080004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:30:33 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="neM3/zHh";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf02.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796265037;
	b=IRioLW6xG8rsPa+/DHe5f6MfuIIwjNvsBwo2YXyQgzvhRbRf0vkDKz8/XmYh1c2mphK1vJ
	BBfdPE9dE/QFZIdKw1Csb2RL34ETvjf/e/+xY8GD0YrevKuQHPY3BnoAfAEwwZkpC6m/UY
	aM0mG1xleHBFnqAOSPHfaYrYS8W6x7I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796265037;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U+tuZq1cxjTzoj/cTqv1qOO/8DxPTybPH6Ag/U3yzbc=;
	b=4Qif/aZkLAuCEh+COeOyOfyJN3xj3qpuf73U/zarZMT239AGa8CA8EjaJRKigsym4WKIAb
	oW5GcncgYfY0glCBTC4zqnK3bwk0RxnTu5U3Je7YXa2JMfQHy7zCAa5nZFPlzp/6DEISV4
	DKA8EjQjecYnfKk/f7puHmSz+IJFWn0=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="neM3/zHh";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf02.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796265030; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=U+tuZq1cxjTzoj/cTqv1qOO/8DxPTybPH6Ag/U3yzbc=;
	b=neM3/zHhuMcNfIldIztSKlPCi3SA8Ta95I0zbsu+FpPtBGwDS3lGju4rlI9oBGNVsnMlnacPjDt8QxY0oKTx++lsYPGn6LI1bxdyNmKSom3P5OIpDwQQc61OjxaVaHJvJ+XB20uf6Wn6kajOstIHZLkvT1GJqna7ehPO2XuGqQs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=34;SR=0;TI=SMTPD_---0XGCLpNU_1796265026;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XGCLpNU_1796265026 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 10:30:29 +0800
Date: Thu, 3 Dec 2026 10:30:26 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Nicolas Pitre <nico@fluxnic.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Jan Kara <jack@suse.cz>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org, linux-mm@kvack.org,
	selinux@vger.kernel.org
Subject: Re: [PATCH 2/2] mm/memory: store the PFN of CoW PFNMAP mappings in
 the anon page offset
Message-ID: <axDUQrXHSCHASqta@U-V2QX163P-2032.local>
References: <20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org>
 <20261128-cow_pfnmap_pgoff-v1-2-ad3733299f24@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-cow_pfnmap_pgoff-v1-2-ad3733299f24@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 1222080004
X-Stat-Signature: juuun3n6xduxsbuw8or55yuygkzxohng
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796265033-994668
X-HE-Meta: U2FsdGVkX19ZKx9GxKwDrH234aEy0knINYSAsh+3ts6SY2yTAWMpceFPb3qrwslBV1y5Q7zg0x/v/NakkCTb3vEUtjPsP5170nnkq3WcU82/Ka5PL94EHX6UY7qA6qxVuDaIPVFUbrQJ0qs5CM65d0+8QFG9UsKMTWGc+usjkoCijp+T/QuOVcE823FLtQ1BYUZevnj2hjpkQvcfAkdiJqYk3AjVg5oDJE3dgVsWUpIn+jfOCFxeYvS2k59ZKzGIYVhpC0OEIy8x315sCkqEg1aWTBZtBoBdOsMHSsFH45rBvaY9pxTWYGY/Vu/V1JX+7AAeUoJi4vYX5abBTCqhsBXih318aurUp0oiYOvCEmE0tTjt2a4jhEk0c7qhsCxvimYjR62Vzjy6IGpZsO+4fAUbEFKo/6n584l2ZqWHbhozLZiTkxLgUYJTfFNlb0QY6nE0R4GMkAVEYbQim+CPkyUhINnS5J8d8kHH6oYYHqkJINoeEgCsz8bqDx+nN1MCjtjl5opeYHkXhZcJVC4G3pJpAzl3h5qPMZXKbBAgje9b3Z/LiLi8kOzakSzWEcf0qnwSwAIxkOwB/My6wI7wXFXu5mnmG2bMQuDB8/GuW/swopYl7Y7iCaoiDVKEPVX+GWN33GwpjUAwftWOw6ecDLehzL9jsgBEoRdvRwuA+zQeqh02ZBHtwf5GJ/tQ+e+ZdB5u0QA1z8FJ9ALHWTjgXlWnVxe8Wri1eoI1+odLDIzN3YETmWuHKvx73dI0sXlGeiXQLux7pPz63Y5e8NQ0Hyb/M36ySmoExjS8a/rKvU6oYHwZKnO2FuHHDPJ1ZJtafJGfzQhZrel2kWNtmmOKaYETxMnAgtWCuEM+/QOGuIwpJn+qV4InqI8hPQAShSLYv+ijykcCQD59y3+hVyjW5PCEgB1YmNVQ5BMMsFx2aVHzJhy8Bx1c+i6/UAij03YSvtr0QeIBeGBxevb00kw
 DvnvkO/i
 EDQd+5IZIjeEtITfal3WFBtFuzKpRdfG5XgRkINGthRUdXY3ThJi2cck2jm/qk653HTNYdFzko5MmQ4WfDnZHmiseN+d1vxdUnnM92kCTXacflMQreEX8XBCfmG02I9nKYotiDUWbncy7BSiwkQbgg0q4lv+0Cq92nmryGme8bI+gqcn7JpKWUSBh/ovjfQsfyEMSXugUTxaxPUngrIbhwRnO7wnAymwSW1+4n5e07NMY8Fn3G0S6J2t76bLF9bBNfnzNEWd9YzIzAwMFjaRrE4GMdE1kbaAnZMXqKcgSxhbbQLRS1ue6701Hid1eIag2QLM6E7yrlkU9B9pkw20Ag8eebc4Pa/r3VArdzMqnxwxXjSAiXjUBxfaxNALyPsiEEBrNbcviJ+XnCpunhX5gF5WgYntJHL3TNqPxSa/I/fuFSMnd5yk77aRUbLBvO+D8LVZ77qZ1m/ySOqt90fI/gtascXxIvmvoj/6qaZTYELAuIr5TXGx10pAFmeG8+YaAqCxRTElo6JnYo/rTJ1ejDG9ixy0A7Ih032ABUrv6OA0UIu9AaerYgn3K/w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 11:15:11PM +0100, David Hildenbrand (Arm) wrote:
> remap_pfn_range() and its mmap_prepare variant overwrite vm_pgoff with the
> first PFN of the range in CoW mappings, such that __vm_normal_page() can
> reliably identify CoW'ed anon folios without arch support for pte_special.
> 
> However, vm_pgoff is also exposed to user space as the file offset,
> through /proc/pid/maps, /proc/pid/smaps, PROCMAP_QUERY, PERF_RECORD_MMAP
> and the NT_FILE note of core dumps, whereas /proc/pid/pagemap only
> reports PFNs to CAP_SYS_ADMIN.
> 
> Consequently, such mappings can leak physical addresses to user space. In
> particular, since commit 8be71e1ba093 ("selinux: mark status and policy
> inodes as immutable, drop status mmap write checks"), a MAP_PRIVATE
> mapping of /sys/fs/selinux/status can leak PFNs that way.
> 
> We don't want to expose the PFNs of mapped pages to user space.
> 
> Now that we have the anon page offset per VMA, let's fix it by storing
> the PFN in there instead. That value is never exported to user space.
> 
> We already handle the anon page offset properly during VMA splits etc.
> Only copy_vma() must be taught to not reset it for unmergeable VMAs,
> which includes any PFNMAP mappings.
> 
> This has medium urgency. Do not CC stable, as backports would be tricky
> either way and not worth it.
> 
> Fixes: 8be71e1ba093 ("selinux: mark status and policy inodes as immutable, drop status mmap write checks")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  fs/cramfs/inode.c               |  7 +-----
>  include/linux/mm.h              | 10 +++++---
>  mm/memory.c                     | 55 ++++++++++++++++++++---------------------
>  mm/vma.c                        |  6 ++---
>  mm/vma.h                        |  3 +--
>  tools/testing/vma/include/dup.h |  3 ++-
>  6 files changed, 41 insertions(+), 43 deletions(-)
> 
> diff --git a/fs/cramfs/inode.c b/fs/cramfs/inode.c
> index d4cd03f4f60d5..9b05250b2198c 100644
> --- a/fs/cramfs/inode.c
> +++ b/fs/cramfs/inode.c
> @@ -402,12 +402,7 @@ static int cramfs_physmem_mmap(struct file *file, struct vm_area_struct *vma)
>  	}
>  
>  	if (pages == vma_pages(vma)) {
> -		/*
> -		 * The entire vma is mappable. remap_pfn_range() will
> -		 * make it distinguishable from a non-direct mapping
> -		 * in /proc/<pid>/maps by substituting the file offset
> -		 * with the actual physical address.
> -		 */
> +		/* The entire vma is mappable. */
>  		ret = remap_pfn_range(vma, vma->vm_start, address >> PAGE_SHIFT,
>  				      pages * PAGE_SIZE, vma->vm_page_prot);
>  	} else {
> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index abd427c136409..00abd4d250a99 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h
> @@ -1766,7 +1766,8 @@ static inline bool vma_flags_can_merge(const vma_flags_t *flags)
>  	 * mapping not embodied in any attribute of the VMA.
>  	 *
>  	 * Additionally, private (CoW) PFN maps encode the source PFN of the
> -	 * range in vma->vm_pgoff, which may otherwise cause spurious merges.
> +	 * range in the anonymous page offset, which may otherwise cause
> +	 * spurious merges.
>  	 */
>  	if (!vma_flags_is_mm_backed(flags))
>  		return false;
> @@ -4625,8 +4626,7 @@ static inline unsigned long vma_pages(const struct vm_area_struct *vma)
>   * If @vma is a MAP_PRIVATE file-backed mapping, then this returns the
>   * page offset within the file.
>   *
> - * Edge cases: nommu does not abide by these and CoW MAP_PRIVATE-pfnmap regions
> - * have their page offset set to the first PFN in the range.
> + * Edge cases: nommu does not abide by these.
>   *
>   * Returns: The page offset of the start of @vma.
>   */
> @@ -4680,6 +4680,10 @@ static inline pgoff_t vma_last_pgoff(const struct vm_area_struct *vma)
>   * This value is used for tracking MAP_PRIVATE file-backed mappings by their
>   * anonymous page offset.
>   *
> + * Edge cases: unmergeable VMAs keep their anonymous page offset when moved
> + * while unfaulted, and CoW MAP_PRIVATE-pfnmap regions have it set to the
> + * first PFN in the range.
> + *
>   * Returns: The anonymous page offset of the start of @vma.
>   */
>  static inline pgoff_t vma_start_anon_pgoff(const struct vm_area_struct *vma)
> diff --git a/mm/memory.c b/mm/memory.c
> index 90fc7c3951247..82e1ec8e44e74 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -687,10 +687,11 @@ static void print_bad_pte(struct vm_area_struct *vma, unsigned long addr,
>   *
>   * The way we recognize COWed pages within VM_PFNMAP mappings is through the
>   * rules set up by "remap_pfn_range()": the vma will have the VM_PFNMAP bit
> - * set, and the vm_pgoff will point to the first PFN mapped: thus every special
> - * mapping will always honor the rule
> + * set, and the anonymous page offset will point to the first PFN mapped: thus
> + * every special mapping will always honor the rule
>   *
> - *	pfn_of_page == vma->vm_pgoff + ((addr - vma->vm_start) >> PAGE_SHIFT)
> + *	pfn_of_page == vma_start_anon_pgoff(vma) +
> + *		       ((addr - vma->vm_start) >> PAGE_SHIFT)
>   *
>   * And for normal mappings this is false.
>   *
> @@ -745,13 +746,11 @@ static inline struct page *__vm_normal_page(struct vm_area_struct *vma,
>  				if (!pfn_valid(pfn))
>  					return NULL;
>  			} else {
> -				const pgoff_t index = linear_page_index(vma, addr);
> -
>  				/* Only CoW'ed anon folios are "normal". */
> -				if (pfn == index)
> -					return NULL;
>  				if (!vma_is_cow_mapping(vma))
>  					return NULL;
> +				if (pfn == linear_anon_page_index(vma, addr))
> +					return NULL;
>  			}
>  		}
>  
> @@ -3217,22 +3216,17 @@ static inline int remap_p4d_range(struct mm_struct *mm, pgd_t *pgd,
>  	return 0;
>  }
>  
> -static int get_remap_pgoff(bool is_cow, unsigned long addr,
> -		unsigned long end, unsigned long vm_start, unsigned long vm_end,
> -		unsigned long pfn, pgoff_t *vm_pgoff_p)
> +static int check_cow_pfnmap_range(unsigned long addr, unsigned long end,
> +		unsigned long vm_start, unsigned long vm_end)
>  {
>  	/*
>  	 * There's a horrible special case to handle copy-on-write
>  	 * behaviour that some programs depend on. We mark the "original"
> -	 * un-COW'ed pages by matching them up with "vma->vm_pgoff".
> -	 * See vm_normal_page() for details.
> +	 * un-COW'ed pages by matching them up with the anonymous page
> +	 * offset. See vm_normal_page() for details.
>  	 */
I wonder if the comment above shoud be moved just before
	vma_set_anon_pgoff(vma, pfn);
in remap_pfn_range_prepare_vma()? As this function doesn't update the
anonymous page offset.

Regards
Yin, Fengwei


