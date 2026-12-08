Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2DEC606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ideco.ru header.i=@ideco.ru header.a=rsa-sha256 header.s=ics header.b=NH4zD7uV
Received: by kanga.kvack.org (Postfix)
	id 293CC6B05B4; Tue,  8 Dec 2026 05:15:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 244766B05B5; Tue,  8 Dec 2026 05:15:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 134286B05B7; Tue,  8 Dec 2026 05:15:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DD55E6B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:15:53 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C5545160868
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:15:52 +0000 (UTC)
X-FDA: 85520409744.14.608B9A5
Received: from smtp.ideco.ru (smtp.ideco.ru [51.250.56.165])
	by imf16.hostedemail.com (Postfix) with ESMTP id 45798180003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:15:50 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=ideco.ru header.s=ics header.b=NH4zD7uV;
	dmarc=pass (policy=reject) header.from=ideco.ru;
	spf=pass (imf16.hostedemail.com: domain of a.mokrushin@ideco.ru designates 51.250.56.165 as permitted sender) smtp.mailfrom=a.mokrushin@ideco.ru
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796724951;
	b=nCs95kgnX2T5BjBqqKKwTk60ung5iFHp/TdN3wuVdjF3dPUDACTzPL+bK4Gv6kz2MBv9GZ
	7T3T0g+w4nBeJTFaswbq9VhkkAya+zXmk10Kj+XAQjHKyzQmnWsFmjkTzLTwjwfRLIRma6
	YePK6XeM9NGR0910eWM1YUn7me19gso=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796724951;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZHywEzxPfitXngRDQOo6T0AopJ1VXk0sz9GzeYCiXsc=;
	b=MvYS8If6fVrMlb7PiW3bWLRWr3Nr+Uvg3CI35AlEts9gGn0yC9kPuePzgrLa0K3Mafcv0G
	ZB7y2nhOqC+DyfAskTVYe1hlc60mLpzeld560kfJliQ46CDGaKVb8OzhVHsvveark7pqea
	ZyGTRG8Gfpdrp5SAwCFcaDfjj2vLcuc=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=ideco.ru header.s=ics header.b=NH4zD7uV;
	dmarc=pass (policy=reject) header.from=ideco.ru;
	spf=pass (imf16.hostedemail.com: domain of a.mokrushin@ideco.ru designates 51.250.56.165 as permitted sender) smtp.mailfrom=a.mokrushin@ideco.ru
Received: from [169.254.254.254] (localhost [127.0.0.1])
	by smtp.ideco.ru (Postfix) with ESMTP id 9BC1820367B2;
	Tue, 08 Dec 2026 15:15:47 +0500 (+05)
