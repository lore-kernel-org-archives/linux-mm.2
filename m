Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C9B9606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QrNfMN3I
Received: by kanga.kvack.org (Postfix)
	id DF9D66B05B7; Fri,  4 Dec 2026 03:41:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD01D6B05B8; Fri,  4 Dec 2026 03:41:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE6386B05B9; Fri,  4 Dec 2026 03:41:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 73A616B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:41:24 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 15CEF1402AB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:41:24 +0000 (UTC)
X-FDA: 85505656488.06.2357EA5
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf09.hostedemail.com (Postfix) with ESMTP id 0A10C140002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:41:21 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=QrNfMN3I;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf09.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796373682;
	b=fItb2MbpmZwFrtrICcW3Wv2MxIKp+vxoKArDIOZ+HfDxhzAZNkpCeakkO5wIkH/pQFJX+x
	lMs8UI5VkEBfiO0B7GKgeAszEwelRWeG8ZqcuSs8FDYL3O0e7bQZMIF1s1r2ex+nuzF7mr
	HuXM1to5akT/ldegscc9qwV3zadVLOc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796373682;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tcxMrNMG3Eto4+X/ag3gBwwiTviAZTtmJzv+/DrWZXY=;
	b=8ac3VFvSpTPIKzw90wLavDa7ov3WhDgb9bfDEDFl5eaGrHWEx0gc1IymzmjoO5jCEcIvbT
	Qx0K/xEcAY8KNWE+GauxqTOkwb6BAd+NU4e6YD1Scrvs8eBbDoCWGmm8fDplkPW8iC13VJ
	euAGoTSM2QC0eQGCFZSfHr6P2F+3VaI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=QrNfMN3I;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf09.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 695A214BF;
	Fri,  4 Dec 2026 00:41:18 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 87DD83F86F;
	Fri,  4 Dec 2026 00:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796373681; bh=lo6PfaZ1Tel5ejrq0jGig5IoLn1MtH+3KjnvE57ObqA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=QrNfMN3Iw0CnxNz6ZYFVWCPIpNyElt1IG3Kdrbpder2jqxaxXBnlOo0pORBnfSBUh
	 ZIJpKLKbMldQsRlXQsKu+iNfwjI162gaCUAgjzRIsge7RddoqvD6g5jXwzFiFrx/qT
	 LX1AwELK53FmX0j/LCPiX2gRrRKCZaS0f8qQjZXU=
Date: Fri, 4 Dec 2026 08:41:16 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "Liam R. Howlett" <liam@infradead.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Harrison Crosse <harrison@crosse.dev>
Subject: Re: [PATCH 2/3] mm: gup: remove unused argument in
 populate_vma_page_range()
