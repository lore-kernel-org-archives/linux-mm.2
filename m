Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66BB2606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 05:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qrDIL2yN
Received: by kanga.kvack.org (Postfix)
	id 846726B05C2; Fri, 11 Dec 2026 00:48:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F7316B05C3; Fri, 11 Dec 2026 00:48:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 70D176B05C4; Fri, 11 Dec 2026 00:48:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 44BFE6B05C2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:48:39 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 18B5E1A08E0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:48:37 +0000 (UTC)
X-FDA: 85530622674.06.6AD298D
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	by imf17.hostedemail.com (Postfix) with ESMTP id 08C974000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:48:28 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=qrDIL2yN;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf17.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796968110;
	b=mfVf5hghdTGuNERcr+yduC8ryaGTQqzLpH5O3Jz6JCkgyVSCtdy8t7OtIGcJMyAKmQLadp
	glMdt6OjUABS37Nhm+ni9k7EYu4z5cZGqZvneGWosnebPRMbWfWAaaQ0n9F1JzEegQHJ+q
	dSi43u5MtdzGgTF2aKPsNZBvN7+fg/4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796968110;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oBc0hfAsmDMW3SbsH3tGCFVCf6ZDcK4EP01B6P2d5/s=;
	b=7u7SdkXHIQVoga0/OOZQohfUs2r8WR4VXGL1pCLNhplcBnjQM2I7ido9pAsBrgefnDTS7u
	45UxRbhoa0XgBnR080SN4CekBnLjbNJui5sM74m3ynlWGamceJIfhlf/e0HfYmO0r5bl50
	4EMQGWsOF13c+ag4kO/JEJqBT+0/7eI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=qrDIL2yN;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf17.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796968099; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=oBc0hfAsmDMW3SbsH3tGCFVCf6ZDcK4EP01B6P2d5/s=;
	b=qrDIL2yN4eJOg6gjxxaSB8BJqxnc8szkCu+CfDiggemhJsQJQuVwgbyRjLxdvWq0kgNcD+inVBAlBiR0XeajGIqLnSejECvjYEU1JG/u/qrCk/xbO+oep9UhP7EKFX36keMHuIPsbZAXyW6glcCvFcziYgrgd8jJM+EiG39yreQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R791e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=15;SR=0;TI=SMTPD_---0XGyYltH_1796968095;
