Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FCB3606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=chos4v5e
Received: by kanga.kvack.org (Postfix)
	id 4965C6B0601; Wed,  2 Dec 2026 03:14:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4473E6B0604; Wed,  2 Dec 2026 03:14:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 35CDF6B0605; Wed,  2 Dec 2026 03:14:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 12FBA6B0601
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:14:17 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 902C31201F6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:14:16 +0000 (UTC)
X-FDA: 85498330512.10.0AE535A
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	by imf11.hostedemail.com (Postfix) with ESMTP id 0A2AC40002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:14:12 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=chos4v5e;
	spf=pass (imf11.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796199255;
	b=prVSCUUQEinbRONdW+3wSGKQb9b/I6qeO7Do+hWh7o2NpJn8HWm7kwll3qveqyMvu+yQcK
	FN20xMMrx8s7VKhFU9lN4sUJZh8ysOgji9IrW+qhSvsbqQ7rveC/D93/BI5duLqllirFcw
	t1aLH+fbc3vUMMuJO6OPDtWfP3UXGi4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796199255;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=knZrXz4/rmwlGPKg6xXZn16eMDnQU9asDWFQqLNAgEM=;
	b=qp6PCCjvR6Ru6HgfmWRljRMHPuif8oz+hQDM+B/YFeb2mGK357f3rbM8bH/+fuASExpf5/
	6uQi+n7qgX0l0cwVP3njURAxCTZkg5mOD5kYDgPaW5fHmV5jEYtmw8cXnkgdX4GfbBC7UY
	hMvP823AGHuPOukSqIZ0s8PMZmIoht0=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=chos4v5e;
	spf=pass (imf11.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796199243; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=knZrXz4/rmwlGPKg6xXZn16eMDnQU9asDWFQqLNAgEM=;
	b=chos4v5eMP0cIDi2ClMwJ8N0yX8zgiIsU4L11flPB4qACwWSXvk2Pn+6UOd1QVYhC9SIu32QvO5aV8rRYWwZNsPyAPa0Hfm9xj1X4mbJxtmX4ebOgy0UJ5Rv5Xmmkol7UhAACSpNuvcC1JeH8cYnBLcCLq8qxaM86GsYR4RFp/w=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XG8UuDF_1796199242;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG8UuDF_1796199242 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 16:14:03 +0800
Message-ID: <1a850e32-9242-45e6-ab46-bd23beeacc5c@linux.alibaba.com>
Date: Wed, 2 Dec 2026 16:14:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/shmem: don't allocate the replacement folio with the
 folio locked
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261201221305.93395-1-azpijr@gmail.com>
 <ecc37588-8324-4640-a094-e45dfd59633d@linux.alibaba.com>
 <aa390202-1978-44b0-b744-b6bdaf106366@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <aa390202-1978-44b0-b744-b6bdaf106366@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 0A2AC40002
X-Stat-Signature: cqqzfbupojxmdayine1mnguhzdh33y5d
X-Rspam-User:
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796199252-72730
X-HE-Meta: U2FsdGVkX1+RADZpuVmR31w5hC+385sQOySNeKDTzyDtvtwfgPkKGo4XfT0F6ZUlb3ATfURoMBcAaStuXX0XioXq0ZpooOe6dUjfyns5354pIaHqtObPwMgYn1smb710BP+sbGaLPfqrKjfJRZnaKUzWkw/cnmbb4i+npbRLOaFe6GlbQl44qrYNuBkRxVW718ZCgFwKNKJAWNidjOT2SzM79ywKrdul7Z0BnvkhD5aiprEkmNGA169XoDh4lra344vfRJxXUM1oqoKifZC1EhllARxlVfYIc7n9BkiPt+vuNY2lXCnMhQa/mSyzIG4fQoQEAllUa/Le8nIrlLRGPpWxrAvvfPU3pYL5+FppY5GK1h8wLalBjwy8k56paYWga82PYOWH2mFYmv3ZSl9n8izVRNBe7MZ0f9VF6qXDs2HcHRiWZwdkeunOvH9Kobl9wyOXvWYHLo2J0EZev1rDXcVPwYEAhS1eB9rtj3JBUqhBv2/NtKHnsGWShInR9KfNzqqJYv3w9vheHcn3ZxIRpq3TkvOfzzMBYmKMwkPBsNkOtaYaLi+2TQh5QYCrVt2TbsL+Iv/lPoDR8R5vMZuxFFE9d4o2YiSFqMVJvnCvsx69TPuTfIx4tIlAC19CWw0Wl5Ho7JqexoekHh25AH3Y8+6nzc7yaURqO9KGa7S3YO7sVTFnrrlYqYTO5SvENriXzisQMLMH1P4TUVfcRMRHh/DCEYf9TptM0rVkI1EH6QzCMmbuPW31ZRkS7zP8kxOgu15iZSS21I37vPsErm0hwRP9rujNiYxYcmbRAKT4+oHsPrmxJDBhayAePI8fSM0aPyKeWvEbApzd8jcEdy7uIsXyBBDyypNp9VR8/qmhGzl25OQMY5RigR1vAhOU30gzYgVkabK7/r61nFayKS9r9/kwY2VRJPCu7I1bsjvMNRRIZbBv2jUySi+M7lw35aOxiLQZSPAAANQbjnANwb5
 ywk3LvnS
 vJuLpQ7D4KkEl571Z2RzjpJCq71Qo7NswiDdVnfcxAQJ/u9KiT5h2IqS0PnueTnKvuCVDK9DLXkV46C0RuyjDfYd0xWMOU64BqZFXhzPqc5bfgYjZvxMHhzHWBTGfkUuGHmkFOV7xYxuKEyrUM9lnEuS7RJZM7WK/a6gzJSp+vQ4DQU9LCDvgHU5w8IcpUi94kUwV0NP0gjMfXEXZ7NfXzKnhvgPFifu7YSiNj+TP6AmHzal5tzGJKLhc6K+kBjJo0PzHrYSp7Jk2VNyXqnJnPbnIBzp6srMuniKUpwJNCeK42gisOVX9ISVrkZzA/DrL/lRcJ41BWOWDFZRhYEBx6lFGOdF1byOcAqIRstJCaMocD6qDjQ9MyD/2iZhnGfC/ZfXz/grp9rOW1vJAP1m25JfpG9E1LOhFbdX5SzQZwv6NTk7qHJy4Phdf0OuXNHfIEaSnHjin+jRd0sL0Fq98K5lBLSlyzXVvJtK+/oAZOUgEK4skNyd4YWk5YAZoj9+w1eGI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/26 4:05 PM, David Hildenbrand (Arm) wrote:
> On 12/2/26 08:45, Baolin Wang wrote:
>>
>>
>> On 12/2/26 6:13 AM, Jose A. Perez de Azpillaga wrote:
>>> shmem_swapin_folio() allocates the replacement for a swapcache folio in
>>> the wrong zone while holding the folio lock, usually with __GFP_FS.
>>>
>>> The zone check doesn't need the lock, so allocate the replacement before
>>> locking the folio. The folio can't be split in the meantime, since we
>>> hold a reference to it.
>>>
>>> Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
>>> Link: https://lore.kernel.org/c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org
>>> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
>>> ---
>>> Tested on x86_64 in QEMU.
>>>
>>>    mm/shmem.c | 46 +++++++++++++++++++++++++++-------------------
>>>    1 file changed, 27 insertions(+), 19 deletions(-)
>>>
>>> diff --git a/mm/shmem.c b/mm/shmem.c
>>> index e06dadd2be2c..3ffd54e4bfb4 100644
>>> --- a/mm/shmem.c
>>> +++ b/mm/shmem.c
>>> @@ -2369,32 +2369,32 @@ static bool shmem_should_replace_folio(struct folio *folio, gfp_t gfp)
>>>    	return folio_zonenum(folio) > gfp_zone(gfp);
>>>    }
>>>    
>>> -static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
>>> -				struct shmem_inode_info *info, pgoff_t index,
>>> -				struct vm_area_struct *vma)
>>> +static struct folio *shmem_alloc_replacement(struct folio *old, gfp_t gfp,
>>> +		struct shmem_inode_info *info, pgoff_t index,
>>> +		struct vm_area_struct *vma)
>>>    {
>>> -	struct swap_cluster_info *ci;
>>> -	struct folio *new, *old = *foliop;
>>> -	swp_entry_t entry = old->swap;
>>> -	int nr_pages = folio_nr_pages(old);
>>> -	int error = 0;
>>> -
>>>    	/*
>>>    	 * We have arrived here because our zones are constrained, so don't
>>>    	 * limit chance of success by further cpuset and node constraints.
>>>    	 */
>>>    	gfp &= ~GFP_CONSTRAINT_MASK;
>>>    #ifdef CONFIG_TRANSPARENT_HUGEPAGE
>>> -	if (nr_pages > 1) {
>>> +	if (folio_test_large(old)) {
>>>    		gfp_t huge_gfp = vma_thp_gfp_mask(vma);
>>>    
>>>    		gfp = thp_shmem_limit_gfp_mask(huge_gfp, gfp);
>>>    	}
>>>    #endif
>>>    
>>> -	new = shmem_alloc_folio(gfp, folio_order(old), info, index);
>>> -	if (!new)
>>> -		return -ENOMEM;
>>> +	return shmem_alloc_folio(gfp, folio_order(old), info, index);
>>> +}
>>> +
>>> +static void shmem_replace_folio(struct folio **foliop, struct folio *new)
>>> +{
>>> +	struct swap_cluster_info *ci;
>>> +	struct folio *old = *foliop;
>>> +	swp_entry_t entry = old->swap;
>>> +	int nr_pages = folio_nr_pages(old);
>>>    
>>>    	folio_ref_add(new, nr_pages);
>>>    	folio_copy(new, old);
>>> @@ -2426,7 +2426,6 @@ static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
>>>    	 * cache.
>>>    	 */
>>>    	folio_put_refs(old, nr_pages + 1);
>>> -	return error;
>>>    }
>>>    
>>>    static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
>>> @@ -2545,7 +2544,7 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>>>    	swp_entry_t swap;
>>>    	softleaf_t index_entry;
>>>    	struct swap_info_struct *si;
>>> -	struct folio *folio = NULL;
>>> +	struct folio *folio = NULL, *new = NULL;
>>>    	int error, nr_pages, order;
>>>    	pgoff_t offset;
>>>    
>>> @@ -2636,6 +2635,14 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>>>    		index = round_down(index, nr_pages);
>>>    	}
>>>    
>>> +	if (shmem_should_replace_folio(folio, gfp)) {
>>> +		new = shmem_alloc_replacement(folio, gfp, info, index, vma);
>>> +		if (!new) {
>>> +			error = -ENOMEM;
>>> +			goto failed_nolock;
>>> +		}
>>> +	}
>>
>> Why not just drop the __GFP_FS flag in shmem_replace_folio(), like the
>> fixes in your previous patchset?
> 
> I think we should try to avoid allocating under folio lock wherever we easily
> can. It just screams for bugs :)

OK. But I still feel uncomfortable about skipping the swap entry check. 
We could still defer returning -ENOMEM in shmem_replace_folio() if the 
pre-allocated replacement folio fails.

