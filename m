Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C650B606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 09:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=z/xAKvfC
Received: by kanga.kvack.org (Postfix)
	id E3D8B6B05B6; Mon, 14 Dec 2026 04:03:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA4986B05B7; Mon, 14 Dec 2026 04:03:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C67236B05B8; Mon, 14 Dec 2026 04:03:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 594876B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:03:22 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D6C1540291
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:03:21 +0000 (UTC)
X-FDA: 85541999802.27.FD9EC53
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	by imf11.hostedemail.com (Postfix) with ESMTP id 888B54000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:03:18 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="z/xAKvfC";
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf11.hostedemail.com: domain of tujinjiang@huawei.com designates 113.46.200.227 as permitted sender) smtp.mailfrom=tujinjiang@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797239000;
	b=iSLQ5jCUMAOMIALoKB0APaIuPY1bGxOuJQLygiX6zrjfdXekt6PMZ0v0aeJLByuX56O4Jm
	D9v0vNf+cppTxxrPVUD/M5ve7DgmsKTronFlkQpjbygedcNPXBqxx5E6ZDcR7VyHKrnKrK
	/3VT00ZqZxf6boLMT/e/YtoIclWbn8s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797239000;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1W71REuwiKw7UzZZL5qTt1gvCd99q7bT+V3t2Opuax0=;
	b=Q2HblqdxFFUlTQB3Sk6vKWAwcpYFydM2Mf5KhFWIeXWZa4xhZxVhKhupqxD7xm+Csmvbzf
	yyRYk5r7QtLPkNGkbO0yo/K81iiiIsWIg0hCOmJaIHT/vz4OhyaAq/nXEo4vV0rE+GRi8a
	zLDpOX+K7Coqm8CzX5ud+dFaBzUvNnE=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="z/xAKvfC";
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf11.hostedemail.com: domain of tujinjiang@huawei.com designates 113.46.200.227 as permitted sender) smtp.mailfrom=tujinjiang@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=1W71REuwiKw7UzZZL5qTt1gvCd99q7bT+V3t2Opuax0=;
	b=z/xAKvfC3dsbMYhGuGYRA38jMsJVt4E2HkKxRvk+x663G/5Ck/1KvaT4D5Y3DdJEorTENnG7g
	WjLxSfEsovCARBR9J5an8x4ABi19RVDO4i+ieEWeXMeivSD2p5PfeafCNi2k3eoEXtZPL2uYB6C
	sWmFiQEb3xyaTUWeAxMZ9Ho=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jnvLM6vgDznTwk;
	Mon, 14 Dec 2026 17:01:31 +0800 (CST)
Received: from kwepemr500001.china.huawei.com (unknown [7.202.194.229])
	by mail.maildlp.com (Postfix) with ESMTPS id D62DA4056C;
	Mon, 14 Dec 2026 17:03:12 +0800 (CST)
Received: from [10.174.177.174] (10.174.177.174) by
 kwepemr500001.china.huawei.com (7.202.194.229) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 17:03:11 +0800
Message-ID: <ca9e9cb5-1a85-4a08-9889-7d653aef335b@huawei.com>
Date: Mon, 14 Dec 2026 17:03:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: fix excessive TLB flush for spurious PMD faults
To: Anshuman Khandual <anshuman.khandual@arm.com>
CC: <ying.huang@linux.alibaba.com>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <mark.rutland@arm.com>, <david@kernel.org>,
	<liam@infradead.org>, <vbabka@kernel.org>, <rppt@kernel.org>,
	<mhocko@suse.com>, <akpm@linux-foundation.org>, <ryan.roberts@arm.com>,
	<andrew+kernel@donnellan.id.au>, <rmclure@linux.ibm.com>,
	<baolin.wang@linux.alibaba.com>, <kevin.brodsky@arm.com>, <tj@kernel.org>,
	<kas@kernel.org>, <linu.cherian@arm.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mm@kvack.org>,
	<wangkefeng.wang@huawei.com>, <sunnanyong@huawei.com>
References: <20261214064307.465223-1-tujinjiang@huawei.com>
 <mpbznkmqz5hmmpn53ihuh2v4zbxvlt7qcfz62u2op2uojsfz2p@h2ha3ezh4jni>
