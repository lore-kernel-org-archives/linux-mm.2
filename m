Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35B82606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 06:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=No9Lkh61
Received: by kanga.kvack.org (Postfix)
	id 2B72B6B00EF; Tue, 15 Dec 2026 01:36:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 268926B05B1; Tue, 15 Dec 2026 01:36:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 156DF6B05B2; Tue, 15 Dec 2026 01:36:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 995A56B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:36:57 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2BA07A80F4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:36:57 +0000 (UTC)
X-FDA: 85545259674.03.21FFDB4
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf24.hostedemail.com (Postfix) with ESMTP id 27654180002
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:36:54 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=No9Lkh61;
	spf=pass (imf24.hostedemail.com: domain of anshuman.khandual@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=anshuman.khandual@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797316615;
	b=hKtWdyPmYptdGOlp/j9PruDqPp0ZWBTqYZo1QISb9dwjpMg2lU3VkxSzt6zEdhsPyJUaxa
	eufyL788+dCIoxDLDf+AHqbEdIIFKcNYjOKwu+8mH3a1oJsj9oURgL748WUw5i9CJrNwjL
	7bRzgIadbNw2ghpYhBtjI1Wwrag2u+M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797316615;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hlREFEL3JP+J/i58KbdKD8oOdMuAjItYdatcIvzuR+A=;
	b=GPDq6KEt+KmkLU1paykO2s/WOSJkFyhMWqz/umUo1pzgf601ZTc6zeT+k3GgziLK5BEcrq
	dPPFqEpptHC75FzKffCegGyBs9zax1d+3XVtsg4rxnZiBvjn6Kxv1levC2o9cAs6yVf3MJ
	aaehc6dN/qJqG5M/plbBxZu8Ut7c2Rw=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=No9Lkh61;
	spf=pass (imf24.hostedemail.com: domain of anshuman.khandual@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=anshuman.khandual@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3EF641477;
	Mon, 14 Dec 2026 22:36:51 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 30C153F86F;
	Mon, 14 Dec 2026 22:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797316613; bh=L3lOemFSr00hGnRb1l2hjdeUtbtSz+gAiqoS2tOwVfU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=No9Lkh61vfe3OuXXPjvgDXD/7sXZsKuocUyoF4rimHcwRIUPJLtg/jGktJLtWc32p
	 yO5RooduJtfcZAhhFp/Nwgq+PFE2g6xE04MbW/KQp6H4ECtRyq/AsO88DfNCyUBN1F
	 ONZufdEuXpGdB6drLU82eRYomuUZFuIc9tt9joDQ=
Date: Tue, 15 Dec 2026 12:06:50 +0530
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Ryan Roberts <ryan.roberts@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>, 
	Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>, Linu Cherian <linu.cherian@arm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v1 01/14] mm/migrate_device: flush the TLB before
 dropping the PTL to split a folio
Message-ID: <h6dxp2m6532vm4kzhvmxubwp4krpqwzb4svkyv6beqm56gbvyp@luki2ddizdi6>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-2-ryan.roberts@arm.com>
 <7f872029-9f2c-482c-9848-3146f5aafe8c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7f872029-9f2c-482c-9848-3146f5aafe8c@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 27654180002
X-Rspam-User:
X-Stat-Signature: 4aspkaqzm76hieu6now3gcwdgdndi3of
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797316614-339975
X-HE-Meta: U2FsdGVkX1+p32IiKFGizQ1ihHwva7QhKyebEz42c8UWXcccV8qiejmwO937sNCkzem3EnGL3bStWc14Ac3VdPoADVZLIaQCK2JrrGDHILBEgWZTkDlYGY6Hbft8XAYMg+qAq/96hXISJGknqg1InmX1+XCv+mXLs5mGtsYiye1QAmfS6h6dfXWrTJv78WE6ZjorKEziLUsa/zrqiEvo7Zfqt8vzo0LfGyVL7a3IET5nIphfe6wDoXWu4dPmInJKUaLwIUtpgLwTy62endAr/dStR7OhI4+t+ZmeUwamPGzxle4yl+bEp/xvhJKrAbPhh+uwkfoMbgnQjdXMGt11TOza051E4CZUYGzvxPgZPRPRMuufwn4srUAIUVF7YzzlSgdyWRi08CH66iHZs221ApFGBaOTH4ecfZtZx/vWp7T/ZL2kgFyQRaU/iO/7Rkedf6678GHKGfUqZH0hLUBSW85biQ9Fmqyc3sfgmHnFIUnF4VP8ggcjBvIDesPpwnKGPKHx1pIZQMLrEgY+SSEHGOjjs0rUZHd6jA1Qw9XEULSQNwl6kXbbcjRzkb3ZrrUoIxKU/7rwiuJS+WBaZ9pHbf3sLDuJnUQ17qMAtvVM/MAeAFfwZS74SUnnCpDk7o1MCJjqExavNer6IhI6sMTwfRnktsfE4R2beyRBrTOUdrdj4nqeH+FJyH7D0pWHnRVFsauptPMvk5dgiBF7IuqhDPVyDLrIMXH+/qs21FGnFtFY32BxUW+oYfpg9XdLQZVf9MG7OKKG6GGyGyUfA7MXHn8rmVF4INN7s8C4vV050gz3TvmiWHToTq3ISQiXn31qFEHAPEbW6Y5IC3eYO+xQOzmKpmjc4wni5zNl08S8illCp7zpvb026P3zjgh3dDusy9GJ1JddvUygGggVh/kqsm6rDQjVsT6uyUDpMwIp9x5IDDEex6m53QS+g2NRiJg2i3L9hl19GmiwPK+tCla
 yCXbV0Co
 UFlx/oeYa5Yl92ABwvqT1Ra+YF/DAbK3XisBf3+vcIdcfg7fF8/sO7/2oI7HnxuT78MqZaoh+zJj3w5UlREsVo55d1KSmtcJSxVf9aQ9G/GVs2OMOqcmpn65D2UU0LTUUFpxz1pURNDSd/E8Ky8rRaUw0LwkTur7TeWbvsGg0KFtc66YXntbJLftLxOy2SMaRPafd7sF5icol6I8/9txA7mW0DYrXH59AzZb3lGPZ0bWw2kvJYxg+/oNnuNfz05ofFL97Qyb70FDZ8jy37Ly7xx9PJrURs405wP2SN3ILCf5kiYZYEOSqDEpi7IHP6DbrUPOyrX/A5zXeAeTZTaxqZaf8EkuWVYJuHD/lE/TwAsKC7fwYKwL+tTwyhH4I3sGQtIeiGyqFeEiHP1C7t+kwkAGVfanh9Yc5hV5CSPb3VgStvys3Dl5JNpp3OKwFPUHugPdtXeNZTclp3jOhVkwbn5Az6ToSMWlTE+dAnMDAxRbFExyZATkoqgVxR0jfnksqlltsU1GZPVRZjxTak7tTZ+xNpSmX5l6I+6qP+pBH37h3SXPQUB+3owUtIwPEhTGdqDjjdhZzNCVtm1h3r3ACpnkOgJMYFn9Nj7kPhs1tPCdZEdjCcOGJri3ktZxVgkEloBFf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:38:47PM +0100, David Hildenbrand (Arm) wrote:
> On 12/14/26 17:41, Ryan Roberts wrote:
> > migrate_vma_collect_pmd() replaces present PTEs with migration entries
> > and batches the TLB flush across the PTEs it collects. Normally it
> > flushes before releasing the page-table lock. If the walk encounters a
> > large folio, however, it drops the lock to split that folio while a
> > flush for earlier PTEs can still be outstanding.
> > 
> > A concurrent zap can clear one of those migration entries without
> > waiting for the locked source folio. Since the entry is non-present,
> > clearing it does not itself require a TLB flush. A subsequent fault can
> > then map a different page at the same address while another CPU can
> > still read from the old page through its cached translation. This
> > effectively breaks coherency and applies to at least x86 and arm64,
> > (presumably all architectures are affected). Additionally, on arm64,
> > installing the new mapping can also violate the architecture's
> > break-before-make requirements.
> > 
> > Flush the collected range under the PTL before dropping it in either
> > split path, as the normal exit already does. This ensures that a zap
> > taking the same lock can remove a migration entry only after the old
> > translation has been invalidated. On retry, start a new batch at the
> > address of the folio that required splitting.
> > 
> > CPU 0 (device migration)   CPU 1 (same mm)          CPU 2 (same mm)
> > ========================   ======================   ====================
> >                                                     VA -> A cached
> > migrate_vma_collect_pmd()
> >   Replace PTE for A with
> >   a migration entry.
> >   Drop PTL to split a
> >   later folio. TLB flush
> >   for VA still pending.
> >                            madvise(MADV_DONTNEED)
> >                              zap_nonpresent_ptes()
> >                              Clear migration entry.
> >                            Subsequent access faults:
> >                              do_anonymous_page()
> >                              Map VA -> B.
> >                                                     Load VA using stale
> >                                                     translation VA -> A.
> >   Flush collected range.
> > 
> > Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
> > Cc: <stable@vger.kernel.org>
> > Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
> > ---
> >  mm/migrate_device.c | 28 ++++++++++++----------------
> >  1 file changed, 12 insertions(+), 16 deletions(-)
> > 
> > diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> > index c2c5dbe603d8..dd03f6a6f667 100644
> > --- a/mm/migrate_device.c
> > +++ b/mm/migrate_device.c
> > @@ -256,18 +256,16 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
> >  
> >  		if (ret == -EAGAIN)
> >  			goto again;
> > -		if (ret == 0) {
> > -			if (unmapped)
> > -				flush_tlb_range(walk->vma, start, end);
> > +		if (ret == 0)
> >  			return 0;
> > -		}
> >  	}
> >  
> > -	ptep = pte_offset_map_lock(mm, pmdp, start, &ptl);
> > +	ptep = pte_offset_map_lock(mm, pmdp, addr, &ptl);
> >  	if (!ptep)
> >  		goto again;
> >  	lazy_mmu_mode_enable();
> > -	ptep += (addr - start) / PAGE_SIZE;
> > +	start = addr;
> > +	unmapped = 0;
> >  
> >  	for (; addr < end; addr += PAGE_SIZE, ptep++) {
> >  		struct dev_pagemap *pgmap;
> > @@ -312,16 +310,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
> >  				if (folio != fault_folio)
> >  					folio_get(folio);
> >  				lazy_mmu_mode_disable();
> 
> I have a very similar fix pending here. I don't have the hung above.
> 
> In my variant, I set "unmapped = 0;" whenever we flushed the TLB, so we can skip
> the flush_tlb_range() later.
> 
> > +				/* A zap and refault can replace our entries after unlock. */
> 
> And here (and below) I have:
> 
> +                               /*
> +                                * Once we drop the PTL, the migration entries
> +                                * can get zapped without a TLB flush.
> +                                */
> 
> (I think this is clearer)

Seems like migrate_vma_collect_pmd() probably should be factorized into
some helpers along with some comments in order to make these TLB flush,
pgtable unlock ordering requirement bit more evident ?

> 
> -- 
> Cheers,
> 
> David