Message-ID: <axJ8rKrv_3kVDc7x@e129823.arm.com>
References: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
 <20261203-infinite_mm_populate-v1-2-da5f1bccb3a2@arm.com>
 <3og3p45fvxyq6lzumt6v4oncaeg5ramgo2vkyaoggjiehql3n4@egk2i32d27f4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3og3p45fvxyq6lzumt6v4oncaeg5ramgo2vkyaoggjiehql3n4@egk2i32d27f4>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6x8tmgccm95nj7aoyst7tebdfenhf57e
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0A10C140002
X-HE-Tag: 1796373681-541858
X-HE-Meta: U2FsdGVkX19EfMUq812vbcasSYGGmng+KV+9bT5PoKonmtIcb+MofqzkUPhe1xAhVuIyESh/2bqdQTUZqD+2835i1dNV8JA2KAm7Htdhf4LKIC4ZfI+2gzU/2fIyklQs7TCxMUVsx7+5zfnLmtSru1Lm3l54uAsi8WCbVqEdeCAtVdx5IFuIzmOByH5wk+09eKIGe5d85aJomMCDLo4lKLoM/RLsOPXP3rekk4Pg5Njeq1SH/K6sVg15tahXfsllVbz2Nj7ihlLwyxxhH+qKrU20bwm4OTZlwLLNmizhjlsog9Xrl6ESCTsP9t0Fmt5rV27U2kh2afJPQGotAcgyJ4kGkVq+TQEPMW87ANlSBOjsfdbv9qV3nKhLq4bC2jCWeSHRDLXPtwQhgLa0rkkKk6kzdRqmsUtl4Cwl4K0UDDHlireBoAtsRl3oo9mZHPLALwK+wS7uohvue3aVtbqV2LOxv6YsVZSrRLaNzCZTsQhdKjqiDGi0QYae8UJ4OOGfowYp+UAMZ6fhyQzXCThh0h58r0H8Oo9cfbzWJkU4gfTpoHmMvbGOovaw5kQd8bBzgTpCgFcQ9FeOPyw95GmCDUj6sIzbBTW6WjlHyxuch5ENtbpaKScCWLAl7WNS3+byrmXu8vXgA4FuSqLZw/6VTtpqG0QX3cBOWxxob88in4F6x1PyoYA8HlAeguGY3YiucMXhrouO8Qt3P1UzHo2F6ugZG6BDacmssyy/OGTwWIql2dtK04sUsSpqmDqOVE8YamYn/bFPUcqcff0E7A/wN87DeUBskwkhSAi8pst1rmJU7yn40NfBjybfhYseAlgB8knbzhVWEYUsPUWFfb4609oncY6QkGvxWWSsxZhNQOLBDLF1rFtWehOlXWERBpvqOiGLa1s9SbRM0vcupNd0AszFo5s7sDHmrGDjcG07VltsUtV1mWz+SDU2X2NSfxw3YuWYJRG4imyMjsJafSo
 aGy2oiy0
 aq/Ts2IQ3hfTB/z8fxNiWbpnEYnwH9WQJpgrVHp1CCeCH91nsNY2fPQmkxqc9dApHliafkJ/XnsS89sl9mPbpZYYscCloX4NoO1IpqB+5izVxIikw/jSiEk/TPR4HA92OvO/6xI9Uk+GqYR7Y1Brj/qyEfS7wqmiNQX+iMbsNftRNAMBqMM8LuKtsfDpYL6RCz3YhmAP/e3gs+obvQssGefEnzG3/xDlXz8f2S5vVP4zRUYF9+NVEma+aV5JKEsuVY7ygBRiLTpz99CPVVQe5wkBUJseIRkosO+aWzau/yWM8Fd1PAhzF+6VqG4QQVJMRig1XhpBYmRyxHit+h2NrvTzgD1eTA4zu8y2bBizLZ8JFkA+BEfpWL4m2C5odTQf6CmB7nEMkrUeL3BNcGUkHqnisUr6vL/IzZx9gEw2YMk3vnoES5xPL3p4O7YQAHs42lNsveaC7sBkOGvfBUhqgu5W9JIu533OeWrvAykDfIli/SdnpcWYQRqnTssqn/4oLQYAnF1To4uJV/72LSMPxV+LTXy3waRyxaCAuV9o5okFq/uqkeElY9h+c0ap6mVzSGxPF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:28:55PM -0500, Liam R. Howlett wrote:
> On 26/12/03 03:17PM, Yeoreum Yun wrote:
> > Current users of populate_vma_page_range() set locked argument as NULL
> > always. Therefore, remove locked argument from it.
> > 
> > Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> 
> Nit, the argument is used, it's just always passed through as null.
> 
> This also sounds like you found an existing issue, but you've removed
> the last caller that used to pass a non-NULL argument here.

Okay. I'll reparse the commit message.

> 
> The code looks good, though.

Thanks.

