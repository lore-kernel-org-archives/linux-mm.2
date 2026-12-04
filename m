Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F4D5606A338
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SWAGvTxA
Received: by kanga.kvack.org (Postfix)
	id 41B786B05B4; Thu,  3 Dec 2026 22:35:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CB576B05B5; Thu,  3 Dec 2026 22:35:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E1C56B05B8; Thu,  3 Dec 2026 22:35:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 00F0F6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:35:52 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AA48E40251
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:35:51 +0000 (UTC)
X-FDA: 85504886502.15.003E7A7
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf08.hostedemail.com (Postfix) with ESMTP id 041B1160008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:35:49 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=SWAGvTxA;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf08.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796355350;
	b=7iZGjnoEzqe/iiRdc995Uj9S/r9K2blMuhI4+Wojv6/vSHJaXHd5B93uERGWQeWXOUf4ii
	29UzJOguh1nPYonqXEkEbOKwTnEtAnbKLkFCvXaSi2hN0h0acnAuU5XFomNzTrtI2Vb43P
	a6LcsCV6ltEzGz6nyr0SUEzuOxfkVew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796355350;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jFuOGNkkNKXSWnI44vcZ9+wuW9BiRczEHvGySE7R4Dk=;
	b=ZP0Rb2wHTcTS9Sf0iJO9MtIxlf0SJ/9Ks27igiVV8sPrECTTy23eOwsfEh18ncGTVHYCPS
	oBAgNRMeqNmN4q9iPkG5a63A7Hsh5WOXd/iYAKUFt8Cu62W1zdZafY6yiYOGwhAIhyBjNA
	ekWuXzHLDRJwtzmv4mTxVgATaM4kll0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=SWAGvTxA;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf08.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=jFuOGNkkNKXSWnI44vcZ9+wuW9BiRczEHvGySE7R4Dk=; b=SWAGvTxAVwsvXwS4mbzs5JZsdY
	K7SCYkndP+lTS4MA92OC0Ti16jfdmCZtroTFc0v7jgDQD4O6dK/xgefU1mpuRGj/IPOYWcMQcMeD8
	dUQns3EAeMQsKDd5JxSpUI7rWyU+QK+Uk0Wh123TmtOum4Y92fK7xqi8ctqQip/yjgci2TbdHPgkz
	1cEI95DdKGyEjQW+4sopxZZr2RdGtk4hVhcwCHFwx1JhpzYJ3W+80x8Vx678ks13Qeeclxh/dceBw
	RSJkgSqUkv56CQOGu7t53EZNbabLkDkO7jjifwYpe3CGoZ3yo+5kEuAnipAXRTIakCp0hFHK/pQ7t
	R73L54GQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZK5L-0000000GXjN-46a1;
	Fri, 04 Dec 2026 03:35:48 +0000
Date: Thu, 3 Dec 2026 22:35:44 -0500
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
Subject: Re: [PATCH 3/3] mm: gup: make mmap_lock acquisition in
 __mm_populate() killable