Received: from [10.10.19.106] (unknown [5.165.224.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp.ideco.ru (Postfix) with ESMTPSA id 9AC7C2033AB6;
	Tue, 08 Dec 2026 15:15:45 +0500 (+05)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.ideco.ru 9AC7C2033AB6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ideco.ru; s=ics;
	t=1796724946; bh=ZHywEzxPfitXngRDQOo6T0AopJ1VXk0sz9GzeYCiXsc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NH4zD7uVmNEw8XhHXwQgvJKVQxei9HvD/RdIKY99wK/Nklr75OnBaa3oiF3nUj5Ge
	 LMe4KrvbYGD8wWjk4ZcTVqJATmpphb7Eoci3MLdAB4tuwki655QffJcE5KEZ703bGN
	 ENKrmSssV7fnZTfafX14vZjH5wgtSDpivj5Er3g0kNZuxVOrrtx0nEunf4oZoToxlc
	 14zMC8gQPgYS3oEox6MVwGBGPf2M3qZDY7Z4sbUG8q9/ryGpfcHNxrcTYQlls2iIzo
	 YYE0Hev6aZSYxZcvdmUdkLsnUxkMLKftONN5JXZyID5XmjkzvTVhGO7FfGEUV2KGcE
	 y4bIyYN6CPsUg==
Content-Type: multipart/alternative;
 boundary="------------y6HVUbcY6KCCq3fNXHMQNPb0"
Message-ID: <f46313dc-0fd7-446e-849d-14ede3de48f1@ideco.ru>
Date: Tue, 8 Dec 2026 15:15:44 +0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] lib/test_hmm: don't allocate device memory chunks under
 mmap_lock
To: Alistair Popple <apopple@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe
 <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, lvc-project@linuxtesting.org
References: <20261202061535.38176-1-a.mokrushin@ideco.ru>
 <axCkSIvcBFd9qMoy@nvdebian.thelocal>
Content-Language: en-US
From: =?UTF-8?B?0JzQvtC60YDRg9GI0LjQvSDQkNC90LTRgNC10Lk=?=
 <a.mokrushin@ideco.ru>
In-Reply-To: <axCkSIvcBFd9qMoy@nvdebian.thelocal>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: zxe5jqaqgfucxo9h99kao6rmx3raxjtf
X-Rspamd-Queue-Id: 45798180003
X-HE-Tag: 1796724950-892867
X-HE-Meta: U2FsdGVkX1/tI9ooKcNF24sQZ+20GNidhOtQgbel/c7GUPnrbB7GGQw6gZ9QXK0zUps+eKEw/EwUNI8QlfKq2xYVO2Y2xOft32XwyOnKhc18ybSzJy20TCYrHUSoNj5HlJ+zc7Jzbf6KDNJFMjFmHALwwOzDP3VRUI+FSlqQ6+IndrxyGrOMJHgsBYkXKZ3zgDMcvP2CED8ks2bLG6VeUA9RhZxRj3GZy7byfNooa6yHIVA3fjiCLj/VJJz52OWLEt7cfjLfO/9mvzGgA60oVD5gTsI3fckQur+CVmf0yuRiz/fEm2HWzc3lxF2/8ZloB2nwFVtodzVuGS/0iFEEN7ToHIMTXbeBMcaakhF1xPzEo/BovPOmU1zeJqN4+MbXwcGINQlP1f3yANMNC+wrmOc4g8r/TyNyX6eMqlX2lffsTPHBAOMhRyWDDE8KnKZOrXQsX5dtxm/1mHvBIVxkjMAlA+xDi15IfiCSTE6xCHNXk2ExpXYCByeol59adR/V1r8Zz1ZrSN2oGL53MSMszi1OhKV7aFCxvvABLYkvQdSrsGajggif6erba8in3z8TdN8weKppzKRNoz20VtXAc2eWYUMHixmNPi/+q0kNFXfKTjK6h9cl/3h2/CMYoNT1TqW8pMKZa1izEZ7gN16CoLqQIUmB3h/bWq/F3ObFR++HnOXFtuob2xl8sIyPR62ZzbJInJ5ZINupPWzC+LbW16TSDplMkRRhSGGMDKgCQI9WmRuPgXjRYUG0b6QDjR/O7CekRSjADgpvdfNyqiHuZsPbSUqTWK17TXvj+JbiLSsBBGfF8/fhQdZABYLlLl7T+nJxiDeamSIqi7itkwQHU9TFggNmssOWAACfUqnblEeM2dWOmnVbYfvXNjLslr7hreRnV1vIiabixFEKE98ozt/gPlx4mGG5TDswkIkPJ8XqQppAu9+69J5rVKbXxnzJKfzC1ebPNdwVAttMZap
 K+OgZzAP
 F0p44NWcxmvjgXDPVp81AipHZGfW9yqK+0Fkh0Cs7MTeMp86u24LftKq4QdkQ1VVkYjGWmBLcDjFvRfF3PKFRyDHDHR2dhyzjmjRwsciJs+NSWmq/lHDHwmcjoyiZDhyiEFdmzQsorAxGFlM+1OzCKgbNq/xu7xDd7S8jlqJq2kPoiWu8x7HDnE4WxBNfExe1O6TIJQipMeRghK02c3uiTEXw161T9ihbSRJc1koWX4gGWdIcxNZV8/odHzIWtOiYG8QqGTj09LVLGAli+duXYsoPffd4u5Fl04dSnwOiEE2VBST26q3tmjK3HQHJubUeOSxaFXG4iIaO/B4SQQMDm2adejhLXevkgxCMJ8Mb42Q96veYXW/gd6u2VANj8rk21NntbdutFqPNLt8NOmc/mPfp6XDgfO1A30F4CNYqiE/YftW018/6us8ZfOc8ryNqEFXUH0kpuXfoQwudgllqdFsWt5T8dU30YB0F0mY/v99UmujnhU/haPmyAjRUJP4H3ksQtP+r77AfgC5YOcXKEejzb4JMCENLpBOocmN0mYMxDLerzcESLV9zTpTTNU9sk/EVA1F+N9Si22Qd79b0f7uu/F3/WxqO9el5A84noKt7uV33FdSOwI/cN6v+0l2hz/kTko9FivfIDNfXHXHNuAYQHQm+qvpHDypNvDlFCNrST4YSoCeWAnREfDcqg4vblVXQHNUvuRFEKVLGiRxHoD1khsP2VnTfGU3hKnkINUcl5JMUAsPfZ+D+ASaSGsB8oz5oLGLzCKg0BM7q1WuELR7OrtPk4a57hkm1iJ7rvsb6lRW1ST/T6zp+2+3PfOivJ2HVo0WOdFOl3SbZiKaEjO2DHd8uE0Dc7ugEHeh38QBGeOI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--------------y6HVUbcY6KCCq3fNXHMQNPb0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Alistair,
Thanks for looking. Yes, as far as I can tell from the code in 
mm-unstable, nouveau has the same pattern: nouveau_svmm_bind() 
(NOUVEAU_SVM_BIND) takes mmap_read_lock() and calls 
nouveau_dmem_migrate_vma() -> nouveau_dmem_migrate_chunk() -> 
nouveau_dmem_migrate_copy_one() -> nouveau_dmem_page_alloc_locked() -> 
nouveau_dmem_chunk_alloc() -> memremap_pages(), which ends up in 
mem_hotplug_begin() -> cpus_read_lock(). So cpu_hotplug_lock and 
mem_hotplug_lock are taken under mmap_lock whenever a new chunk has to 
be allocated. I don't have the hardware to confirm it with lockdep, so 
I'd rather keep it out of this patch and send a separate one if you 
think it's worth it.
Also, sashiko's report points at real problems in this version: endless 
chunk allocation when HPAGE_PMD_SIZE > DEVMEM_CHUNK_SIZE, the broken THP 
fallback for DEVICE_COHERENT, and a race that can leave a huge page 
split half done. I'll send a v2 that fixes them shortly, with you on Cc.

Thanks,Andrey


03.12.2026 04:07, Alistair Popple пишет:
> On 2026-12-02 at 17:15 +1100, Andrey Mokrushin<a.mokrushin@ideco.ru> wrote...
>> dmirror_migrate_to_device() holds mmap_read_lock() of the mirrored mm
>> and, when the device runs out of free pages, dmirror_devmem_alloc_page()
>> allocates a new chunk with memremap_pages(), which takes
>> cpu_hotplug_lock via mem_hotplug_begin(). This nests cpu_hotplug_lock
>> inside mmap_lock, while cpuset nests mmap_lock inside cpu_hotplug_lock
>> and cpuset_mutex (cgroup_attach_lock() -> cpuset_attach() ->
>> mpol_rebind_mm(), also cpuset_handle_hotplug() -> mpol_rebind_mm()).
>> Lockdep reports it while running hmm-tests after a task has been moved
>> into a cpuset with a different set of memory nodes:
>>
>>    WARNING: possible circular locking dependency detected
>>    hmm-tests is trying to acquire lock:
>>     (&mdevice->devmem_lock), at: dmirror_allocate_chunk+0xc7/0x520 [test_hmm]
>>    but task is already holding lock:
>>     (&mm->mmap_lock), at: mmap_read_lock+0x36/0xc0 [test_hmm]
>>
>>    Chain exists of:
>>      &mdevice->devmem_lock --> cpuset_mutex --> &mm->mmap_lock
>>
>> The deadlock is real if a CPU hotplug writer is waiting on
>> cpu_hotplug_lock at the same time.
>>
>> Don't allocate chunks from dmirror_devmem_alloc_page(). Report an empty
>> free list to dmirror_migrate_to_device() instead, which allocates the
>> missing chunk after dropping mmap_lock and retries the current range.
>> Pages that were already migrated are skipped on the retry, as they are
>> no longer system memory. When a huge page has to be split into base
>> pages, do it only if enough base pages are free, so the split is not
>> left half done.
>>
>> Found by Linux Verification Center (linuxtesting.org).
>>
>> Fixes: b2ef9f5a5cb3 ("mm/hmm/test: add selftest driver for HMM")
>> Signed-off-by: Andrey Mokrushin<a.mokrushin@ideco.ru>
>> ---
>> The analysis of the lockdep report, the fix and the changelog were drafted
>> with an AI coding assistant (Claude Code); it was also used to run the
>> tests below. I reviewed the change, checked the results and take
>> responsibility for the patch.
> It will take me a while to review the fix but the deadlock sounds plausible.
>  From memory Nouveau also copied a similar pattern from here, have you (or your
> agent) looked at that to see if it suffers the same issue?
>
> Thanks.
>
>   - Alistair
>
>> Tested on mm-unstable 890dc639d8a in QEMU with 2 NUMA nodes and lockdep:
>> cpuset.mems of a cgroup holding a task is changed, then hmm-tests is run.
>>    without the patch: the circular locking report above, 2 of 2 runs;
>>    with the patch: no lockdep reports, 2 of 2 runs.
>> hmm-tests results are the same with and without the patch:
>> 39 passed, 0 failed, 39 skipped.
>>
>>   lib/test_hmm.c | 118 ++++++++++++++++++++++++++++++++++++-------------
>>   1 file changed, 87 insertions(+), 31 deletions(-)
>>
>> diff --git a/lib/test_hmm.c b/lib/test_hmm.c
>> index 893caab93ba..8d9f51443d2 100644
>> --- a/lib/test_hmm.c
>> +++ b/lib/test_hmm.c
>> @@ -661,7 +661,7 @@ static int dmirror_write(struct dmirror *dmirror, struct hmm_dmirror_cmd *cmd)
>>   }
>>   
>>   static int dmirror_allocate_chunk(struct dmirror_device *mdevice,
>> -				  struct page **ppage, bool is_large)
>> +				  bool is_large)
>>   {
>>   	struct dmirror_chunk *devmem;
>>   	struct resource *res = NULL;
>> @@ -757,29 +757,9 @@ static int dmirror_allocate_chunk(struct dmirror_device *mdevice,
>>   		pfn++;
>>   	}
>>   
>> -	ret = 0;
>> -	if (ppage) {
>> -		if (is_large) {
>> -			if (!mdevice->free_folios) {
>> -				ret = -ENOMEM;
>> -				goto err_unlock;
>> -			}
>> -			*ppage = folio_page(mdevice->free_folios, 0);
>> -			mdevice->free_folios = (*ppage)->zone_device_data;
>> -			mdevice->calloc += HPAGE_PMD_NR;
>> -		} else if (mdevice->free_pages) {
>> -			*ppage = mdevice->free_pages;
>> -			mdevice->free_pages = (*ppage)->zone_device_data;
>> -			mdevice->calloc++;
>> -		} else {
>> -			ret = -ENOMEM;
>> -			goto err_unlock;
>> -		}
>> -	}
>> -err_unlock:
>>   	spin_unlock(&mdevice->lock);
>>   
>> -	return ret;
>> +	return 0;
>>   
>>   err_release:
>>   	mutex_unlock(&mdevice->devmem_lock);
>> @@ -792,8 +772,42 @@ static int dmirror_allocate_chunk(struct dmirror_device *mdevice,
>>   	return ret;
>>   }
>>   
>> +#define DMIRROR_NEED_PAGES	BIT(0)
>> +#define DMIRROR_NEED_FOLIOS	BIT(1)
>> +
>> +static int dmirror_allocate_chunks(struct dmirror_device *mdevice,
>> +				   unsigned int need)
>> +{
>> +	int ret = 0;
>> +
>> +	if (need & DMIRROR_NEED_PAGES)
>> +		ret = dmirror_allocate_chunk(mdevice, false);
>> +	if (!ret && (need & DMIRROR_NEED_FOLIOS))
>> +		ret = dmirror_allocate_chunk(mdevice, true);
>> +	return ret;
>> +}
>> +
>> +static bool dmirror_has_free_pages(struct dmirror_device *mdevice,
>> +				   unsigned long nr)
>> +{
>> +	struct page *page;
>> +
>> +	spin_lock(&mdevice->lock);
>> +	for (page = mdevice->free_pages; page && nr; page = page->zone_device_data)
>> +		nr--;
>> +	spin_unlock(&mdevice->lock);
>> +	return !nr;
>> +}
>> +
>> +/*
>> + * Called with the mmap_lock of the mirrored mm held, so it must not allocate
>> + * a new chunk: memremap_pages() takes cpu_hotplug_lock, which nests outside
>> + * of mmap_lock (e.g. cpuset_attach() -> mpol_rebind_mm()). If the free list
>> + * is empty, *empty is set and the caller allocates a chunk after dropping
>> + * mmap_lock.
>> + */
>>   static struct page *dmirror_devmem_alloc_page(struct dmirror *dmirror,
>> -					      bool is_large)
>> +					      bool is_large, bool *empty)
>>   {
>>   	struct page *dpage = NULL;
>>   	struct page *rpage = NULL;
>> @@ -825,8 +839,8 @@ static struct page *dmirror_devmem_alloc_page(struct dmirror *dmirror,
>>   		spin_unlock(&mdevice->lock);
>>   	} else {
>>   		spin_unlock(&mdevice->lock);
>> -		if (dmirror_allocate_chunk(mdevice, &dpage, is_large))
>> -			goto error;
>> +		*empty = true;
>> +		goto error;
>>   	}
>>   
>>   	if (rpage && order)
>> @@ -845,7 +859,8 @@ static struct page *dmirror_devmem_alloc_page(struct dmirror *dmirror,
>>   }
>>   
>>   static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
>> -					   struct dmirror *dmirror)
>> +					   struct dmirror *dmirror,
>> +					   unsigned int *need_chunk)
>>   {
>>   	const unsigned long *src = args->src;
>>   	unsigned long *dst = args->dst;
>> @@ -858,6 +873,7 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
>>   		bool is_large = *src & MIGRATE_PFN_COMPOUND;
>>   		int write = (*src & MIGRATE_PFN_WRITE) ? MIGRATE_PFN_WRITE : 0;
>>   		unsigned long nr = 1;
>> +		bool fail_alloc = false;
>>   
>>   		if (!(*src & MIGRATE_PFN_MIGRATE))
>>   			goto next;
>> @@ -874,9 +890,20 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
>>   
>>   		if (dmirror->flags & HMM_DMIRROR_FLAG_FAIL_ALLOC) {
>>   			dmirror->flags &= ~HMM_DMIRROR_FLAG_FAIL_ALLOC;
>> +			fail_alloc = true;
>>   			dpage = NULL;
>> -		} else
>> -			dpage = dmirror_devmem_alloc_page(dmirror, is_large);
>> +		} else {
>> +			bool empty = false;
>> +
>> +			dpage = dmirror_devmem_alloc_page(dmirror, is_large,
>> +							  &empty);
>> +			if (empty) {
>> +				/* Retried after a new chunk is allocated */
>> +				*need_chunk |= is_large ? DMIRROR_NEED_FOLIOS :
>> +							  DMIRROR_NEED_PAGES;
>> +				goto next;
>> +			}
>> +		}
>>   
>>   		if (!dpage) {
>>   			struct folio *folio;
>> @@ -894,8 +921,22 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
>>   				nr = folio_nr_pages(folio);
>>   			}
>>   
>> +			/* Split into base pages only if all of them are free */
>> +			if (!dmirror_has_free_pages(dmirror->mdevice, nr)) {
>> +				*need_chunk |= DMIRROR_NEED_PAGES;
>> +				if (fail_alloc)
>> +					dmirror->flags |= HMM_DMIRROR_FLAG_FAIL_ALLOC;
>> +				goto next;
>> +			}
>> +
>>   			for (i = 0; i < nr && addr < args->end; i++) {
>> -				dpage = dmirror_devmem_alloc_page(dmirror, false);
>> +				bool empty = false;
>> +
>> +				dpage = dmirror_devmem_alloc_page(dmirror, false,
>> +								  &empty);
>> +				/* Only if another thread raced for the pages */
>> +				if (!dpage)
>> +					break;
>>   				rpage = BACKING_PAGE(dpage);
>>   				rpage->zone_device_data = dmirror;
>>   
>> @@ -1307,6 +1348,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
>>   	int ret;
>>   	unsigned long *src_pfns = NULL;
>>   	unsigned long *dst_pfns = NULL;
>> +	unsigned int need_chunk;
>>   
>>   	start = cmd->addr;
>>   	end = start + size;
>> @@ -1347,10 +1389,24 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
>>   			goto out;
>>   
>>   		pr_debug("Migrating from sys mem to device mem\n");
>> -		dmirror_migrate_alloc_and_copy(&args, dmirror);
>> +		need_chunk = 0;
>> +		dmirror_migrate_alloc_and_copy(&args, dmirror, &need_chunk);
>>   		migrate_vma_pages(&args);
>>   		dmirror_migrate_finalize_and_map(&args, dmirror);
>>   		migrate_vma_finalize(&args);
>> +
>> +		/*
>> +		 * Out of free device pages: allocate a chunk without holding
>> +		 * mmap_lock and retry the rest of this range.
>> +		 */
>> +		if (need_chunk) {
>> +			mmap_read_unlock(mm);
>> +			if (dmirror_allocate_chunks(dmirror->mdevice, need_chunk))
>> +				need_chunk = 0;
>> +			mmap_read_lock(mm);
>> +			if (need_chunk)
>> +				next = addr;
>> +		}
>>   	}
>>   	mmap_read_unlock(mm);
>>   	mmput(mm);
>> @@ -1891,7 +1947,7 @@ static int dmirror_device_init(struct dmirror_device *mdevice, int id)
>>   		goto put_device;
>>   
>>   	/* Build a list of free ZONE_DEVICE struct pages */
>> -	ret = dmirror_allocate_chunk(mdevice, NULL, false);
>> +	ret = dmirror_allocate_chunk(mdevice, false);
>>   	if (ret)
>>   		goto put_device;
>>   
>> -- 
>> 2.43.0
>>
>>
>>
--------------y6HVUbcY6KCCq3fNXHMQNPb0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p>
      <span style="font-family:monospace"><span
          style="color:#000000;background-color:#ffffff;">Hi Alistair,</span><span
          style="color:#000000;background-color:#ffffff;">
        </span><br>
        <span style="color:#000000;background-color:#ffffff;">Thanks for
          looking. Yes, as far as I can tell from the code in
          mm-unstable, nouveau has the same pattern: nouveau_svmm_bind()
        </span><span style="color:#000000;background-color:#ffffff;"> </span><span
          style="color:#000000;background-color:#ffffff;">(NOUVEAU_SVM_BIND)
          takes mmap_read_lock() and calls nouveau_dmem_migrate_vma()
          -&gt; nouveau_dmem_migrate_chunk() -&gt; </span><span
          style="color:#000000;background-color:#ffffff;"> </span><span
          style="color:#000000;background-color:#ffffff;">nouveau_dmem_migrate_copy_one()
          -&gt; nouveau_dmem_page_alloc_locked() -&gt;
          nouveau_dmem_chunk_alloc() -&gt; memremap_pages(), which </span><span
          style="color:#000000;background-color:#ffffff;">ends up in
          mem_hotplug_begin() -&gt; cpus_read_lock(). So
          cpu_hotplug_lock and mem_hotplug_lock are taken under
          mmap_lock </span><span
          style="color:#000000;background-color:#ffffff;">whenever a new
          chunk has to be allocated. I don't have the hardware to
          confirm it with lockdep, so I'd rather keep it out of </span><span
          style="color:#000000;background-color:#ffffff;">this patch and
          send a separate one if you think it's worth it.</span><span
          style="color:#000000;background-color:#ffffff;">
        </span><br>
        <span style="color:#000000;background-color:#ffffff;">Also,
          sashiko's report points at real problems in this version:
          endless chunk allocation when HPAGE_PMD_SIZE &gt; </span><span
          style="color:#000000;background-color:#ffffff;">DEVMEM_CHUNK_SIZE,
          the broken THP fallback for DEVICE_COHERENT, and a race that
          can leave a huge page split half done. I'll </span><span
          style="color:#000000;background-color:#ffffff;"> </span><span
          style="color:#000000;background-color:#ffffff;">send a v2 that
          fixes them shortly, with you on Cc.</span><span
          style="color:#000000;background-color:#ffffff;">
        </span><br>
        <br>
      </span></p>
    <p><span style="font-family:monospace"><span
          style="color:#000000;background-color:#ffffff;">Thanks,</span><span
          style="color:#000000;background-color:#ffffff;"> </span><span
          style="color:#000000;background-color:#ffffff;">Andrey</span><br>
        <span style="color:#000000;background-color:#ffffff;">
        </span><br>
      </span>
      <br>
    </p>
    <div class="moz-cite-prefix">03.12.2026 04:07, Alistair Popple
      пишет:<br>
    </div>
    <blockquote type="cite"
      cite="mid:axCkSIvcBFd9qMoy@nvdebian.thelocal">
      <pre wrap="" class="moz-quote-pre">On 2026-12-02 at 17:15 +1100, Andrey Mokrushin <a class="moz-txt-link-rfc2396E" href="mailto:a.mokrushin@ideco.ru">&lt;a.mokrushin@ideco.ru&gt;</a> wrote...
