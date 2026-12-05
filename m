Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B030606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaVS8H0V
Received: by kanga.kvack.org (Postfix)
	id 690266B05B1; Sat,  5 Dec 2026 12:46:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6673D6B05B3; Sat,  5 Dec 2026 12:46:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5561E6B05B9; Sat,  5 Dec 2026 12:46:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 29D676B05B1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:46:16 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 76CD8140649
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:46:15 +0000 (UTC)
X-FDA: 85510658310.17.AFA75B8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id BECBF14000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:46:13 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XaVS8H0V;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796492773;
	b=yPM4vh/4lvRoQsfkSjSaxC0Y77oZjUVcNKVxbBMLjErl7RW0p6xiEFgMt85vdzfOr1xlit
	O1SEbN97cy9DlkxSdzCxAfcp8NGyY97Dd6kJgUzPnoLNF7ICM+JnTyd1e0jrzqArvTE1q1
	NxYMsitgNzww2YFREivEV5QaxSFhgPg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796492773;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZFvot92EMbO3RA7zQYbR193IRqmnDgI3LD23rsA0Gug=;
	b=Xmc/QQ39jUT6tkHJAAgt4U+f3+nu7GaiQRkjo7KQqN/tAW/mju9hb4yMcMFbKN8sIr1plq
	p+ZExIjwxBLg7tR+t9Opvw0BhfZsNtbdWcgBfr0OwDvF/LFclqrOWbmYV5V5nMXXjIJ6Bl
	8z7T8sBUKy2NJe8Gz2zmNvW8X3TS1zs=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XaVS8H0V;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 36462611C2;
	Sat,  5 Dec 2026 17:46:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E4761F0092B;
	Sat,  5 Dec 2026 17:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492772;
	bh=ZFvot92EMbO3RA7zQYbR193IRqmnDgI3LD23rsA0Gug=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XaVS8H0Vw7hf3zrK2Kxw8RLqvB2Os19jUQecBLrWjMMf1RQJz29s8lCEGYenAK6Gb
	 VtEf/LtaL3cP+THs38wJrpymi0ulKZPgYaqltAc/bUeOYTfTazObzXpieWbXi2YOvi
	 msFkYB9H3ov6Q+RJsEx8fap+n9kdQB882EAVFsPD9t7YqSIb+cuSf8ijNDtml/ud/n
	 m5y7Kk4sjGv3fvipJGzRDgiO3X44hghLQ/GsOZRXWMw/VpChoyYvdJXVYXr17V992K
	 VlKsdkORhip8wCLXPGb24w9lDXqQKYaPqvbhCGWN0FNdUxu69LoLz6QnCFEa8RBsO6
	 ssdCG4jdvraLw==
Message-ID: <d5e378be-f8b2-4b0a-91a9-23e1ab78b8f7@kernel.org>
Date: Sat, 5 Dec 2026 18:46:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] mm/ksm: prevent zero-page remapping during
 ksmd-triggered THP splits
