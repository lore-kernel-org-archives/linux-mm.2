Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AAB10606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tIthte11
Received: by kanga.kvack.org (Postfix)
	id 7C57F6B00EF; Sun,  6 Dec 2026 22:18:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 775CC6B05B4; Sun,  6 Dec 2026 22:18:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B4366B05B9; Sun,  6 Dec 2026 22:18:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5014D6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:18:50 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D79371608A5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:18:49 +0000 (UTC)
X-FDA: 85515729978.05.C1198D3
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	by imf14.hostedemail.com (Postfix) with ESMTP id 29AA0100005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:18:45 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=tIthte11;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf14.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796613528;
	b=t0KL3MT6IfRf/p27laxtV5fch7OVYkW8M081X4eftgaCVMe8sp68imCTlkpjCj/xtFtUDL
	H8iVqbikwB8P8ddKPQoJYR1LNsauP+gC3WJIP/b4i0V0ivPxIpVwTnPYBVQie1tUysJ8XC
	u12uI8iXjrXsk5H6fziiiCol6hRyN8c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796613528;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dez9WnWPwDBeTheprHCc1c6MwsxfBXnHH1oDTepowQs=;
	b=Q3c3MAjhXSkYuN9bGtCi7WgN+EfaFaLAj5xnGnc+TwG9oNVuotkzlVc4S4Ilk21J9Uefl6
	uWsOokfaiMAcCmhuwvGb6DksTD/MvTOWYo7LsMbCNthyTvpa+mGH1kba8xdap00WTPQgzG
	n3wrAIY06JIM8ab9wMG81Z12ifYuM1Y=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=tIthte11;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf14.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796613522; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=dez9WnWPwDBeTheprHCc1c6MwsxfBXnHH1oDTepowQs=;
	b=tIthte11mlvfOS5s2utEnNXPtZWipT09e5NfGC1vvckU6VPX+6mgk87nAO1y1Je7qstId6VwTDEX3VozrDFf2iGgcZ2Tjw1DjdnO9uxTWOVdgVMSbrO79i9x6U/AqBewGT7llQ36UVd+oCWnOnpyCjIu1X629Il7QAsHIn1Dky0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R961e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XGN2sNQ_1796613520;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGN2sNQ_1796613520 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 11:18:41 +0800
