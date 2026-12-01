Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80234606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcnyuYa+
Received: by kanga.kvack.org (Postfix)
	id 852546B00EF; Tue,  1 Dec 2026 09:24:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8290F6B05B1; Tue,  1 Dec 2026 09:24:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 765CD6B05B3; Tue,  1 Dec 2026 09:24:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 18BC96B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:24:31 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A6DF1804E4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:24:30 +0000 (UTC)
X-FDA: 85495634700.11.A8BC317
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id DE331140009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:24:28 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VcnyuYa+;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796135069;
	b=glImO9wzV22aLuHmZ/PzJJ+pe2n3tEiiG1OX0foTjTl9x4fvev5/zfWBIQoiZsFDoxjBUp
	yNYuEE4rKOE68c93CwN9vmx56p6198MZwddmikuhmZip/9VnSqdwl89NvhtErACi3hpONm
	94ZqYKcbrlN4xLfFOVyvdeetsCAZkow=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796135069;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OrRHyJzXcn93uHJF+ZCSd1ELVmST5cqUnhpj1vmH2+M=;
	b=uUHOc7ed3aORoU1F+3Y4TjDSNJ07htAGQUgVFH+1uFxm9rC5OOLd7sFY5GOioyhfOXIcMG
	5uZIJjH1vlJ6Z9i7LHvqGxpU+nKJTOJs8CeiN6g2vt7jOYXy9dr2pHkqbpW481M3APS+7y
	z3khJfPJH/yTB4V3iOzm0fXNCAPC0Og=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VcnyuYa+;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C41F40F43;
	Tue,  1 Dec 2026 14:24:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B07B91F000C1;
	Tue,  1 Dec 2026 14:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135067;
	bh=OrRHyJzXcn93uHJF+ZCSd1ELVmST5cqUnhpj1vmH2+M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VcnyuYa+PkRYqm0JtizHslne2nw/bIk96pLEJiNFeGSX3Ljl2uy29euYvYSXm8lN4
	 iiGuHTc4xJ/l/roXNe9A8Ag43gHvJF/eEAAz97WHNR1kvZw7X2etgmoQ7D/184jJ5D
	 /8txpHuvbNBXwuLVpUEnH05EBOReR/Z/5gkjDNVGvlBc/jvKNQT4V38YBiP9QJjl8o
	 qXwS71snSnfVlUy3v/UXsWGTDM0oXDvMKcFRUEF/dVXOxKoWipDxzbIgel7xDiFq9/
	 zVT0WwAE6KVj1bbOZ5tG4C23SrBXTb9i8Wu3IjvDqj7Wn3vYbVdm2676uK7UHS63hz
	 y4H6h5B1fDe/A==
Date: Tue, 1 Dec 2026 14:24:19 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Dave Hansen <dave.hansen@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, David Hildenbrand <david@kernel.org>, 
	"H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Linus Torvalds <torvalds@linux-foundation.org>, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Rik van Riel <riel@surriel.com>, Suren Baghdasaryan <surenb@google.com>, 
	Thomas Gleixner <tglx@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, x86@kernel.org
