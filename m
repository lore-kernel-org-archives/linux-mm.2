Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83D02606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r9+ABb67
Received: by kanga.kvack.org (Postfix)
	id 620D56B0823; Thu, 10 Dec 2026 08:01:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D28F6B0825; Thu, 10 Dec 2026 08:01:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50F796B0826; Thu, 10 Dec 2026 08:01:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 31B486B0823
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:01:32 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C2A661A06C6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:01:31 +0000 (UTC)
X-FDA: 85528084782.12.7FF3636
Received: from mta1.migadu.com (out-16.mta1.migadu.com [95.215.58.16])
	by imf04.hostedemail.com (Postfix) with ESMTP id 84A8C40011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:01:29 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=r9+ABb67;
	spf=pass (imf04.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.16 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796907690;
	b=jUu6jrbFoxBYSfhEd3XfwRRcGZo8ZBQEUMBPs9002hD8rNcFinVwpq6FC1PmRrZlPX4gqw
	Xie5U8/gnrXJgFLwVtDoY/0sa90thcqRD5ZK18wh8o7vij2Xd0AEV+YIHvRMY6bmmXAgjZ
	+GUOzlUVGhifuoCUR8Up7qqmw/Mz/Fc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796907690;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BxvCbgmpd1kJVr3bgcV3UUbN409s8lR2bBK5vRA3AWM=;
	b=Hs4wnVqk9gXZtRVCZHO14YM8zDIvi2lsoDDbVv9n4HLr2+r/lbqjLZG9fe7DvV3jXsUTMz
	k1Wgs51111mDaun8Nu3nEgcot/JHGz0ETGdwU3n3dDLaK1/bMC/jTEgnw5X7oRtTM2rvYc
	cZN9DPheyKhD8O6yiBePq7t/LaZI4kc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=r9+ABb67;
	spf=pass (imf04.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.16 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=IYK3YO2UXv3L5D43JxJyTaIG8xlhLPj1uOifRtmsaAo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796907688; v=1; x=1797512488;
 b=r9+ABb674O0ccfQqp2J3MXnTknQ+P6Y1UAJNk4ellaVWmVAJnET5OBNeGwOAfwrRwxyrE7Fc
 Cyz82XVkhHw6Cep8WwHqyeU9Cgh4kS2upITXDc55j/DyduD1eMtB6nAOoJlu4qkN+b3ramyFdT9
 RkU308G3Nxq+Oi6uwTLUFbd8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1b2bb2bdc351c69c;
	Thu, 10 Dec 2026 13:01:27 +0000
X-Mizu-Trace-ID: 1b2bb2bdc351c69c
X-Migadu-Flow: FLOW_OUT
Message-ID: <c9a535bf-bb64-4f42-a5f2-95c3e6567017@linux.dev>
Date: Thu, 10 Dec 2026 21:01:23 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/7] mm/hugetlb_vmemmap: generalize the self-hosted
 vmemmap comment
To: Muchun Song <muchun.song@linux.dev>, Lance Yang <lance.yang@linux.dev>
Cc: Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>, akpm@linux-foundation.org,
 osalvador@suse.de, linux-mm@kvack.org
References: <20261209113010.86993-2-songmuchun@bytedance.com>
 <20261210090015.7699-1-lance.yang@linux.dev>
 <B7C4EA8B-9235-471D-9FE8-28C933F44388@linux.dev>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <B7C4EA8B-9235-471D-9FE8-28C933F44388@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: pm8x7ikztffen7jqxs61wn979izsn8as
X-Rspam-User:
X-Rspamd-Queue-Id: 84A8C40011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796907689-46606
X-HE-Meta: U2FsdGVkX1+wwqK/ZdrbYFjXNpxFwH6CIYZrEFR1oykQXMooIJ4j437bIBytnEGHeKCIe6tWZt4bEhq0PIYIUN3Tso4WQuVfMoY9aAVntArhYC9eZ4jxGeXQ0fp8IiRF0g33xSeMQJqYcCh8x4ZgWStWx6ZkzzCrbNozfK4eWW63O6wLz9Zd4RzxMnoRTNH7h1jn0NXlumOsYYoMIYLJo4G23yz2YtnoE9KKol9D/yRQkFdOw9041nE09gU63O85Gr8rUTjg/BoUWZxMa3f1tLih3TQUxDneGGqWIkgnGlDhmDwyVzW0eQHGQ41JZQXQDgs5kYt7keA0i0GXyDxvo6g+GuYUjb0btSpZOvcjEagwDukMnsB6QV/I04CKjzkKtGpZtV8G6we4DqVvMkHnX/G87s1exrDOyDdi9UPCo9JcSuuBc1Sf/iln5E5lmzCGCvSsBagPyhpHX9tej6/gumwU+22wqtWbN1lds3N5FIL6yGoF1Duv5SqiEiCRrOu40GjQ/9krQIdT8Su9Ol2mOd/qXV1bZI2oQqhgpatQiZ36cua/rIrTQRqRB9/dtFal3oWn9JBsPzcYZ2aW+d55L+ZuXn1HvkUATCTr5mzZpccOJ2K8Fux1DdBF0qZ0M87MFfrV1VyHGG0GxFgogmvymWsw/k60KxYAC5LCQ4DOxY2frX6ywfJt3R3i4XvyHVu+WndmwLVEqrylLbZbpbWxrwhtF56axBJ476zazSogrp1ElhL1Jp82LF948jajlpwfZo7AEtP1Ql78q2k01TTwDCqJa3Fv57rpb3NoDgziuo7anHaiZVZDsvHX+0rEiyRkimGmK7ZcwC1LTBgvTiOzZiLx0lF9eRbf7Sg6vC8mS7M00kH+koZeXMGv5e6/wwLm+MmpJQiR8Lyy9FffTMjQrM5DYYbVJk4Os/ApwldXITj6S005qcfXimhREgjtmRB3GT6HFX64BWIQ/BNSW4v
 o5HR7MZW
 qT6w2mA4xb9mkwHWRhBMCUjbHo2hoLui8+4tUrOj9YUM5sCnxPbTTuF01k62+9Op+imoAa0LPqCU4aSBW8nsIxqPXkitrprk6EmIUvu9fQEB+tf5Vh3pG75ehcaLQvY7DKjUbdb52KxmumzrCtcfCP9ry37MVLhE/+o5g8cGYlSzhNFmt/CifTrj2mV9ceSyD9tir3UXmHfjzV4/8iw8VjRGiSnNZv2F3g+EiXDYbA/TMcaa167xIg3emyRkcCjF3k5JyJAz3eMGLVYrfQNGVXRvdNapfTUUMCwJljmBLpcuRTMyB0tKxHn+Nj7co0ioLW8I8K3zeZK4taGUAJxKlmkCJtGAG90aWy9vUL3Vvh46pB6fqn6x1ndM4KldV6CW6YSfpmha3cSzfXJUob661/kmidCe2OwPnPfNNaYi6cb5nkVLUqvSfJ4DKwDrNVUQ4rVayOB8tdbFIlDo+T5SXfhOUq5XBM4bxe19xXHjVGe9putK9HC5cS/oWIZZTY/mmst2ZPVtm3dmswU4TO8nTyiVFiy42LMS64zuglDVzLAVaoXg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 5:22 PM, Muchun Song wrote:
> 
> 
>> On Dec 10, 2026, at 17:00, Lance Yang <lance.yang@linux.dev> wrote:
>>
>>
>> On Wed, Dec 09, 2026 at 07:30:03PM +0800, Muchun Song wrote:
>>> The self-hosted vmemmap check is based on the natural alignment of a
>>> large folio and the placement of vmemmap pages at the start of a
>>> memmap-on-memory region. Neither property is specific to HugeTLB.
>>>
>>> Update the comment to describe the alignment requirement in terms of
>>> large folios.
>>>
>>> No functional change.
>>>
>>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>>> ---
>>> mm/hugetlb_vmemmap.c | 10 +++++-----
>>> 1 file changed, 5 insertions(+), 5 deletions(-)
>>>
>>> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
>>> index b3d0a5c0127a..9eda9d8f91af 100644
>>> --- a/mm/hugetlb_vmemmap.c
>>> +++ b/mm/hugetlb_vmemmap.c
>>> @@ -109,11 +109,11 @@ static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
>>> 	spin_lock(&init_mm.page_table_lock);
>>> 	head = pmd_leaf(*pmd) ? pmd_page(*pmd) : NULL;
>>> 	/*
>>> -	 * Due to HugeTLB alignment requirements and the vmemmap
>>> -	 * pages being at the start of the hotplugged memory
>>> -	 * region in memory_hotplug.memmap_on_memory case. Checking
>>> -	 * the vmemmap page associated with the first vmemmap page
>>> -	 * if it is self-hosted is sufficient.
>>> +	 * Due to the natural alignment requirements of large folios and the
>>> +	 * vmemmap pages being at the start of the hotplugged memory region
>>> +	 * in memory_hotplug.memmap_on_memory case. Checking the vmemmap page
>>> +	 * associated with the first vmemmap page if it is self-hosted is
>>> +	 * sufficient.
>>
>> Maybe this reads a bit better?
> 
> I'm fine with this change.
> 

With this change:

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi




