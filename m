Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF9B8606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 14:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pGlETtJM
Received: by kanga.kvack.org (Postfix)
	id 5EFD56B00EF; Wed, 16 Dec 2026 09:45:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A0126B05B1; Wed, 16 Dec 2026 09:45:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B6156B05B2; Wed, 16 Dec 2026 09:45:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 223A86B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:45:54 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7202F1409CA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:45:53 +0000 (UTC)
X-FDA: 85550120586.08.1B467C8
Received: from mta1.migadu.com (out-93.mta1.migadu.com [95.215.58.93])
	by imf29.hostedemail.com (Postfix) with ESMTP id D9246120014
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:45:50 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pGlETtJM;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.93 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797432351;
	b=oRkwqdDdRckS4TjoxXcX0HZwNJxplv475iLASOjG+MRsQWYtafxRGJlmGtTjdg9W56mZCn
	I5CE97RSevMLe7njssnzD3OKL8EOlcVVtfkSQGf2AKOhswBFbfT+0nWoA89Uv5kww6blPV
	p1y1tlY/qvsIt1HB6XDJ5aXOlD3q+C4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797432351;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MRclvNkM4hUBVP+dinhwtu55dDD4w5MypE9qayzcUxI=;
	b=ZiNEgBG2LnZ6UUEQXCXbYvM5vwZghvyoKJkZSon6DRqFa56IkhjqIsm5VxibdsnMy7haBN
	BkfaYTnfKUmvaJciZZOu/8w/F0SZ7GCK8KmowKKDTlPxnJVgQXg8o28MO5RQ0PoWdiLNW9
	QsHSLElCU4iZ54K8qNyWcIzrGnAVPTM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pGlETtJM;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.93 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=PX5GoQRs2KaMygc/bgDNjAfsa7Mtd/ySo7I4eJQEwYk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797432348; v=1; x=1798037148;
 b=pGlETtJMd5LDxMozMg7NTLNdd008qSmLF6HVq+lj+Hq0LDeuodgTzmCzDsfnyyEBLz5pJ0bu
 X/j0xFFpd+eOemTjOvr0ZAo6tRc/BoJRFCxFX3IlEYYoi13LiPdFhRl+b//j4Rpxo/gr2NXr60+
 bgtJuEuYHJCG2dkepVofErsM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4718ac70eb395e41;
	Wed, 16 Dec 2026 14:45:28 +0000
X-Mizu-Trace-ID: 4718ac70eb395e41
X-Migadu-Flow: FLOW_OUT
Message-ID: <c1e803d1-852a-4172-b6d9-e3f1ae174535@linux.dev>
Date: Wed, 16 Dec 2026 14:45:25 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/huge_memory: fix oops when splitting folio while
 migration frees it
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Yeoreum Yun <yeoreum.yun@arm.com>
Cc: linux-mm@kvack.org, Linus Torvalds <torvalds@linux-foundation.org>,
 Chris Mason <mason@kernel.org>
