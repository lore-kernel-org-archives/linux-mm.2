Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16A60606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CO5g9Kvq
Received: by kanga.kvack.org (Postfix)
	id 32E356B06B9; Wed,  9 Dec 2026 23:00:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2DE846B06BB; Wed,  9 Dec 2026 23:00:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CE086B06BC; Wed,  9 Dec 2026 23:00:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E70C86B06B9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:00:12 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 831978061E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:00:12 +0000 (UTC)
X-FDA: 85526720664.29.E478F58
Received: from mta0.migadu.com (out-242.mta0.migadu.com [91.218.175.242])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2FAC120008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:00:09 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CO5g9Kvq;
	spf=pass (imf13.hostedemail.com: domain of luiz.capitulino@linux.dev designates 91.218.175.242 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796875210;
	b=hZWmrIiEgGu5pwrwwzthMsa3NKlnjrX6GuVABdeSm+JgDHHSYgHyelo2ir8Eb4RYEYIEE0
	yPaSv00IVuYFM59DKR6Jfsc7kI2FG2vcR5VK18/AHmVrtlNfqPTUWpwLkHCi7YE1lI5cHe
	3jJPtIpc6l5SF1o9gR10mqt4uTGMku0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796875210;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KSvmJ8q/sftrdXXbOJhr3hQvvy18w9a2vX2lIJHk1Xo=;
	b=wPRfflLdSRRZ3Q0BDv6w6FuexfuPGftBuUvKEG6U0Frimd2wZoiA4gmuQkD7z4hrRSOjXx
	xdjgonlGq7OL5rT+8+dkC4vfTWpYwYkokjItJyXXvl/aW2yURdBvwBtfZLYQoS4AthTQib
	62SnzDgaODu5W0XCArR0WtLqXofoG78=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CO5g9Kvq;
	spf=pass (imf13.hostedemail.com: domain of luiz.capitulino@linux.dev designates 91.218.175.242 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=6edamfl5pefVPjSihSyv77FVo0AVzLcRFmecQF8ebUg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796875208; v=1; x=1797480008;
 b=CO5g9Kvq/3r3CFzIFvW2yMNP6fL0lgbI9lm5tT9jBRrgvw0m0T3G7LN+GfCYF7jVyUDIg3Z8
 zaWFx89O0c2xXe2Qdd07N1QDLywRX0Vt6keEfUkOsIRjza3V6beTXTRYQEf92Ol7nQaCho16luu
 wwGF+xyO94nAawn8M8lzBXcQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id efdadb4e38e348e5;
	Thu, 10 Dec 2026 04:00:06 +0000
X-Mizu-Trace-ID: efdadb4e38e348e5
X-Migadu-Flow: FLOW_OUT
Message-ID: <deef034e-c3d7-4e61-8c06-61f1d0dae6a4@linux.dev>
Date: Wed, 9 Dec 2026 23:00:01 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] mm/hugetlb_vmemmap: page table replacement hooks /
 re-enable HVO on s390
To: Muchun Song <muchun.song@linux.dev>
Cc: Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador
 <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <0dcbc890-80d7-4bc0-9755-97edb0b5d0f4@linux.dev>
 <0A19EE45-36B9-49B4-9040-70049C7286C5@linux.dev>
Content-Language: en-US
From: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
In-Reply-To: <0A19EE45-36B9-49B4-9040-70049C7286C5@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: uh8ccdyuyntkgh46ej4tpyuin31u3jb5
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2FAC120008
X-Rspamd-Server: rspam01
X-HE-Tag: 1796875209-212051
X-HE-Meta: U2FsdGVkX1+BUx/o9MAIWnTluormnFuY8iLOKdNoQvOTrBLwtbs68KBvHnPiYXMtl+dgBM8ikOXt4iMIN2p1K3N669M+xPttNLa1rg7tu7uh3SQu+Udla56OwJHpZN7fFT8i2OSyKk6a8+kmRvMDbAAAg1LTF7wQ90US7+ktMYad/dk+PQ5u5GS8Bb1uDskSmyz4k3VGjxDEouG6B9JV+ICZoTIc2/AxUDfhF9ynsiBqE9/NP9l/vpBvP4BzN12GX64QBAR82xKXHlHay4donKleH8xfrXVPmfi6WC2lBkJpF6ZHL5RtZud4vkLAgw2o/65qy1qhSgh0I14GBuFyQe6HJmFaipmx9Zg3+BtHbcUWmNDSrt4RvYJCM+e72AbjxJvUmQrN74PONoapX3gcIwBiQIkwdhA2nTVQAKsK9g1NwhxA1Ny6ATWDCj0Qpeh9scpeN3wdo0cl3In+PiU43QWbkc96IIXOZgsha5qPaphHU/O8Zcfy0Jmpda6rycEG3P0DYASv1h2EiXIKpyVdlf7bSCtp+PinHy4HHQ+2cyq32XklLg/Hu55Sh2OVFwMhZPw/J0vfFlMEPYXNzVgbWEWzZHlN6qLGIhh8N6yLQUqdx+3n+KlrO3LLKrn5reRH4Fa4ObTHu7BkIa3Pdsy714Rr6NAg3NkHJ+uYzxB2OSrCdx1s/fsjCoQg4Ira+dPuPQUbkJO004QwHdRkhyynLCS4YEaNhaigD7WdgNCGFvKIGzWeB4xa3WFDY4LN9hj4TNWZkw1GqUa8uD5KzJM/XB7z0rsUEuoDI3vmAclRnVHqFPYPKdztMpXu6qZuLu0V+EWgNIImTsLxqcfyAdFPMNk0FTSCYZFnV5yR9cFxX0ASmdTRtq+p+VGPmwQRkvAd3YhBj4PjaRDyf0HLGDW29nbhEl2hUWmgr6ePJYL2+brEqyTQAQsH777KNc9h2YzZt4eYJiuH7loPCMbcTcT
 61B6nc57
 PtZF8Eh2SRmdv76aOxGkXNqCLSzMgI8DI0PD4uFwgJ1bKJ3FBJqhQLd1eW9qpkc9UMwYrRDlgGGl0gOWrbt6xl4FUyyHmEcUhXuIwL8JdpUKtlcT54cRZo1+Q7AZnq5mqpcqApJnF3CZBO69U49J3K2XK1oqqwn+CPRY9IveGslX18vlTjnp1MUC4G6KtfgbKxJiMpsssUhF3LKr9vZRl88vhH5S3sxEgI+49D4DpCFo6sq4rPa1ZILQ4+u7exuk4ojAdt/aT7rZEWReoBMnGu3PQ75rKABxpLmzmRDs1a4pXNs7u//njl8CBt6//0clguI20yxOpC4UgpNRFtWWcuPnfNq5nqZd1Vkk5E97CLSiBE0buweINDHHM81bYz3UjCUJsGN0QV/zaU6o9/LjiRwlQbW5wnoCKKCK8Yju2JZ/IStZN25OT/6uHm89/YmaLt3g9Kl1cwjkfKDhRwpc3pXpgXoUYGk8RF64R1/gFvRS1VPzyfOqJ5ivlbz9aG57JYa0YzRrDFyqKi9Db8l2nccFJ3Df3MU7F34/a
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 9:27 PM, Muchun Song wrote:
> 
> 
>> On Dec 10, 2026, at 09:54, Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev> wrote:
>>
>>
>>
>> On 12/8/26 8:32 AM, Heiko Carstens wrote:
>>> Commit 64e2f60f355e ("s390: Disable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP")
>>> disabled HugeTLB Vmemmap Optimization (HVO) on s390 because the generic
>>> HVO code performs live valid-to-valid kernel page table entry replacements
>>> using plain stores via pmd_populate_kernel() and set_pte_at().
>>> On s390, modifying a live valid translation entry directly into another
>>> valid entry via plain stores violates architecture rules and leads to
>>> stale TLB entries, translation errors, and crashes.
>>> This series introduces overridable architecture hooks for live page table
>>> replacements in the generic HVO code, reuses the existing set_memory()
>>> primitives for s390 kernel page table updates, and re-enables HVO.
>>> Side note: the second patch is identical (except for context diff) to
>>> [1], since it is also required for other page table updates in kernel
>>> address space.
>>
>> It seems you might need to do changes according to Muchun's review, but
>> I went ahead and did some testing given the work we did for
>> 64e2f60f355e.
>>
>> I tested the following on a small s390 KVM guest:
>>
>> - MM selftests with HVO disabled
>> - MM selftests with HVO enabled
>> - Ran hugetlb-mmap against a single 2 GiB and HVO enabled
>>
>> The original reproducer for 64e2f60f355e was running the hugetlb
>> selftests with HVO enabled in a similar guest so that's covered.
>>
>> All tests passed. I'm getting the WARNINGs below while running selftests but
>> this is also reproducible without your patches so:
>>
>> Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
> 
> I guess you only test HVO at runtime, right?

You're right.

> What if you configure
> 
> 	hugetlb_free_vmemmap=on hugepagesz=2G hugepages=1
> 
> in the cmdline? Did you test this scenario?

I hadn't test it. I see the Sashiko review now. So, I tried this now and
voila:

[    0.272986] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Not tainted 7.4.0-rc6.hvo+ #4 PREEMPT(full)
[    0.272989] Hardware name: IBM 3931 LA1 400 (KVM/Linux)
[    0.272991] Krnl PSW : 0704c00180000000 00000308a2fad132 (__hugetlb_vmemmap_optimize_folios+0xd2/0x200)
[    0.272997]            R:0 T:1 IO:1 EX:1 Key:0 M:1 W:0 P:0 AS:3 CC:0 PM:0 RI:0 EA:3
[    0.273000] Krnl GPRS: 0000000000000001 0000000000000000 0000000000000000 00000308a3f4e920
[    0.273002]            c010fff03e9be350 ffffffffffffff00 0000030800000040 0000000000000001
[    0.273004]            0000027e00000002 00000288a2a03c20 00000308a42f4b08 c010fff03e9be348
[    0.273005]            00000000802a9600 00000308a4022270 00000308a2fad114 00000288a2a03a78
[    0.273010] Krnl Code:
[    0.273014]            00000308a2fad120: e3b04ff8ff71 lay	%r11,-8(%r4)
[    0.273016]            00000308a2fad126: ec9400298064 cgrj	%r9,%r4,8,00000308a2fad178
[    0.273018]            00000308a2fad12c: ec78ffd2007c cgij	%r7,0,8,00000308a2fad0d0
[    0.273020]   PGM+PSW >00000308a2fad132: 9110b02f     tm	47(%r11),16
[    0.273022]            00000308a2fad136: a7e4ffcd     brc	14,00000308a2fad0d0
[    0.273024]            00000308a2fad13a: 5810a020     l	%r1,32(%r10)
[    0.273026]            00000308a2fad13e: e300b0000004 lg	%r0,0(%r11)
[    0.273028]            00000308a2fad144: eb56100000df sllk	%r5,%r6,0(%r1)
[    0.273029] Call Trace:
[    0.273030]  [<00000308a2fad132>] __hugetlb_vmemmap_optimize_folios+0xd2/0x200
[    0.273033] ([<00000308a2fad114>] __hugetlb_vmemmap_optimize_folios+0xb4/0x200)
[    0.273036]  [<00000308a404ceea>] prep_and_add_bootmem_folios+0x2a/0x190
[    0.273041]  [<00000308a404dc90>] gather_bootmem_prealloc_node+0x2a0/0x2c8
[    0.273044]  [<00000308a404dcea>] gather_bootmem_prealloc_parallel+0x32/0x50
[    0.273047]  [<00000308a4043da4>] padata_do_multithreaded+0xac/0x490
[    0.273050]  [<00000308a404e904>] hugetlb_bootmem_struct_page_init+0xa4/0xc8
[    0.273053]  [<00000308a40472ca>] page_alloc_init_late+0x22/0x328
[    0.273055]  [<00000308a4024cbc>] kernel_init_freeable+0x194/0x228
[    0.273059]  [<00000308a38208b4>] kernel_init+0x34/0x180
[    0.273063]  [<00000308a2b784f8>] __ret_from_fork+0x48/0x1c0
[    0.273068]  [<00000308a382dad2>] ret_from_fork+0xa/0x30
[    0.273070] Last Breaking-Event-Address:
[    0.273071]  [<00000308a2facc26>] vmemmap_remap_range+0x96/0x110
[    0.273075] Kernel panic - not syncing: Fatal exception: panic_on_oops

