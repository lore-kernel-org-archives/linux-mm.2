Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 713AD606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 05:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LYOuLk++
Received: by kanga.kvack.org (Postfix)
	id 331146B05B3; Fri, 11 Dec 2026 00:27:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 308186B05BA; Fri, 11 Dec 2026 00:27:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 21E4D6B05BB; Fri, 11 Dec 2026 00:27:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id ADDF06B05B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:27:31 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3A87A40929
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:27:31 +0000 (UTC)
X-FDA: 85530569502.26.66FACCB
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf07.hostedemail.com (Postfix) with ESMTP id 84DB64000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:27:28 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=LYOuLk++;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf07.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796966849;
	b=zrBWiGpHApvcIGQnfXmLDFRLMA35mQXNf2JjwBTkVi7LkgyfQSaH9Mx9XUlY8phut9DW4/
	hXK4XUOMv3psc8fowP4dLu6c4i03E/Ap9bVKDID/MIV5trCDExP3dgYqPoSRywXJuCkW//
	DI9lPfnq+aOPkyIgMMoI/2AztZRjYPs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796966849;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FoBoZjykoCBdrAC5AI0kAudx+H4B19cxzZP0f2uR0/I=;
	b=BhfO10pId/W+hgClJprBBks8vIV0+IErxy8mxGrajK7/SMvWJnVuA5WAOPzXJ/ZrEXTVhE
	leR+CR+uA8kozaM4OgTwtaGVZ3lGF/Va3Ogn5D1Hxn2b+BRextWY5lxzB2jbZiEqIEgdWb
	yHBegdVp4v2NiFdIoEl1OZUwqma3HTQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=LYOuLk++;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf07.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796966848;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FoBoZjykoCBdrAC5AI0kAudx+H4B19cxzZP0f2uR0/I=;
	b=LYOuLk++OKCoGbLhBMPFPbzaJjofxns+jhdMytYBvgQw4FGPDjGRSw/sjhuVvalA6N+1sz
	4xNRUfSbiEdVF0ivYsrfCdAbL4Qim1sxA0xbY5/8jwNBUWndLw6rel9lKvJyfrIKwZA70r
	odHzH6BFIJArYiOT7hKMV27cyhpx8ro=
X-MC-Rep: binary re single
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-297-Itv_DoKmPg67iCHkM56hyw-1; Fri, 11 Dec 2026 05:27:26 +0000
X-MC-Unique: Itv_DoKmPg67iCHkM56hyw-1
X-Mimecast-MFC-AGG-ID: Itv_DoKmPg67iCHkM56hyw_1796966845
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3b03ba57ad0so2292701fa.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:27:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966844; x=1797571644;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FoBoZjykoCBdrAC5AI0kAudx+H4B19cxzZP0f2uR0/I=;
        b=LYBGxoD23cOwMBijrTqK+EfascABbSBV/SfZkCvFIQM4fBUTOfEmqHxAzHYlzw3AXj
         oFG+GsR2PJxMhvDtH6PIJwBzqo4VWWSJb+z4zbmVNf0c3tj9h+g6mXml2nxNsbWCv0jD
         c3VIZD1PNDbT1ZgVmVwHlhAM8T/pCBIgoDevxwlARFOP5w5DaLEr8pDhrJFQHsWlxM/7
         defyttknLIAz5bFvMA8Nm/4pZuQDGPlvuX4mF/4tOWYfCqJuYhZsJPv6DYwl2bBowZzo
         DiGIRqPO19A8yp+bozwyt+7db2i5OPIqPskdtZmx4Y+DE435coZGtcXTDhn1h9wRzOtu
         1dhg==
X-Forwarded-Encrypted: i=1; AL+hErFgRVZA3MDia2RIartF0VQ1KKVQUwJp9Qmh/tpL8zfp1wbU+hka7cphFctt831Zd+H55Dw7E6v2Ug==@kvack.org
X-Gm-Message-State: AB4q+uHW3dVCODmJyRAM6c/lMXObcWYbkbssejzfSSULWPepgJEabzxY
	/wZ69j2Rc7htyOvCWb0tGYeLidxkAjJMh85zHOJ47Or1T7KoGEHcL+ofvftgbY8lP5UeVfLOUH1
	ELcOXGNQ2FhtgDGm7H/iLZmlPX+Zt1J3btR1wu0bqniqYaXH7Wd8=