Message-ID: <a5k4fwls5ca6i3ebsfvjmkjftj3r47o7ih3nf2reql653daoaw@earub2fhy7bz>
References: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
 <20261203-infinite_mm_populate-v1-3-da5f1bccb3a2@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-infinite_mm_populate-v1-3-da5f1bccb3a2@arm.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: m9jb9eepkmkyfbb3f9inbg94cc1sk75y
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 041B1160008
X-HE-Tag: 1796355349-523224
X-HE-Meta: U2FsdGVkX1/e9wYUgsWqBVfV/tLAyq5Bs1f+NT3dU6p1oRLqDnEMmtwrEY7D8PqbRoY9JQHrEWXPHEdtqYxIORyNAsxoHHN9VBuyBHry/1gR9iNgV8YrhpdJziTelVT6labtSPOF7T/fR0bxU4qMYhJ+AEZd3pfcYd9TzfVPttAKgJ6fbo6KPQJyJjj7oRy5FruuH0i4COwjJCQhyAVjNBRZepUeANmdEswVFuAvo+AAY1DPVZIIyx82ZKbONDlbt5esBZqvk4cO53Vq7eHhPPmiamUusWV/VEwjiKC1xpfEe3N3Flnh45AK6K+ssw01AW/BAeaxHqD8blOPLXa9bqGSl0U3NFnZn1yK4tfzxNEkyp8iwd486DhaD4tZ0nUPiFNj0oOGrC5V/QX3urZmqyWR8AEv+WAZDm9GgWy+mCohzXov4kv27C8IuwhKKhkeD0evDNJsKIpfkQ9NqXxcV+vzr4sj7lElDXIMaR896y3i/UoMcPz/QI1FUW81ObdyBnvg0XO4zx7z7FdRNT0v0M2gwGX/L2cttTvVjeERWEB+d2GIRP/8YkSXZGzaQC6NUay7Z3JdmlqHjqHCNfYKhHhCNqKVdEjAdQeHHSerPLBltc+YxAIFdrcr+GuqaPBsVSfJ/JqDaI9UaM808/BquxzSuuLOXk8le7JO75MR3Ej14v5qqr+c80jzuYPdQ08UtHqOK+NVmjnhy10x3e2LPd24mKqoHyDvlrhvy/5+vJDX/0jtf87xUpgNkEhIZLCumNeEfjn6H6ohFrF4Q5orre64AkN1piJUp4IYFL/N8iN6CqqtpjaKWNw4d8MRc6g4IANLE8Q3O8LYAPVFLLeecZ3K6Pkwt83fh+hoGrRiBANLSP5scoNvhiiWVGyKmF59C1wBEUTDd+Dy+yJu4bRHiaDHkeoaaEr9U7zaa2wLkqqBd8SDJstNfbAf82YiSfJvTvKAua3E3dll/mzMT9G
 QO4z9coe
 h8OkAtdd2eUyosv5hXBBRCEi8vkO9JjlChELCnZqEbUKMreb673IDRIwXz1OP/TK2wPF+vy6trUbK1+0L3i/uYGWW3104rUOoSpV3J3l1mujqTxAnTYsjj3Qu5D4I8lPPQJB8xyVDSCptFt3fBJf1tdnASYh/P08cAa55mcu92/OQ1rfBKy/yKB0mtPz+40lNkIOzhqvHDnYze9T32lp1Rx4PzPpbZGgCHKhv++btV7fs+EXSM1LZniFnga0jni/SLBE0b9Q/OvS+xQHsxLJZhMOzbK+qOvqU8Sk7v28H0w7aIiUnK2Rmc/hO2IdwpLyA0U8g/Q74Kkee3lb6aL6yigJ//Ed6yHtM9KG2oWhaWUq3xsGDINjpngONwnafYc7jVePVyiiOt/j851lsZQpsECXjAGttxKNxNTZWKBOlTbsfOOhpj3fBcAe0NXlryXzRcHOh1FygZfI9zLIW80rwKSvtZVxQDP5tmwWYbQWXXuOP4tETHDXMj/P0lkPU02Btf4z2iClT57q3jaC3Sivgsg8huUr3Q0ynHPB33krZvVvEWpco/9eOA1TyIvyAaZUYmdGD3WSIUrk9uoCI3vZW7CW9Yk5fiGkftr3Kmc3wP29BkOE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/03 03:17PM, Yeoreum Yun wrote:
> __mm_populate() uses mmap_read_lock() to acquire mmap_lock.
> If the lock is contended, a task waiting here cannot abort
> the wait on a fatal signal.
> 
> Use mmap_read_lock_killable() and exit the populate loop if lock
> acquisition is interrupted.

You are restating the code here.

> 
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>


> ---
>  mm/gup.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index 4c0d00c37c21..65ce0c5a8e02 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -2049,7 +2049,8 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
>  		 */
>  		if (!locked) {
>  			locked = 1;

Please move the locked = 1 below the return on the failure of trying to
lock.  It's fine today, but may not always be.

> -			mmap_read_lock(mm);
> +			if (mmap_read_lock_killable(mm))
> +				return -EINTR;
>  			vma = find_vma_intersection(mm, nstart, end);
>  		} else if (nstart >= vma->vm_end)
>  			vma = find_vma_intersection(mm, vma->vm_end, end);
> 
> -- 
> 2.43.0
> 

