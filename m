Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9D91606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8WBeESB
Received: by kanga.kvack.org (Postfix)
	id 0BC986B063D; Wed,  2 Dec 2026 04:36:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06D1B6B063E; Wed,  2 Dec 2026 04:36:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E76BE6B0641; Wed,  2 Dec 2026 04:36:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C2D5E6B063D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:36:13 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D856D1A021D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:36:11 +0000 (UTC)
X-FDA: 85498536942.15.0B1264E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 20D631A000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:36:09 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g8WBeESB;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796204170;
	b=pZ3ZxxWmqRg/oS3ZjKlgM2VGNvV4kOp5MBhDX6O2dpSJuBMXjpmJ0v1cfu/u5NhHQGtEsK
	MAgy88chTTjiZ8FlkeADKYL7owyY1/SrNsGlq5O15I2n0CPz75oOh7g2t0HAHyW9sCDMoK
	wBwGmNM1UmcNwzhLfqADsvc4Yg2kCZI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796204170;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uUfd5p1uASl4SmY4ygrlgNkvAU5ChEmQF4Dc3NN9jsc=;
	b=DKiVCR/5qxsFymkx5gZe+UyJqm+qHHo42BlXAXViJE18xrakXAERxyuDtVu1D/muebQi+X
	X4EVXlQNjY9c8xxdf3ntabNpeppOOhnnS3VxjKTZxvW1FUq3CifkE7BRWZlcuo5dzD7owu
	uDDmhT0Mg1DMpI3gLFKW7Hd03LQZ3zI=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g8WBeESB;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C299E626D7;
	Wed,  2 Dec 2026 09:36:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65BD61F00897;
	Wed,  2 Dec 2026 09:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204168;
	bh=uUfd5p1uASl4SmY4ygrlgNkvAU5ChEmQF4Dc3NN9jsc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=g8WBeESBkv8+1cTUMjRTA4BYRAfWiomI+6Yxptd6DikOiE8/gor1nUfjt/daRkUBQ
	 GpWpMAHk9SatOmsYeHrkorquzzUlQInf1VOJm70oF+1R7Q1/1QzkWvhWUlMBdGRhjj
	 65jRcXJ11gfo4PYsH3xFflZZVeY9VTG90LYdPE8CC1cthYMEAC4UqO2uWDcndxFlYC
	 lj0Z8c6dXbtdlDSRbGX39G++OqyUIBrmbhlo3zsDLyiYFTGlF/WvBzsELsdUIesO/5
	 Fga57aO4jWL4LTDIseUEl89/oMBt3NOt5HTorbBK7Eqljm94NTLQYZyi9iV2/9kbaB
	 mr9TuZONhqujw==
Message-ID: <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org>
Date: Wed, 2 Dec 2026 10:36:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: Wen Jiang <jiangwenxiaomi@gmail.com>
Cc: akpm@linux-foundation.org, catalin.marinas@arm.com, will@kernel.org,
 urezki@gmail.com, linux-mm@kvack.org, baohua@kernel.org, dev.jain@arm.com,
 ryan.roberts@arm.com, anshuman.khandual@arm.com, rppt@kernel.org,
 leo.yan@arm.com, xueyuan.chen21@gmail.com, chleroy@kernel.org,
 maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 ajd@linux.ibm.com, jiangwen6@xiaomi.com,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com>
 <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
 <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 20D631A000B