</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">dmirror_migrate_to_device() holds mmap_read_lock() of the mirrored mm
and, when the device runs out of free pages, dmirror_devmem_alloc_page()
allocates a new chunk with memremap_pages(), which takes
cpu_hotplug_lock via mem_hotplug_begin(). This nests cpu_hotplug_lock
inside mmap_lock, while cpuset nests mmap_lock inside cpu_hotplug_lock
and cpuset_mutex (cgroup_attach_lock() -&gt; cpuset_attach() -&gt;
mpol_rebind_mm(), also cpuset_handle_hotplug() -&gt; mpol_rebind_mm()).
Lockdep reports it while running hmm-tests after a task has been moved
into a cpuset with a different set of memory nodes:

  WARNING: possible circular locking dependency detected
  hmm-tests is trying to acquire lock:
   (&amp;mdevice-&gt;devmem_lock), at: dmirror_allocate_chunk+0xc7/0x520 [test_hmm]
  but task is already holding lock:
   (&amp;mm-&gt;mmap_lock), at: mmap_read_lock+0x36/0xc0 [test_hmm]

  Chain exists of:
    &amp;mdevice-&gt;devmem_lock --&gt; cpuset_mutex --&gt; &amp;mm-&gt;mmap_lock

The deadlock is real if a CPU hotplug writer is waiting on
cpu_hotplug_lock at the same time.