To: "Nico Pache (Red Hat)" <nico.pache@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Yu Zhao <yuzhao@google.com>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Usama Arif <usamaarif642@gmail.com>, aarcange@redhat.com
References: <20261204-b4-ksm_fixv2-v4-1-c5053d804e00@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261204-b4-ksm_fixv2-v4-1-c5053d804e00@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: BECBF14000C
X-Stat-Signature: 5zijjyp7mndwtmjxxwtdzbowbhei44z6
X-Rspam-User:
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796492773-529576
X-HE-Meta: U2FsdGVkX18b4FeB1aakeqJQgNgsJN0l3StS9zWlErfWaemhVdP0oryhUZCcHE5A57pTS7prFYEm+bCajo9ZvX3qYWpsy0MkkEwD0q65xfr8CdfzVCJBr7Vhl1mdO6PcqNjb2RfE1RAPGvJgfot2MBDMl4oOOw2kSIfWmxebDBZ1yTCqU+L9axb/RnEWgNYWGpAf9aZNQRFKOwSl3SZjQLImuVubjESxIqtCDoQKDohw9Rq6qCJ2BRLJU4SJb3ZZAbUyjoE68CMcFpvyZ+8e8a+p8TAeIwq8BpONp6vYxznxR4O/57s0yjwNZVHiVtPSaf78/tj9Cu7N6IZx0NvPmi0/BHdbaJu3/2+y/nh9OV5g9m9lv5MC460G4Nb6jErz/JAo1F2n3Q8sxFjs45QUWQ//ulpkvL4WdO9BOT75ynjxYvL2O/J8nvLay71H17Enn1U62OLrgCo88iyt5sEqSddjmd7T8WGt4QSykRrrCLhDYczQb8AD2UVUU/xK+MxW+nwIhQwm/GvI8Sh9xmkyqa2JcCoXnNtSl0svwfiqDyka3C+aPPA0wVZada0HcMnGkJMbebKZOwIvfJHd4y/8LVkcpN3+U08Gt4KxU3Y5Xp7599MbWG0x/SgeEPtGsiUZzV9rWOH373feUXMEg1Q9l5pNtBxzHt/qEsJRBH7oAxMEQzQvX9MHLAze2j6QO6ASy806FQH4lzJcEF5XmxXv7EcszPkoVo6tDCNoBkzO1v/wv5X6TY5uwzZOOYsD2fAJ594qiy73C0Er0rahVim/Ny3+BtyJbhPnIN3h4zqDui4zpTUN7SOomstHPs3wyZH8pxG9X2y4XkHGYunT/0SXBd8ss7i/CcpEPnh/DbaiMKxflHA4VWHQ/nv4rMqR42T47L+UwWQmK0ERu07umBoa8Xpz2BmmML4NAhJlA/Dfdk03MS8rmF//9DhjiRFjgGJpMgce5sI50TGzM5NJSuT
 oiXCSYyM
 55+czNmJnSLXbwCr5JG8bdLnzMJpC0qlwQX9F50g1a1nt6TXuZ7tFM8Iyx34ffv7uvO3w8EXk1s8MWeuUnT3PNUANgdVZlA6lJlwZyLd3GX+q5rpbZHgo4kvWIQKkorHka2Tc+8vviKaKt5fRHYA/vZJm3+hKwLEZ4SpUsJXeb4Euk0rtkwTy0Unu+yLyyK4NLKFYuj0UAzpiVtMBsOeNiFBHbrWhD1VSHM9Rx1Xh8BcG8fLb1EdljYkRYqPml+rdCyT/E59ZBZ7R9pldAtwAx5RNgZUnBGST+hyihCgqR2bIy1tNJderAvKRpzAQoOV1XG72vqHFt0DflNLyYKww5ZPNVFhNdAzQUld9hjRxQG/gEYMmt6qD3O537hrJKrNdRJNUtZcmFtFi5WYKYxK8TEn43yiHCKWyQkh3OcN30aH5tMnpX8o0+HIHOiXUCA3BoGTNlKsOf7PUJ8lXxVqJQdVlC77vE5gz8mCSRI5nyg6Qojhq3H4sDJJl8qKpiHubM/XISoV38U/4Kds2JrtOVghEbvVSZch/5hEjSANPN0wx2oHsfquyoytuJHTQBZYBIYqXeMazroKMSSXHh8qqzZPAlrivP5PUI+8H
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 03:57, Nico Pache (Red Hat) wrote:
> Since commit b1f202060afe ("mm: remap unused subpages to shared zeropage
> when splitting isolated thp"), splitting an anonymous THP remaps all
> zero-filled subpages to the shared zeropage via TTU_USE_SHARED_ZEROPAGE.
> This flag is set unconditionally for every anonymous folio split,
> including splits triggered by KSM.
> 
> When KSM is enabled with THP=always, this causes two regressions:
> 
> 1. use_zero_pages=1: KSM calls try_to_merge_one_page() which triggers
>    split_huge_page(). The split remaps all 512 zero-filled subpages to
>    the shared zeropage at once, freeing the entire 2MB THP when KSM only
>    intended to process a single 4KB page. This bypasses KSM's
>    pages_to_scan rate limiting, causing ~1GB to be freed almost
>    instantly.
> 
> 2. use_zero_pages=0: The same split side-effect occurs through the
>    stable/unstable tree merge paths. Each pages_to_scan iteration
>    triggers an expensive split_huge_page() that silently frees 2MB,
>    while the scanner wastes cycles on tree searches for zero-filled
>    pages that were already freed as a side-effect.
> 
> Introduce current_is_ksmd(), to check if the current task is the KSM
> thread. Use it in try_to_map_unused_to_zeropage() to skip zero-page
> remapping when the split is triggered by ksmd. Allow remapping during
> reclaim running in ksmd's context.
> 
> Fixes: b1f202060afe ("mm: remap unused subpages to shared zeropage when splitting isolated thp")
> Signed-off-by: Nico Pache (Red Hat) <nico.pache@linux.dev>
> ---
> This patch fixes a bug in KSM where the pages_to_scan limit is
> bypassed and the policy (use_zero_pages) is ignored.
> 
> Commit b1f202060afe ("mm: remap unused subpages to shared zeropage when
> splitting isolated thp") added zero-page remapping when an anonymous
> folio is split, including splits triggered by KSM.
> 
> Skip zero-page remapping when ksmd triggers the split, while allowing
> remapping during reclaim running in ksmd's context.
> 
> Changes in v4:
> - wrap the check in unlikely() 
> 
> V3: https://lore.kernel.org/all/20261122-b4-ksm_fixv2-v3-1-f78ea7779746@linux.dev
> V2: https://lore.kernel.org/all/20261025-b4-ksm_fixv2-v2-0-8b61ad0491f1@linux.dev
> V1: https://lore.kernel.org/all/20260609114619.144416-1-npache@redhat.com/
> RFC: https://lore.kernel.org/all/20260508170509.640851-1-npache@redhat.com/
> ---
>  include/linux/ksm.h | 6 ++++++
>  mm/ksm.c            | 5 +++++
>  mm/migrate.c        | 8 ++++++++
>  3 files changed, 19 insertions(+)
> 
> diff --git a/include/linux/ksm.h b/include/linux/ksm.h
> index a0d358a1feb6..23c8e9f60118 100644
> --- a/include/linux/ksm.h
> +++ b/include/linux/ksm.h
> @@ -17,6 +17,7 @@
>  #ifdef CONFIG_KSM
>  int ksm_madvise(struct vm_area_struct *vma, unsigned long start,
>  		unsigned long end, int advice, vm_flags_t *vm_flags);
> +bool current_is_ksmd(void);
>  vma_flags_t ksm_vma_flags(struct mm_struct *mm, const struct file *file,
>  			  vma_flags_t vma_flags);
>  int ksm_enable_merge_any(struct mm_struct *mm);
> @@ -144,6 +145,11 @@ static inline int ksm_madvise(struct vm_area_struct *vma, unsigned long start,
>  	return 0;
>  }
>  
> +static inline bool current_is_ksmd(void)
> +{
> +	return false;
> +}
> +
>  static inline struct folio *ksm_might_need_to_copy(struct folio *folio,
>  		struct page *page, struct vm_area_struct *vma, unsigned long addr)
>  {
> diff --git a/mm/ksm.c b/mm/ksm.c
> index d24b129932bf..60656b05419a 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -2873,6 +2873,11 @@ static int ksm_scan_thread(void *nothing)
>  	return 0;
>  }
>  
> +bool current_is_ksmd(void)
> +{
> +	return kthread_func(current) == ksm_scan_thread;
> +}
> +
>  static bool __ksm_should_add_vma(const struct file *file, vma_flags_t vma_flags)
>  {
>  	if (vma_flags_test(&vma_flags, VMA_MERGEABLE_BIT))
> diff --git a/mm/migrate.c b/mm/migrate.c
> index 7841968dd1f5..29cbb8aecc01 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -305,6 +305,14 @@ static bool try_to_map_unused_to_zeropage(struct page_vma_mapped_walk *pvmw,
>  	if (PageCompound(page) || PageHWPoison(page))
>  		return false;
>  
> +	/*
> +	 * When a split is triggered by KSM, let KSM take care of scanning for
> +	 * and deduplicating the shared zeropage. Reclaim in the ksmd context
> +	 * should still be able to reclaim zero-filled pages.
> +	 */
> +	if (unlikely(current_is_ksmd() && !current->reclaim_state))
> +		return false;

I think I'll reverse both checks when applying.

I don't think we want to CC stable, right?

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>


-- 
Cheers,

David

