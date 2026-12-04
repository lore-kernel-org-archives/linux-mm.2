Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14AEB606A687
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYUNLz4I
Received: by kanga.kvack.org (Postfix)
	id 3390C6B05B3; Fri,  4 Dec 2026 08:28:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 311686B05B5; Fri,  4 Dec 2026 08:28:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2273E6B05B6; Fri,  4 Dec 2026 08:28:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E03536B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:28:08 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 381011C3B74
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:28:08 +0000 (UTC)
X-FDA: 85506379056.22.B14A344
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 7FD43C000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:28:06 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XYUNLz4I;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796390886;
	b=8o0REAXdb7E96c6Vi+7M/mLJEWTbYbHE6PnujI2O/VAWPR3JObiu4CrK9ContG7CBFvfJ1
	TTv4SSGosnyOo6uvOjvvZN3A9MUwILsw0IdHSOCg96Eo25TeueGCPF+r1YezeDX+MGlqPz
	e5Ao7dDDCw631z4+h7uw74RddR9Ba1E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796390886;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9AAo3ciqtrRuwc2jW86Ce/5vDF/vxVjVCVIIdjq/N4c=;
	b=s2nCp/Bke3GPWHlNvXXzmLifpWob46MxdNd5loO8lGrrGSyE9CnIfbSZhCjKeAeoROWMDK
	5qdKEUIV5sCj9gfWhSlwjmaQhRFN/1Xt97QsBLRVeNa0fued0599X705np+1gs8rtTdKda
	qGsY9kJoifSeZD7mDPZ9UBRvBEpmSuQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XYUNLz4I;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9E8DE4490A;
	Fri,  4 Dec 2026 13:28:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 455441F00931;
	Fri,  4 Dec 2026 13:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390885;
	bh=9AAo3ciqtrRuwc2jW86Ce/5vDF/vxVjVCVIIdjq/N4c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XYUNLz4I0kWxzdA9eEquZiXN7/5VnUtCBoKYwJWYaXssWbWxhoWPMHlCb0v5Ry2TG
	 ZAhYJPmqzkeHaqc3TLuCd8QI162Wrz8SiHmwWep3xegk7w90Q6WJFyBhcWyZyQFhWv
	 Pe6dVj6TjMA80cByOv7w+kvXalGb0I0tmGdv/+R1SNmDeJcz4uYI/F7WAw1/rU5V2A
	 lmyclgR2dA2cIxxda8i1C2lubqPw75zR/+kXKMLKBL+StW1SkwA6oCUE4Fe35kz2dl
	 GRT1P4dVzutYvVDHifocXyj+81es5lKS6ZxgnSyAQSDRtPuelhE8Ee7OgE+Upm0Bpx
	 SOBSuY6BCMzvg==
Date: Fri, 4 Dec 2026 13:27:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Jan Kara <jack@suse.cz>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-mm@kvack.org, 
	selinux@vger.kernel.org
Subject: Re: [PATCH v2 2/2] mm/memory: store the PFN of CoW PFNMAP mappings
 in the anon page offset
Message-ID: <axK_vSfKpeyLaVvX@gremlin>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-2-2e06735c100d@kernel.org>
 <sashiko-outbox-249809@kernel.org>
 <c48802aa-fd04-4d5b-8e8c-b963940f9f66@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c48802aa-fd04-4d5b-8e8c-b963940f9f66@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 7FD43C000B