X-Gm-Gg: AZFdTZfeIqP5H9SLa+/jI4zDwOQbuirHzXUGaheyQYvgmhKbmgEFsLn4O+B7C+QToh7
	/u/aF/tRDIDGIKyvXszYbVVf2BgrmDesg7gzYm7FWN0Ad+CzsehXbCZ3BOD1Jmv5t1Nm0XOALTh
	XZB44N2MpOyH6hUAnYjpIUj37yGoLoCWanaq/cjuLup6w+g5PxjX+R3a+tf5C6LMUVdj7wf4v6U
	y6dZfcFmHH7EitfeqTmUOb7np7Az5D13ckRnAUfhgPPV5wbHP2sMyPiQ7znDCj4fx0y2YaE2wrf
	rLgUvpiMJ3a3S6M3nhfMKH56iK7Mp4MMSiYbgO6ANao8y+uV68stoxLjbdWR6jnORMxv3Bw+lyd
	k69ieSrxXlahW0uYw10jVA8dmDzFQQX2DYQQhKraZR9qp0JS970ZYogzL1aXU/W0tUVsUel6Vp3
	Ie4hea
X-Received: by 2002:a05:6512:33d4:b0:5bf:a34d:5961 with SMTP id 2adb3069b0e04-5c505461c2cmr321141e87.1.1796966844376;
        Thu, 10 Dec 2026 21:27:24 -0800 (PST)
X-Received: by 2002:a05:6512:33d4:b0:5bf:a34d:5961 with SMTP id 2adb3069b0e04-5c505461c2cmr321135e87.1.1796966843853;
        Thu, 10 Dec 2026 21:27:23 -0800 (PST)
Received: from [192.168.1.86] (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504754ad2sm324159e87.3.2026.12.10.21.27.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:27:23 -0800 (PST)
Message-ID: <228b49cf-e1c5-450d-ae9d-a31ab1eff72c@redhat.com>
Date: Fri, 11 Dec 2026 07:27:22 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] lib/test_hmm: don't allocate device memory chunks under
 mmap_lock
To: =?UTF-8?B?0JzQvtC60YDRg9GI0LjQvSDQkNC90LTRgNC10Lk=?=
 <a.mokrushin@ideco.ru>, Alistair Popple <apopple@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe
 <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, lvc-project@linuxtesting.org
References: <20261202061535.38176-1-a.mokrushin@ideco.ru>
 <axCkSIvcBFd9qMoy@nvdebian.thelocal>
 <00e4b209-9039-4a59-b8bd-f762f1c40d0c@ideco.ru>
