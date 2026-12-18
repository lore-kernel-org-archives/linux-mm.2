Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 517A5606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FzaHfZ3Q
Received: by kanga.kvack.org (Postfix)
	id 406E26B077C; Thu, 17 Dec 2026 21:45:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B7CF6B077D; Thu, 17 Dec 2026 21:45:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CE556B077E; Thu, 17 Dec 2026 21:45:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0A66E6B077C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:45:19 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 764721C338A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:45:18 +0000 (UTC)
X-FDA: 85555562316.08.98A8261
Received: from mta0.migadu.com (out-156.mta0.migadu.com [91.218.175.156])
	by imf05.hostedemail.com (Postfix) with ESMTP id CDA2210000D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:45:13 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FzaHfZ3Q;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.156 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797561916;
	b=RxPU5n/nCuCt8m0lz2kzP02TXBM/WpGA2/iMO2F0gbXN6O5HQVmDs/ZSdMwX07yArc5/32
	7ce70rR/y8IU/SE3Mifw3h7h6b766J0iFcUBPD5tzF3+Dr8pdCZgpOZm8WvS3MMvZCU30r
	L3vZycGoSIyvQueVIelBc3Xv/PYM4vg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797561916;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jsBJmX6uqYbEev6hznuPHq+v1ix9cc5FgVbR9+C5Jv0=;
	b=1A31tdw2Bbors/LSQfdyRDMXzcMOlJcE1bZBBbUYYLaPwIIrUrUM53Enh73YUnxUgNB6k0
	HNqZInjbRapOiibZHu22Hto08FCVh/7tsTRi72GDccGsVrh9S0YrxXCKAE7rQGU4VgCRNb
	XegE2aEMIs7+Bsq/TMyDR5i/v6MfAs8=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FzaHfZ3Q;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.156 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=F7r+vhq8LcJhCgoa0BrFd2TAcW3DcuVI2y0TaS6iLps=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797561912; v=1; x=1798166712;
 b=FzaHfZ3QUoHfq1MWGIa0ZlC+nL3NqCgmzUnjVdXQSFFsnrM41GdZp2eWvlRpYpZN6JxIT+OO
 Uz6bjGcS9X7UbcbtuwPc3O+yoNEDRldbn76JXFSpESbCQE+po78x+Obs4Lnjn2/Bl4msM8KYlb4
 pye9ykB1+BBZrdM6Zs59+k3U=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3e983e25ffaec4e4;
	Fri, 18 Dec 2026 02:45:11 +0000
X-Mizu-Trace-ID: 3e983e25ffaec4e4
X-Migadu-Flow: FLOW_OUT
Message-ID: <0ea97210-2f65-4fe4-a0a2-294a01858db5@linux.dev>
Date: Fri, 18 Dec 2026 10:45:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling
 is supported
From: Hao Ge <hao.ge@linux.dev>
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, dennis@kernel.org, abhishekbapat@google.com,
 souravpanda@google.com, tatashin@google.com, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, akpm@linux-foundation.org
References: <20261217164853.3671152-1-surenb@google.com>
 <20261217164853.3671152-3-surenb@google.com>
 <a28f1c25-9b69-4024-bd95-b10ee1a98d0f@linux.dev>