X-Stat-Signature: a8b3csn7muc5b9aksqic5jgno6uqg74a
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796204169-134267
X-HE-Meta: U2FsdGVkX18Jt24K6OaZ12Ti3Rgc6kggltDVHNRldTRPtDQ3FYikPjbgn42+GKGGUeA0KR2xfnMVS0jbnn4fQdy/tS0x4A4xm/V3EFEhsY6a+imODLrurhjmq595j52wwZTOkQ60c/oko/yNlQ04oPyd9uqiWjVmHdSCQ4Q2qaguyyPAd7svUiFBh5/0v9B4xyXkpPgLLad0+ClICulMIny+WTlCZ2OvFcaUMqszNtHbcsMdxgWKDOFRVY16ta4p+At7gGt+7NZsEWZcgH22rj5eyzINrdbcdXz/mNtZmDJ2FiZ+dAzHLnnFx9LwwQbCf7nFkhvftbQr+N/MqQPt8OSrrcHU1ITdAM02M3DKxcniagFhQRyyO4BLy6lPpuUlWI2z//lOGa/ZoDQh9O+3NoSM+lhjLIPwtBAJgKeAhY1bnrDO7bfrung4E8KGsoVHbS8PWPXT+r40+f53Y7phMiOIR8cVUmHVavCWesdOImUdvAwQJCE+ibGSZDhgzlgdbcOpiDlIGrxXoYVcvQgtg6Lj2AVrDfneGmAVQJc38J/4x1FEWVjSPFLleMHtE9fY9YUyerALKwba/Ar7nEfixewHXipzSrvSbcHYt9Ps1RsNpJTsQpznGv2KgBM1bMppJ9mdbwZKqyvjsLTq2O67EpCqPXMLQvTPltFivRec0oz+N+DjW2RDx7YrgvVOIpFvjnlZeMbUisKrLOLiLAjVhvdJ4qrtXa86yl0/VTYYcMtEBnxYETF3eC7RSUvUqQj5wsbfbqEYHPl3c3uNB3gLrvKBbNmlXiCt54RUndlLfPxRdU31a3oghaELcw4JZSReWDdw7M6BOnMmXw/1n4Wow2e4J4y1ufrUUeYO3EG8ZlFJxRfNkafBsrLVXuDiiMrEEr2hJMIPjSk6D4cjrhjaMV90RSMo7xntY93J6tu58jkT63/8VsC4lBgwugVsSykecfuFu9O9dhr5KYgv/ri
 kC88am1p
 qoFdmawwRKb5ms1LNsVjtmtDqYAqDS3JfiTcKjoSNYYnY3W2YLIWyIzCwPBFeZegBEL8ZMdxnzBp5JVziRvlApw3K2jd6tXs9ViGlL5cVB/NnHuvm4NDBt2ogEh3AquTuYU6svm86ICs9IkxfcYD9qPd3ZXvxE5Z8rpk23IL0Ks+k3Phm37xw1JS9srtZwx42VYFO8869BVmd3j/ntDOTHFp0w2wq0fk37THQbGqWEBxJbs7DH+LNwWNxp+qggRKIX0be5HHrPJY1ytnnzgNVfpdjbfoc1vg7mt4lnvsOoPLVMq1dUwzRBZXZg1giqtE3nGXXl5YGQjJFVKCntefbZ4CXTAYYpiB1VnE9Onizm667SLrCgN2WfTo0J++TXCvwow2C9vW9QmVnB2eYnAjbxZo+J1BGVesYm8+J45fHF5Oel4d8SyqLVQkKEM0M6jGiQ6AuJtqE51fBUbX1Ez7/q/sRpeTbRmMGXzJBNXiH+9WUwO9ucthtz2dRcP1AtmM05Zfi0o9S1rZbl3LPz+t6ob2YH2FjQs+qjQlG3xbikscLcG5p6s5tuDHq/kzu2szxPVWtpkSpmjTPmB4dVePOPBhIjNijR8/90YVwOes0W/ZW5nD9gLkwv/vjcQqYwqC6UurDyv+yr2trBvKDloWFjjNNat0IJ/pzB3Nza2/1cecpfO+8o8ZhdfSLd9ielZKT6Uxp2hQmi27ByZQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 10:32, Wen Jiang wrote:
