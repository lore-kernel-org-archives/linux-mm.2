Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05BC5606A685
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cJNaIobf
Received: by kanga.kvack.org (Postfix)
	id E1D426B00EF; Tue,  8 Dec 2026 17:55:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCE2C6B05B0; Tue,  8 Dec 2026 17:55:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE3D76B05B2; Tue,  8 Dec 2026 17:55:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 571BF6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:55:27 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D08DE1A0259
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:55:26 +0000 (UTC)
X-FDA: 85522323852.09.9546062
Received: from mta1.migadu.com (out-22.mta1.migadu.com [95.215.58.22])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9720E8000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:55:24 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cJNaIobf;
	spf=pass (imf02.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.22 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796770525;
	b=sUekuzOGFRMce4wcrYJDGimA4GUR32j3snMNKTrMaZbb4fHkMDenrEne4ibD8HO8G3TRWj
	JhbjN7rkZIDRV64Kp3F+vGdNpaVVZyijyqiFltFZQbAyOiPE28pnpYz+Yx/Tpsvljpf9NO
	+m5pCFW+I8NBNtt4PLPYO5HBT9wwqow=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796770525;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=edvaJ5Xlot/PkIiIz5UlR/dMKqDuW3MF0YcH/fsivTo=;
	b=yyFTTRFMMHBX+u4KhDF0iCZp0vKOxAf9oRUxjvXtV/YUKMlsBMGYpPtieELFW5JNnr2qYg
	CkiI013hJ3LMg00nVQz76kTgCZkbEWlMqKoOkMLDbdN7g2/604hxaGAbOkHk/7ShjrFtHj
	jVHQP6xH6PXqZvx3u2yVaHQnHxGkUz0=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cJNaIobf;
	spf=pass (imf02.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.22 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=AGNqMy0mieLdJj+EAbWrVryE33A8waKt7h5Ab85ZaSQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796770523; v=1; x=1797375323;
 b=cJNaIobfeiTWReTtwNK0K8TaeHqwffvuLD5LWbwRf9nTowPC7f6/1ikKBKxQTFosVFaI0qAm
 01CY1/C5qqCnG9vYENoI65OM2xHL9dX8tkcxdydZEmtxkFPWuoBiC1J61Pk4XeOllWM2Q+GeV+l
 iJqDxEFzjRI+zWmZUr1cMQas=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d5ef48cb7ce7d5ea;
	Tue, 08 Dec 2026 22:55:20 +0000
X-Mizu-Trace-ID: d5ef48cb7ce7d5ea
X-Migadu-Flow: FLOW_OUT
Message-ID: <4028ff94-14a4-4952-a579-d4e146fd239c@linux.dev>
Date: Tue, 8 Dec 2026 22:55:20 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
 kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 alex@ghiti.fr, hannes@cmpxchg.org, chengming.zhou@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261208214248.2212252-1-usama.arif@linux.dev>
 <CAO9r8zOAnMyTrCjTEv-b8S54GE7p6OFUJKHzAcV-P9hFMLT3VQ@mail.gmail.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAO9r8zOAnMyTrCjTEv-b8S54GE7p6OFUJKHzAcV-P9hFMLT3VQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9720E8000F
X-Stat-Signature: zryoy1we3nawugcezkj8bfienoffz8mz
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796770524-935419
X-HE-Meta: U2FsdGVkX187tWDYBhhVgC3t0S+p0VyX/Dtk//MSePEliB6a8mVlqtRCB9G21h/kY626ntLJWSyypzzFARrBlnZXUF5I0vmiiM0LHEwm4yUDed99PoVFvoBxKhLg1eIOFgKrxBv8rf0ihF1RzEmIC/P5+hTsfsjDfVceniEFvphsv/+Rxoq3F76uxlgRz6sXwtdGCji41Gz3RscI82UBarognC72DlwjMuj5x/iofsw05I7GRAUQ8IPe1cRmMAcu4+4/yAtuAJaTiHLH4Q38DWI+M/wui4+tBagX1zwu9jN88IOsKgQ0w0m89ugB5DI8YIWInuW3tPBmO7rVfbFrh1ixueb5OujCF9KRl1FL7gnOOQeukhZarEIVt0KDr0ktjrlhy3cIuvRqDaCqYkmrlZ8I5QdK7ol/7pOTrQqbs1gFT+fCombslRHC0hGCsxhe3WMBbUHdBu/MqQ1YwI5a2oMVWjALKNnbyZYaWKm3eq+fYuwXw2YgRuZ3qhyKbfZAdTLc3n9sByQIMLyB8iisz9n4XGxCbzlwcRTGy3kI/zPzWUXzB/OhWmu4BUkt6r5TBO7n9zMRYQy0IvH1lf8OhMxLkzuVWT4hepeCcxLphpZ+bvXSVAN30ItmOOtyj0M/8jF8syBuDsl5sZuwdQ2cLjbqDSk9rlpRz8Y658mCiz2FJ/1gHOVHgcgpjG7Vf/qzH1UYb01Ndg/qwHmV0U/LrbnN473v30hdzuoBjOGmNtFNF5IGifqE513mgbH2TNmgM85owEUXeuYov3HKMdlNjqPTwzDOlRmQp5k7rMiliDXROAZy9tiMuj9twVB8RPzq/pBKqgOm3F14FeCtbQNUa9Xrkc4zuFyeVZrgnvwBWHyxqRfyPT/php6bzdM/cljDNVabA+AaIsshaauMjMw3kYkU5WqCSHATGK/0usNu2QLYvj4bm42ZlbsRf+pxaNm0B6v/AU9vHdJHFP2i23W
 tPTg98tZ
 TULVH+UAQ0WK58iqMWtvCnS/0r1pKYyjpKEdWGy4dsptO4wIAGeYTN8G2Pj6/OQ2DlUd1X94A9ldc8zBtExuXkXTXCxj1u+/EYlHargWb4hCQ2PSnBt4Cxrrd/ImjJX+NS1JvMl5XpgOaUHbHiawR7WuU/gh1bwpsZoHrmm7kr66Gdq3R8npJsdmufdf1Pn22YPIKzPGkWFIhpGa7+1LT6NUXNYctjnyrHKB+w1uh0et0toWFvNeOr7Ia6IPcIy3ayV3Ehk7MjV/XM0eqIdNwGhO2tV7GgEYnnxBNzoCQpgn3GD/s3h3F0605jGwEGuOayLB0xSFeF1XmeuTWXBnE/HNx85Q9gigzjCIf7LQjyBBoMHmx9C3dfCi09pzhLBuOJnHcyY3upASbufySnvypuEUHgYI0QUwdjx8WX7Jll9gJWu26hh8HQcwg1TgyPmvoEZWdjwc1KDyf0NKU66ra14TDkrPqhMrqcyPcU9BWSZPnXgk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 08/12/2026 14:00, Yosry Ahmed wrote:
>> +/**
>> + * mem_cgroup_zswap_max_is_zero - check whether memory.zswap.max disables zswap
>> + * @memcg: memcg to check, or NULL
>> + *
>> + * Unlike obj_cgroup_may_zswap(), this ignores current usage.
>> + *
>> + * Context: RCU or a reference must keep @memcg alive.
>> + * Return: true if memory.zswap.max is 0 for @memcg or one of its ancestors.
>> + */
>> +bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg)
> 
> mem_cgroup_zswap_enabled() (with reverse polarity)?
> 

Sure, will rename it in v3.

>> +{
>> +       for (; memcg && !mem_cgroup_is_root(memcg);
>> +            memcg = parent_mem_cgroup(memcg))
>> +               if (!READ_ONCE(memcg->zswap_max))
>> +                       return true;
>> +
>> +       return false;
>> +}
>> +
> [..]
>> +/**
>> + * zswap_folio_skips_device - check whether a folio will stay off the device
>> + * @folio: folio about to be swapped out
>> + *
>> + * This is a hint: zswap_store() can still reject the folio for other reasons.
>> + *
>> + * Context: @folio must be locked. Does not sleep.
>> + * Return: true if zswap is enabled and either writeback is disabled for the
>> + * folio's cgroup, or the zswap pool isn't full and memory.zswap.max isn't 0
>> + * for the cgroup or an ancestor.
>> + */
>> +bool zswap_folio_skips_device(const struct folio *folio)
> 
> I don't like the name tbh. I want it to be clear that this is a hint.
> Have 'likely or 'unlikely' in the name. I am also not sure if 'device'
> is the correct terminology, maybe 'writeback'?
> 
> I can't put together a good name though :/
> 
> folio_swap_writeback_likely()?
> folio_swap_to_device_likely()?
> 
> Better suggestions are welcome :)

Agreed that the name should say it's a hint. I wouldd go with
folio_swap_to_device_likely(), returning true when swapout will
likely write the folio to the swap device. I would rather avoid
"writeback" here: to avoid confusion with zswap writeback as
here it is about where the folio goes at swapout.

> 
>> +{
>> +       struct mem_cgroup *memcg;
>> +       bool ret;
>> +
>> +       if (!zswap_enabled)
>> +               return false;
>> +
>> +       rcu_read_lock();
>> +       memcg = folio_memcg(folio);
>> +       ret = (!READ_ONCE(zswap_pool_reached_full) &&
>> +              !mem_cgroup_zswap_max_is_zero(memcg)) ||
>> +             !mem_cgroup_zswap_writeback_enabled(memcg);
>> +       rcu_read_unlock();
>> +       return ret;
>> +}


