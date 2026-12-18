Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D257606A339
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 11:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CH0lskrD
Received: by kanga.kvack.org (Postfix)
	id 4EF086B05B7; Fri, 18 Dec 2026 06:59:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C6436B05C6; Fri, 18 Dec 2026 06:59:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38F4E6B05C2; Fri, 18 Dec 2026 06:59:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1236D6B05B7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:59:11 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E9ADA1C3EB9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:59:09 +0000 (UTC)
X-FDA: 85556958018.29.5836B74
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 55801180011
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:59:08 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CH0lskrD;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797595148;
	b=B0grYQvyV8yi4kM+QzVao3T5qB1aloGTU08tCA/Y88Y/AF/wHkFYK182Dk1BnSZYEJ9aX/
	11bKb0ER/b4F5DzMqIzxrD25daEbmvULn8tGq4MMhxxahu84/BzgjKps/cZrXsklQv8mXY
	8GIcRF0wtdw+BftqRXrNznZF36M/+ro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797595148;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kP0CQrDT1d4ykj4w+oO3PhcHiSLugy0bVPafZWVf4m8=;
	b=F5K9hHbW39S2jhhKL1ZoptkDkCClsPTvWdD6jqeNLUy/64v+GHJDzH+78YqYEc0qJlJj/q
	bH+Pl7rAXX63AIMDc6tRVt8574StbVMGu3KSRJ/ayxH+ZhTp71wlSmH4L4H0hw0J+hq90f
	bg/RsunEDrYFk6MG53ghUIbVLBr7T9Q=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CH0lskrD;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B9B74626E6;
	Fri, 18 Dec 2026 11:59:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED0301F000E8;
	Fri, 18 Dec 2026 11:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595147;
	bh=kP0CQrDT1d4ykj4w+oO3PhcHiSLugy0bVPafZWVf4m8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CH0lskrDQSgU3muYazuSl/ojOxeK3o17g2++s6h1tedfEKqrxYlq2UApiN/GaVf7U
	 rcWzSLZtAG/c416LIqidT+GoUQEIqgLYP6M9PIkFubnaOegf7E/nTrx26ZVwkmpIfT
	 LTj5TKxN/EXYVKroRPs4sQKhpLXQONbtlUIPjgw9REMUl0lhnOFIw+NriKke7d6Vti
	 LbwgoO0Bj4X5C9RNUFNzPD1p0ZxuNYsYnEpaXEq/jKGOgRGChDAX+mbQxlB6Z0gtzH
	 /OToJ2xuuA5dHJzi77PczadyG0mTBmLGCzGzUT0ix34MtCaM/OzCslYDH6VnOxbNRj
	 3iwvGCz+6x6eQ==
Date: Fri, 18 Dec 2026 11:58:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Balbir Singh <balbirs@nvidia.com>, 
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
	Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
	Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	John Hubbard <jhubbard@nvidia.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, 
	Michael Kelley <mhklinux@outlook.com>, Roman Kisel <romank@linux.microsoft.com>, 
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>, 
	Dave Jiang <dave.jiang@intel.com>, Steven Price <steven.price@arm.com>, 
	Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Wei Yang <richard.weiyang@gmail.com>
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
Message-ID: <ayUf8s2MurSd6C5E@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
 <sashiko-outbox-274695@kernel.org>
 <e952192e-ba21-4715-8dee-168a14e4423b@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e952192e-ba21-4715-8dee-168a14e4423b@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 55801180011
