Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F8FE606A334
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 00:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YojGqrPO
Received: by kanga.kvack.org (Postfix)
	id A34326B05B0; Mon,  7 Dec 2026 19:31:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BF4F6B05B1; Mon,  7 Dec 2026 19:31:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8862E6B05B2; Mon,  7 Dec 2026 19:31:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5D24C6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:31:21 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E3233C0AD4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:31:20 +0000 (UTC)
X-FDA: 85518936720.23.C6FB560
Received: from mta1.migadu.com (out-116.mta1.migadu.com [95.215.58.116])
	by imf17.hostedemail.com (Postfix) with ESMTP id 7A31940014
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:31:18 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YojGqrPO;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.116 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796689879;
	b=TICmsknVa3k3wrze7NLADOjdJhIkzbXtM+ACYB821042Zi3oVhyuPGADjE7X9rCkcp/YxG
	5489HnUBiGtCsZFNjlrDL+bs/I5vKC1/t2yNm1o2DTlLvTD1QPx8C4se2lgPq5txOf+plP
	A25Q7ej/ChCox+qbHASsS6ax1HWU1Xg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796689879;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ygi91k9yTxooGZQBVXMOqxfmheuWarsB+am9LhiVI8U=;
	b=SExMIiB8LsY9zlbMgPYytdJNccOKB8H6A7+xT2ijZ8Laj7Wa/QlDwW1POXW7kGXLoFOSxL
	iVVoyR6v45XqlLDH74Nu8VQhB5TIMCs6Jb/Whz/85LS7JAk6sMMT21aWUbhR+P0CRutKED
	wbI2SCKrdpSIL32aBvoqy4wsE5v7xDY=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YojGqrPO;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.116 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=xYKH7jryMNqAF09cHOwYeDXhk+FrBE4s5TZectSBFZQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796689876; v=1; x=1797294676;
 b=YojGqrPOwbz/P8ysxePt7eZsuY/nggQPupiqzNsE1RT4FDRqDW9UHnRsyIyjFNxhOtQWJqo1
 HScHje0fI6p3WgF2jZ6ZDfKcKYxAR+CDkOtKzgCsQI55wmLprxA6Tr+S3xe6Vur4JCCDwh8DYCp
 BtqhYMH7N3a+qekacDuChOHU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8d6167169c74e59c;
	Tue, 08 Dec 2026 00:31:16 +0000
