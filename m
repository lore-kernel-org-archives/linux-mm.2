Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC300606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6/vCBlx
Received: by kanga.kvack.org (Postfix)
	id 892736B05BA; Mon, 14 Dec 2026 20:16:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 870E16B05BB; Mon, 14 Dec 2026 20:16:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A7D56B05BC; Mon, 14 Dec 2026 20:16:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DB8A26B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:16:53 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 84526C0E45
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:16:52 +0000 (UTC)
X-FDA: 85544453064.11.19CCE29
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id C7A16100011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:16:50 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="X6/vCBlx";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797297410;
	b=dCWi/1GYAlWLHMDKIhvcL8jx7/gZFs1V7Rn5kpVmLkQ2w8AyAvE5VILimDrf/lFqPv3a9Y
	1z2lf5QVWTQd4R060JvL2Weckzwt3mOC4TQHN5AaF8N7A9bjA4B+XihMmx0qWqmCDnw05M
	rvVw4mMiAYm4ck8/BIOi+rsXCyifIpI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297410;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0yvQ4ii0JbKRwIoa1sizdYCGQxz4bNOtQOxIYc6ntGo=;
	b=5eOWHBOJbkMtkxTW+1TJuIo9neWwoQh1DW1e0lWj31KDogaFKw0H+b9wQaxwA7oP/5YHlZ
	nZbp0esBc4jdj3e2AQWfBIuKAZaP/sGKg4jLeDLz72XKNgLzpENEAhrvjUcTVbbI2e9off
	rXRVukcTgXoQnoMSUPo3X03zGrR23eM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="X6/vCBlx";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D42F4042C;
	Tue, 15 Dec 2026 01:16:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C848B1F00936;
	Tue, 15 Dec 2026 01:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297409;
	bh=0yvQ4ii0JbKRwIoa1sizdYCGQxz4bNOtQOxIYc6ntGo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X6/vCBlxQ62BndjlesusXyDhCJQAPTs9IWhcKApO4Pw/OkVtYZo7TCyHxqDkwacJd
	 MHX3EvYs1CTF1XFE1VyFbwCZNdahcbyHqsvi/tm9b/Clewq7KJwmg7pITV+0ngbupv
	 oJBwgXfgplZQXLhwmbyfhVCcoO2O577HeawzhBb9EcfIIGF65FofmySL8GPfp4pWxG
	 iO8TEXn1FBYINtImUPZUDGNkBjgKbS3SMo0ErJy4bC3Vj8dz7Wh6yZ9/qOmV15C+V9
	 Fhn+uQtS5GsfBbfVzTmL0B1//BNNn2Xb3MKtV/HYS7kGC+GJ4rFXkLAFpDA349lALr
	 SV/mSOb5HSynQ==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
	"Sasha Levin" <sashal@kernel.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"Lorenzo Stoakes" <lorenzo.stoakes@oracle.com>,
	"Shakeel Butt" <shakeel.butt@linux.dev>,
	"Suren Baghdasaryan" <surenb@google.com>,
	"Vlastimil Babka" <vbabka@suse.cz>,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.18.y v2] mm/internal: define mmdrop_async() out of CONFIG_MMU guard
