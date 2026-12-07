Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3744C606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJDAA7+M
Received: by kanga.kvack.org (Postfix)
	id 1621E6B05B3; Mon,  7 Dec 2026 08:15:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 139BF6B05B7; Mon,  7 Dec 2026 08:15:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 076936B05B8; Mon,  7 Dec 2026 08:15:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DD8F36B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:15:58 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 72DD21209AE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:15:58 +0000 (UTC)
X-FDA: 85517234796.19.A53BF09
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id BAACB8000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:15:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gJDAA7+M;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796649356;
	b=PtEwppTeKk5Rct+7iuW10CyvjflbDsSrRR4rBlOs+FRkiEAmS84frUEkIrf0E4a4HDnIwT
	JKeBFjEXDmiVBowQ62mrBVBH0LHYLEYpy0vZq1gpcOg/G9hLVEzcee93YJRqskpydAh6TP
	g0vSFWONqZGsTHuXMkebzH277JI/GuM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796649356;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pUGiBErlUZtNtehd7XYLfBuvK/MBhDF8qbU23efbPgE=;
	b=JwKWk+AIxjkNfcU9BDnVXvEv7l1KIYqjwv6WPyPOD/2K8XDh726jkOdSYLv3fcfqTYH5Y9
	0b8wsx6N7lfBxD9xU6926J4ys+lgOSf/Obt4MDZSTwM1zIvqV1OlMoYfr6+miXfRM/8YaQ
	Nalou0e/LPXA+xgnFb63cfQvG8K2FWU=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gJDAA7+M;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ED35B43F0F;
	Mon,  7 Dec 2026 13:15:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7E9F1F00A07;
	Mon,  7 Dec 2026 13:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649355;
	bh=pUGiBErlUZtNtehd7XYLfBuvK/MBhDF8qbU23efbPgE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gJDAA7+MoV6/7Ss53xqf/cHVfUFjZCpcMPCyJtwtko3DL/TxirqHEfaZqc9U9Yn77
	 YepqFbMd/pfIov0mt1B8D9RcVAWoJmkyFE9EdAB44EEbzakKOHU74ePqEMeirBN1er
	 HPlGUzA6ShdvA8NtO0ixy0JguAEiDf+oL3Odtg/arb3znvqV0uCnbItADZ9y/LtN8L
	 8Va0aHq0NKYFWHXSgmQloveaGeOid7C257RQeyenz/V2niY2PWVs/6s2+liIe/JVy3
	 1QQRw24smn0bE+xmk43UHuK/6PSxpoGfZGyVCAeLPX/38aBnbX4cz79uR5+uhc5vf3
	 M/kz07IEXLnPw==
Date: Mon, 7 Dec 2026 13:15:22 +0000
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
Message-ID: <axavpllDNsPsFIsv@gremlin>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BAACB8000C
X-Stat-Signature: um6bjpdqfkt948hnw1bwy8jek63ox74f
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796649356-2794
X-HE-Meta: U2FsdGVkX1+QxF1+D2ya1+d1PSBGwF/3EzOP4aPerWHUnCA9A0IQfqGLVbXW/IVukiJbaHhTzm4eN/YnQnWBINPesmkKluwk9O9YzeWkE+3je7rr60XBycXpJxVKl2PJ5RnCjTxjHItqkd9ckxtG8AxvxiylX5B5o1+dwTbaXglP4aLMoKpDFs+9/i7s5SeXzPPGSxr+Tuzhr0OtrCFxyyPhICGSDe4a3QQJ8/7R333QIBru2kO9v6Bl9U6EgwYL9tYtfOddf0dzjJ7bZt/A7UTV+1xFN69D6viAEeTMLX/f5kn6UwykxPccL9t4zJDiq+pp5C5av4eb/bCk1F65D+s/AWXbV9PTQ/6TcfFB6C5oRYacukbrq5P3iyeHowGCDRJ2eYzIQSBK/ACHK4Wl7J70kF6b9xGdGBUwvjr2srMQ8t7wdEr1/wY7x+ZJmp9UlEcU9NwFjGBp8Mkza/CRQH5dZs/2TUR7XmzH5wQBK312uTVJe5eQfyDFoC/4udHoF/ILh0gltqX+jXvMA5dyb24dxh0srkWP2xzYweEfzmGAkw1+i5tAedv1n5gP7gOTB/hwJEtAicjpDDyk9ZnSLAack2FhuyHmTgf85i7TyhdQkzkMIZBhRrUAPkXOB2/V9BaA15XkLSWJ6mQsEhzqF9Ny+cDJYqLXeJVuM08MxHdR20Fc2tDEAplsku2K+acq5BZdrBy3/ErOYZPOqrU+AQVqvejkY5za2U5vggLolszwbD40JaLj1AsmsZzbuj3A3S/mff1k/QZIy4ZLOlDszd/jO/YunHGQrQ4eXGUuo68BhKgqfpabxEXcLytDwKIhVuGoonAZuJN6ekjb3yfh6nDes24WoKsPM2k7MK2lwuBNy0sSu8q+6zMXMH/WYufVQ2MsRbTnFUqCU6CQvvSR7QX64yUmFbLBDjnyVfjZHfITTMkSH9YeTAxlcTOkntIEnv/a51yk470yNyM2zuH
 +jStTTLy
 FWnEHgBhuccv86nX4Xy//dODLhJBTBGZazwBP1NN0l+nUuG/3/ECBuqOxIAK0HQbZ9wIra2dgk2DIPH1hrfjHUIC7X0X6A87tU906ZT3OoMM0qWzHeC8EGR2OZ+uGdvnYeZLQZRuRBtjLVod8uSOtxKVsXknckzirWgWugFPoiGtBqvUP3z/zjI890E2jKY1/VjQ9TBiaVPBUrISdHEhnfnz6xlCvZv1+Xth6X8zzIdH8apo7+EFhwJQAu+46m43mQzcb7CqxAveNN1rnyFV6J7Ox7Id1pCO3d9pV+tRJ4oy05jceUkin9mskfN2HlClvX/CUhXR/7/1lMxyc72iW3SK0E2fl3s/gS1UjXlMU9lb1EmFOmgHqb3D71xAPttttjoAm/4iaFgBS+netnEmuTYZ2yKb4XXShUpd/dcYprdS1TVck+VXCV82UwmTA/2QqVROlw4k5/7fr49T8TllAka85WTutPgU9Gh2UAWingIAD4qjaheRkERgjh/n2jAu/eI4se2HLblVo9XASltZKDEQA1sRA3zoyvyh2y08Ff5iyW/Ya7gLjVpHKrG6J5ZHVwHC32R1rDkN29679rb4c7luzR2S1XJvCidZX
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

With the __always_ineline change below, LGTM and:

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

Since we want to address the folding compilation stuff I think this should be:

static __always_inline bool valid_vma_flags(struct vm_area_struct *vma,
		bool is_register)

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