References: <20261215-thp-split-unused-v1-1-f5e33a802162@kernel.org>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <20261215-thp-split-unused-v1-1-f5e33a802162@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: iqub5yhiy73aj6ycjtjs5337og4bwrga
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: D9246120014
X-HE-Tag: 1797432350-742250
X-HE-Meta: U2FsdGVkX19ZRytMACsvQa3jSMoZT6pj3F4tgXXHTcjpXFSCOMYNiBdFFzmSqorSfMTAguOZads5omQPMn8ttyiQZzRdeEglYTWuhGhErHpx2Ms95iMaTCGG2hoCkrYwxkB2AOCh2Whh2QvP/DxdPXDs/Puuv9QOmYbfIt6hkWu/EJAqocs1EtaqM5nrbzIcYe8qfer8YRFHFiR/SUKjsIF0sV3FMAYRpznQ8LU+CFfpD4BENuzVLQBmZRtjvj9nX7q5jZ7Gx+2hSTfB/Pqds3+nRW3EtLCwCoIqeSv0XG5Ao6vbCciytop0zOVbopiF29EcF+dMJiJLAHU3ooEmk8JHb1D90yGLxlDT/qPXrp7kjYFWghcGufpA+PL31npmrCp8lxPU8DYX4boJa6ANBESkKEAHQ7/SJe0XkeOlJ552do/xj27gLd45zSbkP3ujP9Ej985vj1BtbJTvrv8J1fn00BrydXUWHzLuW7y/DcBVBgh6DCThmgJJWDpin5KcGvZfzlwFlOWxeR1TW/FTCGT4187Cq2VtmtY3GM16ooL5yfwXgIKpbiWsySdERANUA9jCEFZijyDog/TvSOk6HZOINz8eqqTRI2kYPZCXIlCN9gvy0oquKJJi57BCZG9pp0bmwMug1CvAKa5JqvYzu3QPu2AZhyeXQSR52OTqGT9L+j1POTKo7TO7uCUkl4n55D92DR41fX1640dXqOt54un+aI+og/ooJgBnXwS4uQmopLaDKeYUPw/thbYmmqgfauTDB89gQTfZNNZX6TBooHRZsLD3czvAKCRn91PknjTu5vN2q3Q5RR2YPmtc/2jJDxEErP2jnAdvKBJ7I4OdNvZo1O0jzeVg8nhDQuHV4Qbusv94QiGrX9oEy4ppQ1xlNZmPagdealwr6quPINKBjrZJhtXl4mvInoZeMfvYXigxY8J5CbgL4hJvumLdaVrBh5L1w3j0C8akmwFd2Je
 WErAaycM
 4GL/d7suQ7pCksbcgd7/02ZVrEFqVhXNhVshoy6cD184G0ULBjRvs5dIvHIHhaSUbwpzrWFpF2Ha95KiE9c+fd92OLXirVdjwwx/tfUpJoiQ9xu7ps8v9U4WCsme32rp/AkdF1hWPdt/TnJ62aVS4wmbMNVDM5QyRTtjGOKwCyv57p7wIuqwfsVFjloo0HvPxFRKnPjKacpVBCcrSMtkeynRcDuxP6twyiVjiZjdiLvNv9rNFKkxD3NaFyZ0oMUUgDJhLHz2b/ntNldIWa9TK0B58nxkO+IZhuUe7zkL6lL3YV0NAXxwFT/hsVhM0nw1enl/JHdTYUpB9psd9XurLJ140QlnszY/fd04JrySsY2vviVomDFkZYeXihbrDwigHaPLeqhGqTr+6dJnFisL6SrC9ZW7sb3/fspnrIaBszcbhBMM/OaGvS8pd0JCFTecnYFvho4t9p5Q2XcN9QxxLm0OWFOMB+KZT5E9gisp+i49QeAPmySndJPQQZ0LR74/SYpgDByf8YORHqtBgPQ3iAj6ObxyzBq+FQNGlpDQDqByb6+lzP52MkUMPiYtRMshaLLncYZz8AVOi9+tfFaTeNZ3mFA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15/12/2026 14:04, David Hildenbrand (Arm) wrote:
> The deferred split shrinker can race with migration of an unmapped
> anonymous THP that is about to be freed and trigger an oops.
> 
> Migration will skip anon folios with a refcount of 1: when they just
> got unmapped by their user and are about to get freed.
> 
> However, a THP stays on the deferred split queue when it's isolated for
> migration, unless migration manages to split it. If migration races with
> concurrent unmap (e.g., MADV_DONTNEED) that would free the folio, migration
> sees a refcount of 1, and drops the THP without putting it back on the LRU.
> 
> If the shrinker grabs the THP at the wrong time, it can end up splitting
> the THP that is no longer on the LRU:
> 
>   migrate_pages_batch()         deferred_split_scan()
>     folio_ref_count() == 1
>                                   folio_try_get()
>     list_del(&folio->lru)
>     migrate_folio_done()
>       folio_put() // 2 -> 1
>                                   split_folio()
>                                     folio_ref_freeze() // succeeds
>                                     lru_add_split_folio()
>                                       // oops on poisoned folio->lru
> 
> This race was possible before commit fea0f0ed65e8 ("mm/huge_memory: move
> anon_vma handling into the anon split helper"), but harmless, as we didn't
> allow splitting unmapped anonymous THPs before that.
> 
> Let's fix it by refusing to split folios that are about to get freed,
> which doesn't make sense in any case.
> 
> Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the anon split helper")
> Reported-by: Chris Mason <mason@kernel.org>
> Closes: https://lore.kernel.org/r/20261215141331.35341-1-mason@kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> Hi,
> 
> this is a hotfix for 7.4. I expect Linus to pick this directly.
> 
> Zi gave it a quick review (no tag) and Chris gave it a quick test
> (no tag). I ran some THP selftests without surprises.
> ---
>  mm/huge_memory.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index d065b26a94dfa..1f104c351f613 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -4166,6 +4166,12 @@ static int __folio_freeze_split_anon(struct folio *folio,
>  		ret = unmap_folio(folio);
>  		if (ret)
>  			goto out_unlock;
> +	} else if (do_lru && !folio_test_swapcache(folio)) {
> +		/*
> +		 * Splitting an unused folio is pointless, and after isolation
> +		 * it might not be back on the LRU.
> +		 */
> +		return -EBUSY;
>  	}
>  
>  	local_irq_disable();
> 

Acked-by: Usama Arif <usama.arif@linux.dev>


> ---
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> change-id: 20261215-thp-split-unused-b1cfe3736614
> 
> Best regards,
> --  
> David Hildenbrand (Arm) <david@kernel.org>


