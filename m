Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 527F2606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ideco.ru header.i=@ideco.ru header.a=rsa-sha256 header.s=ics header.b=RIseY9tO
Received: by kanga.kvack.org (Postfix)
	id 758FD6B05B2; Tue,  8 Dec 2026 05:37:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 707E76B05B4; Tue,  8 Dec 2026 05:37:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 61E7E6B05B5; Tue,  8 Dec 2026 05:37:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2E8216B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:37:26 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B04B6120BDB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:37:25 +0000 (UTC)
X-FDA: 85520464050.15.67E712B
Received: from smtp.ideco.ru (smtp.ideco.ru [51.250.56.165])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9C399180003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:37:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=ideco.ru header.s=ics header.b=RIseY9tO;
	dmarc=pass (policy=reject) header.from=ideco.ru;
	spf=pass (imf16.hostedemail.com: domain of a.mokrushin@ideco.ru designates 51.250.56.165 as permitted sender) smtp.mailfrom=a.mokrushin@ideco.ru
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796726244;
	b=ELN7GnGzNjTFfrqPIFquEj2B7RfvLb3AIfJAtFmkdLLSyYfOlOz3z7yO8bkcJxxjiz5n6I
	X7PiDCbhGdv+rUBPe9Zl4dzk1TdX1zf8eYQAy2Ox2TC5iQ6zC2GoV2KHUiG6SiIzYyh/vc
	7nl+Rc7guLFBzj1DuYXykJmFqYcYGQw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796726244;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uwI7pAyhaIqf2OrHShKzwbH3LtCsndSdEjYwPUFCUI4=;
	b=ic/j4gf30oQ4kQEoQb56xB8vDWliI4MOHerZ8wL3dR+5FpBMM0HMjFT+v/AgROjklUbiWU
	KnjuCQ2ULGJHRk6HdJD/7sxKCG+TzqwZ70sp/vughLufZk2uKUC0crbXt8aw5RJ2tF1218
	3LDkJQHOdSPer+m64KgVxImDnvVWg4c=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=ideco.ru header.s=ics header.b=RIseY9tO;
	dmarc=pass (policy=reject) header.from=ideco.ru;
	spf=pass (imf16.hostedemail.com: domain of a.mokrushin@ideco.ru designates 51.250.56.165 as permitted sender) smtp.mailfrom=a.mokrushin@ideco.ru
Received: from [169.254.254.254] (localhost [127.0.0.1])
	by smtp.ideco.ru (Postfix) with ESMTP id 7AE90202E877;
	Tue, 08 Dec 2026 15:37:22 +0500 (+05)
