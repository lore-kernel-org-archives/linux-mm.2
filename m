Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6C4C606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ACE0E3K0
Received: by kanga.kvack.org (Postfix)
	id CA8356B05BE; Tue, 15 Dec 2026 03:25:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C598B6B05BF; Tue, 15 Dec 2026 03:25:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B20186B05C0; Tue, 15 Dec 2026 03:25:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 47AFB6B05BE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:25:46 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CBD651C3CEE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:25:45 +0000 (UTC)
X-FDA: 85545533850.15.536D959
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf25.hostedemail.com (Postfix) with ESMTP id EFC35A000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:25:43 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=ACE0E3K0;
	spf=pass (imf25.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797323144;
	b=YGq91Oj9MqJkL42EcLk4ITJXjsGQvRoQ7plKILiUrBODuGgUxeNxRfS/U66WBPVv7peAwI
	UYYB3k+vH2h7iwuf6m6xJYS+1h4UadVse2ivpKUWbvT+l2OodNHHWP1Szt/u42s/lLAZmq
	AGgII45WLix2qweyj9fcRBbWhTKek4E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797323144;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m8xASknS9FJU79lHweOfmPWzN5lwPT6C4rGFGI6d+yE=;
	b=asC1q/2vpSwclCSVcNmUXvT2P8+rlLdsjSmlHauXMMwi7QZz0tymNRLA5L1LHEwc+zSZNo
	qpIN1UF3wFeMK4GynfMjltPNde+VdpLDtrXlklmsuGIg6YfQF3e6WNy6om3IRYPn5bC/f/
	WnW0zGupjsLiYeH3ef7tFzgcWntP5EA=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=ACE0E3K0;
	spf=pass (imf25.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3C0A51477;
	Tue, 15 Dec 2026 00:25:40 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4306B3F86F;
	Tue, 15 Dec 2026 00:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797323142; bh=LfCvm4RtiBIu5of8GJ8kd5Z35pwat/JSKRxKhQQZb50=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ACE0E3K0c+vTxAILW/dMQ0D4PwHmhj47tQIdzlR21wOtR1dmleLeh8onmfxg/atPt
	 KbQM5V4YOJ1IEzO4WGIi2bSC9qHlWFLOmC/nNPH4fzM2a/pCQJfozfKeYauelQLIiO
	 7LB5r0n53tUOjhNXkCvBYdYKUeBULRCQLTXOdj2g=
Message-ID: <6a2b28a1-3632-4b4e-a4c2-2ca180e00961@arm.com>
Date: Tue, 15 Dec 2026 08:25:37 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>,
 Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
 <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
 <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EFC35A000F
X-Rspam-User:
X-Stat-Signature: pknac7d9dmcra3yphtpsfg9xhef8z8o6
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797323143-622315
X-HE-Meta: U2FsdGVkX19LE7AkLhIuYQz/YJOMXvrvqh/x31MqCcc6gH1x+jXuBKeiWXe1cBoqbtcOIiG/K8uYm88fPbUgR44iFDMJx0wQD21/3ctTJgMpyso0soTinflz4Z9Lh181GsZoj2cOVQOFdqiNOCO5TtdJmlr0mKNm9r9WZp9EaTTA9fldLkVHdLKux31mWaCVtWKvmmWS+xkeerepXJIlmuSjRSdmyVXUDzcGmtlxiagDV88yMl68hNSkPKKw80w84Kib9XN7AXF4wcGxzxc4OR2PbF5XilhKoJn88w6vNHk4J/6ZJ0SBOPqq+7oq4igq33lntgq9J5SBcRkvwMGEF9Vby2qj+QBxIMmb1AD0cPiSl90QBMF1b5eiKkQRre7ncoNeHFNQO0HtrgUKF0DZBY0C7ioacgv9LtZ9PJxgCl/zcTfnAC22Rn03M/Hvnh7N8AmNZy5Cglg7jVRJOJLB+OWBbFmNTxYY8TRKjNCm7bExFOF61hE7K+oKT5ap1p6TB/2WRJnm/z85AvhNd7AmVnL2iPxFS3e9ns8SuBh3bgLbBJwZFHmjT7FJvX2U5eTucZcU8G4Ux3eqFzryejUEKT/GMvEb+BUsK5TWcAs75KicxPs55smfpFmBvZSyM7cgjwASB/ubYbpazcYusr0pc9liCAzanfjaQiEACgKFykMtUvQnU2YWVWl2QKsZ9AXan3GTOwFuC8QxUv0zq0ZkqIrXHip55aEodQPQPEEU06a5X0lsRdZNuVKAomMmefqzTEL/l/IDnk6I/yEYGQiAxgAQJyiucGeGj9fSU6MDmp6Bnw7u/Rj3scPiIWMg9InplVGnZ7JOIODnqvndMKR2fZQPByMIB1QDO7kcPyxGOQ9Btd3fDw61R0WE7S3BeTDHMgg95BDS0/yiBvzO/1GCGJwnn93mljZrxzD3qwjzER47vX9dPQWo11dpBvl8x1RZmRfL5T4+AvCxw6OgZos
 J3VFAQxm
 ZAE5178BxeHqDyblo7hsRMNQV+h9tRSXCSYsGwS3wvSlAzD3Exc9RjEN3pLaCODbMPgTbLiDk+8b3JgGY7DbwfZTYtY7sCoWPM0rxR+Iu0yXpqKnXr8kmxlIshFGh1gPHABEcnu61beNrai8/7T7pTzS4uz6quHImNpeXSUQk9G/eeekoD/TyzgCnEX08I1pFNC06HjBndaSrj0BsLr+nLhdbHukmuU1ZbZLH/8Ha7UJCXH78LJOEZIR2631raYsvYfeDuuAS5a+/zm8/N2taXXcT4xZd9V7jFqTKAnfficTm9u/Q2xkMOtneaYtQu1nU/w/Miu323KNznbiCZoKvtQTF49/SB6XS8xJOEI7+YFh7Vujbkjif674tpYBWJMmU83CzjxT3Kptjk5rdAaAsvm4EVUBVLcn3QjCQrCxB7oefJiJeOdKxiVA/ioRRObN0q0iDeYigH7wUV3HrVFkC5GRWIlJrwKfgu8KawC4IVQ85r1glpSmqYaZ1xw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 19:51, David Hildenbrand (Arm) wrote:
> On 12/14/26 18:25, Ryan Roberts wrote:
>> On 14/12/2026 16:50, David Hildenbrand (Arm) wrote:
>>> On 12/14/26 17:41, Ryan Roberts wrote:
>>>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
>>>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
>>>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
>>>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
>>>> zero page. Neither operation needs the old shmem folio's lock, so either
>>>> can complete before reclaim flushes the old translation.
>>>>
>>>> On x86 and arm64, a thread can therefore read the old shmem data even
>>>> after the ioctl has returned and another thread sees the new contents.
>>>> On arm64, installing the replacement PTE before the old translation has
>>>> been invalidated can also violate break-before-make requirements.
>>>>
>>>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
>>>> =======================  =======================  ======================
>>>>                                                   Cache VA -> A (RO).
>>>> Clear the PTE for A.
>>>> Batch the TLB flush.
>>>> Drop the PTL.
>>>>                          UFFDIO_COPY takes PTL.
>>>>                          Find the PTE empty.
>>>>                          Install VA -> B.
>>>>                          Drop PTL and return.
>>>>                                                   Load VA through the
>>>>                                                   cached mapping to A.
>>>
>>> I think I argued somewhere already why we don't really care about it, and why i
>>> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
>>> that's not how UFFD is used. UFFD users either zap or never fault in in the
>>> first place.
>>>
>>> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
>>>
>>> So I don't think we have to worry about this in the context of this series.
>>
>> Hmm, I think you're saying that if user space does dumb stuff with the API, and
>> end up losing coherence, when we don't care? Dev has a reproducer that shows the
>> user definitely can do this.
>>
>> I guess on x86 the user is only hurting themself, but on arm64, this also
> 
> Ah, yes, that's what I meant. "nobody cares" but in fact "arm64 cares for
> different reasons" :)
> 
>> violates BBM requirement, so left unfixed, a rogue user could theoretically
>> force amalgamation in the TLB, which would be a security escape.
>>
>> I can look into fixing it only for arm64 if that's preferred?
> 
> I guess we can fix this here for all. I was just confused for a second why we
> should care ...
> 
> Would it really hurt if we just unconditionally flush_tlb_batched_pending() and
> get rid of mfill_sync_tlb?

I have no idea; I was trying to minimise the chances of actually flushing.

I'm using mfill_sync_tlb() in a later patch as a convenient place to put the
sync_tlb_flush_for_bbm() call. But I guess we are going to try to figure out a
cleaner way to do that.

If we don't care about performance here (or are convinced this won't hurt it),
I'm happy to change this to unconditional flush_tlb_batched_pending().

Thanks,
Ryan