From: =?UTF-8?Q?Mika_Penttil=C3=A4?= <mpenttil@redhat.com>
In-Reply-To: <00e4b209-9039-4a59-b8bd-f762f1c40d0c@ideco.ru>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: _ZuZkyW_eEeHUSmVJaMTpVANJX_Bd9vyE_9KVxheFfw_1796966845
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: d8yxwecufy7pscfyhfs5o6su7efnqpdz
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 84DB64000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796966848-88008
X-HE-Meta: U2FsdGVkX1+eInRsibz/vtt6GkOPEFVQVDXDkSOHxICauNbglGACKTVzvmQIHa1A7V92679B5T/ZxRX/JE0FZrrhXcqozb8/JqLqUSzmEFDjdGBzzL4nRMdZY0MyvII2l9yApJkSOY1xnmSCgJONELmf4gKpQz7SwHhf/vGEpq1fp1IyNeSeyAcq0nQDxVuJlRaBkZhPeogrcDiBesiy92yr/GhKgLHhmufXEWBv4eOR+lFW5WTyq2zojy8zKhdZSzxQBKRQCv/8CUtNa9qqjYL/puLHTrlXS9gy6SHe/wKfPiEhqTajs2rocZLKxz2t7KnYJZA67b6+0gUqFK9iQDkPmA+RRsF202TsoF3RlwYDcXwzpG+M0YO0qKJ4CyWlUQ8LHwhfA3aCA8gKuXyCNF7wMXt+3+fWWIk2w+NOnlFHYwNV0vzG5LwOXZ6wxJvg8DDjQ6dx8XQxY+jrflpKsbuLAmfxwrxN0k5445uPA6IWFsrJxK6+U4DlCOrpzZ79PvBoveUANVHHxPPlLBN+rexczi+EPgWbIfYr2mJnVdj6Z/ILmLsIHUYaEbCnXQz3v/OONLRov92wO0YRKLi/IyaT+lKmQx2uoBv2qbSWfkuqcdf0rPLpI1xsBKR5g6D2piG0A8kQWPucbTlRqD+91CIIsZR8X25w/3JI9uC4lQT9y1F4YCVa3l8NI5xSyhNCVqWuVDdYxT/H3M6NQ9XUK8Tb3kKb+nU7/xPKtWOwq9RsWy+4WdL6+h1NDREqnTK98WcVDg4ZtLP0APvPMFJssPrWnWuQBBjWsYaXpbM+cSXFD78TVY7ATVm3Va18hXewLy9pTQd7TD0Uopy5uP7Cz5eop32qS0NNI2X29YdRkAxLow3nIR4nIQR7e3SMGuxCcOAfBOglGgXyL1gVMU8yWoxrvT6zsja/uPFFpUugHfPSsURv3h1bQLJP2T1Z1BEkR7zzQW+FSI1p9GTHRyv
 txPAgHJu
 LyZd8TjmHKX2ZbVaHgxPfdKGTT7V5s6FRkZB2kXFIdX9XT8BUwjwtRhQn6ktwvnw/MXoN33rJ7Z32bJPQmVB8ldRBmzXEUcKEQeS1V0WBLEiZGYCU2bsyPHkh6ogmR2jx5f9HBaUjD6DrRHTcxCNSxpcgdbsKBzCZwmKVZ56EcbwjfH/8I6ixnaFHZpE9mfw/PhQGyg2NRKRrNdzH13wtkq68KZPY6/SNVAgb4WPgaFJwyOuxYiz3VsE2AJpHa5tDx5gR8MsEoaSWrbfsDbMDSwOEvy9U8EccdsXddlpcuvFx8Pws74fOMVCAZdRLSQTj14JUxcjkhFNDF46I810RoCMYzJmknNZOXrpojDNPk3JcDkviE6qns0yi/+uxQLudGVPBVZ5zoB3CumvZcw1KE7gL+tS/Nj57NAtHyPvBK8omPruXtzwgxliDwYdUR25V3lWzOGYk7Ug5JUzxZMKmGrlTIu9MAX1Re/3HdBZOAQcSixQDlfYrP9E7QkABBcF3s31rZiZUDdrzSKCjU/yJ8K15I1ENJACqfD4YO4VH3WX4QQunPrnyxxCNoiW3GsmbaQs4BDTbCmYby44ZiYNOmTirkuETupSvFKRucQYUlDJbw9viR1hUPWEHRA5+GpjrEG0zoYE1BrzLThRZu32WBYKVse0BdNRF4+ghQE4hyYsRyUlYmR94iUv32LSwXMItDXtSGpR8imTTd5Z6ch8qgqgPr2MJpJ3EjCYbCjKthI4diMMDRpQZjiTYpp7cg7OS+SgtOB7d/GDo2kZgTheajpHSFg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 12:37, Мокрушин Андрей wrote:
