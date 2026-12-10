Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD23E606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=TFVyhJOx
Received: by kanga.kvack.org (Postfix)
	id 82EDA6B0760; Thu, 10 Dec 2026 04:22:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DE9D6B0761; Thu, 10 Dec 2026 04:22:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A6E76B0762; Thu, 10 Dec 2026 04:22:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3DAEC6B0760
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:22:48 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D2FE61C3FF1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:22:47 +0000 (UTC)
X-FDA: 85527533574.04.E2309AB
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	by imf27.hostedemail.com (Postfix) with ESMTP id AF82340009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:22:42 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=TFVyhJOx;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf27.hostedemail.com: domain of linmiaohe@huawei.com designates 113.46.200.220 as permitted sender) smtp.mailfrom=linmiaohe@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796894566;
	b=fWVMdRZ5iV9Fr23bUuIs7OxmH20/tfxLXINc9/CMJtzgc6MlFR3popmp3UaW8NRJ6RFOzg
	wPlM8BRXnVSrrkZXLZotNaW+FXfcJCEk2YV1N1pdrV2ftcIQApJe3kByr64LLm5zCbP/qM
	zzsebXiZlAqTolgQncF59RnuXb/JV1U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796894566;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6nCTDV0tLKXZFVp0spXegd01sbLVkNEA9R8mPjmkb5s=;
	b=ue6rwvmQTSsXIZb1ODi/0fnihjwWxqnwE8MTqaE0oq/e22tmQMFnR+ciBtRJ99KTMYuM3i
	em3msHExnhZGGDkETJ46IYcLRaw2Y4L9kbMyqCnk7w8kziSB9+PSzJeKJCZnBCviFaONXn
	QI76iRggt2GQBaE9qW2z5BDQjS4S3AI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=TFVyhJOx;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf27.hostedemail.com: domain of linmiaohe@huawei.com designates 113.46.200.220 as permitted sender) smtp.mailfrom=linmiaohe@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=6nCTDV0tLKXZFVp0spXegd01sbLVkNEA9R8mPjmkb5s=;
	b=TFVyhJOx7BqDvpShXIsMm0MdsG/Lj6WUBUNPZjckbkLfjPGgI1i5UkZ1B6nmA7dinj8hX+d0G
	9kOwBXDEwKfT9arJIitUiDTv+XQzsTygKHqW1Tfso3gHJQytHUisdoQjfqKQGOIjXeEPjAZlsPL
	z8DFN4CnroNqTERSoKUCfm8=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jlRzm2D7pz12LG5;
	Thu, 10 Dec 2026 17:21:56 +0800 (CST)
Received: from whupemk100004.china.huawei.com (unknown [7.152.185.74])
	by mail.maildlp.com (Postfix) with ESMTPS id B349740577;
	Thu, 10 Dec 2026 17:22:35 +0800 (CST)