X-Mizu-Trace-ID: 8d6167169c74e59c
X-Migadu-Flow: FLOW_OUT
Message-ID: <6dbedd8a-2703-4889-ad47-cc3107201877@linux.dev>
Date: Tue, 8 Dec 2026 00:31:11 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
 kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 alex@ghiti.fr, hannes@cmpxchg.org, chengming.zhou@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261207210723.703678-1-usama.arif@linux.dev>
 <axcuvMMSzb7Y8y_-@google.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <axcuvMMSzb7Y8y_-@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ikp1gonunbd6p8hbn4ojz9jn6rpfspee
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7A31940014
X-Rspamd-Server: rspam07
X-HE-Tag: 1796689878-25913
X-HE-Meta: U2FsdGVkX1/3TPSNrQ3bS8eTGqFGsoCZ2EeARBB0Sc7/YEOpoAyynxkryyNoiPB9mpdKQVJMctx/7J+YK7Ak8fKISipRqUQ2np7wqTjE+coZHS/2Laf5/fpOE8w2gzcWkiE+lO7s9wzwxrO1X/2NAxBh44Nr8Li+4+VV0mzg/jcGnKnSgHpIUtSa1gIJ3Amb4ctVWBWVLDZOr/2PyXoYL5sHPk71FB19PN5Wm3x0TKraJ/qUcAcdJZ7xigvQjRNoGImWoy6UzM8XVBoZ/JIU0uTGN5e6NRxGSiDN/Vwf4X+buPKi2m35NiiTC11p4h86yDTUuVsPiizB6YvdM5zAIcxCTwrF5cPsoVMN7xcEJi+m3yBLsM+g4aX2I5nnrh1yVGehanZmS689RWLNjqCuMlHcYqxPfTCdHDpOOIPkUkUJMvA3S//Ac2c7vdOAuKrzRLm4QPxQMB/PrM2xyOG3vaB+Gjb+bWSzwFC9Q9wAQRhQXwK2sBKhNgyKZmkJGlDpYPCDLjW83Swp7o8/KU5xpJyzeNG24Kmug+YjJHFMOOa+TvZDpglEX09Yd23jgmz5DknG/f+SJlbzqxs56MYO0vxbqufbdxPm2tsYPkUAhTOjK/RVcQGW6lwGAva57fEtrxgUpYYg6QuekIkHXrhhRikwP+gxtv4+ojl0r1ckVDZ3gjq0SWY1TxIcZj0NW+KtbqRjHFKg8YZXz71exNgK4vlPPkJMKxW1IdmuvMyEL0jE+GSd15km6tW8j16bxClhKfJKiLX1P5yywBecp5AljpcnmE+ZOcWERWhLE9X/K0ACl2eSXX2SENmrBTyVZDd3i7PAL5e6lTPLBQTwhemU8DqKabRrGkBelCbGJyCWCbAykOzfb/WUjnS/h1L+mEPnyy5fORQki2yK8WFkDzSDnHb2PiIAQsWPDmtPkju+/p1mpxpxAJKuilZH22Uy945U3HBt9XPXZnZo/M4UqSC
 JB7SRzHd
 OM+ZkRKdmZTPTjGUMTowRDbVLCwXE5hwXfwiZGScxnGRCMdxCCyxXQEf07xZdMLwDHuAwYx/3UGf/UPms4CHfDTGPMavz1vJM3gZfLGf+/L3KtONRQJL+SC6lOSbqZ7UL9tDAWAJ/ojn6eiSGFyyQ7vDvsFQNPr5M22kbSQA5uOviZWHy0Vlv7Fugxq7wcouGDM5RFn5ejsrNCQNsRM5GKXTN6Ua4ni4an0AXotuRuR0HvmM4QrRmS5qn4zDj01RiNxUHLFb9g8XWNaBO5qITObMDtS2Jy02RUCAlvLPX4J0W+9w3dTHaKt6Ri25Sm7vlLd5vjeJQWexFfZO574dAP90pftQ9fQHX99VRKZfAD9ylxxWaqdmPIcL/1k+uyeJbx87+UtYpGfVeupPygFqXJbJmCZJY/y4ZPovL+K+XF0IqtndKYBwtER0AwiKc6KCdZRS3HPOB2NItIXhkNaZgMN3t387Zv5P3Xhxv4TFuhDndtXGiiosUR4dux6CLtZyGw9yM8jbZ3Z0redo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 07/12/2026 14:10, Yosry Ahmed wrote:
> On Mon, Dec 07, 2026 at 01:07:23PM -0800, Usama Arif wrote:
>> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
>> synchronous devices") made the allocator take free clusters before
>> nonfull ones on non-synchronous devices, so that the slots of a reclaim
>> batch are contiguous and their writes can be merged.
>>
>> With zswap, swapout normally doesn't write to the device, so there is
>> nothing to merge. But slots still pin metadata: a cluster keeps its
>> swap and memcg tables until all 512 of its slots are free, and the
>> zswap xarray needs a node for every 64-slot range with an entry.
>> Preferring free clusters spreads long-lived entries across the device,
>> so the metadata grows with the device size rather than with the amount
>> of swapped memory.
>>
>> On a Meta production host with a 256G swapfile behind zswap, replaying
>> two hours of swap slot allocations and frees with free-first populates
>> more than twice as many clusters as nonfull-first, ~180M of extra
>> metadata, and it is still taking fresh clusters at the end. Left
>> running, it would populate the whole swapfile, for 640M of swap tables
>> alone.
>>
>> Let's treat zswap like a synchronous device and fill nonfull clusters
>> first when it is enabled. Discard devices keep spreading their writes.
>> The cost is that pages zswap still sends to the device, on a rejected
>> store or on writeback, may merge less well.
>>
>> In a VM with a 768M swapfile and a mix of short- and long-lived swap
>> entries, free-first ends up with all 384 clusters populated; with this
>> patch, 129 are, against the 122 needed.
>>
>> zswap_is_enabled() can change at runtime, so evaluate the policy once
>> per allocation attempt. Otherwise, a toggle between the two checks in
>> cluster_alloc_swap_entry() could skip the free list entirely.
> 
> No SoB? :)
> 

