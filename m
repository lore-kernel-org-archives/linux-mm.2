Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1208606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YdpQGypw
Received: by kanga.kvack.org (Postfix)
	id A8FD26B05C0; Thu,  3 Dec 2026 15:07:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A668F6B05C1; Thu,  3 Dec 2026 15:07:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97C5B6B05C2; Thu,  3 Dec 2026 15:07:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 70B8E6B05C0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:07:42 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DAD841A0133
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:07:41 +0000 (UTC)
X-FDA: 85503757122.21.4EBE639
Received: from mta0.migadu.com (out-96.mta0.migadu.com [91.218.175.96])
	by imf11.hostedemail.com (Postfix) with ESMTP id 9F79C4000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:07:39 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YdpQGypw;
	spf=pass (imf11.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.96 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796328460;
	b=MyAOxqPv/SvdsfZ586XWSM1kxST2PrazcHaovxUXoWdtGvBEtZn9VQ3P2EKH1hmID/BM9t
	V/fHt0Th+5S37YQ4cjNp4SyXnjDgBkZf2Qb1ZchlDWTMe7G70PDE5XE0nqgzQsJaV4iYBE
	iSa0NBQAKq0G5KMK0yagb4rZSa7Qtgs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796328460;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MJpjdzR38YmmMiKmqo2n8mFoHvIVWZMnTg4rlhhRfEA=;
	b=s9/bUbcvpdW4FEGjSS0qodrWNd8iFudB/ja/VYl4lVg+ZA37AX3Hj48+c4qeHq5D9Gtyz8
	1Osw30Ew8Vpv6TJ+/eAvcCgmXqrKuzniBHIQxjh2adsrQh1DE3IYJrxU0T3cgVNoTpi7lj
	mdQ9QcHgqphYbT1KK39UdNPm78Vc3BY=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YdpQGypw;
	spf=pass (imf11.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.96 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=T2joZXsK9FJkjhgcQoouG+FmKgdGFdGskxbk+AI4D7o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796328457; v=1; x=1796933257;
 b=YdpQGypwCr3MktghQfDRJIemnyDnx8SgjFniOJpKzBEfaxjA5EgiBbSHoQeUeSCGcYMAfQJW
 0sBesQUBORiIBHAqN0hgRQXk5xJdGU1N4jdUVoLri0nrJAU+9aa2joLmaWKV/lZP6ebtYlzCevD
 8HUIrOHIJ7JpU2hDIhodbMy0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 074663fee1317809;
	Thu, 03 Dec 2026 20:07:37 +0000
X-Mizu-Trace-ID: 074663fee1317809
X-Migadu-Flow: FLOW_OUT
Message-ID: <ec0854ea-944e-4848-add9-061f60f5dc6b@linux.dev>
Date: Thu, 3 Dec 2026 20:07:32 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
To: Andrew Morton <akpm@linux-foundation.org>
Cc: hughd@google.com, david@kernel.org, baolin.wang@linux.alibaba.com,
 hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com,
 chengming.zhou@linux.dev, chrisl@kernel.org, kasong@tencent.com,
 baohua@kernel.org, shikemeng@huaweicloud.com, baoquan.he@linux.dev,
 youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com,
 atish.patra@linux.dev, dgreid@meta.com
References: <20261203180253.2129141-1-usama.arif@linux.dev>
 <20261203120318.93fa59f7c29f7a030338df8f@linux-foundation.org>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <20261203120318.93fa59f7c29f7a030338df8f@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 9F79C4000B
X-Stat-Signature: q5h1wqyf37zu8pnexgejmknsfj66zrcs
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796328459-963670
X-HE-Meta: U2FsdGVkX19ycoF9NCBRxpeCeqlAVpHq2GQPkE7cq3FZ44OfJeg7c2qXy7dyvl3H52EIj7IV1B16/uGEXYn6LsBsU895PaATF2cDkE0Pz2PxM7AMUrt80q/8332l5DRTzM2FdYnRN+U/0HvLaTTKwwEBabewz8nRI6cQgHp2syLYdhSWssWHHoRzK4W+LrU4077TJDAS7scxNRLb5DYiCSvJKjm/3VuLLPkopaFcpYcJUL9CWiRAldvgt0TlvjZTuS5BdgmdgG6ATLETxKb32x3o+bjuxiRkbolOTlQ6/fd0NMaJEwPRGbhR4ARG8ey/ZejjoJz4Kl9SqhzymxOAAWFy5+QT18dQxucwl3SWaWWRj6FY+aywkMiG1TRkvg2ff9BPB7Jru7TfKE+9ICFwfFldvfRciu9awZIDa3oC5nGtW0oSoG4XtwUrFeKejbnhm24I9CZza4qi4t4Bw/NKhegpI6V5nL8SquU5H2SkARnxYm8LNzftThz0Wd0CIvj+BHIi61nkQICsFpexNQZaR3nyyvAvOac6JdBCQ/TCfR/CzbBsIks0XrnbA81IFk6mKfaJmXBPGVkK7RIxpqtsJ2p1YSMo8t/34sb06BzaGdKnStcREE9tO/Heyc5eknot7q4WNVnmNvR0g6TNO2WTdtqN0+zIpooX4sNR4Xf7VmwKmt97Z/cjxNjINtAEjJ7RkaN2uiuJ7ldt/tYGxfp6I2AM79tui3sXtBOY251Rf44ygVqIM2DKT1N/MQ5UYn6jsZp5kHNfSkbU+cxASf9l1ZzUT2S4dKb7e4q+onBAStG/6VAuYLXepkBUx6yvJbmecL11PstbVqYyA/VyXXOrRVhSCvxDfX49YMqzgN6Mq/YjoyfW2dWGhZ+pRi8c5nab6e9AvXIzLL7CRqCdJinWjoBq56bLP5KZALUN3SmRGY53NLMr4mTBbesQ0ca9MoRoRmV3v2beAefnuE53rfk
 QvvhAFSM
 sDXsMZR9H+7HF9QSax6GBN9BJdQxaO1oYbhyTXbdy/YWGcgDIGWqPdYLlu2t5RN1vnCus5ZkC98W83wEfUxyyMpaoxhVvx4HP8NZ8zEsmi5Ous+Y44dmuY8ZU5T3wZ7j9ljVuCoRb9RFNw9av5f9MIlSBoYGnw5fpaZuAL8cJDqTAPxL5iZxAuW7HH6t+yyNljVsLCxfMgPM8yeKRsO1FqoS4jwJBjHcWjb13GvQ7r5encbPGKYA/QMf+bhryduU8qrwayB8IdWTBFfftghoY/Wzo1x+txB48cgrwXM+PecXWU9NQ2rrPYOv3GZppwL1z0yjEv4ptPYjnlDGo0gVUvpcmfAVlAEOgyDVGInDMOg5tZ+ZORhJgPFT6urK5fbrwqcpSW2vMbbzP/KQFrWy2JX/q5lSl0QNSqB4OkzTlLw0FBjYrY/RjcN4M9RofpeFJZTd0QvpPQ5YYf8rtacUPbwL4N3LzJzJJFTjMi0IHhod282E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 03/12/2026 12:03, Andrew Morton wrote:
> On Thu,  3 Dec 2026 10:02:53 -0800 Usama Arif <usama.arif@linux.dev> wrote:
> 
>> Commit 7ed825f0f766 ("mm: bypass swap readahead for zswap")
> 
> That's in mm-unstable.
> 
>> made
>> do_swap_page() skip readahead for zswap entries, but
>> shmem_swapin_folio() still only skips it for SWP_SYNCHRONOUS_IO
>> devices.
>>
>> zswap decompresses in the faulting task, so readahead has no I/O to
>> overlap and only slows the fault down. And since zswap loads are
>> exclusive, pages read ahead but never used stay uncompressed in memory
>> until reclaim compresses them again.
>>
>> Use swap_entry_synchronous() in shmem_swapin_folio(), like
>> do_swap_page(). zswap entries then take the SWP_SYNCHRONOUS_IO path,
>> which already uses order-0 folios once zswap has been enabled. Entries
>> on the backing device keep cluster readahead.
>>
>> On productions hosts that run VM workloads backed by shmem guest memory
>> with memfds and swaps only to zswap, about a third of shmem readahead pages
>> were never used. In a QEMU guest with a 2 GB memfd in zswap and
>> page-cluster=3, faulting in 10% of it left 36 MiB in the swap cache before
>> this change and none after. The memcg grew 24 MiB less and the faults took
>> 12% less time.
>>
>> ...
>>
>> --- a/mm/shmem.c
>> +++ b/mm/shmem.c
>> @@ -2570,8 +2570,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>>  	/* Look it up and read it in.. */
>>  	folio = swap_cache_get_folio(swap);
>>  	if (!folio) {
>> -		if (data_race(si->flags & SWP_SYNCHRONOUS_IO)) {
>> -			/* Direct swapin skipping swap cache & readahead */
>> +		if (swap_entry_synchronous(si, swap)) {
>> +			/* Skip readahead: synchronous device or zswap */
>>  			folio = shmem_swap_alloc_folio(inode, vmf, index,
>>  						       swap, order, gfp);
>>  		} else {
> 
> So I'll add this as a squashable fix against Alexandre's "mm: bypass
> swap readahead for zswap" if that's OK.


Ah its not really a fix, it can go in separately.

Thanks!
Usama

