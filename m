Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26C1E606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfHyUHSB
Received: by kanga.kvack.org (Postfix)
	id EFCBC6B00EF; Thu, 17 Dec 2026 11:35:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED3A16B05B5; Thu, 17 Dec 2026 11:35:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E106C6B05B6; Thu, 17 Dec 2026 11:35:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 77FAD6B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:35:45 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 08E7A40374
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:35:45 +0000 (UTC)
X-FDA: 85554026250.07.437CB7B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 41A914000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:35:43 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DfHyUHSB;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797525343;
	b=bUIAmIWkR/Ft+tXQxHeqp9QZGUCMwKFMERMryCzkQyMKbAjsOx9DqSHDS5gvoJ3GiLmNOr
	n7N8qFjyL25y3lzi7Jic2BsiVWm74iMUgYg5ew+733I99mnZ4mlCHVfbNMREQyK48/Qh8D
	IxxhT2jPqZbMhVS0gslUYD+pvE8UlKA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797525343;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Uz2F59m0+VYn206t5ks9QAHz1q/ZVO08WvWR4CbT0QQ=;
	b=ZS6SkzSv/Gf1crENjAj0+6V5rZCHc+XtCH/4SKcUuax6tEEoLixEYNe3KMAo3R9iWwzGhF
	qfZaTqYp8kZozhk+oqvhATx4ACMxs4Utedv2hHjNsLtp+DfEq5Xvel9QKael7+nD4z/fu0
	uskiLb52Br4Yi8RaM30t5QxW6ypnB2s=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DfHyUHSB;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 67B8840062;
	Thu, 17 Dec 2026 16:35:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4B71F000D9;
	Thu, 17 Dec 2026 16:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525342;
	bh=Uz2F59m0+VYn206t5ks9QAHz1q/ZVO08WvWR4CbT0QQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DfHyUHSBBJroHMKr7Tp8U3twBWH+8yvdaZ2upsIfW1vc3AwXBtSQciPnYyMzcl+33
	 ybtX3Bp54kMnyEe6TaT/csX8Dx+rI6/5GFOJLKh7FjrfCLceJfuZUhOPS7sjrZOSKv
	 eCe0Xn6ezuf0IuTzAz75oRb12NXHMl46hq2+T8NOBtZVRKN+3tMeLPfimghOyCXuDu
	 vPv9oDRT5pCSX3uhard4hrXGyvzw9pcFHWoYVnmgwZQEiva+Ht6YSFQ5rUhxIVeGF9
	 ubzklilCZjAMsGoIhwSFM3IEJMoXg+Wzuld2gMBRGeXG11T1K3IExyRjMq8unGxOcs
	 ZFHBySB2i9uQQ==
Date: Thu, 17 Dec 2026 16:35:37 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, 
	Manas <manas@hacktron.ai>
Subject: Re: [PATCH] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
Message-ID: <ayQO6l2_dwN-_ppe@gremlin>
References: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
 <sashiko-outbox-275650@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-275650@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 41A914000C
