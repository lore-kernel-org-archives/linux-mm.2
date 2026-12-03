Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABF9E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/hqGHNg
Received: by kanga.kvack.org (Postfix)
	id C632C6B05CA; Thu,  3 Dec 2026 10:09:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C12FD6B05CB; Thu,  3 Dec 2026 10:09:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B02716B05CC; Thu,  3 Dec 2026 10:09:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 89C316B05CA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:09:37 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 21F4B40732
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:09:37 +0000 (UTC)
X-FDA: 85503005994.20.7AA9904
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 7BBF6C0011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:09:35 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="A/hqGHNg";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310575;
	b=LhyE4Ev3OTKnmeT6EZscvAk/PqmArjw0Le+3ep6+xX6ONBX2C2ODSoNjo38Tr0wrDpZkez
	5QBd5puYke6LDIlVblwkW6FpXRvK4lts2VmfjoUoWeoJKNqMElz1i5saXcwMUzY/64dxPU
	NcErENzxppug2Kl7+SHBfZA3hGe4/Ys=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310575;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HLhEoCO5vuVzIlSmDK350UqqfdNN6gmevV2drqlEkJM=;
	b=8gkbIpfyMW8tGolCVIvUSnc7q/S77ya1sgbzn7akY94kNInd9bCiX3iRqVfK7UItyfBWdQ
	un9YWPfhF34AUOXDVoaOFmxU5EYOoWGmitTCCYqvEwIX7VIy07KqB9A1qoL+FZkbTe75yi
	WTDF7BkdHw/FTQ+M+/uUe5+vh/eXduI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="A/hqGHNg";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E9E7D609E2;
	Thu,  3 Dec 2026 15:09:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05E481F00893;
	Thu,  3 Dec 2026 15:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310574;
	bh=HLhEoCO5vuVzIlSmDK350UqqfdNN6gmevV2drqlEkJM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A/hqGHNgfAsy+XA+u0DZ7GXCRnkQ1BdWxQO5UEayFhq7RbCarFFNbB3e5h/cmHcx7
	 uNKnRgSUSz0gyEFxxqNUHeGpm3TRHhzyNp5qluPmiuYRGdeig5ZUQEW28EeBDJLSJK
	 V9rk8PmAySHmJ9rkNjmFQkcZqP3wYQqB30cK2Rri5vE5KFtEPcvTKGTcFdKmtHgUld
	 bxGsqKfMqPSIkHej02QWCJpkD0F4FjVFlJW/7lxPG/2jugvRPg5c/tBKG9QOrX2IcT
	 ruCqE7YWln1pe9PkZvmwcfwaKjzuJHWRHnzrXH/wDCcUAze0FeFglCbATPPblrTppc
	 Nm5FZkSnAyZvg==
Date: Thu, 3 Dec 2026 15:09:24 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Jan Kara <jack@suse.cz>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-mm@kvack.org, 
	selinux@vger.kernel.org
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
Message-ID: <axGF4UXgFUXe6YHC@gremlin>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
X-Stat-Signature: ygoti5j5keri58ymkpwipbi5ak5xnp97
X-Rspamd-Queue-Id: 7BBF6C0011
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796310575-147550
X-HE-Meta: U2FsdGVkX1+HQVcxUuud/X6bkFXB6sMLLIF07zpFdRGA1bCxG+a6n7snDEUml8nWTTE3KImaHvD7ij4ZjXVt/NqXYJUIctTlzxl+Dn3X39KXr8vJ7I2sIZwBXYZFNwIP524b4+K479ZSFevHEr/XNEG0Jy35qctY7oPN2WFP2WZ9KoO4FfD/SuQCDJXa8/qlSjVRFafi9p3TkLCTsEL2bRITXotYV2KUdEbEiWKVHvQrmL5rD1BJXq27hnJ8f6/uLRpN0Mk7uLuiKPHiOcXhuuIdSUlTi47vQffsOPXFzW4lGy2C0+FGsRg7ygugb/oa7VqiY6My74zbRmVV2b4EFY9Hp8en85zsV4LoY5zJXnSqk4PKTM/LprJZR0F1D5ninU0FjnQuOrcFMUPWHZQB0YNlAO2t3oTryQ15Cf/pSGY3C1moiQ3EPjFklWnj98hHz4m2B+R59GCB82251A56IPxoPQzPPwYKA7aT9gRAGCPbvcJzUOtCZQ5TDY9zIQ8MYJ7Kcblx40lGSwz4cvZA0PK5sBVXeyKg6xKtrWt8uhBFSVyCtbR4TvkCus22Elp8s5uJro9tF2M4pwwApvhup8joO9peCLq2i69Unq3/kaA1ms72SNqJJ2C+1+EAhlwqFIuVc+mixF+LOfnajHTDA5cfAvdJCblstzszVega5AfFlww34VTinNSGIbU0+TMFJ4Y3pulE4ElauCgHq0qjVbcST0bwNRXmcu3Qd+LledLOMPGXATAtbkDDf3Q+cyqj/I7wZSEVXW3Fj6TnXdE8V9IFDmyhVCRvcuT2vRxE2TXKc5pNblqpKhZkDKgmsDSOUYZyvd+4FmJ9ayCEBToXkSfbrHnAjAMT5r+J4NAjCCTV0iU12dwDAqY6yq/cXHXck5nU1zx15+S/M8Nq6OXQERLUSZyQG+xSEdFiBV/nYdPWfNwMJONAHaW7hGQsHA5dzVawEQwwFzCnVPBJC/f
 HALwrxeh
 8UNtZ0x6636RaI41ElgjRvDizfEhGEMGgAV+dFlGmOdC55dq84FYNF4zxfiwEhAOuqHeJw4qNJ61MnvXxONl5L8GRMW0egu80a5SuL20RHFAUabu8fXePnb8ML+lKC1ntPfmugs+z44rtnF/TTJ9fX1Uz7UwH1O6ALyGimNOUtEZGo7r9yC5Sw5/B3mCYxjUE5BGoJcwKQ1FxP3R0rG1aU0itGqzimDVPUwprrnYBKsztSji4yeI2hVs3ZnOOwmXozAFBXIS5SoHoRB2nsSZd0ba1EYeusxw9DURsK6x7H10Ysx/13yBXhr7F9S+UFSCrX1fzQBg1H9HoSRU6ykiSbUWoqw0rDAc1Sb7RKQp06WRMX5cE468jE3527Z9LSihuRL23zV0dnOAdkLYZeg+VRgdF3kaxWldKnbqhCEccqBxu4OvRIkUgIcRITLUeFFfoDjy4GIG20Y8wdv1STA5FRUHbTYwFXDRI7ZNGEH8lCgXjLKRhbmw0PLHHuaboodDL7F9qNBTdT+PjnRTZKVqPr/2MiLvV4pK5o37P9PoAF0Mzawnd3FEB9YkWrJ4WYbC7EiNlW7ud2dXgkQHEf22TmPVciJZXnQ8E6Zhv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 01:33:24PM +0100, David Hildenbrand (Arm) wrote:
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
> Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Looks sensible, but obviously defer to the uprobe folks, so:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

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

--
Cheers, Lorenzo

