Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E8A3606A336
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vs91V22h
Received: by kanga.kvack.org (Postfix)
	id F2BBF6B05BC; Wed,  2 Dec 2026 16:04:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EDC706B05BD; Wed,  2 Dec 2026 16:04:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA41B6B05BE; Wed,  2 Dec 2026 16:04:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4C43A6B05BC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:38 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B31F01C3C24
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:37 +0000 (UTC)
X-FDA: 85500271794.07.C53DBF0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 04D3CC000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:35 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vs91V22h;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245476;
	b=vIa6uFH2fy+v+cXDUzCvucgh8WXYwahXfZvCBIsXlL11MldDQQjOA3t8L84kSCQ2TlRdc+
	L1UUIw6NGq4VEEtOb4wbB1A8/GyXJ2SuCogJiEqtbbYGaL8MW5x8SjL8PSGV0CA0Y8e5pK
	CFq7QiY43TUTWb21D0ftU8MlE4l0HrI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245476;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2Awvk9QuZ7PsNcvCuda7iR7fjHekUm2P+vdokTVO3+o=;
	b=sRIvZ1R8h8adnIfHv8GPsqm175XLo0RLiD1CbQ7k6vL001AvqPAILu6rjXw5ymfjWEIYav
	z6hLue2ekvKRpEOAesVkzxMm2VSfBOkt2II9PgHgIrqq4uBlrWsrNGF4CYEwhdhUY/cCh+
	eTCU/u24Y3rl7BDTPEsSKFsm1g7bIM0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vs91V22h;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3187745715;
	Wed,  2 Dec 2026 21:04:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43B341F0092B;
	Wed,  2 Dec 2026 21:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796245475;
	bh=2Awvk9QuZ7PsNcvCuda7iR7fjHekUm2P+vdokTVO3+o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Vs91V22hACaABxkCcP/PcFF0q41ep5AGYrHoDVgQ2x24Z7iL+9PKED3NRFqxlOXvT
	 4Tw06ih18UPQ5p1Fnxpgjw+j6LefE0GHfCaQlXwnZBMr2cS5tx8KXP/S11+yGqeJxi
	 V6wEwBRfn+Rcn4VbEZtT4jPSgfyzrFKaT68gL/GFYswWXGQz0bqqe7gPLxpHh374/N
	 QABcIyUJsyfeYrVY3zUQR3wvZr+uKCIZljGNSC7cN5bkf+V7TDsMyNVS8g8m62bOBo
	 hb813B33sjV7qGXTc7pxJ5RL9wPoKPt+rKDuaiDsWqkgJ8i9e7dnbtwl9+xxOi3+Rk
	 7D4Ackn4VwX5Q==
Date: Wed, 2 Dec 2026 21:04:24 +0000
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
Subject: Re: [PATCH 2/2] mm/memory: store the PFN of CoW PFNMAP mappings in
 the anon page offset
Message-ID: <axCFJKIR6Ff-AvFw@gremlin>
References: <20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org>
 <20261128-cow_pfnmap_pgoff-v1-2-ad3733299f24@kernel.org>
 <aw77YIEHrFcxsS7Z@gremlin>
 <51d348b4-fa35-404a-842e-4e1c34e63a2f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <51d348b4-fa35-404a-842e-4e1c34e63a2f@kernel.org>
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 45twqtqj9yrqtfphh14srgsx5s86g185
X-Rspamd-Queue-Id: 04D3CC000C
X-HE-Tag: 1796245475-576259
X-HE-Meta: U2FsdGVkX18mOmRed/omEZB/GLDQP8vN9UbDpn0/sd1QH17acbksPnualnLBzapN+mLwmbiT9zcKMlZAaW73rmZEiWMV+4zqmHa8x7f3EG4dOjIVl82whvVYE4pQi26eR5spcWQyoFRBi12/TJObQ6LD9MhCRiX6BdNNEmfEFGmzCF97BUtp8NN+ijj8rUwThraUNzca8R9EaNzEzjzFiqGQR4X8+A4p7Pkw4UWt/539ybZkF2cr5HhnKbX0+7Pig0GFQg2WXmvmXPm3I6R8rehIFJAgPREeYvcYR52RORa2q38G4ql4Bb3aDjDU7r2i0tQhmGjPpdmHFKMOGG8wuk0YIQvMo6IWaaV92YMxiFtXVplNcM2jLTpwj2QZcTzocZJ6UgQLkamaFxuAkL9H35yFkbz5obLNjpMSlBLHnIkqVmQkhC1Tx9rIvPHzxB3G5BXimPIlqBJpcDZaE0ebQ0RpHz2VMkJixeaiUTZmnXfqBCG4W7m3ErhJzWS37QBb8xL1gsHv0D1LacuKIcxI/jbbz57z6j7DPYFKC8HOvFQ9BM7kz8vvbYxGGCzUSLfCGi2XdV0TOmCV7WH98tdsBpj3VvSynOnmTZCIWI+5jKUieDSthLVRWEnnfWApDYndgUIErzUogGFqInJElO5cw0phSt3hfgTcz1MgVqxGomRJbwSg92wvruKUj7v0IbNBGCpe1UbkynjA0UClgFw7sjt584bgDl/6DWkGWq76/rwCauhKfXr8gB2CjYn1T7XgkbeLQWj1LW0J2y4pJ37oii6vFRcMneS+oSE1W8gbO2p0JH0+YUNIW7/9+7UZXGBs0G/lfV0EpwP47+8rEfcHWIV4yY8J1rQ3X5xcS6bYj4ryruGRqpPrZ3BHClM0EH1ht6exAcXC6SsWjFfU/r1OXyBLKh9G8vfb1ZRrm/4NOvYI9Jf9bRyOZIwP49utRL3jWGg7rP0QKFQk/WcOgMH
 DNyADPxR
 EXb40dBgkVuv+iNh8loHavyCgFM2kEn1FgjMlM7g2nkwyEnUJp5Xql9rMN804Lz127hhcoaQneoqvGJyWCNSKlORH9Xu3wu2Quz2kbTNdwc5L9uIRxDHOlCnvvYl72MyStv024eyPOdMeu1vdhWl0bESzkR8pgZrcw1aP/A8HBsgTjPdR6a5HLPOVUFI0oFIT4y3VTEV0baZalja86hbCheAK8H8JMZoITjivIHF9DuEtNzEY2rqI0wGbCXYlIOTTD+BgXSk5Y7diSBO6/7LyXJIjy8jdFG8oNVXaKmllmMFk4lbQ3hi/Pf9DvhTAS83vlCslCDTjzLVfjQgm2fnn8Dz8kbNRj2risz3NP1Lnjq89Ens1ovS60QnfUt2Nj+nUj6xU5aCUabLwHBU/mACckcMPXqr91wU9baxGLdtonkiJQd9oLU7eoVuFCVf56vOwY0qD/LnLkz8AfGxJqihptlTt3eLBWFlYeMI0A28DYC2LktzQO4nFH6+f+GMkYuEFHEer/5km5Ur2O0gkK77l+BuW3Ib90cCWSB0/jUI0hezA323wxYWggvCE1A2Y90yGjUN1zUbOY3NNqEM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:07:59PM +0100, David Hildenbrand (Arm) wrote:
