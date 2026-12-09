Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8625F606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 05:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=CxfXo2iJ
Received: by kanga.kvack.org (Postfix)
	id 605966B05B9; Wed,  9 Dec 2026 00:52:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B5E46B05BA; Wed,  9 Dec 2026 00:52:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F4036B05BB; Wed,  9 Dec 2026 00:52:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2E3DA6B05B9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:52:45 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B1F53C0309
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:52:44 +0000 (UTC)
X-FDA: 85523375448.02.49A3B55
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	by imf19.hostedemail.com (Postfix) with ESMTP id A60F81A000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:52:37 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=CxfXo2iJ;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf19.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796795559;
	b=75epN0xP9QCnpjaWrYruzyst1qj+VQJzP+arCOVU20Clr+3+2pW+FbLVuKCnc4gx/aZrKi
	GqcVc5wqWRKgxj78gSSmGCv2hjKGIBJKRG/ktACl4Al+p7SmserTIpJAfmLjQ94l+A2ps8
	bdwTIkoFtpXWcx1wqoJC1QbXDCUx1nk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796795559;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ENngOzRtd8nKnJI06xCRdYyBEmoorAzGuFAGJBCuD9o=;
	b=hA0WkHi3kp9ZezQ+KTfwzBHb6CzQCJRcTHk1Liwn4YreaMTawGD8fMzdZhyN2NjCkG5mvN
	Z3kWGDwjDu8HDEiacTaO8KHm+2r7Jetkj/i1zKwFjA9yUSo0A01vQ86x9oYFoUcq+8X6dg
	QkMh9geQ4OIxUpFiWH23wKFvCZwTDPQ=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=CxfXo2iJ;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf19.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796795553; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=ENngOzRtd8nKnJI06xCRdYyBEmoorAzGuFAGJBCuD9o=;
	b=CxfXo2iJBlVcGxcLl09zyUt+L38uIl8Un2vWwNxLWG4+LIxjQDpEChju3wF1t7UFAoQq0KujmlrPplxPNEY8mqlMfomUDhm+6wIekKvzSUDEiXXh+5Q8pGK6Y98C6R2rLaZ6Ghx0MXTJ9P8fjE072vedUVpwoJKBXCshCrCjAG0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XGrNnmJ_1796795551;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGrNnmJ_1796795551 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 13:52:31 +0800
Message-ID: <b80be8f6-fa02-47e2-bc8d-842b2be14ada@linux.alibaba.com>
Date: Wed, 9 Dec 2026 13:52:30 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] mm: shmem: poison the full folio range on swapin
 error
To: sashiko-reviews@lists.linux.dev, akpm@linux-foundation.org,
 david@kernel.org, hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 linux-mm@kvack.org
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
 <5f47be772b4dda51863ead86bf4f331fd4075b17.1796703590.git.baolin.wang@linux.alibaba.com>
 <sashiko-outbox-256800@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-256800@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ahq7dz714qkxah1m6peetwyr6ygtigr7
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A60F81A000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796795557-428597
X-HE-Meta: U2FsdGVkX1+dr2pugjfo4TMLqxaDLswNCHovDrwb4khcq/xzCxEHz9FbzVvfS53GHcZhkAESQlc9C7KH/4J3w0S3o7l46HoKeusMjz0JlI66bGXeNVS32Pb3FjGCC3IC5NRf3pruaGbivTnHQI0vUeCzW4QWdmlzaIGkEvjLvHAjkYgJ+HV91mDVsvdp/muwHiFaJ4B0UpEoQX0yXpFwMpP1JSl830fykmHbtYjkBdRq6PUfv1e9DSaK/wQ27uJQKj3d7ldGiyHJAriKfRMQpFgwef5Xcg3HryyKbHfZD2L9moF7ZAouY4fh7OAeo5rV1wACjHid8SIA9ljySgDx6AgSbbU1dwBnLGRmkg2AQ4FmxoCXkGNpKO/8tkW4vzTy7gJo0k5sMaGLe0QnzqLJxHFMjg82j16SNzKTMRIuEJ9dy4GPMhATQQCi47uDrnyJhsyjjFxn3XzEtB8w6f7X6/Hvd3kC02oErTmtXuLhcl0ieJThRUZIHKYBMfV6Lba0XMMQIjqglXxi1mlbV7rVCo6Usc41vTrO8iQEDU4DvGzSNx3TuXVNP1oBTwdCm6jZrS+2Bg8aG68kV2vZ/RYuHsFgBUgdHyzoH3fwRfzzOJkcIu4ZuuquLZWIlvhoiLW2WcUjwwkAduz1PoDLmTg9WcwjqkP1ZftnLjtldYCcu36P11GpF+UMif0IEs9YmphbPnuW4+AYf7EpZbnbHX5PAImbh8eWYTTy4ozHIspFS4cL6iMTO2Sk7mXQz4w9m/slqDoGHLIFzIsu1olx93RCQJ2g8pMfVQOxL781mlvQzbM+UTJ2xY4Eu/rL4hHAk+fkPikJI4iIaSfuXZvN4nYwe2v2ClA3s87EAoSizFLeQxE37ubUU2FvMY7G0U9JiexSGNCUo6pQ+A5+/QtMWb0fH7DvsAt5hIf2+hTmeAtWpIlYZ0Mu1ZTgkTWzS+z86aiisrDa6wT/sxP2FZBX8ZU
 DncfIkA3
 nGztzaM+W0domUkQSAu3JOoWarzTKmKqw2F2CYdw1rlaWS4jBsvATdZYmnNO8FGuw2XuGD20KEwiBA/oIG9nNguFKpPQOoCntO4LkBeMwZARJUwNjMOIAUJEt/gMCsXyD6Gqe2fh5Ec1Jh7/GO1gnB0i6SvgGgXzb4eNZMqGncGGt0jSRiO3I0NbEZ0tS7Zehqwt09EGUjL+ZEua/44xurWZpSB9Qxpdw2/HbdOF7zY3gtP15MPE8AbzX1S+ny8CYH/an1zLc6zdtAzlm1glGCT7DheeJrwA04maj0YttRJK3GkZpu2JLt+UyPrwynPgwLzzElSJGknLFkTx0qjq0zoKPaK7ugSRMfJ/GzGJ8onY/6ljrwLPlparZtoMbGt12TmkIaUgEDBwaMly+RaQ2yxcdOVvUKZ8V7RjEasBLr5cYnLtCCFYA4/DDLnc+6YUsFTrZt+WKMSw2IHsufwSDNX/mIOeKfvGU4SQE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 10:50 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: shmem: shmem_set_folio_swapin_error() drops -EEXIST,
