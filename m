Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95FF8606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLynst2M
Received: by kanga.kvack.org (Postfix)
	id B896B6B05B9; Mon, 30 Nov 2026 07:23:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B39DD6B05BA; Mon, 30 Nov 2026 07:23:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A500F6B05BB; Mon, 30 Nov 2026 07:23:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 82B6D6B05B9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:23:55 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 04D171209C6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:23:54 +0000 (UTC)
X-FDA: 85491702030.26.3E00909
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3C67840004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:23:53 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RLynst2M;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796041433;
	b=QchdIyRc1qyD3goiUOk/UPUU2TU6vUbOAedA2pq/veMCloVk2J45aPaPfixySS+Yg9/0Fn
	1x66SH9Ll/cJ6qUZjb0dvWBZMQyluDFEcQPAnAfAKBhZmsCmCkKQouFdeIANP8XNSUs0sS
	vdcGO6dD6tJ0zeubktv2/OLMV95NozE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796041433;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZqWXdwo8S0bXZANvWiNFZsM8y7ZRxSStO3d9MbNQXY4=;
	b=KkqpNmSXf1+eXwA8lQb82QI2W/Vc1nwPw0unTWgSsEhFK2E4IwENoB2pE7AmJ0ieO8TnU2
	V7jjcVNuloKeujmq3J/8xBeCseSK2Y6tES+xzGifwylUEawY9vwUHO117hE7FGCzucUIG+
	AElTLItg8Qq2BYOAyeP2xT5s2/oKh1w=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RLynst2M;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8053F61D57;
	Mon, 30 Nov 2026 12:23:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC64E1F00896;
	Mon, 30 Nov 2026 12:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041432;
	bh=ZqWXdwo8S0bXZANvWiNFZsM8y7ZRxSStO3d9MbNQXY4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RLynst2MqhjHQUvP1Xgvmr2XgqLOg+TVDii5rdvpe16COSsXlQjV3AEnD2QRTF1Rg
	 5nlwkGAfwqOHsqGAAqcnBkxpi3BlM72KGjqW4wx7cFABrykPvwJHEbvPZEj4/rJghK
	 r1eCpzBJyWNHNs7CcO8wh2kwO92J7trMhOEopnV0uI6FJX0x874P+4whr7NrqUPPG1
	 NesmC+r2savh4Hr+1oolEdZ+UuQ7RWSLzSDPt25T3D/tQQH5MArSS52SPnjTtT48Wt
	 e6+RSBV3lKBx6aprI+zmekNcw3OR/W3yKGz5bMM4LiPLuNNPZzi102JhTQ3iMai2Mf
	 apqbXwxsRgxFA==
Message-ID: <ef6a56db-d5ba-41f1-a681-a357fb64abab@kernel.org>
Date: Mon, 30 Nov 2026 13:23:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 Zhenwen Liang <zhenwenliang@google.com>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org,
 Lorenzo Stoakes <ljs@kernel.org>
References: <20261129125223.1182465-1-zhenwenliang@google.com>
 <0f23727a-400f-44b6-8932-e06179b34ae6@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <0f23727a-400f-44b6-8932-e06179b34ae6@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3C67840004
