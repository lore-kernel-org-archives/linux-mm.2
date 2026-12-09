Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2EFD3606A336
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 00:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvUdWsot
Received: by kanga.kvack.org (Postfix)
	id 215C36B05B0; Tue,  8 Dec 2026 19:59:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1EC306B05B1; Tue,  8 Dec 2026 19:59:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 103376B05B2; Tue,  8 Dec 2026 19:59:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A62136B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:59:55 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 25CFEA027C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:59:55 +0000 (UTC)
X-FDA: 85522637550.07.4AD01A9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 78188C000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:59:53 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AvUdWsot;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796777993;
	b=cc9XIA6mtv6zqB7r6aCiXjjmy6GVm1ikO3eleUKd4Dsh/vyr4bGknWIJNLpvhhkuw2lXOS
	pYAwz0fCvV6qesabQE7HZCPO83PWTNuGdupWze7J85lCVqUysHL4oBWO6iCEBPBld5cR9q
	ZJsZATLw9WSCQ/MzEJILEBIAfEJOS+A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796777993;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+vQ9inNFCIn8CZma8ZZyPfEsQ2lQZl5x55jpb5q02Ko=;
	b=QEvYJL8rfhSkN6MbcHeM2+DKWR+Xi0KlubtxkMlT93RovG/FtcVhpIh1iMyhqfoOEno033
	IG8EA1ukUkDiltS2thwptyCbUq/qZLaDcwFKGZN//lRcBsUG5aCRCRhMSeA9bFii9vIgAK
	+yoXl8JeYSTHdO4PEqesa63DWWd+Rko=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AvUdWsot;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8E2BB40B07;
	Wed,  9 Dec 2026 00:59:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 206561F00936;
	Wed,  9 Dec 2026 00:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777992;
	bh=+vQ9inNFCIn8CZma8ZZyPfEsQ2lQZl5x55jpb5q02Ko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AvUdWsotUvhA7z64p3vlSt4awtjDZe0A90eqJrXBc6cceLtmmmr0e4u7PZaH3A74C
	 X+aRkelAuvD4Lq+LRndZCQP1o6wHjD3YKNE0pJlSF8IiOUbXVm3Cgfejq2ZF34Ojhy
	 Mzl+freryNb9LEvO0UcWf4uBz75+z5iMMEuho6WEQY+UTsAf5Ys5eM9ip+XSwEWQcF
	 GY7zxcoXU6/SHCLsGzDgX/pbGyEv8RgFfmwOdsXd4hakflk7EIrLi52vPELJThKpCW
	 Ve2a4tfF2cJnnoXnWlmypGeFI1bEmqjOpj8ejq0v358XDrltomlhNW1XJCNTBGMwxy
	 6thsUxDj5k9yA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Enze Li <enze.li@linux.dev>,
	muchun.song@linux.dev,
	osalvador@suse.de,
	david@kernel.org,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>
