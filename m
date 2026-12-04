Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B317606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bEUr10Ca
Received: by kanga.kvack.org (Postfix)
	id 846C96B05B5; Thu,  3 Dec 2026 22:23:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F7676B05B6; Thu,  3 Dec 2026 22:23:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 734556B05B7; Thu,  3 Dec 2026 22:23:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5659C6B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:23:56 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DACCF4024C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:23:55 +0000 (UTC)
X-FDA: 85504856430.12.2F84057
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf10.hostedemail.com (Postfix) with ESMTP id 3D975C000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:23:54 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=bEUr10Ca;
	spf=pass (imf10.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796354634;
	b=mNs+c00KOep7BmYixl4/hMNlbn57mYkJt8PYZvIbovTuwPY6dl6CunvisOSQxAfD2gzwSm
	adDkDAtL4/J6Kbiuwj5EEYnrQF/6dT+vA3KYgvTAHgpUvcjL1pHnss8TOm/XjSZhX/l64v
	wORhZjAL4hXKUtGVCJ+TQVDTe6ABb3o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796354634;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mkbZ3IRAwxAd5rNncOx6D1T6cj1Uvz6tuQTQYcD/zaY=;
	b=y7RVNkW8dGpjib+F9otGCNa8d9IjM3/EqHCjrmpEvZjMmesC+QKfLjzUO8tXA+lgoj8x/U
	7bEK91dxeoAZToZTrIHQMXVFXcCyC7nvbqP78RyRsb5/HTFkPEkLVIPbQjU2R/bxEES2+r
	Ko5CxD40Me6gQzic43NMQsFF382AkPA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=bEUr10Ca;
	spf=pass (imf10.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=mkbZ3IRAwxAd5rNncOx6D1T6cj1Uvz6tuQTQYcD/zaY=; b=bEUr10CaeSrIUZ1LpAFpv1lL6p
	ILgT2jWNti+hW4WJczHyY8sOnyoB4LiEiSzsxCy41Qu0Jsaw+RFgZGhvNYoyOmtPQhNVa8jGBKAcZ
	43XGPwAy1i1DrsW4bh+igN7LNZ0VtVCusp/KyPJJrlAFwHrSLqvl/ZtOfXHdnobBP1+76Mww/LzB1
	jSsMT67kaW7bRfWkXHdeXNqYF6bDfvM9H9FMwMST51suEsm08Tad/GzxGJ2SWFFIuopeoveaQTU0R
	2mogGneDtTbBdamFY1Nx6xsh5QbjWsNPQpwpgC0d0Ns5X4wV1CzZ/cBVk/3B+di4wCtUxevQ9JMS5
	ySo+kycg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJto-0000000GWVF-3mQS;
	Fri, 04 Dec 2026 03:23:53 +0000
Date: Thu, 3 Dec 2026 22:23:50 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
	Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Harrison Crosse <harrison@crosse.dev>
Subject: Re: [PATCH 0/3] mm: gup: handle fault retries in __mm_populate()
Message-ID: <dufbvjoaistiovzwoghsbw3yoxg4wlwmjqrlhdnpwqottib65l@nhqbnaurvgue>
References: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
X-Stat-Signature: qtxch9scctw8kozipufcownmifz7m3pw
X-Rspam-User:
X-Rspamd-Queue-Id: 3D975C000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796354634-930479
X-HE-Meta: U2FsdGVkX19qd3qB9LSABhTCX+MKbBTMzfLEe1FFV1B6KZjmPZyTP0mbECM5nGr/qVoNYciMP7t+1Xpa0/uUcHUkAn/DlsgM8blSp6VaMC/K36gwSC9VfA9XnaSnW+YwXo9JROJV0QcpuHzzNDUN4dyszMw0286VphF8F2qTg1I+Eccjls0pWxLilWWDKcRWscwLY/xSXykIpq0JLpFkXCDraEDKGrovQVkO8HpTTOqKlvcsSLltSIyCw6+Hws6ajkUTM4U9d5yXI9bovYJgb0pKWRQTZH3BnG6ub2QX4ZVkdMWm/rsk0AF9K4C1rrPG9ryRq5cPIQhsryxxZwNVfu6ziha7HgPLXKwmFKwYG+9hZguVVNrqc7scmX6jwxttUiRpuUWSF4HxUaTM41splSC6Y5XmLt+50dgPdgI2qtNbw3C5fqGRNDxlDzj+wX3f8YbS/y122tZuEofXGWl3tI8IdgvjzvmykQdfbRnjdsbW4i5b/F1cxqF5jCmIjfKHO/MfK595kAjlZ59mhzdxqwH5cw+1Rsr7CR9m2Guo1FPJjdpvDjnKT5PeOPEXD3OwXchjXZyIIYFKOJY8862wt41/jlEESeZ3uwmWPOggUXEyKV/w3ljz9tJp4gjHh4v4UhD0VSKD0dwNCH/v3pllRP95C5KdzSgp5nYBX2cQt3Q0Q7ktdgPrDDmqMbfKNu6+AYFdreSe5Zp/Yeh5k54jxugczdE/xJATiR2oU8T3lxyW3P1H7cXLKAZE3vlRTRVdNTjpJM4NS84jzzw160LRXUaaZCF3lFDB0OgqHLgai2R/7q6cgxC9qf7z4k/pD82RezWs66VlJSuRjconJ1FBa9DABaLbFCAmqaDYnA6+hmHf63ZCRviEikz0bqCiMnxEtNtinkkPuqoLQZtbh4VDt4+FcCHVwe5z5qDQ1krtHApa58EtVlGFnn9T5Zt9wdEkOjmUI6WBGowRQYCJiZx
 iKGwYKqJ
 xwFg4/2Iy3n3x+Gwm9o6oxNsDzL1DJkhZ9ZMh7NFgNUotLyREjuCvvyMH34JEeLNG/4M5FwIJfa4+9F8ycS7b5FIOkmqd4woxtgUEhZ2OZXs8HEW10/dNU4JodsyKWnoOb7PC+S6o1z3PbNWeBUXTKxntQA2rYMMO9dbQ6ANWrVc+KppPW/fznyRacAGZGByNsdvtM9tnRwTyWbe0ERZT/Nk4P+RxipX5TUj47y/GaZAfXcbJ5yf3Y5ONWxTQ04aMobxMG4/+8hsAIC8pP5C0/YoPUxkppojLHbGXbU2c355l4cuVl3wedtGPKcotRgXxGxS+RXwOCIzdIBjAfIkWpStwU5eCvfmUZAPImACfUU6YLnoHBKpCAfQnmVcYZixMQ7fR1H442RFELuQvmMIzA5tWcoYTVxnj1CLHIxbdPsoETg0vZJmgAct+s0R3oe/6mfl2EHl80xXE7tt1W01jUjPyzP0IlOSWpt7JJzrEfu+seA0GpNnc4e6K7xDio7z+T9wJhztWsB/fG2H4eN6KvPKJxO2XT9CPhpx0J5kSM22IKwQ0i+FklZwBPsGmmwNoqUN9qAaFZIfmTF5EH2QDaqBuqydU1erN9768wZMq6Iyh/pPsw2EGRElc0pIi+S/wO4yeL99JebXREGqb/fVxor7++fj9gCv6ttHR5PqJmlVxalBuewMqNqezfXiTolEQ+E6kkIqB0Z1pB09SNCfxIp6rUnARsKRp5IMH3vRIRG8hWVEIBirqiT1wH9OzfVb6Zr7mr3d9d2AVAowjZmEHoGLUThPrDm2i4prC27BbrjMipHSq0rmN+7dsBxMtU6icOrg/duanYeQU2doLS22dp+LAJy4b9gmv1UJ/jFY6w4WooCpeE1qWGX1hHQus3r695EJii1i3WpIQxfRQ/i92wnjpCv1MTEiXybq40jrSgUDvPFD2rmg3mNUFe/nUpITxOZyNa7jTcXl8NPFGv3PUAAfq6Us3
 +NRsfP+s
 cihrKh4RiTUPzJqJM0+5gF6qAc0M/FrCY6F6gUhnqaNIs84WGP3E9hRHyFjJWNTOJL7in2Cnj8snkHPDa5RNmg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/03 03:17PM, Yeoreum Yun wrote:
> When populating a file mapping whose reads repeatedly fail,
>  __mm_populate() can retry the same page indefinitely [1].
> 
> On the first fault, filemap_fault() may drop mmap_lock before reading
> the page and return VM_FAULT_RETRY without reporting the read error.
> __get_user_pages() then returns the number of pages processed, which
> may be zero. However, __mm_populate() retries the faulting page without
> FOLL_TRIED, allowing this sequence to repeat indefinitely.
> 
> This patch series addresses this problem including small cleanup and
> based on mm-core/for-next
> 
> To: Jason Gunthorpe <jgg@ziepe.ca>
> To: John Hubbard <jhubbard@nvidia.com>
> To: Peter Xu <peterx@redhat.com>
> To: linux-mm@kvack.org
> To: Jan Kara <jack@suse.cz>
> To: Josef Bacik <josef@toxicpanda.com>
> To: Johannes Weiner <hannes@cmpxchg.org>
> To: Lorenzo Stoakes <ljs@kernel.org>
> To: Liam R. Howlett <liam@infradead.org>
> To: Vlastimil Babka <vbabka@kernel.org>
> To: Mike Rapoport <rppt@kernel.org>
> To: Suren Baghdasaryan <surenb@google.com>
> To: Michal Hocko <mhocko@suse.com>
> To: Jann Horn <jannh@google.com>
> To: Pedro Falcato <pfalcato@suse.de>
> Cc: David Hildenbrand <david@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Harrison Crosse <harrison@crosse.dev>
> 
> Link: [1] https://lore.kernel.org/all/20261118-mmpop-populate-v1-1-9c561d178d11@crosse.dev/
> ---
> Yeoreum Yun (3):
>       mm: gup: handle fault retries in __mm_populate()
>       mm: gup: remove unused argument in populate_vma_page_range()
>       mm: gup: make mmap_lock acquisition in __mm_populate() killable

What about the test from the previous patches?

> 
>  mm/gup.c      | 30 ++++++++++++++++++++++++------
>  mm/internal.h |  2 +-
>  mm/mmap.c     |  4 ++--
>  mm/mprotect.c |  2 +-
>  4 files changed, 28 insertions(+), 10 deletions(-)
> ---
> base-commit: c03465593e556e594b4efb1f6cb26565f11dc8b8
> change-id: 20261201-infinite_mm_populate-6d659390695d
> 
> Best regards,
> -- 
> Sincerely,
> Yeoreum Yun
> 