>    wedging swap cache
> - [Medium] mm: shmem: missing xas_nomem() retry in
>    shmem_set_folio_swapin_error()
> --
> 
> commit f42f8697e3a2fa5c012f37aeba5bbaeb4d2007fd
> Author: Baolin Wang <baolin.wang@linux.alibaba.com>
> 
> mm: shmem: poison the full folio range on swapin error
> 
> This commit updates shmem_set_folio_swapin_error() to validate and poison
> the entire folio range under the xarray lock before releasing swap
> references and updating accounting.
> 
>> diff --git a/mm/shmem.c b/mm/shmem.c
>> index c9392312d6ad5..ba0a990656216 100644
>> --- a/mm/shmem.c
>> +++ b/mm/shmem.c
>> @@ -2474,18 +2474,34 @@ static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
>>   					 struct folio *folio, swp_entry_t swap)
>>   {
>>   	struct address_space *mapping = inode->i_mapping;
>> -	swp_entry_t swapin_error;
>> -	void *old;
>> -	int nr_pages;
>> -
>> -	swapin_error = make_poisoned_swp_entry();
>> -	old = xa_cmpxchg_irq(&mapping->i_pages, index,
>> -			     swp_to_radix_entry(swap),
>> -			     swp_to_radix_entry(swapin_error), 0);
>> -	if (old != swp_to_radix_entry(swap))
>> +	XA_STATE_ORDER(xas, &mapping->i_pages, index, folio_order(folio));
>> +	swp_entry_t swapin_error = make_poisoned_swp_entry();
>> +	const unsigned long nr_pages = folio_nr_pages(folio);
>> +	swp_entry_t iter = swap;
>> +	void *entry;
>> +
>> +	xas_lock_irq(&xas);
>> +	xas_for_each_conflict(&xas, entry) {
>> +		if (entry != swp_to_radix_entry(iter)) {
>> +			xas_set_err(&xas, -EEXIST);
>> +			goto unlock;
>> +		}
>> +
>> +		iter.val += 1UL << xas_get_order(&xas);
>> +	}
>> +
>> +	/* Require complete coverage by the expected swap entries. */
>> +	if (iter.val - nr_pages != swap.val) {
>> +		xas_set_err(&xas, -EEXIST);
>> +		goto unlock;
>> +	}
>> +
>> +	xas_store(&xas, swp_to_radix_entry(swapin_error));
> 
> [Severity: Medium]
> Can xas_store() fail with -ENOMEM here when replacing split swap entries
> with a multi-index poisoned entry?
> 
> If an order-XA_CHUNK_SHIFT swap entry at index 0 is split into order-0
> entries and higher entries are deleted, xas_shrink() collapses the root to
> the shift-0 node.  xas_for_each_conflict() then leaves xas.xa_node == NULL,
> so xas_store() -> xas_expand() allocates a new node with GFP_NOWAIT.
> 
> Under memory or memcg pressure that allocation fails and the function
> returns early without poisoning the range, releasing swap references, or
> evicting the !uptodate folio.  Wrapping the scan and store in a xas_nomem()
> loop (resetting iter = swap) like shmem_add_to_page_cache() avoids this.

Sounds reasonable to me. Will do.

> 
>> +unlock:
>> +	xas_unlock_irq(&xas);
>> +	if (xas_error(&xas))
>>   		return;
> 
> [Severity: Medium]
> Should shmem_set_folio_swapin_error() return the xas error instead of
> discarding -EEXIST?
> 
> If a split large swap entry still has its head slot at index while a tail
> slot is concurrently punched or reused, shmem_confirm_swap() in
> shmem_swapin_folio() only checks index and leaves error as -EIO:
> 
> mm/shmem.c:shmem_swapin_folio() {
> 	...
> failed:
> 	if (shmem_confirm_swap(mapping, index, swap) < 0)
> 		error = -EEXIST;
> 	if (error == -EIO)
> 		shmem_set_folio_swapin_error(inode, index, folio, swap);
> 	...
> 	if (error == -EEXIST && folio && folio_test_large(folio) &&
> 	    !folio_test_anon(folio) && !folio_test_writeback(folio) &&
> 	    !folio_test_dirty(folio))
> 		swap_cache_del_folio(folio);
> 	...
> }
> 
> Because the -EEXIST from the tail mismatch is dropped, error stays -EIO
> and swap_cache_del_folio() is skipped.  The !uptodate large folio remains
> stuck in the swap cache, causing later accesses to surviving sub-pages to
> keep failing with -EIO and swapoff to spin forever in shmem_unuse_inode().

Good catch.

> Propagating the non-zero return value from shmem_set_folio_swapin_error()
> into error in shmem_swapin_folio() allows the error == -EEXIST path to
> evict the mismatched folio and retry.

Sounds reasonable to me, and will do in V2.

