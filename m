Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DDFF606A339
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 12:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rB7jkB7c
Received: by kanga.kvack.org (Postfix)
	id 413E86B05B3; Mon,  7 Dec 2026 07:35:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C3A66B05B4; Mon,  7 Dec 2026 07:35:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B50C6B05B5; Mon,  7 Dec 2026 07:35:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BC4406B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:35:02 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 54A418095D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:35:02 +0000 (UTC)
X-FDA: 85517131644.10.456293D
Received: from mta0.migadu.com (out-87.mta0.migadu.com [91.218.175.87])
	by imf02.hostedemail.com (Postfix) with ESMTP id A4EC480007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:34:58 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=rB7jkB7c;
	spf=pass (imf02.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.87 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796646900;
	b=h8CI6eq/8UgFRJb+IGaKb6L2YUqZeE79XH/UumX1elxg6n7qbqovhuJangXJr/m98LvNHe
	CSJxUUNaPL+t85InBZ3VkoUbFZQwLjbaBkW7CZBWcG2h5TrfbDCaCUxL7uZS0+HBHJbH3O
	uXlr461dqjmIJt6xgrjnRHH6NQ3+Lho=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796646900;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b6VYIE6Ec/NkRiBxnz9tbZhgZWGFmdrjRbU0cvy5Yh8=;
	b=r5A5uYHBaoLO9vSPh4duloxduXNH7UF39Sg2sGCRanQ0f+DArbwkk6psDSeuBYkIxgpJPJ
	/q5VrKU4X3bcuXtCe8RpiBmSlrHr0xrMK+pLIS6Ihq1UxwPe+AW0dC5zwIrK+J1lWFORrU
	JhGfFPkp2Np2wQQh8OAjfmxFxo9AtKg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=rB7jkB7c;
	spf=pass (imf02.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.87 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=flG3tzq2twon4uYdnBd1gZlJfU5IiV9TiSuvexKRxaI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796646897; v=1; x=1797251697;
 b=rB7jkB7cuNFz7fBj5ewoAsT7oKsCstCVhIQlijBu0nVUFyuW9JJEovGTquJHqkbiCP7ujT5x
 g9LyHnsNh/rgKX0uNSYveCvXXWWNxpeVSV50QfRgtpPeXFrvIdfHAlbFlu60BNLOTgljsD7Tj2q
 BDKi4hvXAuGtLLde/JLdCvn8=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id c1f4ba4a76de243a;
	Mon, 07 Dec 2026 12:34:56 +0000
X-Mizu-Trace-ID: c1f4ba4a76de243a
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: david@kernel.org
Cc: Felix.Kuehling@amd.com,
	James.Bottomley@HansenPartnership.com,
	airlied@redhat.com,
	akpm@linux-foundation.org,
	alex.sierra@amd.com,
	alex@shazbot.org,
	apopple@nvidia.com,
	ast@kernel.org,
	axelrasmussen@google.com,
	balbirs@nvidia.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	bigeasy@linutronix.de,
	byungchul@sk.com,
	chengming.zhou@linux.dev,
	cl@gentwo.org,
	clrkwllms@kernel.org,
	dave.jiang@intel.com,
	dave@stgolabs.net,
	dev.jain@arm.com,
	djbw@kernel.org,
	gorcunov@gmail.com,
	gourry@gourry.net,
	hagen@jauu.net,
	hao.li@linux.dev,
	harry@kernel.org,
	hughd@google.com,
	jack@suse.cz,
	jannh@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	joshua.hahnjy@gmail.com,
	kas@kernel.org,
	kasong@tencent.com,
	kraxel@redhat.com,
	lance.yang@linux.dev,
	liam@infradead.org,
	linmiaohe@huawei.com,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	ljs@kernel.org,
	manfred@colorfullife.com,
	mason@kernel.org,
	matthew.brost@intel.com,
	mgorman@suse.de,
	mhocko@suse.com,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	osalvador@suse.de,
	peterx@redhat.com,
	qi.zheng@linux.dev,
	rakie.kim@sk.com,
	riel@surriel.com,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	rostedt@goodmis.org,
	rppt@kernel.org,
	ryan.roberts@arm.com,
	sashiko-reviews@lists.linux.dev,
	shakeel.butt@linux.dev,
	shivankg@amd.com,
	shy828301@gmail.com,
	sj@kernel.org,
	song@kernel.org,
	stevensd@chromium.org,
	surenb@google.com,
	usama.arif@linux.dev,
	vbabka@kernel.org,
	vivek.kasireddy@intel.com,
	wangkefeng.wang@huawei.com,
	weixugc@google.com,
	willy@infradead.org,
	xu.xin@linux.dev,
	ying.huang@linux.alibaba.com,
	yuanchu@google.com,
	ziy@nvidia.com,
	zokeefe@google.com
Subject: Re: [PATCH v2 27/31] mm/ksm: don't convert a shared anon folio into a KSM folio
Date: Mon,  7 Dec 2026 20:34:26 +0800
Message-Id: <20261207123426.258433-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <91e3ff73-653b-4485-b007-ac1ae92afab6@kernel.org>
References: <91e3ff73-653b-4485-b007-ac1ae92afab6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A4EC480007
X-Rspam-User:
X-Stat-Signature: 4hkrrkh9k54bnq9ar7uquixpm3f45kdr
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796646898-689942
X-HE-Meta: U2FsdGVkX1/uMrvFynY0wdCHL5jDb+lLIQPHzLNTnWAHd1RlmtwfrDM6yHkFRCoCxIPC0QmUxaEqbp0NOem/pwopfQabcUVvNnSrvARUl3RIfNngDjYmHEVoPqwOqMi2aOqyG6Y9un22jMeky7oIyqkniVNElLCjfnaXq9ofLl4l5dHad9UD0XGZ9JA2m9Nk4QQ4Nn+cJikv94F9aqN0x1+SkbDUjKnJS2AYy95/50oq9B0v+Uow85U2jX5QWhuv3LL+p8S0MFrs91AvowlHlvYO/VVB8YuqvkwxhPPNBuiCNBAqUU0xPqnoYxljXgLj9ZmdB8L1paAWUVx6Y+OOvlGr4ofjCLf43klkL5O6jv2Eih/z/qb/mCf6e+oFraTz+JBFCCGz3iYCS8yBHIwXi0dCRwXm6hJ8U2/Z7oWQAtjGLBxzgy8xu5nt5zfauUEyqpXtP9u5JptfkOmY1R3P206z0285bisjJUrzx5VBizh3M9R/sqOcov5Q7JogtaTjZpKd8FPTBMpfWB0hRFjZfB4RC3kqW8uzgoy6l3hXdwlnT7ejIdZmqmS86cSZhaBy0Poukkmr2SAdHn4xunRas3QehVvQs64GiJHxB0TYnzZfdCEMlEi2Acno15HggN8OCv75rOfHQJmMtpdJ5dcJacKP6HMMmmc0xcnZLuMO06wrm5SQv5MwsdK/zXdM4Y7kEr3KFVJL+z+2C+5HnrbwfcwZHk1t4jFbnXR0hTaEJ7WQyG3GAUj4GTt/d+zDzftubpH2SoOumPne/gwjr9eT+FW0tzQ22CSrR1dcTyMbPcT5QxiTaa6Bee5em8hCLd4Uj5myVEgiqhscxxijbbpuiLqPuOaFUfd148SRKw2WQQBN4fylgFoUZY9yalRD6upPasSGU9i4SK087GeWHkEarqhycLV89nfLHbge4M+oZhye4NismgjILfSZyPn+okrRS1MbywTGYRmWIYFObWO
 rhthjOP/
 aI2QLfzHGV+vKDn7FDVkkJf2DMoGpSUw8RaFB5DrZPefY5lyOcEZAa+5BkZGrPUceVnapRsoCi7zcCOeWmYKLGRpogYKdTAKiopncNai/AMBUP1d2m/akVOQ51itOmLOTeUuadm/CveSy/KDyp1tB3rrgE0AticPovI17wXTKZyz/VpywEd29Te8M8+40DZZMqLoL78CKaZmfLSD7ou3CUv8yWTMTc1ooQBx1sZ0La4YJcdgF8M3to1UxrJLHmlggLianl27l9RkyVfWpspknwmXMhDHbLu8JBDPjTKrmNUvdeIqmwPEckKZj4MqmnttCKryZxwPs0DIwphUeSLyoWtAtwcG7h5DHP1gHmTp3MQQZtNCNMLgep19/UhYaBPFVnw9LNCgU6DXX/7ubvjZLDU4KCvP/+wPOXbgIbMP7JKeFAnw/z02x8Lnx3nGxrCQGgU8A+6k2CMeMx9VXNEfWHWb5JKs56UFnw1j1PBAi5Iay0W6i2m2793U5LNGvSokveeMt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> >> @@ -2359,8 +2384,19 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
> >>  		struct folio *tree_folio;
> >>  		bool split;
> >>  
> >> +		/*
> >> +		 * Try merging in both directions: if one folio is shared but
> >> +		 * the other isn't, one direction will work. Merging will fail
> >> +		 * if both folios are shared.
> >> +		 */
> >>  		kfolio = try_to_merge_two_pages(rmap_item, page,
> >>  						tree_rmap_item, tree_page);
> >> +		if (kfolio == ERR_PTR(-EBUSY))
> >> +			kfolio = try_to_merge_two_pages(tree_rmap_item, tree_page,
> >> +							rmap_item, page);
> >> +		if (IS_ERR(kfolio))
> >> +			kfolio = NULL;
> >> +
> >>  		/* We might have split the folio. */
> >>  		folio = page_folio(page);
> >>  		tree_folio = page_folio(tree_page);
> >> @@ -2375,7 +2411,6 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
> >>  		 * split_huge_page should succeed.
> >>  		 */
> >>  		split = folio == tree_folio;
> >> -		folio_put(tree_folio);
> >>  		if (kfolio) {
> >>  			/*
> >>  			 * The pages were successfully merged: insert new
> >> @@ -2401,7 +2436,9 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
> >>  				break_cow(tree_rmap_item);
> >>  				break_cow(rmap_item);
> >>  			}
> >> -		} else if (split) {
> >> +		}
> >> +		folio_put(tree_folio);
> >> +		if (!kfolio && split) {
> >>  			/*
> >>  			 * We are here if we tried to merge two pages and
> >>  			 * failed because they both belonged to the same
> > 
> > [Severity: Medium]
> > Does flattening ERR_PTR(-EBUSY) to NULL cause cmp_and_merge_page() to split a
> > shared large folio anyway?
> > 
> > When page and tree_page are two identical subpages of the same fork-shared
> > large folio, try_to_merge_one_page() returns -EBUSY early to avoid locking or
> > splitting it.  Overwriting ERR_PTR(-EBUSY) with NULL leaves split set to true
> > (folio == tree_folio), so if (!kfolio && split) still calls split_huge_page().
> > 
> > That breaks up the shared THP across all processes mapping it for no
> > deduplication gain, since the resulting order-0 folios remain shared and
> > still return -EBUSY on later scans.
> > 
> > Retrying try_to_merge_two_pages() in the reverse direction is also redundant
> > when page and tree_page belong to the same folio.
> > 
> > Setting split = !IS_ERR(kfolio) && folio == tree_folio before clearing the
> > error pointer, and skipping the reverse retry when
> > page_folio(page) == page_folio(tree_page), would avoid both.
> 
> We could throw in a
> 
> diff --git a/mm/ksm.c b/mm/ksm.c
> index 33c270aae3285..330b06175d509 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -2478,7 +2478,7 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
>                         }
>                 }
>                 folio_put(tree_folio);
> -               if (!kfolio && split) {
> +               if (!kfolio && split && !folio_maybe_mapped_shared(folio)) {
>                         /*
>                          * We are here if we tried to merge two pages and
>                          * failed because they both belonged to the same
> 
> 
> But it raises the question how to handle folios that are "maybe shared" but have some
> unshared pages that we could merge after a split.
> 
> We could also drop the early folio_maybe_mapped_shared() before the split this patch adds.
> 
> But ... I don't think we care about COW-shared folios all that much.

Yeah, I thinks so too.

Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>

> 
> So I'll just fold the above check in when applying.
> 
> -- 
> Cheers,
> 
> David