> On Wed, 2 Dec 2026 at 17:13, David Hildenbrand (Arm) <david@kernel.org> wrote:
>>
>> On 11/7/26 14:49, Wen Jiang wrote:
>>> From: "Barry Song (Xiaomi)" <baohua@kernel.org>
>>>
>>> In many cases, the pages passed to vmap() may include high-order
>>> pages. For example, the systemheap often allocates pages in descending
>>> order: order 8, then 4, then 0. Currently, vmap() iterates over every
>>> page individually—even pages inside a high-order block are handled
>>> one by one.
>>>
>>> This patch detects physically contiguous pages (regardless of whether
>>> they are compound or non-compound) by scanning with
>>> num_pages_contiguous(), and maps them as a single contiguous block
>>> whenever possible. The mapping order is determined by taking the
>>> minimum of the contiguous page count and the pfn alignment, allowing
>>> graceful degradation when pfn alignment is less than the contiguous
>>> range.
>>>
>>> Pages with the same page_shift are coalesced and mapped via
>>> vmap_pages_range_noflush_walk() to avoid page table rewalk.
>>>
>>> As users typically allocate memory in descending orders (e.g.
>>> 8 → 4 → 0), once an order-0 page is encountered, we stop scanning
>>> for contiguous pages since subsequent pages are likely order-0 as well.
>>>
>>> With large mappings, vmap_try_huge_pmd() may free an empty PTE table
>>> left behind by an earlier vunmap() and install a PMD while vread_iter()
>>> walks the same range without the mmap lock. Set VM_UNINITIALIZED on the
>>> area until the mapping is complete, as __vmalloc_node_range_noprof()
>>> already does, so that vread_iter() skips it.
>>>
>>> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
>>> Co-developed-by: Dev Jain <dev.jain@arm.com>
>>> Signed-off-by: Dev Jain <dev.jain@arm.com>
>>> Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
>>> Tested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
>>> Tested-by: Leo Yan <leo.yan@arm.com>
>>> Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
>>> ---
>>
>> Apparently this thing here fixes an issue:
>>
>> When CONFIG_PROC_FS and CONFIG_NUMA are enabled, a race between vmap()
>> called with VM_MAP_PUT_PAGES and a concurrent /proc/vmallocinfo read can
>> cause a NULL pointer dereference in show_numa_info():
>> CPU 0                               CPU 1 (/proc/vmallocinfo)
>> -----                               -------------------------
>> vmap(..., VM_MAP_PUT_PAGES, ...)
>>   area = get_vm_area_caller(...)
>>     alloc_vmap_area()
>>       // publishes va->vm into
>>       // vn->busy.head without
>>       // VM_UNINITIALIZED
>>   vmap_pages_range_batched(...)
>>   area->pages = pages;
>>   area->nr_pages = count;
>>                                     show_busy_info()
>>                                       spin_lock(&vn->busy.lock);
>>                                       // v->flags lacks VM_UNINITIALIZED
>>                                       smp_rmb();
>>                                       show_numa_info(m, v, counters)
>>                                         for (i = 0; i < v->nr_pages; ...)
>>                                           v->pages[i] // NULL dereference
>> In vmap(), get_vm_area_caller() allocates a zero-initialized vm_struct
>> without setting VM_UNINITIALIZED in area->flags and links it into
>> vn->busy.head via alloc_vmap_area(). When VM_MAP_PUT_PAGES is set, vmap()
>> subsequently assigns area->pages and area->nr_pages without holding
>> vn->busy.lock, without using VM_UNINITIALIZED and
>> clear_vm_uninitialized_flag(), and without a write memory barrier ordering
>> the two stores. When show_busy_info() concurrently traverses vn->busy.head
>> under vn->busy.lock, it sees VM_UNINITIALIZED clear on v->flags and invokes
>> show_numa_info(). Because the stores to area->pages and area->nr_pages are
>> unserialized and unordered, compiler or CPU reordering allows
>> show_numa_info() to observe a non-zero v->nr_pages while v->pages is still
>> NULL, crashing the kernel when dereferencing v->pages[i].
>>
>> --
>> Cheers,
>>
>> David
> 
> Hi David,
> 
> Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on the
> area until the mapping is complete, so show_busy_info() skips it the
> same way vread_iter() does, and clear_vm_uninitialized_flag() orders
> the stores to area->pages and area->nr_pages before the flag is
> cleared. So this race is covered as well.

Is this patch already upstream or could we still add Fixes and decide on stable?

-- 
Cheers,

David