Received: from 30.74.144.153(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGyYltH_1796968095 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 13:48:16 +0800
Message-ID: <96d5e6ea-11ad-40a6-9ad6-984011d07f13@linux.alibaba.com>
Date: Fri, 11 Dec 2026 13:48:14 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the kernel
 command line
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: hughd@google.com, ziy@nvidia.com, liam@infradead.org,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev,
 kas@kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
 <axmNiIUpdt0W8bao@gremlin>
 <2ce41558-c8a1-490f-b1ea-fe8aa4901279@linux.alibaba.com>
 <axqN6ZniqCtgcmIL@gremlin> <a1ed19ba-83e6-40be-8937-eee39941a634@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <a1ed19ba-83e6-40be-8937-eee39941a634@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 08C974000F
X-Stat-Signature: 1j8rja59nazzhiournj36sw4j5f5p88p
X-Rspam-User:
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796968108-983144
X-HE-Meta: U2FsdGVkX1845vlCTHwab1d2ZzBQLMqfV1+dA+eTTobDuoBZ4+UiDHi6/vBrnlVxDIl25Q+DVyRzD140xU3vhT9WRdeXBQhIRkaNS+2fjZu8rv44M2eUk4HWJ9zi9dgXcOz1ESPTiiTvNjVDhzPr5bV8KkG1YRz6rU4BZEeBMnjoZqCUt6ICKkutuBq5v8+a85uhRv0gkW/OVfB9jxicFBhgIdZ++V6ykRJLrQuPirBaK67WGp9stqnX08qSzV5iBpCewxkkmAksSJ8hKvG5aob9AJjeiXdaF7s2zP51PcyM8UHbUAJ/QYkn7W2+qgrZJPAmm3OScabdssT6PQ5KMEaHrbi6nPB7dveyuNV35Ufp/traUq7+98XOOFngJz2CcTQiWGQZb4r8Hwg3NLq2i0L8oN6/hnd00Pw85nSonKry/4KxN4H6wYZzgkgd9ojAqwaMYjNPqIe52NwSSQ5orJC8yLnJutLhOZnkAbd24MnnnEeieqW2I7Ad35p71IV6KAs6O64oxIqLSSdofBhQA/Wy2mignWpDDJXr5QMWkEdILp1vN9/Ksz6NVRU2xgQv4FqRrRWK7nWn07KUtEJSp57iWWvp68Wq6TUnyM6Gk9Tr7DNuZx1NdAUoVVowthhc6b9vtDlp/Ru7Z6zU1dcMhabJQN4NaGemMwxFDEXuOG7HXg43R286wVSv1C3+6ZAKT5KFi5qHmPEpEl28O2+yTLcZCulMqsvg06Fab/OS4NV4QxZIlJ896KdrwMAlRhqPC9GbTkD5MZkMe8j8NAOMCtAzVq1S1Xm5vsNSryJ399O7peJicBGTa43SJvTKvGMC5IzO6sVJZnwePjBZjHNmTsHi5DMVWa+XbsJwzEj2hzo4T2O4W0xLo0e817AdRcSpSDtML+QvlcNvmCIPngbkQMs1v5wWUapEc1CxakBMZ0PQwSQM0niT1VQfyk0tBZoVUx7nUkW7TO5AiFElO5C
 aOYkFS/o
 Xf/bslnmLIGqiKCvUJJtQXOYHuPIPQORcnLqVCzyxuDjNmTZubJZCPy0mzdIlaxG6ozOhs4v7wdXMY0gz5ODw1ZNgW95SIkDpBsLRTwm8RsK2nALmRvbsTKY3H6wTAfLYTdXZdRsVyR57TbMJyiaAFGhS6XwH29DYJIWXIZ9JDi4Qxax0dAItGP8lsPCY9Efyi7MFGxPRzcnd1fjae3PgFN4nqkwwDlszCmrzNV/AoCyf7FFu1Lt10hM4rGLRKH5v3KAshMq9EFIY8c8xRSoDShk8peVOyKmLFp8c3fo1qBwVpb6EDKwd9ZEhWHR06Po8M6qbiipL+dAgFf7gEYZ+LxCAVYw/Tg6Mmpcqfjh17xu8k2TdzTpQMyYWDLHEdsc6HL5B7mGdrssGL5kEpcjWqT/rqCfpn0rZvT16RTXMr7hE6o6oMu1MJpO57JJIy/lxuIY36u59JqHejdHDRLNvjAp2AA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 7:46 PM, David Hildenbrand (Arm) wrote:
> On 12/10/26 12:41, Lorenzo Stoakes (ARM) wrote:
>> On Thu, Dec 10, 2026 at 01:36:39PM +0800, Baolin Wang wrote:
>>>
>>>
>>> On 12/10/26 1:43 AM, Lorenzo Stoakes (ARM) wrote:
>>>>
>>>> Thanks :)
>>>>
>>>> The clanker points out that this was already all totally broken anyway. So if
>>>> somebody sets transparent_hugepage_shmem=deny that's parsed in:
>>>>
>>>> start_kernel()
>>>>     -> parse_args()
>>>>       -> __setup()
>>>>
>>>> Which happens before:
>>>>
>>>> vfs_caches_init()
>>>>     -> mnt_init()
>>>>       -> shmem_init()
>>>>
>>>> Which does:
>>>>
>>>> 	if (has_transparent_hugepage() && shmem_huge > SHMEM_HUGE_DENY)
>>>> 		SHMEM_SB(shm_mnt->mnt_sb)->huge = shmem_huge;
>>>> 	else
>>>> 		shmem_huge = SHMEM_HUGE_NEVER; /* just in case it was patched */
>>>>
>>>> So transparent_hugepage_shmem=deny would just end up as never before. Which is fun :)
>>>>
>>>> For force shmem_parse_huge() does:
>>>>
>>>> 	if (huge == SHMEM_HUGE_FORCE &&
>>>> 		huge_shmem_orders_inherit != BIT(HPAGE_PMD_ORDER))
>>>> 		return -EINVAL;
>>>>
>>>> And huge_shmem_orders_inherit is still zero there unless thp_shmem= set it
>>>> somewhere previously.
>>>
>>> Yes, before my patch, 'transparent_hugepage_shmem=force' could not be parsed
>>> either.
>>>> I think probably worth mentioning that this was already totally broken here?
>>>
>>> Good point. Will metion this.
>>>
>>>> But now we have an issue in that transparent_hugepage_shmem=deny previously
>>>> would set shmem to never, but now it sets it to SHMEM_HUGE_DEFAULT, which could
>>>> be set to e.g. always if CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_ALWAYS is set.
>>>>
>>>> I wonder in general whether it's worth having a shmem_parse_huge() failure
>>>> fallback to 'never' rather than to the default?
>>>
>>> Sigh, there is always some contradiction here. Before my patch, parsing
>>> 'transparent_hugepage_shmem=force' failed and it will fallback to the
>>> default.
>>
>> Yeah I know, it's a real pain :) sorry, I really appreciate your change
>> here, but obviously the kernel makes everything tricky especially when it
>> comes to THP which is riddled with all sorts of weird legacy stuff...

Agree. :)

>>> Moreover, as you said, both 'force' and 'deny' were broken before, so I
>>> think the semantics of falling back to the default on a parse failure sound
>>> reasonable.
>>
>> I think better to go to 'never' AND fail the parse rather than the default
>> mode.
>>
>> I think arguably you should set to 'never' on parse fail _in general_
>> actually. If you can't tell what the user wants, disable seems sensible to
>> me.

Fair enough. Will do if no other objection.

>> Thanks again for the patch :) I think if you tweak it a bit it's all good.
> 
> Ok, I'll wait for a respin.

OK. Thanks both for reviewing.