Don't allocate chunks from dmirror_devmem_alloc_page(). Report an empty
free list to dmirror_migrate_to_device() instead, which allocates the
missing chunk after dropping mmap_lock and retries the current range.
Pages that were already migrated are skipped on the retry, as they are
no longer system memory. When a huge page has to be split into base
pages, do it only if enough base pages are free, so the split is not
left half done.

Found by Linux Verification Center (linuxtesting.org).

Fixes: b2ef9f5a5cb3 ("mm/hmm/test: add selftest driver for HMM")
Signed-off-by: Andrey Mokrushin <a class="moz-txt-link-rfc2396E" href="mailto:a.mokrushin@ideco.ru">&lt;a.mokrushin@ideco.ru&gt;</a>
---
The analysis of the lockdep report, the fix and the changelog were drafted
with an AI coding assistant (Claude Code); it was also used to run the
tests below. I reviewed the change, checked the results and take
responsibility for the patch.
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
It will take me a while to review the fix but the deadlock sounds plausible.
From memory Nouveau also copied a similar pattern from here, have you (or your
agent) looked at that to see if it suffers the same issue?

Thanks.

 - Alistair

</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">Tested on mm-unstable 890dc639d8a in QEMU with 2 NUMA nodes and lockdep:
cpuset.mems of a cgroup holding a task is changed, then hmm-tests is run.
  without the patch: the circular locking report above, 2 of 2 runs;
  with the patch: no lockdep reports, 2 of 2 runs.
