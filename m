Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6EA0A606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 12:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qe/5bfXj
Received: by kanga.kvack.org (Postfix)
	id 5873A6B06EB; Fri, 11 Dec 2026 07:09:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 537B56B06ED; Fri, 11 Dec 2026 07:09:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4257D6B06EE; Fri, 11 Dec 2026 07:09:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 223496B06EB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:09:40 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A59ADC09E1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:09:39 +0000 (UTC)
X-FDA: 85531582878.22.C910794
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf19.hostedemail.com (Postfix) with ESMTP id 841211A000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:09:37 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="qe/5bfXj";
	spf=pass (imf19.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796990978;
	b=XVB5vzukarb5Dc06gbr+bkwquHBwri+dylWPLI2EyuiKaJXIjyOpFvZ1DSpNaLrTaLfKta
	sqSb6LeaMw92XvCHqQU9rb+ArxznnIdUCzTs+ontv8swirzCb3C2BUYloyH2W4pjcY/GKq
	LX3dXQnYfl7hHXvtfB6gADqLnJMxMI8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796990978;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VHmfWSGBZk+E9k3t12E3oWasWky1xCNxFVgJ3iEAU+o=;
	b=pGUNAU7e93BZr6DwLzIlDw3NerDyQDIUy6VjBanNmX/hGQhNUouANVRM5RIkSSRokGpCKU
	fyvw92Po0GGlsTBGWZWmcbpC3Wy1VU4YwwJ+RKU/T7xqhVXPE13Sp7IM5H6jjSGkgrZ01h
	dhK0L77JXzPePUyCSacvzO0zIG0naoE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="qe/5bfXj";
	spf=pass (imf19.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A12AF1476;
	Fri, 11 Dec 2026 04:09:33 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 593C53F632;
	Fri, 11 Dec 2026 04:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796990976; bh=YjXjPgQP/SyIWZWJ9i0Lih8G6Jfv5qtr+qFhtLUda1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=qe/5bfXjkCKPtG1RP2h7crk+xuH51a7vtYA90Qu8Y6IiikeMhbjOn4TkEnHiLNMkK
	 WmDqtd7qFR84Q827MlrydNf8otXYMjN7/uzP00JqEgJsBgvYYW8yQMxVF7pb52mZgy
	 KLRN1ErQ9xww1ZiJXPmQBhF7FuPUxKeIqyDWNyc8=
Date: Fri, 11 Dec 2026 12:09:30 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Harrison Crosse <harrison@crosse.dev>
Subject: Re: [PATCH v2 1/4] mm: gup: handle fault retries in __mm_populate()
Message-ID: <axvn-svUe8oGyRIU@e129823.arm.com>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
 <20261210-infinite_mm_populate-v2-1-e895230d07d5@arm.com>
 <sashiko-outbox-262960@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-262960@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 841211A000C
X-Rspam-User:
X-Stat-Signature: tqwfku6e7rfwn9mpjborf9bq8pyhhs71
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796990977-298767
X-HE-Meta: U2FsdGVkX1+7BveAU7Te711ao/ylFNTxEcR5Txcf0tULdoQYzySDRGHmRlyxL3QQJmKP4bwJGIQ/IxNvNAVgOZXEP08KAgCIwOykoGojNaCrLYAFbZiEpUGcu826+m3gmbRSaneAH8OWuuAdiZiodt7T2C8T0BKAUTcJ9jwPMZiYoS1WtE2IP2dYNQvdphSXmkqKt7CNnXBBmz31ezrxI1s3V3ENyso5v2jkMn2cbKpHhV14OJAbYSCmTrweB1DnAu8kEJua6aKHIPQiT6NX7QxgXq3Nw7z1KzjVoL7bfqSYRdllYGYS1c0AWeAfUqg88JDgupQ5FXoF6hQMj7IZRsSZ7P9qKj7M44CGmLQ1H04EwHl62F4mESg3pFSUPeWfDoctCvpRBbn1gSzuB1nw1sPbMLcP4bbGC1rTbPnriWizK6ik9qXreLdu1dJMxqy+h0rlmA2x8Lc/qYugtg4fkSvsyd7UqO0ROdRgz/DJYG+DbvhZhDkgvi32k6s2mUfYIRub8slcSn6qWnC67ZBegFf2t+P9EnAAptoAasz0YD7MijzJkEzN7nh6aYhk8UTN5R5k8ws9unffHpGwsh5wKlTMkyZNzeBHRbWTIccFaVJJIrbr8DMkEWRCvYuT0jHIrFkzFctYwZuo+wcKhDWWf4G0yPc00JPIFOiuED9dyMjBtUGpNvVi8Sil+EEJtx4ejmxJtFo5Uco5c/T219kIB0mHzqPgPAWNGKhHjfHjv/Vg5/U/wICnm6Rpm9FOTFUals3s0rq9YlFKAcq188AsUhNyHl3EEudWrhq2TzRdBLXrdxvTu9+SF2VThcg3L6AnDo5gx6z+ZGbIcU+au+Zf1CO5diYDAEjTkpYyg+YYC6ao2PV3FO9Chfb2r1tdrI9Wk3HIr8C/pRF2AAqMO9ZAOVTW8wkgkhSrUOgCIexnpJ3Xy15fT0KZI4rCfDic0EqDn4aQTmd8QZ99XxYi2ax
 hF5bAqH6
 PflPFDsZ/pCF+WG5td9stjUiO1pYQbzyDmmaCrBnvmCbvuuPDGPrc/O0g5nKiILahfo+PUMgx4pdmxiWcPO/QMtW47apdjgksD9LBkTH/SC74AjWrROk8K/IsYFm4Ks3EIVExKbcFa52H3J/YLvlWNZQqj2K1xEM0/4ROSDnhAr/W/cyi2HDtSfZGwQpy4071zwApCHXdUx5WqcE/cEHgFcd3lU2shtY3WNq0Q7X7vGb2RtOVRJU20uTj4VpTU33nPaawb4hGi4x7J+9dxWUWCsrlXWc5hBqwIU54s1S0FXrInRdITcu1Gs6RZBu6UbnqEaMEzaH6ITk1njUaFZjf8bqC9ecEbFJKsehkL+iWfeu1uNVNh7xFV2XBqBamMZucUZGKLT04xFjJcrh97CTMT/NkIjZX+T08rd3gbwrEIdJj3LNBfNOnQhNXi4ipXgOA/1VH8K/t/Y/WFGZpgeUKNvVBk8P4BmexdWs40dfeR0+acbVQkBHAKsOoxQCk3E2FR+BarA0NbnTU0LedRUFUCh2ncY3Iy+AygJRFKdjFFVx4dKsetgherTRA0L2/cR8sR910ABs6kttbpN8bW9nx29+kVzQToh3i4pU752uA3Kp98of6cAwO/xKmIdowaB0lTndN0hMLXyj/F6WpIJbg8OXddJxw6U1/h29UWQcX8r9MuIw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 09:09:40AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: __mm_populate() drains LRU batches on every 1-page retry
> --
> 
> commit 7264aed69ec7da95b9655a8c5db717236d555331
> Author: Yeoreum Yun <yeoreum.yun@arm.com>
> 
> mm: gup: handle fault retries in __mm_populate()
> 
> This commit tracks when __get_user_pages() drops mmap_lock in
> __mm_populate() and retries a single page with FOLL_TRIED via a new
> __populate_vma_page_range() helper.
> 
> > diff --git a/mm/gup.c b/mm/gup.c
> > index 00e61a5aebcf7..077d2b7e71fc6 100644
> > --- a/mm/gup.c
> > +++ b/mm/gup.c
> 
> [ ... ]
> 
> > @@ -2050,16 +2063,31 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
> >  		 * range with the first VMA. Also, skip undesirable VMA types.
> >  		 */
> >  		nend = min(end, vma->vm_end);
> > -		if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT))
> > +		if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT)) {
> > +			retry = false;
> >  			continue;
> > -		if (nstart < vma->vm_start)
> > +		}
> > +		if (nstart < vma->vm_start) {
> >  			nstart = vma->vm_start;
> > +			retry = false;
> > +		}
> >  		/*
> > -		 * Now fault in a range of pages. populate_vma_page_range()
> > +		 * Now fault in a range of pages. __populate_vma_page_range()
> >  		 * double checks the vma flags, so that it won't mlock pages
> >  		 * if the vma was already munlocked.
> > +		 *
> > +		 * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
> > +		 * the faulting page with FOLL_TRIED, so the fault handler
> > +		 * reports errors instead of making us retry forever.
> > +		 *
> > +		 * The VMA may have changed while mmap_lock was dropped.
> > +		 * This is acceptable since this function looks it up again
> > +		 * and populates the mappings currently covering the
> > +		 * requested range, rather than preserving the original VMA.
> >  		 */
> > -		ret = populate_vma_page_range(vma, nstart, nend, &locked);
> > +		populate_end = (retry) ? nstart + PAGE_SIZE : nend;
> > +		ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, retry);
> > +		retry = !locked;
> 
> [Severity: Medium]
> Does clamping populate_end to a single page on retry cause
> __populate_vma_page_range() to drain per-CPU LRU and mlock folio batches
> after every single retried page?
> 
> When mlock() on swapped-out memory hits VM_FAULT_RETRY, the 1-page retry
> queues a single folio into mlock_fbatch, and __populate_vma_page_range()
> immediately flushes it via lru_add_drain().  That acquires lruvec->lru_lock
> with interrupts disabled for one folio instead of coalescing across the VMA.
> 
> The following loop iteration also re-enters __get_user_pages() for the rest
> of the same VMA while still holding mmap_read_lock(), repeating
> gup_vma_lookup() and check_vma_flags().
> 
> Hoisting lru_add_drain() out of __populate_vma_page_range() into
> populate_vma_page_range() and once at the end of __mm_populate(), similar
> to faultin_page_range(), would preserve batching across retries.

This seems fair enough and I think we don't need to call lru_add_drain()
per each VMA too.

I'll move lru_add_darin() out of __populate_vma_page_range() with
another patch.

Thanks!

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com?part=1

-- 
Sincerely,
Yeoreum Yun