Message-ID: <6bfd39b1-83cb-4806-8933-59e619af4f35@linux.alibaba.com>
Date: Mon, 7 Dec 2026 11:18:40 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/shmem: don't allocate the replacement folio with
 the folio locked
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 "David Hildenbrand (Arm)" <david@kernel.org>, Hugh Dickins
 <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261205165318.114891-1-azpijr@gmail.com>
 <af628b36-422e-4c06-b5af-cc96fb827556@kernel.org>
 <f6ff9bfd-2653-424e-909a-183dc7fa1464@gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <f6ff9bfd-2653-424e-909a-183dc7fa1464@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: igf5ioe54fwtkqxqyhzb7brpifg13443
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 29AA0100005
X-HE-Tag: 1796613525-19266
X-HE-Meta: U2FsdGVkX1/wQN9Tiq/yq2EQKqHWnZqrfz9wgmkeBjM09SACo0K8gu82wgpKnuIupBNGqUxNJ48shojzxA/rmMdihiSxhGFrwig5/hpjP4R+8c2pYupHlSY4kNys8lstIQSYwNCi+IZ/ownfETFpOzCjlJgiGOllESzDi08SYKusWx0RVqIxYAHgvcwylgmeJUYtgo7dv7c9StTfO2mJV8lGlG4l4TdCP/bDNZxtxm9sPcoX4zbk6KvZQawa0Paeow96QxDWc45w3NDR0WmxP4pl+VoStwJmVf1hPvkw+95/lX4DWY8d7jy+o+0wiI2J62S9SML+rm7zTBR0Us5+XEuwyYnn2hD/7H9oRYQvm7xyojU16Ay8hWVUB9/gIo3f0dYr4HzOsW5aqmfR2zWfAWmdfm4qjH2cYeigPM3AJxwgiZHzdDg0Mrk10gKf18tNAPu/AKzTGbAjVwIttZIbXzGVVJf2WqFpeWrFSCHuK5pg4C51Ao94CKAKPyQCv5k2HH4AP/d3Cq63fe51q2QZvw2EDRzgb+QyTkj5hixPvopCIYmBJ4Ol8zekXKw99gCXciaNZhs4ZPw7jDQpchA6LSS0ABwHLUDpiQaVI5Tdl/SvZais4s3VyVEa6lsMI1vIB9UsAqH2KOkCWnE5hLyy9t2nNkTofCHuoV+Spxjs/rhCmrNd47osrqkhPTLrrdTmvz7rcUrhrrBqYiBYjBNqXWuNGRYMdC2BLtJb8MQxbnjkIF98xtFEPI+n5DSsABpUWPQcPlM+SrQ8PCq7wgdYFv6X2EGiFjRVssge3qiihHUe7QNQwcsf+9zvGnSbPRJXZb9XcREQ43zxUktWRE5r8L7mGf7KF4r7EFMK5eE5Xwx3w9u9OkmGVev7UeuBuJb9tv8FRuAVXOqq3GhbIpEJAKetjgKZcTfI2+0+a+oKZOZNaKTIGbEXIPwbo5blYsJ43AfWiVWOBRyjiAltwyH
 R5TsUsx5
 op0FYE2bmjN3sMo4ctw2IGhmYWXi/dPVUYVD5n3bc+6cPO9ZrWsuP0uxLhuPYIliVUciFVO/3EOxAT7Ouypuy6+ABtSGNRk/P1nzxlrnutoKRiTy6F6QWJhNg/Fkf4awVEiM3p0jrCrDeyoGNKpAL9vd4Aaq948Jil7XWljy8gc7JWTWkg/N5abWl1e0sg0ZXdb6obRW9WIDjbYnc8waDdSQCZj0EkP3loCA7fWI3LG2t6a+f+yZJ0mQIVLJBteRtIyZuTC31tR/x+r6dGbUBiTmJzucsvRlyb7TKa5Gq0VUI0ZOxAWIr6G9OnxSRzd4BFsWUrMa3JO/CDsgLrtuKVIG3UZst0D9eh/jT5b/lZlEBLg3w/cMpsRpU2rnoK4DMoQqt4wLBGUUH0zEFsClGeF+VPdU5LESpS7eWCozey+Y1ACo0edkQhXQsG0yWvD9q/4AMQyzYmdncQyHJbyiu1oi1zWblbLAVytB+NflDXkdbZW4wg9e0bAlOJA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/6/26 5:07 PM, Jose A. Perez de Azpillaga wrote:
> On 12/5/26 6:42 PM, David Hildenbrand (Arm) wrote:
>> On 12/5/26 17:53, Jose A. Perez de Azpillaga wrote:
>>> shmem_swapin_folio() allocates the replacement for a swapcache folio in
>>> the wrong zone while holding the folio lock, usually with __GFP_FS.
>>>
>>> The zone check doesn't need the lock, so allocate the replacement before
>>> locking the folio. The folio can't be split in the meantime, since we
>>> hold a reference to it.
>>>
>>> If the allocation fails, shmem_swapin_folio() still returns -ENOMEM
>>> after the swap entry checks.
>>>
>>> Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
>>> Link: https://lore.kernel.org/c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org
>>> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
>>
>> Thanks, this looks pretty good :)
>>
> 
> Thanks! :)
> 
>>
>>> +
>>> +static void shmem_replace_folio(struct folio **foliop, struct folio *new)
>>> +{
>>> +	struct swap_cluster_info *ci;
>>> +	struct folio *old = *foliop;
>>> +	swp_entry_t entry = old->swap;
>>> +	int nr_pages = folio_nr_pages(old);
>>
>> I assume this could be const.
>>
> 
> sure, will do.
> 
> [snip]
> 
>>> +	replace = shmem_should_replace_folio(folio, gfp);
>>
>> Could we calculate this above and make it const?
>>
> 
> the folio is only known after the lookup, so maybe just declare it const
> right there?
> 
>> I'll wait for Baolin's review before applying :)
> 
> okay, I'll send v4 after his review then.

As Sashiko suggested, we should add the Fixes tag:

Fixes: bde05d1ccd51 ("shmem: replace page if mapping excludes its zone")

Overall LGTM. With David's comments addressed,

Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