From: Jinjiang Tu <tujinjiang@huawei.com>
In-Reply-To: <mpbznkmqz5hmmpn53ihuh2v4zbxvlt7qcfz62u2op2uojsfz2p@h2ha3ezh4jni>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemr500001.china.huawei.com (7.202.194.229)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: y46fqp6dofafhqzpwkbmtocquiqet8e3
X-Rspamd-Queue-Id: 888B54000C
X-HE-Tag: 1797238998-272793
X-HE-Meta: U2FsdGVkX19d8I5ah+EbEG54VJRaaUtGMu08gmEMM3buaXa9p4r67HMDtqjX+6l4tZs9+CfI9lpehq1enFKHzWkqzAkH0IjAwaWHkN5KVCsSq3XNsuu75qgqWeBcN9e9Hr985MQRA+xSit/qFZB4NBOhObRtJMZbJtjfaeV30WwYvsqC/RVaflTkktGYs6vi2ll/2CmDIPXbPG3DuemreYygnfgw2LneYstpByUynvzCS4Kor5SQwgyPxV4Qae7dBloLLlShauq0diA2GUgo/tiApcGeXlDTqjp1ltTDsz1vLkD+Tp7vxON47m7tPk1g7hdsGhuuoaZQiI0BY+6WoxxvZfnKWSwfHTnzd3MqPNhD8sbokjxqh7bf2REjKdI6BeKWNTIyo1XQXcciLbh7eMxGu36Y7bVzgpR3j1lHE2kQaqqWf0sCx++U2EyFwpq+IS/PgOF8wIhVLI/noWMs+JSB04v1WFDFV9esVHH0xKYzvOqZ2c2eWytjcEvR9djllUm640DGZzNjpdDgPyLf9aaOnxTdgRPALMLzrR7I0YfBe3jnbwasGNH9IwbGEWI5M1iJGcq2OrXO9qTM3Cx+LLT32h+oI4COLARx7KI7P2fEJnNc4TI7CzIGuR9RBUs818+XGbsYsFp1PmbOXdoW4eIhClk5ZF0tkBKjNbd+UyV5xVDD26bEhoUjZo1VF+H7Qx9J7oF44vH0KN2+Yrs9Q47BluOzw23k8lzQoMXytZOgbHaoTWzA2Raxw5TQ9Oq+sAvQDjiK5KB43me+Y/QuQr6unzvFDjJmXK1oEMTg9XjqrXk8w5Be/MaCvFDOkKBWaQhIkW4KsAQ6QCIwypOLDP7nZY1ZsUXgsnHsSr/fLdOJkaSb+zYz63LTLFvnPF23PvKa6pNt9fmhSnMbWt57HKRF0g/iRZ7dssB2JHEQ5cC2IBHMaQt6q1Iu68C70m/VUR2BpxO72LNTd6TsDzV
 1CRxYsNq
 S04A479BZziMljS7ESQE4AyHw/JFSfTsb7OeBReYm/jSqcznOWUwM/rme+S8I1YDrFZk58TFrbnmb4o9AqxFP91yddjdv7uWcZ9qc4GUb9UVWX4ZcAnSd+UPW5lsDRwVK74px+WcCPwsx0XUr45LrxCZX7Zbjvzw4NW7HoqEHkUPOV/WKDrUhYOS+kVzV6SpVQl5GTPvf+Jcc4vFZukVzkOlgxf7d+qDRDrcXncm5ffBTJhMnWie6u/vO6GKBcvk8Gt7QvXajQxgOjyV39ueEjp9+29/NFlwo2N6GWTz6aQBluldl/5NYyq0AKq9Cvz7rLtS/LIlQh6ccrrsxsiWsiUdk/IMOtZ0DSjJzE5SA1Ia958vVSmaUf4w/kUyyecPYGK4gUfWV4LTe23Xi6WRxjNOOOAy7JaNaYdxzUjgOW8AX7ykjGZX3eoWqFe2YowEC7BKME8BbQQxT9N7OBjs4R6+P82hTOPamCvlJ0ONPrToBwy6w4eQa5LEAwGUCufRDl3lzCAmJRMpSG1OgYIyeZ60XhB+HTbI0CTOeF8nqSBJVEOZ4zH9ypuECxZu/NXZpLiceBKlQave7atZS0o5u+SX3w4qgnuJg29vdc8VleTAdd4sXGgLMroEHgqHFl/K/oz3m
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 2026/12/14 16:28, Anshuman Khandual 写道:
> On Mon, Dec 14, 2026 at 02:43:07PM +0800, Jinjiang Tu wrote:
>> On arm64, flush_tlb_fix_spurious_fault_pmd() is meant to flush the TLB for
>> the PMD containing vmf->address, but it may actually flush the TLB of the
>> nearby PMD as well.
>>
>> vmf->address is guaranteed to be PAGE-aligned, but not necessarily
>> PMD-aligned. flush_tlb_fix_spurious_fault_pmd() flushes
>> [address, address + PMD_SIZE) with PMD_SIZE stride. __flush_tlb_range()
>> rounds the start down and rounds the end up to the stride, so the flush
>> covers two PMDs whenever the address is not PMD-aligned.
>>
>> Pass vmf->address & PMD_MASK to flush_tlb_fix_spurious_fault_pmd() instead,
>> so the flush covers only the PMD that contains the faulting address.
>>
>> Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
>> Signed-off-by: Jinjiang Tu <tujinjiang@huawei.com>
>> ---
>>   arch/arm64/include/asm/pgtable.h | 2 +-
>>   mm/memory.c                      | 2 +-
>>   2 files changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
>> index a474c9fb485a..5e2abdb2f370 100644
>> --- a/arch/arm64/include/asm/pgtable.h
>> +++ b/arch/arm64/include/asm/pgtable.h
>> @@ -104,7 +104,7 @@ static inline void arch_leave_lazy_mmu_mode(void)
>>   	__flush_tlb_page(vma, address, TLBF_NOBROADCAST | TLBF_NONOTIFY)
>>   
>>   #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp)			\
>> -	__flush_tlb_range(vma, address, address + PMD_SIZE, PMD_SIZE, 2,	\
>> +	__flush_tlb_range(vma, address, (address) + PMD_SIZE, PMD_SIZE, 2,	\
> What is achieved with this change if the caller has already ensured
> to pass down a PMD aligned address ?

     start = round_down(start, stride);
     end = round_up(end, stride);

[start, end) will be exactly the PMD that contains the faulting address, thus
only flushing the PMD.

>
>>   			  TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)
>>   
>>   #ifdef CONFIG_ARM64_PA_BITS_52
>> diff --git a/mm/memory.c b/mm/memory.c
>> index 7d09749c2676..981265266eaa 100644
>> --- a/mm/memory.c
>> +++ b/mm/memory.c
>> @@ -6625,7 +6625,7 @@ static void fix_spurious_fault(struct vm_fault *vmf,
>>   			flush_tlb_fix_spurious_fault(vmf->vma, vmf->address,
>>   						     vmf->pte);
>>   		else
>> -			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address,
>> +			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address & PMD_MASK,
>>   							 vmf->pmd);
>>   	}
>>   }
>> -- 
>> 2.43.0
>>
>>