> On 12/1/26 19:25, Lorenzo Stoakes (ARM) wrote:
> > On Sat, Nov 28, 2026 at 11:15:11PM +0100, David Hildenbrand (Arm) wrote:
> >> remap_pfn_range() and its mmap_prepare variant overwrite vm_pgoff with the
> >> first PFN of the range in CoW mappings, such that __vm_normal_page() can
> >> reliably identify CoW'ed anon folios without arch support for pte_special.
> >>
> >> However, vm_pgoff is also exposed to user space as the file offset,
> >> through /proc/pid/maps, /proc/pid/smaps, PROCMAP_QUERY, PERF_RECORD_MMAP
> >> and the NT_FILE note of core dumps, whereas /proc/pid/pagemap only
> >> reports PFNs to CAP_SYS_ADMIN.
> >>
> >> Consequently, such mappings can leak physical addresses to user space. In
> >> particular, since commit 8be71e1ba093 ("selinux: mark status and policy
> >> inodes as immutable, drop status mmap write checks"), a MAP_PRIVATE
> >> mapping of /sys/fs/selinux/status can leak PFNs that way.
> >>
> >> We don't want to expose the PFNs of mapped pages to user space.
> >>
> >> Now that we have the anon page offset per VMA, let's fix it by storing
> >> the PFN in there instead. That value is never exported to user space.
> >>
> >> We already handle the anon page offset properly during VMA splits etc.
> >> Only copy_vma() must be taught to not reset it for unmergeable VMAs,
> >> which includes any PFNMAP mappings.
> >
> > Hmm, I think unmergeable is not the right criteria here, and is in any case a
> > really confusing predicate to use, this has nothing to do with VMA merging.
>
> It's documents that way in the comment:
>
> "update its anonymous pgoff to match the new location to increase its chance of
> merging."
>
> Only merging really requires it.

I mean it's a bit of a stupid comment really, it doesn't 'increase' the chances
of a merge it is the only way you might possibly get one.

But really it's about keeping anon pgoff consistent.

And since we do propagate and update (and on dump, report) it, it's good to keep
that consistency where we can.

But yeah I see the logic.

I think it's better in general to minimise what gets special treatment htough.

>
> >
> > vma_is_mm_managed() I think would be better to use? It means mixed maps won't
> > get their anon offset updated but it's meaningless for those anyway.
>
> I can do that.
>
> >
> >>
> >> This has medium urgency. Do not CC stable, as backports would be tricky
> >> either way and not worth it.
> >>
> >> Fixes: 8be71e1ba093 ("selinux: mark status and policy inodes as immutable, drop status mmap write checks")
> >> Reported-by: Chris Mason <mason@kernel.org>
> >> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> >
> > Oh David :)) what hast thou done to my baby?
>
> Hey, I took good care of your ugly (anonymous) baby, I swear!

If I'm the father it can't be ;)

>
> [...]
>
> >>   *
> >> + * Edge cases: unmergeable VMAs keep their anonymous page offset when moved
> >> + * while unfaulted, and CoW MAP_PRIVATE-pfnmap regions have it set to the
> >> + * first PFN in the range.
> >
> > unmergeable -> non-mm-managed. But it feels like a bit overwrought to talk about
> > it there.
> >
> > I mean faulted VMAs of other kinds do not change them and that's not listed as
> > an 'edge case' really.
> >
> > So I'd prefer to just drop that bit.
>
> Whatever you prefer, it nicely matched the comment update in vma_start_pgoff().
>
> But I'd keep the second part:
>
> Edge cases: CoW MAP_PRIVATE-pfnmap regions have it set to the first PFN in
> the range.

Thanks and, yeah sorry maybe wasn't clear, do keep that 2nd part!

>
> ?
> >
> >> + *
> >>   * Returns: The anonymous page offset of the start of @vma.
> >>   */
> >>  static inline pgoff_t vma_start_anon_pgoff(const struct vm_area_struct *vma)
> >> diff --git a/mm/memory.c b/mm/memory.c
> >> index 90fc7c3951247..82e1ec8e44e74 100644
> >> --- a/mm/memory.c
> >> +++ b/mm/memory.c
> >> @@ -687,10 +687,11 @@ static void print_bad_pte(struct vm_area_struct *vma, unsigned long addr,
> >>   *
> >>   * The way we recognize COWed pages within VM_PFNMAP mappings is through the
> >>   * rules set up by "remap_pfn_range()": the vma will have the VM_PFNMAP bit
> >> - * set, and the vm_pgoff will point to the first PFN mapped: thus every special
> >> - * mapping will always honor the rule
> >> + * set, and the anonymous page offset will point to the first PFN mapped: thus
> >> + * every special mapping will always honor the rule
> >>   *
> >> - *	pfn_of_page == vma->vm_pgoff + ((addr - vma->vm_start) >> PAGE_SHIFT)
> >> + *	pfn_of_page == vma_start_anon_pgoff(vma) +
> >> + *		       ((addr - vma->vm_start) >> PAGE_SHIFT)
> >>   *
> >>   * And for normal mappings this is false.
> >>   *
> >> @@ -745,13 +746,11 @@ static inline struct page *__vm_normal_page(struct vm_area_struct *vma,
> >>  				if (!pfn_valid(pfn))
> >>  					return NULL;
> >>  			} else {
> >> -				const pgoff_t index = linear_page_index(vma, addr);
> >> -
> >>  				/* Only CoW'ed anon folios are "normal". */
> >> -				if (pfn == index)
> >> -					return NULL;
> >>  				if (!vma_is_cow_mapping(vma))
> >>  					return NULL;
> >> +				if (pfn == linear_anon_page_index(vma, addr))
> >> +					return NULL;
> >
> > My word :))
> >
> > Not sure if it'd be better as a helper at this point actually? Like:
> >
> > static bool vma_is_cowed_pfnmap(const struct vm_area_struct *vma,
> > 		unsigned long pfn, unsigned long addr)
> > {
> > 	VM_WARN_ON_ONCE(!vma_test(vma, VMA_PFNMAP_BIT));
> >
> > 	if (!vma_is_cow_mapping(vma))
> > 		return false;
> > 	/* See vma_set_cowed_pfnmap(). */
> > 	return pfn == linear_anon_page_index(vma, addr);
> > }
>
> Not sure.
>
> There is like a single user and we definetly don't want any more? I mean,
> __vm_normal_page() is all about exactly that.

Yeah, maybe could be a __xxx() function? Or as you suggest

The motivation here is to abstract 'how do we see if a PFN map is CoWed' from
the (hideous) mechanism basically.

>
>
> We could wrap the linear_anon_page_index() into vma_cow_pfnmap_pfn() [see below].

Sounds good to me!

>
> [...]
>
> >>
> >> -	err = get_remap_pgoff(is_cow, addr, end, vma->vm_start, vma->vm_end,
> >> -			      pfn, &vma->vm_pgoff);
> >> -	if (err)
> >> -		return err;
> >> -
> >> +	if (is_cow) {
> >> +		err = check_cow_pfnmap_range(addr, end, vma->vm_start,
> >> +					     vma->vm_end);
> >> +		if (err)
> >> +			return err;
> >> +		vma_set_anon_pgoff(vma, pfn);
> >
> > I think it would be nice to abstract this rather than to open-code the
> > implementation like:
> >
> > static void vma_set_cowed_pfnmap(struct vm_area_struct *vma, unsigned long pfn)
>
> cowed_pfnmap ... nothing is cowed yet. it's a cow pfnmap mapping.

Lol I'd moan about you and names but actually I knew this was a bad name when I
typed it and it was like 'screw it he'll get the gist and think of something
better maybe' lol.

>
> And we are setting the first pfn. Hm ...
>
> vma_set_cow_pfnmap_pfn ? (vma_set_remap_pfn is too generic IMHO)

And there we are, much better thanks :)

>
> Thanks for the review!

NP. Now I should rest probably, lol.

>
> --
> Cheers,
>
> David

--
Cheers, Lorenzo