Date: Mon, 14 Dec 2026 17:16:40 -0800
Message-ID: <20261215011641.85958-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269518@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rtdn4um5yerg4rnkp9rc5tjnwqp5fzsi
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C7A16100011
X-Rspamd-Server: rspam07
X-HE-Tag: 1797297410-447810
X-HE-Meta: U2FsdGVkX1+k0N02ikF/j89i6J0/T14tA40dBbHrkxHWkOUirwl4umUtHGq+zmsGODyLClJvQN5yT6/DqYfybaCVA7RWD70r4bVUiI67VgQBvkSeF7yHIJgS8byys8tXIIacqPHOw8tkXx4uBqCwVFMfPuJo64wmwMSFPAP9egLS6OtuTcjLDDyxzleNWFNCxncYJtTFQg3N4S5ZN568liob1gJcS684Wz0DfvU9F3X/6t7qmc8vahcc8tzID6Fv5gaaOyT3zf+UMqcMT3jAf5sVP5Zm/knFO+xWjvOW5YayJpAhdUDanMx5PJ8Ukc5SStlgxO3AQC1BXyAbuMkKYKCFHnqXKQBJ6NPup7sJY2cHjKFDIo4jc7owPdfGDufEHQMLGpfow+sFtDZ120gNorgCIy7TFLwXrCjYlPmVdwWjn9Hy8fU9BjvqCK+JQ8f1PxLHckQvbzka9H14OcI5CURYf7f5CKNXc80OjLGaRe2Gusu7szcQaOBixejN5YZkVNp/XlWco2E5QoB3NWDs5nFqM2MQVR79IlbtghNRBZ2D3kpQQbmBh5NrWyA8SmQzQn0IBC0zqsFdXqlCoNhBWzlB92yC0XeBS5gqxqdA2T3OmibiEzlTFS6AGri4uld+lOYxqayVeN69sjAFgXNv2Nu3AV3Ges3EY+E+193Wnp6MDmdR6QmuDNivntTSmgwENdWXINLjv6k17pPto6PWOiNwB/XjNthjBLPnVi10HgLcj7PTbRUI+h3TmUSjkF61dglkH4H3BdbAOFObv+3PtGAV4wLJ6l1xy7G5mNW+7Hzg41S22zM4A+DfeWTvrSf0t1Os6SwC7pCOcmPj2zaI7Yak/rjzq0BHBwUvVERMBkGg+GL0tvzJHpmotZnf397QboiLFbTmS+mfRJPSEGHm50GPVqIXytpUjQxzRPa9LFUuJIGqCbggkZp1Fp3eov6We7KsUroZD4U8MTAjYTW
 7PfHW412
 oBrWwfKBLRfp+p8FMsCS1FZrGNnRkwhYHS50ksNA3bKETDpnoJLf2dX5LKjGHizk5/spFh6vwjj0qKTrDDySbEBjVMr9NUHwUJz2wLx331Y9EHVVfR+5fsQxc4QEgPYdhNTVMyiYgBtNB9BbbKPZp1giM98iogTMIlNDBBP4raS3ShgSxC7sRtYwZ/9XxXXaDgx6YiCT/zBxeliqS5CAPfy1a4l4iKetVTcVVxfirYu1h7yDqdrkj638xP9gFgvXo3Bqi0SX/08EmtezcxMIdwvaD6SBdTGrknhlVgEOuqlXYtT3vlN3JWHRYfaRKOU2VT8iNzwMdqqFHOVZPBxixxOrcsDyzc/unbT5PXjaB74LV/s5ZsYwaBrZdBuMMsZ+4g3S7ETXGiYs5SfPBy2aLC5pl19SE9+CQuwRovceUcvNJpSxHiXSC7/bo82qW5/STuG4A98xnR29Bl/bzJnk5abc3ua0HKTBxqX8DbTvhyQjHwTSwmiUloGEtutkT22zCC+EpErH2GvsDSKTomZmJbznOolIWuYJu5rj5qfg5DNs9LvVaxDFSOerncxa3HZrSLYkZ1n+FEirBmhHLoneO4+rQlDV0PaXldhWz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 22:01:59 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] mm: missing Fixes trailer for commit 05ba2b7861c2
> - [Low] mm: unnecessary CONFIG_MMU ifdef split around mmdrop_async()
> --
> 
> commit e2fd07d69bc19566607b4cba606e9038703d3894
> Author: SJ Park <sj@kernel.org>
> 
> > mm/internal: define mmdrop_async() out of CONFIG_MMU guard
> >
> > Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
> > vma_start_read()") on linux-stable-rc.git fails build when CONFIG_MMU is
> > unset, like below:
> >
> >     kernel/fork.o: In function `__put_task_struct':
> >     fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'
> >
> > Fix by putting the definition out of the CONFIG_MMU ifdef scope.
> >
> > Signed-off-by: SJ Park <sj@kernel.org>
> 
> [Severity: Low]
> This fixes a build failure introduced by 05ba2b7861c2 ("mm/vma: drop mm
> asynchronously in vma_start_read()").  Should this include:
> 
>   Fixes: 05ba2b7861c2 ("mm/vma: drop mm asynchronously in vma_start_read()")
> 
> or, if targeting mainline:
> 
>   Fixes: 44926897b6c2 ("mm/vma: drop mm asynchronously in vma_start_read()")
> 
> > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > index 2b2ea9507a63e..347380a2f835e 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -454,6 +454,7 @@ void __mm_reset_vma_seqcounts(struct mm_struct *mm)
> >  EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
> >  #endif /* CONFIG_PER_VMA_LOCK */
> >  
> > +#endif /* CONFIG_MMU */
> >  static void mmdrop_async_fn(struct work_struct *work)
> >  {
> >  	struct mm_struct *mm;
> > @@ -469,6 +470,7 @@ void mmdrop_async(struct mm_struct *mm)
> >  		schedule_work(&mm->async_put_work);
> >  	}
> >  }
> > +#ifdef CONFIG_MMU
> >  
> >  #ifdef CONFIG_LOCK_MM_AND_FIND_VMA
> >  #include <linux/extable.h>
> 
> [Severity: Low]
> Instead of splitting the single CONFIG_MMU block in mm/mmap_lock.c into
> two #ifdef CONFIG_MMU sections, would it be cleaner to move
> mmdrop_async_fn() and mmdrop_async() completely outside the #ifdef
> CONFIG_MMU guard (for example, right after #endif /* CONFIG_TRACING */
> or at the end of the file)?

For stable-only additional patches, the above two points can be ignored in my
opinion.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261213220142.7760-1-sj@kernel.org?part=1
> 
> 


Thanks,
SJ