X-Rspam-User:
X-Stat-Signature: tduecz7er9c897f1515bcaf8qmp1kpwy
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797595148-794108
X-HE-Meta: U2FsdGVkX1/sE/OuMBS4uE3dfXOZ62SK7TrjK0yucrNSZyR16BOMjdawlUvkrgQI6Ad+wVUZ0LfBOJ3igqgY6ERbCn2ArlJ3QejfLHxh+UcYcFihkzfSCmWXu4ZK8KPdGFrPG9hoQsS4EEeeB8tRXwPtlui8Dti/AJ4j540Mge1jhcmi961eZQDyd8fql4SeLbOhT2afLZCnHV/2Nw8/pLKcY133YdPMDyLwl5+aFp0DANCnjl3TaeIaixOTrourHnVdfJdmL9AItLUjq9Loz99j+xlJrMwuXYZ3T3Go67IGF7mryU/56hbrXx/UpRpiu6HavNqaKmP8ujc/FVr63XS1YjpHVKmOSWhn0keQVJoSLuQGJn9tUDt4YjZNBMRdgiTCjN8YIDy9Dy864GjO2SqhDQU0nzNOYHKmoE1PjtQGd4M2Jb50Vs/LPWupfF7hQt2aUozNyyV4z11pDb7bUUEEJCup62YNtCTveNg8kIAPMEllqZ0yZivzYFTooe4fSg52HwnFHjw7/np13BPumF7GYZt0ZVIbMGrm8zhvoSY8GkXKxDepRYBZ3HtZqv1UYLwhTSSSNASgnRGAmDLzftfJSluhPlMBK2y+xTTRceT/Iiej+eMK0uF6rVki69RPpfv2YfPL1cu2Vxxz1/VKJSDVBioURxlfu4qIFQZI1LvlztZecH7uuMHrF7RTLB+jabtWbrKq62pwKe8XY7j6MpNXGcqw/xWnIz/2uLKCNtIM9AGw9Y3VZ2bZXVbcCop4EoWrShjxrqBmK3bY8GMksmUF0gntX7ey+xmKOfOuMYxgHUdj8M0aOd+nNLRld9eBu9Uzwe4kII+74g2/z95gY8RwcLLc7GrrcyEcjxTGze4Z36pu4TO4TDR5eCvR8sTEsv7enumEy0kpL22FLbMz2mL5XUVFUaXenxEYZyFE6Ek91G8eNHtcV/D7Tj2mIWEZSKUtedSSDSZ3EafV1Sb
 VR8GypPt
 /hf2hfig1lgxDBqqUrRiSsdcKoITeDBuPdEeKDWr6dUoBVpA1eWMFq5rrugvZ1oExwH7FCYhdTJ2wA80bDmKLUHJGWFYiwZYluJhmq1dCoTF4Y3BSjT9wHMNhQKmezliK+qsnPVE2MvBG9CEBVjdkMM023wcBP7UquvBl3I9lV5MXUXgriXMmKSky1jFdtKQq2ONHZMXdD3SZM/piUF59ZBN6xEccTY4wAW4a81YX9Nk6IRm9/idjG5LL98hzpeww79FPsgiQ4gaLJaNq6ASPxYepDu0J3/DAx5oaL2jYktAUT3t0MwwQlZyKJ2AyHoD9QgJaZ/TYux+KK7SrujjPKSrMDtRzJ/g90tC4WRDnnfz5JHNKkAggEyfb8oeK9t9X3UL5JkoVQKP6WZz5X4MsLlIBUg7SAIuNWCxR3+mbI1DtEJOFDRa8LLOmri5ledu1JMYjl2YTQINlwNU4VNWbImOBLMBZXKvcXebDtwAXFY23DZnHdos+0QtKvVj1uDd7+lNwa0fa5CN0xlQNKjzwHurPppth6BhrWh7C5d2Im4SX3pRAsYeDaNtXai9uT8R9GA07JVPRGbMj/i7TxOXZCGOOQOdhZtQZhX2g6AfloJh6h08j3XpSWR10KQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 08:52:56AM +0100, David Hildenbrand (Arm) wrote:
> On 12/17/26 08:38, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] mm: unnecessary folio unlock-trylock in
> >   migrate_vma_collect_huge_pmd()
> > --
> >
> > commit 265b7eda9660bdf5ef14986ae1d2616c35813527
> > Author: David Hildenbrand (Arm) <david@kernel.org>
> >
> > mm/migrate_device: fix splitting the fault folio
> >
> > This commit fixes splitting the fault folio during device migration by
> > using migrate_vma_split_folio() in migrate_vma_collect_huge_pmd() and
> > temporarily dropping the extra reference in
> > migrate_vma_split_unmapped_folio().  It also factors out
> > fault_page_folio() for looking up the fault folio.
> >
> >> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> >> index c7c7752657298..4f2f9f5576005 100644
> >> --- a/mm/migrate_device.c
> >> +++ b/mm/migrate_device.c
> >
> > [ ... ]
> >
> >> @@ -222,14 +227,17 @@ static int migrate_vma_collect_huge_pmd(pmd_t *pmdp, unsigned long start,
> >>  	spin_unlock(ptl);
> >>  	if (!folio_test_large(folio))
> >>  		goto done;
> >> -	ret = split_folio(folio);
> >> -	if (fault_folio != folio)
> >> +	/*
> >> +	 * migrate_vma_split_folio() expects folios other than the fault folio
> >> +	 * to be referenced and unlocked.
> >> +	 */
> >> +	if (folio == fault_folio)
> >> +		folio_put(folio);
> >> +	else
> >>  		folio_unlock(folio);
> >> -	folio_put(folio);
> >> -	if (ret)
> >> +	if (migrate_vma_split_folio(folio, migrate->fault_page))
> >>  		return migrate_vma_collect_skip(start, end, walk);
> >> -	if (pmd_none(pmdp_get_lockless(pmdp)))
> >> -		return migrate_vma_collect_hole(start, end, -1, walk);
> >> +	return -EAGAIN;
> >
> > [Severity: Low]
> > Can unlocking folio here cause a spurious 2MB migration skip for
> > non-fault folios?
>
> Who cares? We don't care unless it's problem in practice. Migration is
> best-effort either way.

ALERT! ALERT! Migration skip! :P

--
Cheers, Lorenzo