hmm-tests results are the same with and without the patch:
39 passed, 0 failed, 39 skipped.

 lib/test_hmm.c | 118 ++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 87 insertions(+), 31 deletions(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 893caab93ba..8d9f51443d2 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -661,7 +661,7 @@ static int dmirror_write(struct dmirror *dmirror, struct hmm_dmirror_cmd *cmd)
 }
 
 static int dmirror_allocate_chunk(struct dmirror_device *mdevice,
-				  struct page **ppage, bool is_large)
+				  bool is_large)
 {
 	struct dmirror_chunk *devmem;
 	struct resource *res = NULL;
@@ -757,29 +757,9 @@ static int dmirror_allocate_chunk(struct dmirror_device *mdevice,
 		pfn++;
 	}
 
-	ret = 0;
-	if (ppage) {
-		if (is_large) {
-			if (!mdevice-&gt;free_folios) {
-				ret = -ENOMEM;
-				goto err_unlock;
-			}
-			*ppage = folio_page(mdevice-&gt;free_folios, 0);
-			mdevice-&gt;free_folios = (*ppage)-&gt;zone_device_data;
-			mdevice-&gt;calloc += HPAGE_PMD_NR;
-		} else if (mdevice-&gt;free_pages) {
-			*ppage = mdevice-&gt;free_pages;
-			mdevice-&gt;free_pages = (*ppage)-&gt;zone_device_data;
-			mdevice-&gt;calloc++;
-		} else {
-			ret = -ENOMEM;
-			goto err_unlock;
-		}
-	}
-err_unlock:
 	spin_unlock(&amp;mdevice-&gt;lock);
 
-	return ret;
+	return 0;
 
 err_release:
 	mutex_unlock(&amp;mdevice-&gt;devmem_lock);
@@ -792,8 +772,42 @@ static int dmirror_allocate_chunk(struct dmirror_device *mdevice,
 	return ret;
 }
 
+#define DMIRROR_NEED_PAGES	BIT(0)
+#define DMIRROR_NEED_FOLIOS	BIT(1)
+
+static int dmirror_allocate_chunks(struct dmirror_device *mdevice,
+				   unsigned int need)
+{
+	int ret = 0;
+
+	if (need &amp; DMIRROR_NEED_PAGES)
+		ret = dmirror_allocate_chunk(mdevice, false);
+	if (!ret &amp;&amp; (need &amp; DMIRROR_NEED_FOLIOS))
+		ret = dmirror_allocate_chunk(mdevice, true);
+	return ret;
+}
+
+static bool dmirror_has_free_pages(struct dmirror_device *mdevice,
+				   unsigned long nr)
+{
+	struct page *page;
+
+	spin_lock(&amp;mdevice-&gt;lock);
+	for (page = mdevice-&gt;free_pages; page &amp;&amp; nr; page = page-&gt;zone_device_data)
+		nr--;
+	spin_unlock(&amp;mdevice-&gt;lock);
+	return !nr;
+}
+
+/*
+ * Called with the mmap_lock of the mirrored mm held, so it must not allocate
+ * a new chunk: memremap_pages() takes cpu_hotplug_lock, which nests outside
+ * of mmap_lock (e.g. cpuset_attach() -&gt; mpol_rebind_mm()). If the free list
+ * is empty, *empty is set and the caller allocates a chunk after dropping
+ * mmap_lock.
+ */
 static struct page *dmirror_devmem_alloc_page(struct dmirror *dmirror,
-					      bool is_large)
+					      bool is_large, bool *empty)
 {
 	struct page *dpage = NULL;
 	struct page *rpage = NULL;
@@ -825,8 +839,8 @@ static struct page *dmirror_devmem_alloc_page(struct dmirror *dmirror,
 		spin_unlock(&amp;mdevice-&gt;lock);
 	} else {
 		spin_unlock(&amp;mdevice-&gt;lock);
-		if (dmirror_allocate_chunk(mdevice, &amp;dpage, is_large))
-			goto error;
+		*empty = true;
+		goto error;
 	}
 
 	if (rpage &amp;&amp; order)
@@ -845,7 +859,8 @@ static struct page *dmirror_devmem_alloc_page(struct dmirror *dmirror,
 }
 
 static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
-					   struct dmirror *dmirror)
+					   struct dmirror *dmirror,
+					   unsigned int *need_chunk)
 {
 	const unsigned long *src = args-&gt;src;
 	unsigned long *dst = args-&gt;dst;
@@ -858,6 +873,7 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
 		bool is_large = *src &amp; MIGRATE_PFN_COMPOUND;
 		int write = (*src &amp; MIGRATE_PFN_WRITE) ? MIGRATE_PFN_WRITE : 0;
 		unsigned long nr = 1;
+		bool fail_alloc = false;
 
 		if (!(*src &amp; MIGRATE_PFN_MIGRATE))
 			goto next;
@@ -874,9 +890,20 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
 
 		if (dmirror-&gt;flags &amp; HMM_DMIRROR_FLAG_FAIL_ALLOC) {
 			dmirror-&gt;flags &amp;= ~HMM_DMIRROR_FLAG_FAIL_ALLOC;
+			fail_alloc = true;
 			dpage = NULL;
-		} else
-			dpage = dmirror_devmem_alloc_page(dmirror, is_large);
+		} else {
+			bool empty = false;
+
+			dpage = dmirror_devmem_alloc_page(dmirror, is_large,
+							  &amp;empty);
+			if (empty) {
+				/* Retried after a new chunk is allocated */
+				*need_chunk |= is_large ? DMIRROR_NEED_FOLIOS :
+							  DMIRROR_NEED_PAGES;
+				goto next;
+			}
+		}
 
 		if (!dpage) {
 			struct folio *folio;
@@ -894,8 +921,22 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
 				nr = folio_nr_pages(folio);
 			}
 