X-Rspam-User:
X-Stat-Signature: raeuizpohsxrr4z319hib9eunf3656ow
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797525343-803326
X-HE-Meta: U2FsdGVkX18Zh+Wdoa0fgFfRlCXugSkDncr7CivBoUVP2aztA2Al6cTCMwcPwqjxhrCzxRkQqkf2Qh7Tt+2JgFCRzN7rEB07UWjvygDt13srbqlsAPa9CJTnMiO+TLeRStTglebIswhzAHw7dqiQwaWIa3TOMtnXf1OQZT7FAlaPABGAxR4H0SREMX407jzhS1o7eI+SIjyfhWOERdtksKsLNa2L4CZPjD89Ja0GITI7Kx+X5qZQuVTYK4ly423k1JyDeIfgfHkztoaOjNlCGCycX8tywib4+uQe7ToEjUd+AljyZ/S1qOFSHn64Dgyzu7oSaFy/kayqdQXrvgYXuzr/u7GQEq6cOnrNdno1LkpNJZ48EyyG5U0Ir4efxov5mOTHyyrvGWLidObSFgAFqIjvzSt2rpcxTA36WHz5uHfkQSCVPP/IBByQgBH0ANPjJL31qlUpM1axxWp97heFk54semR2SkXBc1zQ9vedlqp2WuF7zEaXNQJzQzm4VHryBmU61tt3MJhEEXcVim078f1DYBJ63JBzMVdasIO65jzl3FoSYCktzem4lmsVeAfRHR4qNhqXWoVn6sQk+IOh/DvUavA0/kWDn+GHdyYI3oxk0e2w0KQsb+QtTmkJYprFycn0y7XMpeMH6kfi3UQfyY8i2M2lTcrNQ/LHng15hauTWV/e+38MQrxBGL6+vzRw5BAlyCueeuUjea2uc91UgC0/wKZUD2NyJYdvIZWFy6xP87i6ZcbyoFEtsvXt4i+I8vFd6pThQoW9yE+QrNwvDwj7+OWhvmoKnpVifBjVQZtbXSt6dmReMCvmMS5cDmCqlDDDoow+SsM9R3y+8zUkO/gfHhQfOwkqVxka5IqrwhlM2OzxtCGtzVB5smd7UEPG4NaNFddSZseraUTIwhFSWR+cVHAuXm3A6HH9JhTRGzhETKIZPixOt/2NNQvuLjbLAirrSf09+3sXAr0R5Ik
 7nZbVwmY
 WXOLqu+AdE1yUuwMVbuaN0f/mrqDxkzz4uChBmFL5Vk4xL9hgeUuHkVbLti+RKw+QI8XUosVelA0pBtnojPe+edX4ODqCak/FFc8Derfc9j7mo+TM9sP5h67uE5sgcePTIYGCMlSaYbmyQXpuhZce7+OSo3aIkulLmmKx1Hk75j3lzHc2/sGVevXR94TGNg5d/PK1Dr6vMwHuFG79n8mv5+djwX5eqVSoiaUmykn1VjqbGmwqKqaKRKZNklJtKLgauBiibdx3Y4OwNcS9/rGjiow1fE9ScEpg8o+FOeju80ErnoliTCl4rCqwCSH1zb6FVVr/MSiInAImaxUbfGUh6ctKQC9CwcfbNClqMsRHqzemuGRNeJLqliA2pfUS+s0cXeoJksRlilSfAcdFSTPCxDRO0eKHoAp9Z8J+wv+5V2zJ64Cl26+0CLb3UVzUVFp1rpPi4zzypLHE/cWO223QcmhvD4koJUD8TLGzE+TuT7juIrdWPja2j+9TN/6jn3IlJW85nwG7H3Avyf3HDX0T3MFKpitpQa5AAwSERis9A5XZIJT8cQWbhvhHszfY70VbqkuRks8fzASvA6qfmp1fTRQyvDxk9CnsLmJMoq5Wq8beuL0i0cuf8bDWba77Os4YSRBA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 04:27:06PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Critical] mm/mmap: dup_mmap() corrupts vm_pgoff on non-anonymous
>   wipeonfork VMAs
> --
>
> commit 1952c993644e8c9ac375abb73e72731cd6249df0
> Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on fork
>
> This commit resets vm_pgoff and the anonymous page offset to
> tmp->vm_start >> PAGE_SHIFT for VMA_WIPEONFORK_BIT VMAs in dup_mmap().
>
> > diff --git a/mm/mmap.c b/mm/mmap.c
> > index 7618e72766a52..0471c8d41b713 100644
> > --- a/mm/mmap.c
> > +++ b/mm/mmap.c
> > @@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
> >  			 * don't copy pages for the current vma.
> >  			 */
> >  			tmp->anon_vma = NULL;
> > +			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> > +			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> >  		} else if (anon_vma_fork(tmp, mpnt))
> >  			goto fail_nomem_anon_vma_fork;
>
> [Severity: Critical]
> Can calling vma_set_pgoff() unconditionally here corrupt vm_pgoff on
> non-anonymous special mappings?
>
> madvise_vma_behavior() only checks vma->vm_file and VM_SHARED for
> MADV_WIPEONFORK, not vma_is_anonymous(vma).  An unprivileged user can
> therefore set VM_WIPEONFORK on special mappings like [vdso] (installed
> with vm_pgoff == 0 and non-NULL vm_ops), even when sealed.
>
> On fork, dup_mmap() then overwrites tmp->vm_pgoff with
> tmp->vm_start >> PAGE_SHIFT and skips copy_page_range().  When the child
> faults on the mapping, special_mapping_fault() walks sm->pages for
> vmf->pgoff entries.
>
> On architectures where sm->pages is not NULL-terminated (such as arm64's
> vdso_pagelist in __vdso_init()), this walks out of bounds into adjacent
> kernel memory and can pass an arbitrary kernel word to get_page(),
> causing kernel memory corruption or a crash.
>
> Guarding vma_set_pgoff() with if (vma_is_anonymous(tmp)), matching
> dontunmap_complete() in mm/mremap.c, would avoid corrupting non-anonymous
> VMAs here.
>

Sigh we will never be rid of 'special' mappings :) (this time VDSO, et al.)

Will respin with something like this.

> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org?part=1

--
Cheers, Lorenzo