X-Rspam-User:
X-Stat-Signature: jdfng5rpg8mf1dm6jcpyyk7rfobuxtxx
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796041433-870829
X-HE-Meta: U2FsdGVkX18R4RxwY9aJp9FbvO2cpuXufrpnrzufJmpK/2k87IlbyhuCK9CN/VQITR48v1Lbmd01l3fbIxn7s216QzLDLa+oi7+p7ChLIb1o6ngouDpGk+JI+CPpCanFruBuFLJI2QeG7h5Rc85T+ffTXhuvHHFVMOLEkbd1EGGb6COQlLaxByCu0sAoHJ0uQCiYHBpBphdwQE3Cldkb9M+kKBy5Wser+UII0OWAoL8cmdhr1jTNaLBwhQkem9ijOy92b/4NBvNd8Z74T5qH1BPmGArrPh7DnsAXLOm0Bb1FTVCt3wWGrFDTNXKdP8m/hhysuS4jcr5b4WUtsw2xCq4auBaoTn8SX4S2PeSNIXuRv+3bPqw1sxCiSE7dzzy7bjxLqiLZqWMZHlj4Gy8E8H0zGgfTnjsga7unsUIUqIl4vPYMGaM2jkU3OSMPnIV1JaZ3rLvzATWlP/oPnCnkz7ZcjJ/3n+pMBi7DAVwf1JOZrPSigthJZo5VTP/UfuwIvZUQFj+WXjXWdhKAJxiikNmrXuZzelResYkC+4U4N/W4eokqOkLScC3N97HK0P2umXj4HIxQjMMYFGrKhF0FFgpXG6uyGHdVKAqTzH1oVPFmVGMhOPkqSM1lhzGOVI7YxwqKQog3xeTg4IRyLIK1725XVdDcSb81Vtp+3IsQqUafBkdg8Kc6nZvTelDGYg4DNQUSo1EVSgtGw+9X6ElRk0Yn6V82hrSszSV5r5NOUA4eYzbrz4OSnY0vGilRnDeqRbpDKXoE6t1yjcq0eyQ31kkWaJLdpCB18ayBsm46uA+wy//Opu/kDkaTAEqi5JPBmX3SpCpFk+aVS9DGkOS0ij3he4fotObWjWUDgxNVjlOXtknf5wMa3d+0b5fFSRAUIkSkIkB7SzCOuAML8eSUMHFUpyCr/sEbgNQs3bdHywABdEbQ1iZaytPe61NXNcxrbZlI7KfMfjmy1uWtS5w
 tAOHzx6G
 dMWAqGfwRiisBJeQN0V0/WfehUmoyJB0o7NvOsMlFi04V91HroOTlOszTOptUZx2TeWFlK6pA/hshnTj93k7trFymE63N56nXycZ5DMzqE2iPR7h7gBqisVs0bhz9D+jGxp9X6dtCXkmO+PfZRvvR0Ga+wV7/jw9xA+3mF89PKuq5lhhdD+BOzBPVEPp0hxZ6YwnwCTBPm3gi9YSsu4OyYpniDnkzPMBDCzax5F6Zr56zByhNy04OceActzlqbMiygNa6absMavgCYXXs6BB8fgVfYLM18QcPrE1XgVLUKiWjWwDy1nx5kahIocye3basMKfp2N97lfEN6RhEcBM/jw2YB1QcMsD1LDRFqbYMkUFEi08EuF6YpLwskHo+oXvoNBQZlhCrefgAb6pRuixbpCgQX7QmkZiyiUAawr2Nr5VZmyV689sJMz0LPijdJK3hDiG+cIXXaGDSRc0ufZhqQJ/tdvvAjNT1WBnfVoM14cyLu79D2/qE5uC/Woos3T+fvw4hBRPWW7oMtJKFcNnGP2qaM/QNVV4yw5K3VhMEWi624QJlogsaa/xyC40fEtFbP/aKnKzaMCoYDvQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 09:11, Baolin Wang wrote:
> 
> 
> On 11/29/26 8:52 PM, Zhenwen Liang wrote:
>> With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
>> MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
>> huge_zero_folio, ordered only by a control dependency. A reader can see
>> the flag set by another thread of the same mm and still load NULL; the
>> fault then falls back to a normal page. Add smp_rmb(), paired with the
>> full barrier of mm_flags_test_and_set().
> 
> Yes, this is possible. But ...
> 
>>
>> The problem was found, and this patch prepared, with the help of a
>> formal analysis tool we are developing that uses AI assistance; I have
>> reviewed the analysis and the patch.
>>
>> Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
>> Cc: Lorenzo Stoakes <ljs@kernel.org>
>> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
>> ---
>> v2: Shorten the changelog (David Hildenbrand). No code change.
>> v1: https://lore.kernel.org/r/20261129024728.282267-1-zhenwenliang@google.com/
>>
>>   mm/huge_memory.c | 5 ++++-
>>   1 file changed, 4 insertions(+), 1 deletion(-)
>>
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 75e8641bf9ff..c31fc1c7d01e 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -395,8 +395,11 @@ static void __init huge_zero_shrinker_exit(void)
>>   
>>   struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
>>   {
>> -	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
>> +	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm)) {
>> +		/* Paired with the full barrier of mm_flags_test_and_set(). */
>> +		smp_rmb();
>>   		return READ_ONCE(huge_zero_folio);
>> +	}
> 
> Not a fan of adding a separate rmb() barrier. Why not use the acquire 
> bit test? Something like:
> 
> static inline bool mm_flags_test_acquire(int flag, const struct 
> mm_struct *mm)
> {
> 	return test_bit_acquire(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
> }

That looks better indeed. Micht still want to document the corresponding barrier.

-- 
Cheers,

David

