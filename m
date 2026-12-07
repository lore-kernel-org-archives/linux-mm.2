Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2F09606A326
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wX7wu8Mw
Received: by kanga.kvack.org (Postfix)
	id C5DD46B05B7; Mon,  7 Dec 2026 04:27:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C0E986B05BA; Mon,  7 Dec 2026 04:27:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B246A6B05BB; Mon,  7 Dec 2026 04:27:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3B7156B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:27:20 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DF0C4140864
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:27:18 +0000 (UTC)
X-FDA: 85516658556.15.0F5B4E4
Received: from mta1.migadu.com (out-249.mta1.migadu.com [95.215.58.249])
	by imf11.hostedemail.com (Postfix) with ESMTP id 644EA40002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:27:16 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wX7wu8Mw;
	spf=pass (imf11.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.249 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796635636;
	b=03+UkuHrHZDXLBdm12AtDsTOh5TKaB6jTU5UdcMsxNlum84dBedlbuE+aZFGB5o4NFQc8c
	Cmjr4YFjVObHKfVV+gk8es67vQo6ttT2FpEkJuP/YPa9ttJYskXZrwrVx8gm/FrsHER6FL
	MjxutagEvgqBDEmoll+oxupfhgr5Y/E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796635636;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t7ouaw9yKKoFfX+i567RJZkx1VGi9PqRhO2UBpOcD2w=;
	b=uYBswayv21frtRMDgAukfkUN9rKaHdhi0DWxRx9+Yhxk3cTBX4tgs7ckJYWnuaFZxyhKaO
	02H9BVGO9vmmGVBzDQesvMhNG38aZA54mx2ktFNc/lO0fhymj2oln+T165mSVbnKUIjIG7
	/2F7qY2s/qnvIOj/SboVnKh+J5586pY=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wX7wu8Mw;
	spf=pass (imf11.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.249 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=uoyMI9DgXCck6l4901V0O+c3YBa5+wrnCUsKQVgpbC8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796635634; v=1; x=1797240434;
 b=wX7wu8MwfCFgSyegtfqM/K6VQlsQCFS9l4X0faLvFkuX2NsKiyUqUDMuAAdwMfec1NS13O9o
 jHdEmSSfFFjvXI63l1rBWubOp/QP4FcA6+xnRJaxDEbRF08oBx2fJ1LJCyyFlpT8nOtDYx9xMRL
 brp2ykpQTfibjJSA/b9o7z0Q=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d66a483c220d5e52;
	Mon, 07 Dec 2026 09:27:11 +0000
X-Mizu-Trace-ID: d66a483c220d5e52
X-Migadu-Flow: FLOW_OUT
Message-ID: <11f99092-a77b-4e06-bb52-6b98f7baadd5@linux.dev>
Date: Mon, 7 Dec 2026 17:26:56 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 34/35] mm/hugetlb_cgroup: charge faults to mm->owner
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
 hongfu.li@linux.dev
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-34-9bbeabb555d2@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-34-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 17ckzwkxom9bpthb9gj1b3ad3imudbyb
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 644EA40002
X-Rspamd-Server: rspam01
X-HE-Tag: 1796635636-550759
X-HE-Meta: U2FsdGVkX18Dlw7z/YMht0MkBdjLTJB8coAuSMXPpCBPZfPQn4uLz/HCRGRU0NMlPcXgXQBxttHrUiHK/gQ2ymevrtTilTorHXn1xTZK898UieenNrgleyCYFc0hca4rnf1Rk+fmbmtQheHfBjIa1e6lbbYjrjZKQasrY8LQrQd3b/IC+RctPQnwV2AS0s5QUTKFUPV4Uxl/klNCspXesktFfwxkCrCPX32XOWPDlXw0KE20KplxfDpLhvDUjgbFWfX4JfAQnZd2qCIoMPtAI9E1I2EwN/0jxFYzfaal7KZaqEKwlSFiVjxMxOuzrNLpxU2fzuI9Eex1q4tWdkcLbyiJS6VmeAD7uHMUl77zMHa+bhTjVqva3RbLmtoHyIL7S3hL0WWBlcQhukAa72J9LaNOvH8MMTSt3YeNKzIS/UGhOpHZVkezm+DJSbq0ALBTyS7OCCgp7dJLHo5gtU9ICCMk/jeseRG4pu8gS47WLacLagdQDT7KA4MttDFfCBftTaY1QLMxJAs5qN2KjmvnoZJcn32hkRq/7T5rWtYREFfBFG3Wjd5XamncRXacWqh9RT/BNai+WyKAIy1Qlv27Tk71VAEHWDdjyJS/pDRB9HdJ1QMoHXpDlB2mh9VJUXkWVRLnIBFnwKnFNqd53QPi/BxVP97+RSx+AWMznQIoAfILF86cb6pSWaiA2qClaCizWgO7tCDjTemMXXt67CUaU4JZuDeTtpvySdWwl63tCEueaOGtM2SsuvsHMNrxXjYuea3vEKk2KscOnNU1v2RrH6xb9DHKdeXUwRUxz9GY3hB7yP5EAPJ8knRUZCzZcRaXryc9FffLi1dc9WlkCWFSAjIqUnoSxgmWu2jP9QLQXBXvgc3+m3vmBA+xuEqsM4KGv+IjBoRp7F368E9LYshkWyqs78CwRoZ1A4HT/p23Exf8n3yrIsqLRA/13qalIMOn4Zk88TZciWr9aDeJBrk
 PuyKgDCp
 zvEfcwnlGZL1yNLotlH1v9PedC/i2MUrxcdecmALQD0TwRhktdW9zD97vLAbAKxMumEuzgQ6vMUwjlKSAi/DHJoHjydFVgmHD9vjQJsasgZ25XuYy37Qnc1X3kYZG64hvhpfNXou6e0H1phSq9HJdgiKQh0Z7P6RDXF+pLNDoKIVXWztstIspIYVxZlGUP16L20+4AtCMxHijnddzKC0KoD8uEviqf6M7mkxxUwQR75U7QmYZ40erKGfJtwdhM1lH4JkKKQN/eGqWDqmMHL3GmzRIa2cgl8UZkpcukNfXRNbQxWsU4jLhkrOe8DKHvx4ndgEB1v6iZbr9TG+12WUMpdEMFpHKNvemWc/cdz8mDrRkkgCuojdDfHI2xq6B+0Wu1tRnU2b6e1+RnYTepNFGy5As93CUWXST94snKbX/4RfWNmURG+OrW8eePcZ44vunZqAFofhHeVQOmyS4rxKl/ZGYeSRf+y7SNB8aMw3k+hVaSCWHDjGuZ78mkMjtLkJItzZ6EhXHHwmw7jtSrldF4Cs5vQ5TTmvaH1kj7XbWbm6e0kTWRNJp6luCTttKz7fjy5gV7x87dJmsPf3McsjgV9PkYZVwubYldXRX5580juNgEoCIJNQnmwXWeME1mC/o0HKcXneS5S2D8xQ/YLtybZfi4Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 12/3/26 19:37, David Hildenbrand (Arm) 写道:
> We can bypass hugetlb cgroup limits when a kernel thread faults in
> hugetlb pages for a user process: __hugetlb_cgroup_charge_cgroup()
> charges the hugetlb cgroup of current, and kernel threads usually live
> in the root cgroup, which has no limit.
>
> For example, a KVM's async page fault repeats a fault of a vCPU that
> just failed at the limit in a kworker, which then charges the root
> cgroup:
>
>      vCPU thread                     kworker
>      ===========                     =======
>      __kvm_mmu_faultin_pfn()
>        hva_to_pfn(), FOLL_NOWAIT
>          hugetlb_alloc_folio()
>            charge fails
>          KVM_PFN_ERR_NEEDS_IO
>        kvm_setup_async_pf()
>                                      async_pf_execute()
>                                        get_user_pages_remote()
>                                          hugetlb_alloc_folio()
>                                            charges the root
>
> Let's fix it by charging the hugetlb cgroup of mm->owner whenever we
> allocate or reserve for an mm, like memcg does. If we don't allocate for
> a specific mm, we use current->mm, again like memcg. Unlike memcg, which
> falls back to the root cgroup, we fail the charge if the mm has no owner
> (anymore), as we would otherwise bypass the limits again. As mm->owner
> depends on CONFIG_MEMCG, nothing changes without it.
>
> This changes the charged hugetlb cgroup in these scenarios:
>
>   (1) Kernel threads that fault on a user mm, such as KVM async page
>       faults, kvm_xen_set_evtchn() in the irqfd work item and
>       iommu_sva_handle_mm(), now charge the cgroup of mm->owner instead
>       of the root cgroup.
>   (2) vhost kthread workers, which join the cgroups of the task that
>       created them, now charge the cgroup of mm->owner.
>   (3) With cgroup v1, threads of a process that are in different hugetlb
>       cgroups now all charge the cgroup of mm->owner.
>   (4) Processes that fault on the mm of another process, such as a
>       userfaultfd monitor (UFFDIO_COPY) or remote GUP through ptrace,
>       /proc/pid/mem or process_vm_writev(), now charge the cgroup of the
>       target's mm->owner instead of their own cgroup.
>
> ... which should just be the right thing to do.
>
> This has low urgency, as it only affects hugetlb cgroup limits. Let's
> not CC stable, as this might not be particularly easy to backport.
>
> Fixes: 6d76dcf40405 ("hugetlb/cgroup: add charge/uncharge routines for hugetlb cgroup")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>

> ---
>   include/linux/hugetlb_cgroup.h | 10 +++++-----
>   mm/hugetlb.c                   | 12 +++++++-----
>   mm/hugetlb_cgroup.c            | 32 +++++++++++++++++++++++++-------
>   3 files changed, 37 insertions(+), 17 deletions(-)
>
> diff --git a/include/linux/hugetlb_cgroup.h b/include/linux/hugetlb_cgroup.h
> index 1c437eb2e1c30..97208bb9d9639 100644
> --- a/include/linux/hugetlb_cgroup.h
> +++ b/include/linux/hugetlb_cgroup.h
> @@ -139,9 +139,9 @@ static inline void resv_map_put_hugetlb_cgroup_uncharge_info(
>   }
>   
>   extern int hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
> -					struct hugetlb_cgroup **ptr);
> +		struct mm_struct *mm, struct hugetlb_cgroup **ptr);
>   extern int hugetlb_cgroup_charge_cgroup_rsvd(int idx, unsigned long nr_pages,
> -					     struct hugetlb_cgroup **ptr);
> +		struct mm_struct *mm, struct hugetlb_cgroup **ptr);
>   extern void hugetlb_cgroup_commit_charge(int idx, unsigned long nr_pages,
>   					 struct hugetlb_cgroup *h_cg,
>   					 struct folio *folio);
> @@ -225,14 +225,14 @@ static inline void resv_map_put_hugetlb_cgroup_uncharge_info(
>   }
>   
>   static inline int hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
> -					       struct hugetlb_cgroup **ptr)
> +		struct mm_struct *mm, struct hugetlb_cgroup **ptr)
>   {
>   	return 0;
>   }
>   
>   static inline int hugetlb_cgroup_charge_cgroup_rsvd(int idx,
> -						    unsigned long nr_pages,
> -						    struct hugetlb_cgroup **ptr)
> +		unsigned long nr_pages, struct mm_struct *mm,
> +		struct hugetlb_cgroup **ptr)
>   {
>   	return 0;
>   }
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 1b12277cd3f0a..92f27dd6c4604 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -2312,7 +2312,7 @@ struct folio *alloc_hugetlb_folio_reserve(struct hstate *h, int preferred_nid,
>   	int idx = hstate_index(h);
>   	int ret;
>   
> -	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, &h_cg))
> +	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, NULL, &h_cg))
>   		return NULL;
>   
>   	spin_lock_irq(&hugetlb_lock);
> @@ -3010,7 +3010,8 @@ void wait_for_freed_hugetlb_folios(void)
>    * hugetlb_alloc_folio - Allocate a hugetlb folio.
>    * @h: Hugetlb state control block.
>    * @mpoli: Interpreted memory policy to use for allocation.
> - * @mm: Memory descriptor of the allocation target.
> + * @mm: Memory descriptor of the allocation target. With CONFIG_MEMCG, the
> + *      hugetlb cgroup of the owner of @mm is charged.
>    * @alloc_flags: Flags controlling the allocation behavior.
>    *
>    * Allocates a hugetlb folio and handles cgroup charging and global hstate
> @@ -3036,10 +3037,10 @@ struct folio *hugetlb_alloc_folio(struct hstate *h,
>   	int ret;
>   
>   	if (charge_hugetlb_cgroup_rsvd &&
> -	    hugetlb_cgroup_charge_cgroup_rsvd(idx, nr_pages, &h_cg_rsvd))
> +	    hugetlb_cgroup_charge_cgroup_rsvd(idx, nr_pages, mm, &h_cg_rsvd))
>   		return ERR_PTR(-ENOSPC);
>   
> -	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, &h_cg)) {
> +	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, mm, &h_cg)) {
>   		ret = -ENOSPC;
>   		goto err_uncharge_hugetlb_cgroup_rsvd;
>   	}
> @@ -7044,7 +7045,8 @@ long hugetlb_reserve_pages(struct inode *inode,
>   	}
>   
>   	err = hugetlb_cgroup_charge_cgroup_rsvd(hstate_index(h),
> -				chg * pages_per_huge_page(h), &h_cg);
> +						chg * pages_per_huge_page(h),
> +						vma ? vma->vm_mm : NULL, &h_cg);
>   	if (err < 0)
>   		goto out_err;
>   
> diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
> index 6ee771334a3bd..67446ad417571 100644
> --- a/mm/hugetlb_cgroup.c
> +++ b/mm/hugetlb_cgroup.c
> @@ -281,9 +281,22 @@ static inline void hugetlb_event(struct hugetlb_cgroup *hugetlb, int idx,
>   		 !hugetlb_cgroup_is_root(hugetlb));
>   }
>   
> +static struct hugetlb_cgroup *hugetlb_cgroup_from_mm(struct mm_struct *mm)
> +{
> +	struct task_struct *task = current;
> +
> +#ifdef CONFIG_MEMCG
> +	/* Like memcg, charge the owner of the mm we allocate for. */
> +	if (!mm)
> +		mm = current->mm;
> +	if (mm)
> +		task = rcu_dereference(mm->owner);
> +#endif
> +	return task ? hugetlb_cgroup_from_task(task) : NULL;
> +}
> +
>   static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
> -					  struct hugetlb_cgroup **ptr,
> -					  bool rsvd)
> +		struct mm_struct *mm, struct hugetlb_cgroup **ptr, bool rsvd)
>   {
>   	int ret = 0;
>   	struct page_counter *counter;
> @@ -293,7 +306,12 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>   		goto done;
>   again:
>   	rcu_read_lock();
> -	h_cg = hugetlb_cgroup_from_task(current);
> +	h_cg = hugetlb_cgroup_from_mm(mm);
> +	if (!h_cg) {
> +		rcu_read_unlock();
> +		ret = -ENOMEM;
> +		goto done;
> +	}
>   	if (!css_tryget(&h_cg->css)) {
>   		rcu_read_unlock();
>   		goto again;
> @@ -318,15 +336,15 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>   }
>   
>   int hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
> -				 struct hugetlb_cgroup **ptr)
> +		struct mm_struct *mm, struct hugetlb_cgroup **ptr)
>   {
> -	return __hugetlb_cgroup_charge_cgroup(idx, nr_pages, ptr, false);
> +	return __hugetlb_cgroup_charge_cgroup(idx, nr_pages, mm, ptr, false);
>   }
>   
>   int hugetlb_cgroup_charge_cgroup_rsvd(int idx, unsigned long nr_pages,
> -				      struct hugetlb_cgroup **ptr)
> +		struct mm_struct *mm, struct hugetlb_cgroup **ptr)
>   {
> -	return __hugetlb_cgroup_charge_cgroup(idx, nr_pages, ptr, true);
> +	return __hugetlb_cgroup_charge_cgroup(idx, nr_pages, mm, ptr, true);
>   }
>   
>   /* Should be called with hugetlb_lock held */
>
-- 
Best regards,
Hongfu