X-Rspamd-Server: rspam03
X-Stat-Signature: wgs3wkoyrn7cqckkro7zcjourpur67ga
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796390886-807028
X-HE-Meta: U2FsdGVkX18Yn6quPjMrgEcB+yt6wPtEaTx60USB5Me8ImDoeGHH4DgcDWkbW1mdjInSh1uEDYwo8z1iRYhTZY2GT5Kv8NA/zruVCl4uEb2eqbjbO8qmfzN8bW/kPZBuEh/4pNPMexOzCztbOanrpkQW4ukaia3Jiby4EsbTFvGnT+klNYgnOkcFrez8Y3j70EyM3lCN3LWSpoGXX1Z5AMU3+klo1e6ZqTiEFR3RiqMIpJZWXaP6U+CRGJvpDjJ7S/+A+FgCVRmo/qWOeSgrjjI4iPAmnR9xQr7IruFrUOxP8WV6c1yC8rjRWGGqZZx978Li0AFRySXK2B0hFG8L8mfKKWtuQV06M6jFX0uHLH2G8jBm0y9yhLCB1EDSqBX9jcILWhWBAmDM9MZ+oJxi6BvCftJqbgegeqamRSCQIjI0uD9O+PWfCVXcFBG9SMNLVLUWSGr8H+B9ElEJGrOwogkN8/HxNp/a1mVmAcELbXI+ZSHJ4V9lgw0ft7Nxidepna5C2QIDKVrLruf7w0NccAHfJPyg9rLhc09KA8h0dhNvcQpCKzaDdhWKi7jZ3AIy8siLGoUoNoYzjFxoeDrOJ4Pkcvk7gGQCA6Ld3Mnr8IkeZHyYgvpum+g8DJBTgiqveHCskoFA+lPA/Zg0s/NFVI2WhOo+h0chTvnmEgXoxYiX/d0t7rDgFgLhRVclHkXy9x4HdaAtiYHvFoJexvxQlWACiURMpiTU5H+X6Ux0+5EudgPTUdOklP8sfGn236fL/kd5NPzZ2KFw1VGeEsN8DyHZqvpjGAayP693kpDmMOi7vSm4onKLajg+RgBaiDkz82FDUCqWxMvpvl/XbXiBd3JucufJKyoEkFK3vC6r1cWpwoULzGtgujDz+uPaPx8RygGoCk6NZ8K7sq1bYTQ9ope0QWXdKGs+XoP5jrPYBdEdM9GrxqGhFcLitf04Y0A64/Yoho7TJKV0A3+5Mcj
 QpXU9JWy
 7Md2vAiluxKk9Bk5q7kO+qhlW9lXjDWGLC/dZ5RShlNATWRqb4U/v6RCpkVMfOmsWEfPhDxadebSKGT0+lTkQojUM9gwDAgkch9U0Wrn176O/s+v3+ln1pADO+dDiYSIA2vQHPu5tX/7x9FofDVH/XCIkTrGhQ7F7KvkF3TyjHXDG0tM737sg004bZ/G3X/JOHnG3fRSDkDzWjVBtUrJeAOBG/KbVW+XKSQlfHR7e/A1zKj4qZfOLkixrlY3jAdShAuJTM6TSjdLLusLsnHCCFJncpvAMtmy5oWRrHPSZJW4sYmTmQg6qhnTgPgvEG1j7TsWx1nDXWSIqkogqVY7LjCiIlZekJfhEuM2XzmO3Q88GFFjXV20koB61woU8eeK8ZCjchPH4kBpiVHPg0PRQb70bRVkgsVUuu4UJZLctmRQTVSPA3d9kMBbPKLVSSbQ4VmcxO90teqQJZMg9rnTL0WEy6zv2d7wqspTw98ZoAL3C1xbHqdwdQCapS4KIIrR7uajBL0/NMTU/E9Xj8sPWOluI5jBuAIVg1Kd6dnfbf3BMAjb/Sy+HH8I2mthjAvU5FDG2uKDd1y2coR4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 02:05:07PM +0100, David Hildenbrand (Arm) wrote:
> On 12/4/26 13:34, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] mm: vma_cow_pfnmap_pfn() calls linear_anon_page_index() when
> >   vm_ops is NULL
> > --
> >
> > commit d7059d46ab28e030b7a6940fa6aec3969604cdc8
> > Author: David Hildenbrand (Arm) <david@kernel.org>
> >
> > mm/memory: store the PFN of CoW PFNMAP mappings in the anon page offset
> >
> > This commit stores the base PFN of CoW VM_PFNMAP mappings in the VMA's
> > anonymous page offset instead of vma->vm_pgoff, avoiding leaking physical
> > addresses to user space.  It updates __vm_normal_page() and
> > remap_pfn_range() accordingly, and keeps copy_vma() from resetting the
> > anonymous page offset on non-mm-managed VMAs.
> >
> >> diff --git a/mm/memory.c b/mm/memory.c
> >> index 90fc7c3951247..d11074b461e14 100644
> >> --- a/mm/memory.c
> >> +++ b/mm/memory.c
> >> @@ -649,6 +649,30 @@ static void print_bad_pte(struct vm_area_struct *vma, unsigned long addr,
> > [ ... ]
> >> +static inline unsigned long vma_cow_pfnmap_pfn(const struct vm_area_struct *vma,
> >> +		unsigned long addr)
> >> +{
> >> +	VM_WARN_ON_ONCE(!vma_test(vma, VMA_PFNMAP_BIT));
> >> +	VM_WARN_ON_ONCE(!vma_is_cow_mapping(vma));
> >> +
> >> +	return linear_anon_page_index(vma, addr);
> >> +}
> >
> > [Severity: Low]
> > Can linear_anon_page_index() trigger a spurious VM_WARN_ON_ONCE() here when
> > vma->vm_ops is temporarily NULL during an in-flight f_op->mmap() failure?
> >
> > Legacy f_op->mmap() paths like drm_gem_shmem_mmap() clear vma->vm_ops on
> > imported dma-bufs and call dma_buf_mmap() -> system_heap_mmap() ->
> > remap_pfn_range().  If remap_pfn_range_notrack() fails partway through a
> > CoW mapping, zap_vma_range() runs before mmap_file() sets vma_dummy_vm_ops.
> >
> > On architectures without CONFIG_ARCH_HAS_PTE_SPECIAL and with
> > CONFIG_DEBUG_VM enabled, zap_vma_range() reaches vma_cow_pfnmap_pfn() while
> > vma_is_anonymous(vma) is still true and anon_pgoff (the PFN) differs from
> > linear_page_index(vma, addr), firing the warning in linear_anon_page_index().
> >
> > Since vma_cow_pfnmap_pfn() already asserts vma_is_cow_mapping(vma), calling
> > __linear_anon_page_index(vma, addr) directly would avoid this warning.
> >
>
> Apparently this can happen when the stars align. Not sure if we care.
>
> @Lorenzo, should I just use __linear_anon_page_index here?

Yeah that's fine maybe just add a comment to say /* Once in a blue moon < blah
blah what the AI said > */ or what not to explain why.

>
> --
> Cheers,
>
> David

--
Cheers, Lorenzo