>  Hi Alistair,
> Thanks for looking. Yes, as far as I can tell from the code in mm-unstable, nouveau has the same pattern: nouveau_svmm_bind() (NOUVEAU_SVM_BIND) takes mmap_read_lock() and calls nouveau_dmem_migrate_vma() -> nouveau_dmem_migrate_chunk() -> nouveau_dmem_migrate_copy_one() -> nouveau_dmem_page_alloc_locked() -> nouveau_dmem_chunk_alloc() -> memremap_pages(), which ends up in mem_hotplug_begin() -> cpus_read_lock(). So cpu_hotplug_lock and mem_hotplug_lock are taken under mmap_lock whenever a new chunk has to be allocated. I don't have the hardware to confirm it with lockdep, so I'd rather keep it out of this patch and send a separate one if you think it's worth it.
> Also, sashiko's report points at real problems in this version: endless chunk allocation when HPAGE_PMD_SIZE > DEVMEM_CHUNK_SIZE, the broken THP fallback for DEVICE_COHERENT, and a race that can leave a huge page split half done. I'll  send a v2 that fixes them shortly, with you on Cc.
> 
> Thanks, Andrey
> Resending as plain text, the previous copy was rejected by vger. Sorry for the duplicate.
> 
> 03.12.2026 04:07, Alistair Popple пишет:
>> On 2026-12-02 at 17:15 +1100, Andrey Mokrushin <a.mokrushin@ideco.ru> wrote...
>>> dmirror_migrate_to_device() holds mmap_read_lock() of the mirrored mm
>>> and, when the device runs out of free pages, dmirror_devmem_alloc_page()
>>> allocates a new chunk with memremap_pages(), which takes
>>> cpu_hotplug_lock via mem_hotplug_begin(). This nests cpu_hotplug_lock
>>> inside mmap_lock, while cpuset nests mmap_lock inside cpu_hotplug_lock
>>> and cpuset_mutex (cgroup_attach_lock() -> cpuset_attach() ->
>>> mpol_rebind_mm(), also cpuset_handle_hotplug() -> mpol_rebind_mm()).
>>> Lockdep reports it while running hmm-tests after a task has been moved
>>> into a cpuset with a different set of memory nodes:
>>>
>>>    WARNING: possible circular locking dependency detected
>>>    hmm-tests is trying to acquire lock:
>>>     (&mdevice->devmem_lock), at: dmirror_allocate_chunk+0xc7/0x520 [test_hmm]
>>>    but task is already holding lock:
>>>     (&mm->mmap_lock), at: mmap_read_lock+0x36/0xc0 [test_hmm]
>>>
>>>    Chain exists of:
>>>      &mdevice->devmem_lock --> cpuset_mutex --> &mm->mmap_lock
>>>
>>> The deadlock is real if a CPU hotplug writer is waiting on
>>> cpu_hotplug_lock at the same time.
>>>
>>> Don't allocate chunks from dmirror_devmem_alloc_page(). Report an empty
>>> free list to dmirror_migrate_to_device() instead, which allocates the
>>> missing chunk after dropping mmap_lock and retries the current range.
>>> Pages that were already migrated are skipped on the retry, as they are
>>> no longer system memory. When a huge page has to be split into base
>>> pages, do it only if enough base pages are free, so the split is not
>>> left half done.
>>>
>>> Found by Linux Verification Center (linuxtesting.org).
>>>
>>> Fixes: b2ef9f5a5cb3 ("mm/hmm/test: add selftest driver for HMM")
>>> Signed-off-by: Andrey Mokrushin <a.mokrushin@ideco.ru>
>>> ---
>>> The analysis of the lockdep report, the fix and the changelog were drafted
>>> with an AI coding assistant (Claude Code); it was also used to run the
>>> tests below. I reviewed the change, checked the results and take
>>> responsibility for the patch.
>>
>> It will take me a while to review the fix but the deadlock sounds plausible.
>>  From memory Nouveau also copied a similar pattern from here, have you (or your
>> agent) looked at that to see if it suffers the same issue?
>>
>> Thanks.
>>
>>   - Alistair



I fixed this in v19 for nouveau (not yet sent) for the migrate on fault path. Might send a follow-up
to fix it on the current path also.

--Mika