Subject: Re: [PATCH v2] mm/hugetlb: use account_new_hugetlb_folio() in add_hugetlb_folio()
Date: Tue,  8 Dec 2026 16:59:44 -0800
Message-ID: <20261209005945.100825-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208163713.224fbc6c28005e3de8d6bb93@linux-foundation.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 78188C000C
X-Stat-Signature: rrgaq3zx3raqpkeqbnz37xc598tuts8s
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796777993-454325
X-HE-Meta: U2FsdGVkX19otLyWo/cO+npzPTn7zLO9s+2QQg0C52veKGsp2kg/dIz/TTUUbluCzEl8rTp/TclS4QhQ4nyIW4danvP3KCnqKUhukuqK0/ANdJ+FWKu67acx4hKEKlpjrEaAAuWRA2lx5EpHHKzCf95JAPxfMe/ql6ES9WZLxQ0DBI+spkCH9smtyAzNXmFSLJvY+jL+OBlQVaivHDU55EnVgbFQxgazTqNaPJY/Tu4bhRMkz+GB2xlM55KO/57r6iyHlCxDswFB8hRr9zucKp+FsCf8fw8z65DmbGrsTMsibCCo6ioz2cXodov/5u4iiya3pTzOsxWpmrWig9Oe9atvPUdfSqWhxee5uPdVoFsFbZ03uPGOMHVZWsDnvOd+sl6OTDRRX56vX/XM74NCNwk00syLzJ+4A54HS8G/63l0aF9MGPB/xFjS8ECLvOYCxIO8WnPM27HKnjcYjIyOrRbwQ25Mf3mSFizd/6hSOax2Uy7hTISh+KUcWrBIhcap5FPqXntAjdd/E0q6vtygr0AckDml1h44ZKmDiA6Q4AFLFYLmYTMHFfPdP8QQoUBhj4igMCOqvWwGKGgrzXpmHtomanlWd9umnmLJcW0CuaOvsAAXa1NIYwl+CzCyoYk9n4sMHn3ddKhKMVflJ1tTpowLEnm8arBVv/oU094PswCYM0I2iVHUFn/G1PLiXJFNqAkn2o07Nbijemt2fxSW/uglhv46O3b3GMs9CZbeddJkZI4MaP7GyZdsqMravfbMpAcYfz9k6toYzVK57Ty/qVRJWmmnplWY4xwdWaetxWf1AgjyN1h790SxRcCCbo5gZVt3oBzWL+ty2UJrLAj/39weGVoEP+KLyn4X0EI03Gf78qK/M8kM0+xC06Fys3t+WTWGfc3RD/erau8ulhE8H0+lFy97kmLx9gqfWN3oQqCgRUwRf73acfPwvvbYWM+t8QICa8jJxiAEE/+dlBU
 XFEtC+tR
 p32wzYrpkdKa4V5E0eIfsHLkC+C63uqd7OmT4dz6boIsfRLMMpEXkiUcBQLrJo4HZ+JIocp40CPoLL31sbRENg5gS7K7J4Da0VE/dSm6G97j1wmooFu2ayHBGOt0SLCWA3QVJ5DBqWIaKX7XOFbD7616zhGLyhRAVwUHKEHxfbta8V0JVIM2fI9Q83NIepFqtgbf2PzpccXtVBZHbjJeEVLH23tyShj4lqS23F3bOL2slDLrQDFWydZ3U2X3n7efAn2vnQHL602e8zzYNl2xrgRBo8aU2EH+0h6qS3AcxoHJDfCqK7s9VlEQY1EIDr2sqMbQRQRB6hJUDCKodmbye8EfzGorDswAgFZM9Rau1iFOSujilDr+DYOEo5xJao2Ky+Ltae9FsJvUncT4DFvruv8mpmGguiphD8CNClDsu4pDn1Qk+vPxTn4bVotK3oS2Fk6BbW1cESY5hCn6H35QfheeD43a/S1jsMwPA9LKE8XIOqjgEjATvz83095vFDCfZgnVjwBj7cxMIQthHrcp44tD5xKimLAc7KyD2RohyBCUS0RNmTY1PlK7mzBaaUy1Jo/Gxov/jisXB4og+wONdJ6eI6a+UUcIETQ2vtCztWS8HbqJGsg8sfiJYMdWUyUROn5HW56g6KJrKH2w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 16:37:13 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> On Sat, 28 Nov 2026 21:39:54 +0800 Enze Li <enze.li@linux.dev> wrote:
> 
> > From: Enze Li <lienze@kylinos.cn>
> > 
> > Every other place that accounts a new huge page already calls
> > account_new_hugetlb_folio(), and add_hugetlb_folio() was the odd one
> > out, still open-coding the same two increments.  Swap it over.
> > 
> > The helper is defined further down the file, so add a forward
> > declaration for it.
> > 
> > No functional change intended.
> > 
> > Reviewed-by: Muchun Song <muchun.song@linux.dev>
> > Signed-off-by: Enze Li <lienze@kylinos.cn>
> 
> Thanks.
> 
> > --- a/mm/hugetlb.c
> > +++ b/mm/hugetlb.c
> > @@ -142,6 +142,7 @@ static void hugetlb_unmap_range(struct mmu_gather *tlb,
> >  				unsigned long end, struct folio *folio,
> >  				zap_flags_t zap_flags);
> >  static struct resv_map *vma_resv_map(struct vm_area_struct *vma);
> > +static void account_new_hugetlb_folio(struct hstate *h, struct folio *folio);
> >  
> >  static inline bool subpool_is_free(struct hugepage_subpool *spool)
> >  {
> 
> I think it's better to just move the function when it makes sense to do
> so, So I queued the below.  It also zaps that redundant comment while
> in there.
> 
> 
> 
> From: Enze Li <lienze@kylinos.cn>
> Subject: mm/hugetlb: use account_new_hugetlb_folio() in add_hugetlb_folio()
> Date: Sat, 28 Nov 2026 21:39:54 +0800
> 
> Every other place that accounts a new huge page already calls
> account_new_hugetlb_folio(), and add_hugetlb_folio() was the odd one out,
> still open-coding the same two increments.  Swap it over.
> 
> No functional change intended.

Looks good to me.

> 
> Link: https://patch.msgid.link/20261128133954.87349-1-enze.li@linux.dev
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reviewed-by: Muchun Song <muchun.song@linux.dev>
> Cc: Oscar Salvador <osalvador@suse.de>
> Cc: David Hildenbrand <david@kernel.org>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