Content-Language: en-US
In-Reply-To: <a28f1c25-9b69-4024-bd95-b10ee1a98d0f@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CDA2210000D
X-Stat-Signature: m7dxzziewujgn18w5i3d69ac5p48hta7
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797561913-221309
X-HE-Meta: U2FsdGVkX1+BQ/Kqx+PhsJPsdlfth0oV3pvB/ZwjQnTxa/oi5nD9EYOBkgYns/CA/GCQCHCPjI5NV9ztYfq2Eez95hVkF6ArdlZvZhZ1z/uyYguiF93mjwgye7hFfncW7qfOSk/6I/7emam7DQTfaZ0UFMR+vAJAgRJUL5vbbMGkAkXaKFSao7Yek5SsZOGA5lr9VXHO8BpHg68IX8lnEeDxNZvIR/fZ8cFEieXXTnNojGE2SAQkaGs0BCgWOgnQ5TY4VaFtWjvl5/2T2ehA7Z6kAFpDxBq9/7mow9bCbma5tXz1ACyxBmp41QWgWkwtGXrxhPj0wWl9s/KrHh+0Y+2PR3Ojdiw40tLKQl9Oj7hKBEEEit2AanlEwR7rY4J0sMRgnbmoY4M3fhuavVr23gTk7Hmw/pKJc8alvufu8si5FlnJBTgkdW3H0gL3Uea2Bdz/9k+Fz5qxkCjVLV7Co2tPapv9b4w6UDupVo9iAf7EwbPE1T3yW9jonG9B6Rp3fMgErKbZlaRJKf2PuZTsf+iHSn9llhYm86uAA3bxjxmMNmY0C3WvxzfCa0n73ZB6fEU0R4zwjJyu7yPQZrlzNKpt1Baw/jn3sKzhhrT7cVWrNg6jtPLOErKIOdYHTC9BlRpSgJlZ/nnheAkgWVkscX2F62Vb1MMQvKQWECwMPQJbuBeU+lI2dLeD5yt+jsCaHUlqBHhfVRaqiXoPyh/rpPYJ9LfcNNAgdjul6VlJURf6n3QHbD4mxL5yyiAdIPwJpkBH2h9nIQdGGa3c0xVuO3ekt8sUBJLVW1e/1WdnGCSdhkjkKR+b+C4YOaPKO3yyBM+COZkXiVYwVkmMvWnXjx80QETzVUBGHNaSwa9R0wvL/5QFWi9j83EIAgbjYUXkpMZ0tPQx1W0l2PVA+doB+vgcN1I0DdD8OYExBrg6e4d3lT8cir9+Zghk7DpNa66BLzGpNJOIiSzK/YE0P0L
 Sv3/Kae3
 u+RxzGOVlbnvoPsTY6BbH60tfqT6AXVBQzBWbjCoM34Qz1/oHtRSgPwFVhjs9O8mneqiyelLZ3n4H7IN5HmqKqViUpuOEiU8u0EPUyGBoWJ3VuFN3wyGuXbqmswVU038YodQbMQ3O0At34a1GkGMhAOlaPjWvJKxEVczvhVdyyJEN1gNm6pIhPmqrLUxF05IMJxmG8oIIXmPGqeWaozLFZOOJ1y8DWDW5GMZ70L0jxEPVN/trEbljcg6QSNhW4WO8b86fGvEOUzrx7kZfifdSf4R8YW8CawSq5X/h1qBzu0uXpSIXTu02axFq8Ox7O/Awwzw/V2jQ5QjWOZkN16ErmEp/qz7IHASwyspjl0j7HuHyaaP7kkbTCLYrgeuoI5468k929pJI5AaKquP3PDRVlEOkz/5ZNvWBmhRPO7ayBHPYf/zlntkStxultPuR1kEZetphJG74VqWec9OzqyIHvpEEn4c6GSCuuHtyFBYlFnwlyz7EMfb92E8fjYvVgB8RoPp+8H6cetEYukJ5A0ZLmslfNqpL7bKZl4FR388Y59NvNutcPjY8v6ghtgglbPGGlRrqdhmX94YGP5+Yx5rLlUgPSw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/18 10:31, Hao Ge wrote:
> Hi Suren
> 
> On 2026/12/18 00:48, Suren Baghdasaryan wrote:
>> need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
>> enabled, so every percpu chunk gets an obj_exts vector even when memory
>> allocation profiling cannot be used at runtime. This includes:
>> - when it was disabled with sysctl.vm.mem_profiling=never;
>> - when it is not enabled by default and was not requested on the kernel
>>   command line;
>> - when it was shut down due to an initialization failure.

FWIW, I forgot to mention this earlier.

The list above misses that profiling can also be shut down at
runtime by a failed module load (reserve_module_tags() calls
shutdown_mem_profiling()).


>>
>> If kmem accounting is disabled as well, this vector is never used and
>> its memory is wasted.
>>
>> Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
>> instead of the compile-time check. The early parameter is parsed before
>> the first chunk is allocated with pcpu_alloc_chunk(), and support can't
>> be turned back on after boot, so profiling can never get enabled for a
>> chunk that was allocated without obj_exts. If support is shut down later,
>> chunks allocated afterwards have no obj_exts, which percpu allocation
>> and free hooks already handle by checking chunk->obj_exts.
>>
>> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>> ---
>>  mm/percpu.c | 3 ++-
>>  1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/mm/percpu.c b/mm/percpu.c
>> index 3a42265a79bf..60439d34040a 100644
>> --- a/mm/percpu.c
>> +++ b/mm/percpu.c
>> @@ -68,6 +68,7 @@
>>  
>>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>>  
>> +#include <linux/alloc_tag.h>
>>  #include <linux/bitmap.h>
>>  #include <linux/cpumask.h>
>>  #include <linux/memblock.h>
>> @@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
>>  #ifdef NEED_PCPUOBJ_EXT
>>  static inline bool need_pcpuobj_ext(void)
>>  {
>> -	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
>> +	if (!mem_alloc_profiling_permanently_disabled())
>>  		return true;
>>  	if (!mem_cgroup_kmem_disabled())
>>  		return true;
> 
> Maybe we can push this a bit further. That way when profiling is shut down,
> we don't allocate the codetag_ref memory at all.
> 
> That said, this is a separate topic.
> 
> For this patch:
> Reviewed-by: Hao Ge <hao.ge@linux.dev>
> 
> Thanks
> Best Regards
> Hao
> 