Received: from [10.10.19.106] (unknown [5.165.224.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp.ideco.ru (Postfix) with ESMTPSA id 45C00202E86C;
	Tue, 08 Dec 2026 15:37:20 +0500 (+05)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.ideco.ru 45C00202E86C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ideco.ru; s=ics;
	t=1796726240; bh=uwI7pAyhaIqf2OrHShKzwbH3LtCsndSdEjYwPUFCUI4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RIseY9tOni3+TKLrTggfQ6c/7fo7/VFaxIMeuHzzxtGCAJH4TGTnTxwFDrLEPmEH6
	 enfuxyQSA2UpzcS46SqVdICk6kmIj+ESus9vnaSpGs1nU8c53CG2Ruba73qONnsDu7
	 mgXM8Uid51OngYZql7XfxHi5smVjC9bxgLBWKgNH3jgrnF2ufEKE03cggMF0AqSj9M
	 8xGk8poeqmG7slAd2/d6v1hyEQQx+MasDDRZSpe4dD+qDMse74rjpj6su9c3aqFmXZ
	 4NJS1eVnMoHcW3cXsd0zQrGU/vgJXU7xe3E9DWsoDs01nlQxTAz/X7QWPu8EWtfcSh
	 vZjqrs40zqo9g==
Message-ID: <00e4b209-9039-4a59-b8bd-f762f1c40d0c@ideco.ru>
Date: Tue, 8 Dec 2026 15:37:19 +0500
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
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8mer6cwryfhcsi5y68b9fdzd3rm7tw3g
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9C399180003
X-HE-Tag: 1796726243-262517
X-HE-Meta: U2FsdGVkX1+pbM6JcaPd5Gb4QUWrM/Nj9xukNpBBbx1XehAE8u0k+3kDQ33wC/uWlWnfslxtwt+zMnd5O9mgOW5N6qAhhDT3Ak7B1Ddzxwibx1Kx1ZnYS1ro8+IfJBxe9pF5ccNbaNgaL/GgVYncI2/g9v8Ssq0huB7Hx4vV9T+4BRb5kEPgTmILtpe3L944kT9OijU53ZLnJrsamMkvcLTmjb6T6wRwYmESg4qZoDV2sUkg8vNd96r5tA58BKNX3x6t6dSCvO84raZymvnR1BSJYOiDxI1ET3Tfg2Jls3sFSEEO1bUiwoOImzbojCPeKu3Me6a0gGCeErnbegCJdt2n8RDb8XM/N6ZYC+POYKvm+PKktrBFYy4OJAUTeApTPS36kU/mfDv7sGuiK4l3vscj3pruDXUslyoHNuSxCFK6OroDixJgp9Si2VLkd2IWEW4KNFDSPJpJFrglOko+RkRIwBCsiGhqAXgC296YV6YqoDtVe1GIAqK3awFQhe8PpFfBcy8fXqaMmYzu1XKYDuJVnRmnYpscy1gYIuYzWmPmtJhrYpgMu3ngDn5cR/o6nn658dQlgmbtdbkGuEW9y/VpanKfoWuj/xev324L28+QrmjQhpAqPXfOGoC10rK7zPlW5SY4n40M1pgeTTHxp3xn/4G4ahRm9bmuaRb75NgEBIfX5fq2ZxNaeTb3ZTZ/Ii85wAhyPaYf5Su0QdrQoxkVv9TRshjCLcwaR0+6E2/L2ljc4nU4cfU/RXGWtq2OOCzMZTeOMHA67FRARuEJroN9x/vrfu9d7g/8dhR30FRFp9wrOj3ydRescgxmIzPlPt3VLro+TjNj8lHsb9xbEBngGqRlum7P9yNFoprR7Qe+PerqjfJkiZVGeGdHwYZgfuRPk4CHtzZK+ho3CYE6UNy39UuQerH1sEd/AcMS+0wOmAsxPNqr5zA4Er4O55ym66Ym52o8L42VwOewpDr
 lMV9Qu9B
 zOxvMxo5eIos5rt8D5LdIfZgqNlJ18UYXB1L65hAhT3jkCF4PGGP3h+AXn/xhVxvoceALwqcm+8vU0UMiOZeQfdrLCy/snq0aMHGpUl25QfalA1m/lu8ANFURJqUq7sxkv3s8LBbtoaty/it395VBz3VHMk4pM+AcQMtj8IW5Rgk00iBeZ5vIFN4ux8zyEIII6efIZPbI/5hadbyqi82Ontwx2Z/9zp1++rc776kcsb1Ge9KYvMjql2+Y1tcMWnh2hZ0tc6wHAkFz6b2qPTWJWaTP317/gjxKoRzaDCF+avv7WtrAoFXuvDYLO7T1kmQplOm4LG6Bb8tH9Q1BGs0lVZ2+Svp0DBT4aLeN4P2km8jTH6FzQ2Fnpu5N9wgPuJ7WdIC3brdQ1Z+AsvksD+dWPhuKbP9CEpsv47ioyqsGh2CF2TVuiv3pYkfymdHu/+CfiSHDpXGHRVyg7GQLw9nF2K1P7ijdFwwWbcuQaPam8MZPSFZd5iJ6OEK7H0kPDyXhvLSCKIclbIbGlwxR94uVBX63Klt0ydG7ZR+D4QsTQlfS72+fThmRDNGDeoodPL/AJwAJLbFptWv5mcU4U1BnQONkdEnYIMrefT9N453fuOJ0iVoTMImgrB92lWbwF7A9ulhkVkDjvwGA3WBYiACrmJFiWR8/5KxBL2c/nUVk9462Ib26ac5/uWcT9SInkKmmFyUi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
split half done. I'll  send a v2 that fixes them shortly, with you on Cc.

Thanks, Andrey
Resending as plain text, the previous copy was rejected by vger. Sorry 
for the duplicate.

03.12.2026 04:07, Alistair Popple пишет:
> On 2026-12-02 at 17:15 +1100, Andrey Mokrushin <a.mokrushin@ideco.ru> wrote...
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
>> Signed-off-by: Andrey Mokrushin <a.mokrushin@ideco.ru>
>> ---
>> The analysis of the lockdep report, the fix and the changelog were drafted
>> with an AI coding assistant (Claude Code); it was also used to run the
>> tests below. I reviewed the change, checked the results and take
>> responsibility for the patch.
> 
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
> 