Received: from [10.173.98.82] (10.173.98.82) by whupemk100004.china.huawei.com
 (7.152.185.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:22:34 +0800
Message-ID: <f5ca9b40-9f16-48ea-acc4-291ee051dc02@huawei.com>
Date: Thu, 10 Dec 2026 17:22:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/memory-failure: fix races when handling free
 HugeTLB folios
To: Muchun Song <songmuchun@bytedance.com>
CC: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Joao Martins
	<joao.m.martins@oracle.com>, <linux-mm@kvack.org>, <stable@vger.kernel.org>,
	Oscar Salvador <osalvador@suse.de>, Andrew Morton
	<akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>
References: <20261205121205.83068-1-songmuchun@bytedance.com>
Content-Language: en-US
From: Miaohe Lin <linmiaohe@huawei.com>
In-Reply-To: <20261205121205.83068-1-songmuchun@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemk100004.china.huawei.com (7.152.185.74)
X-Stat-Signature: 54acdgyk1958cgis1db1gz9677y49jiw
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: AF82340009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796894562-903492
X-HE-Meta: U2FsdGVkX19KEbBr/qteFscmuI+/d3+IIjjeSWMNLgjsZNNStoEwqpaifGWFcxpvoPdVTrWW0WyezYi0K21THCtPdOQWomfnxV8DwFqrdRdc3xGJQ8PkZzvRWa/BJOl8ZNk4paeDcKtEn20vXrmwKQud6a6uX6dESEG6SowIeyOxjAsuicirueXkAcL3K3Wseb/JL0edcgarlRWH3U8GAqpLEZTVfy2v6QtbZXwIB6fn3mPkW0mXATOuZZH7iJyA4DgjQfzNt7XAdPQp7smUQTZH0pY0phXjbqASMAPeqH/Z2NkenohbC7IbK6xjhCG77W7TFNS31ORc9YY42bFbqOWIic27DApGfUxKvckxaoF3wVEbJy5jZ8Nk8OOLEHRwvb6WiCm1XQzFwgaWdysMeGxAuIOXREq1fn1F/XPNWrIW8lsMjg7V8GWmo7gv6DVri9KsXFvqLUQLS4r/Nym2RR0W03fGJyFoEqX5yytueco1E6cBdLzMkRHNwT7nv49aTUd7/IGM/rSvRrJScfBhv5e0ngr+Gb5td7Y1ABybAwOZS+H2mfCJZmyXAUUdbbTwxpC0pbYmxObiKGiWNbs+ueuqk2fF/HM7Q5BKlxKiTqsJi2UHAfSqzMBQr69qPGYCMnI1G4+2pmTHL2AFeSL+jqLATaSSV7K9oBG1SPcs6mz/Up9RN5mDiVNuX2HhgsWFXspFwc6lMPyZysTBG3xrC+RawzQTfuq7xD4I8p2DUyi+YxkyJetDa6uj12C5g/XeajahP5Y3AGqyIN8yotdKsJth0UPdfedWGNmOzkWXu5BZkAt1f8VzIf4r0WxMNoVf0EAGMP1v4J7QNdLvz7p7dM5N9Nq37gTbpXIGJ1w5tgjXahUBuVPr2sOkXNjvZM8oXFNo6NnAAm1c7nauGIm0Vs+gMJ5pvv2JIK8Z91T2Drldq/mzimAE+ux9RhuhmFy0Cl+9n5J1nWVPEayq/p6
 vzZ7kmpd
 CEfBcIQyToom6mpBOtBBJS0KuZRb8VyUqdAzXc0tvVsEd1Qm4TPEfkUBAV1eO9OGLtzkvJDN0axgtXp8LhzSW/FihnOBMeqjZUyQDM0wV6H4R6LutdQ+XMPliAyMJr73i3vDFO2QVPRadIokay9iouDknS+X8hdvvpAu8oDcbBhktid9y5h38QRpF0usnHOEF3dptonw/9tFH9sdE9TPck0xHVTY6dnH/3w5t2PI8aRnI1cfy7MYCMUEJ3RZXjg6WYnm/UGDVoifA1FuXDApyCnlqGuvi5Zgd5us8KdIAkQToWT+NSssiziSElHCYL5LGnoMY1cwg8C0+Vs0q49x0HBa68nqAJrV1BxiRkEBcS9gXVOyTk7y9CfH9QpsLjffV29Y6RB9g7wXHD/+SHdy/csOBdNtIz+YBFT3ySVca6iOnV0pIw9kgs4k3tCX0MpwOg8Vb/yV3Q2LJlnBYn1aINmmFdRU62/MuQqPgf9ef77cdfhmu3891V4SrW3IlxERjr2ck29cCtvHt/5nUgkAR/h+sbBz/sF1lzOy4J1bHop6lySgk+uUyL76znM32v6YbkG/zJMisseG+6udMissO7LRDxq+fbV/EUlpPCrWEz9MYDAI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/2026 8:12 PM, Muchun Song wrote:
> try_memory_failure_hugetlb() does not hold a folio reference when
> get_huge_page_for_hwpoison() returns MF_HUGETLB_FREED, but it still
> locks the folio and may clear its HugeTLB HWPoison state after dropping
> hugetlb_lock.
> 
> A concurrent pool shrink can dissolve and free the folio during this
> window. Locking it can race with the page allocator's free checks and
> cause a bad-page report and a leak, or modify a page that has already
> been freed or reused.
> 
> CPU 0                           CPU 1
> try_memory_failure_hugetlb()
>   get_huge_page_for_hwpoison()
>     spin_unlock_irq(&hugetlb_lock)
>     return MF_HUGETLB_FREED
>   folio = page_folio(p)
>                                 remove_hugetlb_folio()
>                                 __update_and_free_hugetlb_folio()
>                                   folio_clear_hugetlb_hwpoison()
>   folio_lock(folio)
>                                   free_frozen_pages()
>                                     __free_pages_prepare()
>                                       free_page_is_bad()
>                                         /* PG_locked is set. */
>                                         bad_page()
> 
> Cleanup can also interpret reused tail-page metadata as raw_hwp_page
> entries. Resolving page_folio() again does not ensure that it identifies
> the folio originally marked HWPoison.
> 
> CPU 0                           CPU 1
> try_memory_failure_hugetlb()
>   get_huge_page_for_hwpoison()
>     spin_unlock_irq(&hugetlb_lock)
>     return MF_HUGETLB_FREED
>   folio = page_folio(p)
>                                 remove_hugetlb_folio()
>                                 __update_and_free_hugetlb_folio()
>                                   hugetlb_vmemmap_restore_folio()
>                                   __folio_clear_hugetlb()
>                                   folio_clear_hugetlb_hwpoison()
>                                   free_frozen_pages()
>                                 /* Tail private is reused. */
>   folio_lock(folio)
>   if (hwpoison_filter(p))
>     folio_clear_hugetlb_hwpoison()
>       folio_free_raw_hwp(..., true)
>         __folio_free_raw_hwp()
>           /* Reads and clears reused private. */
>           llist_del_all(raw_hwp_list_head(folio))
> 
> Batched vmemmap restoration exposes another race in the same window:
> HPG_vmemmap_optimized is cleared before the final TLB flush. Cleanup can
> then write HWPoison to a raw tail page through a stale shared mapping,
> corrupting metadata shared by other HugeTLB folios.
> 
> CPU 0                           CPU 1
> try_memory_failure_hugetlb()
>   get_huge_page_for_hwpoison()
>     hugetlb_update_hwpoison()
>     spin_unlock_irq(&hugetlb_lock)
>     return MF_HUGETLB_FREED
>   folio = page_folio(p)
>                                 remove_hugetlb_folio()
>                                 hugetlb_vmemmap_restore_folios()
>                                   __hugetlb_vmemmap_restore_folio()
>                                     /* Restore without a TLB flush. */
>                                     folio_clear_hugetlb_vmemmap_optimized()
>   folio_lock(folio)
>   if (hwpoison_filter(p))
>     folio_clear_hugetlb_hwpoison()
>       folio_test_hugetlb_vmemmap_optimized() -> false
>       folio_free_raw_hwp(..., true)
>         __folio_free_raw_hwp()
>           /* May use a stale shared TLB mapping. */
>           SetPageHWPoison(raw tail)
>                                   flush_tlb_all()
> 
> Perform free-folio filtering and HWPoison cleanup in the same
> hugetlb_lock critical section that identifies and marks the folio.
> This prevents concurrent dissolution and vmemmap restoration during
> cleanup.
> 
> Only lock in-use folios, whose lifetime is pinned by a reference.
> 
> Fixes: 8c6c2ecb4466 ("HWPOSION, hugetlb: recover from free hugepage error when !MF_COUNT_INCREASED")
> Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism of raw error pages")
> Fixes: c24f188b2289 ("hugetlb: batch TLB flushes when restoring vmemmap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

Thanks for identifying and fixing these races.

Acked-by: Miaohe Lin <linmiaohe@huawei.com>

Thanks.
.