+			/* Split into base pages only if all of them are free */
+			if (!dmirror_has_free_pages(dmirror-&gt;mdevice, nr)) {
+				*need_chunk |= DMIRROR_NEED_PAGES;
+				if (fail_alloc)
+					dmirror-&gt;flags |= HMM_DMIRROR_FLAG_FAIL_ALLOC;
+				goto next;
+			}
+
 			for (i = 0; i &lt; nr &amp;&amp; addr &lt; args-&gt;end; i++) {
-				dpage = dmirror_devmem_alloc_page(dmirror, false);
+				bool empty = false;
+
+				dpage = dmirror_devmem_alloc_page(dmirror, false,
+								  &amp;empty);
+				/* Only if another thread raced for the pages */
+				if (!dpage)
+					break;
 				rpage = BACKING_PAGE(dpage);
 				rpage-&gt;zone_device_data = dmirror;
 
@@ -1307,6 +1348,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 	int ret;
 	unsigned long *src_pfns = NULL;
 	unsigned long *dst_pfns = NULL;
+	unsigned int need_chunk;
 
 	start = cmd-&gt;addr;
 	end = start + size;
@@ -1347,10 +1389,24 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 			goto out;
 
 		pr_debug("Migrating from sys mem to device mem\n");
-		dmirror_migrate_alloc_and_copy(&amp;args, dmirror);
+		need_chunk = 0;
+		dmirror_migrate_alloc_and_copy(&amp;args, dmirror, &amp;need_chunk);
 		migrate_vma_pages(&amp;args);
 		dmirror_migrate_finalize_and_map(&amp;args, dmirror);
 		migrate_vma_finalize(&amp;args);
+
+		/*
+		 * Out of free device pages: allocate a chunk without holding
+		 * mmap_lock and retry the rest of this range.
+		 */
+		if (need_chunk) {
+			mmap_read_unlock(mm);
+			if (dmirror_allocate_chunks(dmirror-&gt;mdevice, need_chunk))
+				need_chunk = 0;
+			mmap_read_lock(mm);
+			if (need_chunk)
+				next = addr;
+		}
 	}
 	mmap_read_unlock(mm);
 	mmput(mm);
@@ -1891,7 +1947,7 @@ static int dmirror_device_init(struct dmirror_device *mdevice, int id)
 		goto put_device;
 
 	/* Build a list of free ZONE_DEVICE struct pages */
-	ret = dmirror_allocate_chunk(mdevice, NULL, false);
+	ret = dmirror_allocate_chunk(mdevice, false);
 	if (ret)
 		goto put_device;
 
-- 
2.43.0



</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
</pre>
    </blockquote>
  </body>
</html>

--------------y6HVUbcY6KCCq3fNXHMQNPb0--