> 
> > ---
> >  mm/gup.c      | 4 ++--
> >  mm/internal.h | 2 +-
> >  mm/mmap.c     | 4 ++--
> >  mm/mprotect.c | 2 +-
> >  4 files changed, 6 insertions(+), 6 deletions(-)
> > 
> > diff --git a/mm/gup.c b/mm/gup.c
> > index d2ff0b667e37..4c0d00c37c21 100644
> > --- a/mm/gup.c
> > +++ b/mm/gup.c
> > @@ -1966,9 +1966,9 @@ static long __populate_vma_page_range(struct vm_area_struct *vma,
> >  
> >  
> >  long populate_vma_page_range(struct vm_area_struct *vma,
> > -		unsigned long start, unsigned long end, int *locked)
> > +		unsigned long start, unsigned long end)
> >  {
> > -	return __populate_vma_page_range(vma, start, end, locked, false);
> > +	return __populate_vma_page_range(vma, start, end, NULL, false);
> >  }
> >  
> >  /*
> > diff --git a/mm/internal.h b/mm/internal.h
> > index 2132dd593b44..6d1dccd03284 100644
> > --- a/mm/internal.h
> > +++ b/mm/internal.h
> > @@ -945,7 +945,7 @@ struct anon_vma *folio_anon_vma(const struct folio *folio);
> >  #ifdef CONFIG_MMU
> >  void unmap_mapping_folio(struct folio *folio);
> >  extern long populate_vma_page_range(struct vm_area_struct *vma,
> > -		unsigned long start, unsigned long end, int *locked);
> > +		unsigned long start, unsigned long end);
> >  extern long faultin_page_range(struct mm_struct *mm, unsigned long start,
> >  		unsigned long end, bool write, int *locked);
> >  bool mlock_future_ok(const struct mm_struct *mm, bool is_vma_locked,
> > diff --git a/mm/mmap.c b/mm/mmap.c
> > index 7618e72766a5..4b104217a153 100644
> > --- a/mm/mmap.c
> > +++ b/mm/mmap.c
> > @@ -986,7 +986,7 @@ struct vm_area_struct *find_extend_vma_locked(struct mm_struct *mm, unsigned lon
> >  	if (expand_stack_locked(prev, addr))
> >  		return NULL;
> >  	if (vma_test(prev, VMA_LOCKED_BIT))
> > -		populate_vma_page_range(prev, addr, prev->vm_end, NULL);
> > +		populate_vma_page_range(prev, addr, prev->vm_end);
> >  	return prev;
> >  }
> >  #else
> > @@ -1010,7 +1010,7 @@ struct vm_area_struct *find_extend_vma_locked(struct mm_struct *mm, unsigned lon
> >  	if (expand_stack_locked(vma, addr))
> >  		return NULL;
> >  	if (vma_test(vma, VMA_LOCKED_BIT))
> > -		populate_vma_page_range(vma, addr, start, NULL);
> > +		populate_vma_page_range(vma, addr, start);
> >  	return vma;
> >  }
> >  #endif
> > diff --git a/mm/mprotect.c b/mm/mprotect.c
> > index e18d4e12fc34..209efa869174 100644
> > --- a/mm/mprotect.c
> > +++ b/mm/mprotect.c
> > @@ -851,7 +851,7 @@ mprotect_fixup(struct vma_iterator *vmi, struct mmu_gather *tlb,
> >  	if (vma_flags_test(&new_vma_flags, VMA_WRITE_BIT) &&
> >  	    vma_flags_test(&old_vma_flags, VMA_LOCKED_BIT) &&
> >  	    !vma_flags_test_any(&old_vma_flags, VMA_WRITE_BIT, VMA_SHARED_BIT))
> > -		populate_vma_page_range(vma, start, end, NULL);
> > +		populate_vma_page_range(vma, start, end);
> >  
> >  	vm_stat_account(mm, vma_flags_to_legacy(old_vma_flags), -nrpages);
> >  	newflags = vma_flags_to_legacy(new_vma_flags);
> > 
> > -- 
> > 2.43.0
> > 

-- 
Sincerely,
Yeoreum Yun