Subject: Re: [PATCH] smp: Add memory barrier before many-CPU IPIs
Message-ID: <aw7U-b7i5dSPuHvv@gremlin>
References: <20261120224758.04F70CD8@davehans-spike.ostc.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120224758.04F70CD8@davehans-spike.ostc.intel.com>
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: DE331140009
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 5qxq64wqxumwtk19bbnigux67m5naixn
X-HE-Tag: 1796135068-255361
X-HE-Meta: U2FsdGVkX1/ungtI+7XdqDTyJMmwnZUz6XdrAGYJM12l3DkUt0R3N/23w6rnzykLP9tTUG+rg0sSv7MgO+h0U5MJVBkhJDoXdNtZq61y0v9Qb6nkQrJHHNh0CGtOcCGf3HvpHQ5AxLAMmP8bUV1YA6tEkkNpeatmSfLGG1o+zy4M4CNZmeIRDSZn/CUtsXxT+ZCS1wzQ5wQiP2haoVcyBlnBbUIV4dA+MLbRGelwX06u0Ig3ZgP+FJ7l2g8x2T9RheJLXp5c1pkyDQ5RvGClxgq9ji9V2U5S9EGXp8BfjdDHcAa5N6V8Q6JCWMIE649EtJfJ8JClVgZnTI3Yt9rBKoyKmtqgONYnNCLJ6U/Dr8Vk3KeuPo4fGMAGxsPVa0dAi2B0HLz/bD1riTU1NkJWvBHCnhTFkIfbDwFAD131y1RHJ7AWrLy7g7BhgkI7sDpyOTsYX+4PWbZjf7cht08qTqtgCItzWgQsCycC6Y0/53skp2QOpQLj87fJBAvXeD8RbiLumrY57Dzv6APldNq6Tm40bNM+T3Lzr3ngInoWTn2UwEo1HDT8eLj6Vqg+ok7Qk5mWQr9NuyH7bOuGNzHSEm93NoKy0tgw6l1rFIcpWANPqJ9kjI8rafUbSqJl9Y9CRhjVK951DcyLy+9XHwTxFLBHAzywmLZZmBw3XrbS8y91aGKMMBIDKXAmU3/pQrifsBCntQh8wuOHyZ3vYbPRiz/c3yEGRXgV7YEelOPzcvLg/PccftnV7BzXfE9gvalndMxarIu3qem3cZt3RXIMC2MRHM4EutwAYhwpGVX7NGQHWibXwatyS/Mgs7bi6iETfL8yxie1rI2UCuF3PULlFAPoYPQ/yR4RiZnA81uXmqjKr2hNGuoSVpgx/HHrTsrl6o4Gtk4Di9DYAklIEoiyUZAJsOybD8BAOLBxr02ESB70Q95VV+zeMtyqtmy3epHcbR4Tvl5uk9A80ZM3HBT
 ITo2vEXk
 eakOaYgWVER97VkjDV/0ysnJ5IRI3DjMSLRJci06b8rVF6H7crZ21Gqr8MtSF3DG2bOwKMTihaDEWlw9sQKe0YHH7npwB6kMbAIxvrWFU5XVtlQT1HwHsTOoKJolq1WHi7ZgjWktTmOMkPlH1W2AeE5h/Pa6xxOoekl1caJeul5SkyJRDcyMsgvcdOpEF4mOBVfJl/yFvq8t0RUPIYF5CNLVw3qdsK2uLdtxx1iRWaGVj974TcqTGnXqZFmRlCS/Q1xDU7bIp8iLZM3wEXl5aQsCOU8An49eaBjezjgmnbiS/A5bIbxtEbnNaEZpkOi6nkYby3GRMdV62pULgkBm7r8k/V3FOQJgRZzGQ5tJJt0Mk6Mp2+AY4yTwyFqFoQHutdjAQCW/n0W9ItblmlC1lyD1lolCF7GzpbVeFMnChKpiLKFknbBlrZKEYDhllv//2bfOnIgo/wKLpH7uHSnYlteSeWPFUaAUzNJVwN/aLTy8Y8F3bxIZvDCPBUgoTBTBBUVTK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 02:47:58PM -0800, Dave Hansen wrote:
> diff -puN include/linux/mm_types.h~ipi-mb2-generic include/linux/mm_types.h

(Not sure what all this ~xxx stuff is not seen it before? Some quirk of
git-format-patch or such?)

> --- a/include/linux/mm_types.h~ipi-mb2-generic	2026-11-20 11:28:32.779744056 -0800
> +++ b/include/linux/mm_types.h	2026-11-20 11:28:32.785744556 -0800
> @@ -1514,7 +1514,19 @@ static inline void mm_init_cpumask(struc
>  	cpumask_clear((struct cpumask *)cpu_bitmap);
>  }
>
> -/* Future-safe accessor for struct mm_struct's cpu_vm_mask. */
> +/*
> + * mm_cpumask() - CPUs that may hold state derived from @mm (TLB entries,
> + * cached per-mm context). Code that updates per-mm state and then notifies
> + * the CPUs in the mask relies on:
> + *
> + *  - A CPU sets its bit, then a full barrier, then reads that state or
> + *    loads @mm's page tables.

Slight grammar tweaks (should read as 'relies on ...'):

	- A CPU setting its bit, then taking a full barrier, then reading that
          state or loading @mm's page tables.

> + *  - The updater has a full barrier between the update and reading the
> + *    mask. on_each_cpu_mask() and smp_call_function_many() provide it;
> + *    open-coded mask tests (e.g. "only this CPU?") must do it themselves.

I think this can be tweaked for clarity as well as grammar fixed:

	- The updater taking a full barrier between the update and reading
	  the mask. Some functions (e.g. on_each_cpu_mask() and
	  smp_call_function_many()) do this for you, open-coded mask tests
	  (e.g. only-this-CPU) must do this manually.

> + *  - An architecture that clears bits must revalidate that state when the
> + *    CPU sets its bit again.

Similarly:

	- An architecture that clears bits revalidating that state when the
	  CPU sets its bit again.

> + */
>  static inline cpumask_t *mm_cpumask(struct mm_struct *mm)
>  {
>  	return (struct cpumask *)&mm->flexible_array;

FWIW though adding a comment here is nice so with the tweaks:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit

--
Cheers, Lorenzo