Ahh forgot to add -S when committing, thanks for pointing it out!

Not sure if I will need to resend the patch(?) but adding it here:

Signed-off-by: Usama Arif <usama.arif@linux.dev>

> I assume that with vswap we can get rid of such hacks/workarounds
> because the virtual and physical swap spaces are different?
> 

Yes, with vswap zswap entries only take virtual slots, so this
would not be needed.

The only issues is that 2ec6ad932675 is in 7.4 and tagged for
backport to the 6.18.y–7.3.y stable trees.
Every zswap user on those kernels gets the spread-out metadata now,
which is 100s of MBs of extra metadata for high zswap usage workloads.

>> ---
>>  mm/swapfile.c | 21 +++++++++++++++------
>>  1 file changed, 15 insertions(+), 6 deletions(-)
>>
>> diff --git a/mm/swapfile.c b/mm/swapfile.c
>> index d59fa82208620a..76cae521135cee 100644
>> --- a/mm/swapfile.c
>> +++ b/mm/swapfile.c
>> @@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
>>  
>>  /*
>>   * Prefer a new cluster over a nonfull one if the device needs discard, to
>> - * spread out the writes, or if it is not synchronous, to keep the slots
>> - * of a swapout batch contiguous so that its writes can be merged.
>> + * spread out the writes, or if swapout writes directly to an asynchronous
>> + * backing device, to keep the slots of a swapout batch contiguous so that its
>> + * writes can be merged.  When zswap is enabled, swapout stores pages in memory
>> + * rather than submitting contiguous device writes, so reuse nonfull clusters
>> + * first to avoid fragmenting swap tables and zswap XArray nodes across the
>> + * entire swapfile.
>>   */
>>  static bool swap_prefer_free_cluster(struct swap_info_struct *si)
>>  {
>> -	return (si->flags & SWP_PAGE_DISCARD) ||
>> -	       !(si->flags & SWP_SYNCHRONOUS_IO);
>> +	if (si->flags & SWP_PAGE_DISCARD)
>> +		return true;
>> +	if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
>> +		return false;
>> +	return true;
>>  }
>>  
>>  /* Try use a new cluster for current CPU and allocate from it. */
>> @@ -1174,6 +1181,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>>  	struct swap_cluster_info *ci;
>>  	unsigned int order = likely(folio) ? folio_order(folio) : 0;
>>  	unsigned int offset = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
>> +	bool prefer_free;
>>  
>>  	/*
>>  	 * Swapfile is not block device so unable
>> @@ -1203,7 +1211,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>>  	}
>>  
>>  new_cluster:
>> -	if (swap_prefer_free_cluster(si)) {
>> +	prefer_free = swap_prefer_free_cluster(si);
>> +	if (prefer_free) {
>>  		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
>>  		if (found)
>>  			goto done;
>> @@ -1215,7 +1224,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>>  			goto done;
>>  	}
>>  
>> -	if (!swap_prefer_free_cluster(si)) {
>> +	if (!prefer_free) {
>>  		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
>>  		if (found)
>>  			goto done;
>> -- 
>> 2.53.1-Meta
>>


