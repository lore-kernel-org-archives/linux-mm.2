Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FC33606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 00:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDDXT8Y+
Received: by kanga.kvack.org (Postfix)
	id 838096B05B4; Mon, 30 Nov 2026 19:42:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 810076B05B5; Mon, 30 Nov 2026 19:42:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 725A76B05B6; Mon, 30 Nov 2026 19:42:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E594C6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:42:12 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 57D4240C6D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:42:12 +0000 (UTC)
X-FDA: 85493562504.27.B69424D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9C837100002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:42:10 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dDDXT8Y+;
	spf=pass (imf05.hostedemail.com: domain of mhiramat@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mhiramat@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796085730;
	b=dgrOoKHhwFIWTGSWw05qfYve04opRYXcLX1/4TrAkwHPZinMC8zXoNdy14MuytK97oC1zH
	nUVkNCOoDmGgXdzVYF7ommM1g51H7iNIzsj5ucKyTm5dt/SPsPri1+8063l9djOGgNHj93
	NcQrpwcdBLjAhIV+YCl5QQtXp2HxdKE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796085730;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sVFffHcJ/C/+vDOd81scXJDAzJQ48hFuvTQHBNL8Hho=;
	b=auK6+GyTMV9QTOiH5AycjccCEVjY0INmImoV4nbbnK7T290S7paRpSmCVCw10HZdb/da4e
	zfs1gkts/d5QAct0uZf6HIGA3j0yj0yQmuCcaYijNw0kFr4J2XshoxtcB2Be4wrDaLl5V6
	t+oVUcsjEgRNZFFen6kFjEajHHErOcE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dDDXT8Y+;
	spf=pass (imf05.hostedemail.com: domain of mhiramat@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mhiramat@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 60DCD60E6E;
	Tue,  1 Dec 2026 00:42:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E9061F00893;
	Tue,  1 Dec 2026 00:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796085729;
	bh=sVFffHcJ/C/+vDOd81scXJDAzJQ48hFuvTQHBNL8Hho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dDDXT8Y+jsBgiFET2WP7aBPdHpQzhnrqgkEMvNIasIdpLuvQncBMLg9NKBbWAAH/E
	 bYMNsqoKivjgpJ1Ksu3j2KI6Z145U3hAZvigmwB7KYHKcz8+t7Ulk+nJfh5i35XMZG
	 XROdLxnGRayktJ+R/Kp+rPEqp3pAwuvioJkP2DJlqh9glUBEE57zt7im4OQC5sSph9
	 13LR7Grw6FrR5SCtLuPzGfrWRNBEXfmiGXNMBSDhEOLjUQRMtjx4t5q9Poe0cz96iv
	 b1RJpSsgv1jpTPv1HJO0jKwpU0YfSsQyt17fD9DVZYrNkkxdudmAeCl8ccYIQKeEa9
	 pNCb/IeJSd6fQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, Oleg Nesterov <oleg@redhat.com>, Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Jan Kara <jack@suse.cz>, Stephen Smalley <stephen.smalley.work@gmail.com>, Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kerne
 l.org>, 
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-mm@kvack.org, selinux@vger.kernel.org
Subject: Re: [PATCH 1/2] uprobes: skip mappings not managed by core mm
Date: Tue, 01 Dec 2026 09:42:00 +0900
Message-ID: <undine-1796085720443049537-a738eade6c72ea69@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261128-cow_pfnmap_pgoff-v1-1-ad3733299f24@kernel.org>
References: <20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org> <20261128-cow_pfnmap_pgoff-v1-1-ad3733299f24@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 9C837100002
X-Rspam-User:
X-Stat-Signature: xownbf3z18nqgdm8qsihsrrrkthxgi9g
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796085730-258756
X-HE-Meta: U2FsdGVkX1++6eOeU761Xb353ko6nm/32k5zS/wh9c+E6LkhLZ83H49kK0d2ZAqqzAMb3GcIfRpyfwccVUPf4HyLM4WAeysNF1hZwCDfI32Hzb/gkUKQYT75grwGieqHUupXv6sfDNJTiV3nBCqs23VGLGazMY9GOOyhi5OfxBpym5SSwG1D+wtddh0M33ABLalh7PXnhXyKWEwe9NBjBSHWfxOxWvgRSlqNFaSoA9PnqU9zCf+oKCUHjrEybItgFZxRo4XfAevXgMmsJp7ku0W+597Rqwm68zVMBT3WKpvXHiBKMBfpA57mwXclGL6UiB2Qo16LS05iI2G63CGuHlOodqQOdmvUW0NwDAkNuY38ZOju4iq4OntfrAn5wLRmWOP4pXy1n3hIqkKgJLJ5uQGtbVT59M8CZzhkc/T+YzcztlsmLLhmXbU8Dv6O/Edo5b0ufMYZKBpU3p7LgIMd9UooL18F/2AQPN0u6BfbZKMQ18gwBIz9BWR84hZjfygoTMwPuYyAwcVG6oy/Yl01tzBNrU73iLWbASRRteLEbtmTbySI9dh2wN0f/6wbnqfBtVwwjTQ1YEOOdyKiONbnQF4Ylz9EGUqFxDTnbkyeF5XC/HHyLl5Ge0GlZw8FdYabw8Ii6ut/lzCFWlsEY0lz0SPGEvk4kgjzR2HwSy3AHVxTAXUnxi0uksGPjiIfwgzgK0NMf/ZRQZHRxHFgLuxLhpS/I63btp78vuQTuIGCaITLyI8/CxeyWfJtYmn6ccM8hDabpA9jq4l6Y20/N0paNIJVa1D/PfjSxURsCszjq4ugYIK7zK502x+9GLvfdEWHQq7DNcF5U+xuVegsawp9H4iJZZlmaxg+TpPClKmn2ccQGDgVxGQThiR5VjWjHfG6t57idei5xjbE0J6xjlPFM2aJr1K8f2IDL3t1xQdkSbeNhpU+NJcicB/shcl7DkwmZOVr1RoyibqwAo45ZG0
 SxScV1K0
 OPjNjtFzNRbwoyf1CtfgQS33SK4Zd53tQihg9eWLu2915rMPfrlvk2a70hwuS+uHZZs4k6QZjhYgIuVCKb3BrpSpFLEs1QIOPfqAQnBhPuYTxsDJAUHMqusr8Q/PM95pBw02Zqxz9kPRqFEF8a+s8+ekSxqRVJE2WrMDVDodipeR+szaeQalKEJzKzKYUNbXY6t1IfNfW7XMpHdvcs8PrBTI0Z6FQZOp1fj6zdqOgwTb8RGgRclLkkhf1Fihw5akgq1/HSaT1uagdNzh4MLMTA/jf9ga9w7CCmsltTavzuAmr3zW8WeJ/kYzDVnrf4ywxBWlvONXuU9hrqQmYh6uvx8LGHTZKe5JFWsIxyPjYnfvWy0MIDGogFSIyFWccGH47JJL0kKOIPxFTKuWxzCkVTAiKnoF3KJgjaiU7GiQdeOgGt3FV/2xpov7qEOh2lcQupv2ucD1D+TY7njaDtwIh8/i8ej6doy6BJyEXipEPO2d1/WKopx6bHo6lWqQC2QQFC8j9IXrNCDti6s8FHhxDo1XdYw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 23:15:10 +0100, David Hildenbrand (Arm) <david@kernel.org> wrote:
> Uprobe writes breakpoints and updates the reference counters of SDT
> markers through GUP, which refuses VM_IO and VM_PFNMAP mappings, and which
> cannot access the parts of VM_MIXEDMAP mappings that are not backed by
> "struct page".
> 
> However, valid_vma() and valid_ref_ctr_vma() never excluded such
> mappings. For example, cramfs XIP file mappings use either
> remap_pfn_range() or VM_MIXEDMAP mappings. For such file mappings,
> enabling a uprobe fails with -EFAULT, and disabling a uprobe that was
> enabled before such a mapping appeared fails with -EFAULT as well,
> leaking the uprobe.
> 
> Further, since commit 83e3dc9a5d4d ("uprobes: simplify
> find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer check
> the VMA flags, assuming that a trap instruction in a VMA implies that we
> installed a breakpoint there. But we never install breakpoints into
> some VMAs, such as MAP_SHARED mappings. If the file itself contains a
> trap instruction at the offset of a uprobe, executing it in such a VMA
> will find the uprobe, and instead of delivering SIGTRAP, we let the task
> loop on that trap instruction forever.
> 
> Let's fix it by only considering VMAs managed by core mm, using
> vma_is_mm_managed().
> 
> Move the existing VMA flag checks in valid_vma() into a new helper
> valid_vma_flags(), and call vma_is_mm_managed() from there.
> 
> Then, check valid_vma() also in find_active_uprobe_rcu(), and
> valid_vma_flags() in find_active_uprobe_speculative(), essentially
> reverting 83e3dc9a5d4d.
> 
> In valid_ref_ctr_vma(), only call vma_is_mm_managed(): using
> valid_vma_flags() would be wrong as we don't need exec permissions.
> 
> vma_is_mm_managed() refuses VM_PFNMAP and VM_MIXEDMAP mappings, which
> covers VM_IO mappings as well for anything we would probe. For example,
> remap_pfn_range() sets VM_IO together with VM_PFNMAP.
> 
> This has low urgency and is likely not stable-worthy.
> 
> Fixes: 2b1444983508 ("uprobes, mm, x86: Add the ability to install and remove uprobes breakpoints")
> Fixes: 83e3dc9a5d4d ("uprobes: simplify find_active_uprobe_rcu() VMA checks")
> Cc: Andrii Nakryiko <andrii@kernel.org>
> Cc: Oleg Nesterov <oleg@redhat.com>
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Looks good to me.

Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Since this is a part of mm patch, I think it is better to be picked via -mm
tree.

Thanks,

> ---
>  kernel/events/uprobes.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
> 
> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
> index 6015289fd92c6..a6c178f99ea11 100644
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -124,6 +124,22 @@ static void uprobe_warn(struct task_struct *t, const char *msg)
>  	pr_warn("uprobe: %s:%d failed to %s\n", t->comm, t->pid, msg);
>  }
>  
> +static bool valid_vma_flags(struct vm_area_struct *vma, bool is_register)
> +{
> +	vma_flags_t forbidden = mk_vma_flags(VMA_HUGETLB_BIT,
> +					     VMA_MAYSHARE_BIT);
> +
> +	/* We can only write breakpoints to mappings managed by core mm. */
> +	if (!vma_is_mm_managed(vma))
> +		return false;
> +
> +	if (is_register)
> +		vma_flags_set(&forbidden, VMA_WRITE_BIT);
> +
> +	return vma_test(vma, VMA_MAYEXEC_BIT) &&
> +	       !vma_test_any_mask(vma, forbidden);
> +}
> +
>  /*
>   * valid_vma: Verify if the specified vma is an executable vma
>   * Relax restrictions while unregistering: vm_flags might have
> @@ -134,14 +150,7 @@ static void uprobe_warn(struct task_struct *t, const char *msg)
>   */
>  static bool valid_vma(struct vm_area_struct *vma, bool is_register)
>  {
> -	vma_flags_t forbidden = mk_vma_flags(VMA_HUGETLB_BIT,
> -					     VMA_MAYSHARE_BIT);
> -
> -	if (is_register)
> -		vma_flags_set(&forbidden, VMA_WRITE_BIT);
> -
> -	return vma->vm_file && vma_test(vma, VMA_MAYEXEC_BIT) &&
> -		!vma_test_any_mask(vma, forbidden);
> +	return vma->vm_file && valid_vma_flags(vma, is_register);
>  }
>  
>  static unsigned long offset_to_vaddr(struct vm_area_struct *vma, loff_t offset)
> @@ -287,6 +296,7 @@ static bool valid_ref_ctr_vma(struct uprobe *uprobe,
>  
>  	return uprobe->ref_ctr_offset &&
>  		vma->vm_file &&
> +		vma_is_mm_managed(vma) &&
>  		file_inode(vma->vm_file) == uprobe->inode &&
>  		vma_test(vma, VMA_WRITE_BIT) && !vma_test(vma, VMA_SHARED_BIT) &&
>  		vma->vm_start <= vaddr &&
> @@ -2449,7 +2459,7 @@ static struct uprobe *find_active_uprobe_speculative(unsigned long bp_vaddr)
>  	 * that whatever we speculatively found is correct
>  	 */
>  	vm_file = READ_ONCE(vma->vm_file);
> -	if (!vm_file)
> +	if (!vm_file || !valid_vma_flags(vma, false))
>  		return NULL;
>  
>  	offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
> @@ -2479,7 +2489,7 @@ static struct uprobe *find_active_uprobe_rcu(unsigned long bp_vaddr, int *is_swb
>  	mmap_read_lock(mm);
>  	vma = vma_lookup(mm, bp_vaddr);
>  	if (vma) {
> -		if (vma->vm_file) {
> +		if (valid_vma(vma, false)) {
>  			struct inode *inode = file_inode(vma->vm_file);
>  			loff_t offset = vaddr_to_offset(vma, bp_vaddr);
>  
> 
> -- 
> 2.56.1
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

