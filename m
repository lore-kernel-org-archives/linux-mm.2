Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 537CB606A334
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 02:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ls3FVvzo
Received: by kanga.kvack.org (Postfix)
	id 775B86B05B0; Thu, 10 Dec 2026 21:17:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 74EDC6B05B1; Thu, 10 Dec 2026 21:17:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 68DE26B05B2; Thu, 10 Dec 2026 21:17:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 047E76B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:17:44 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 92CABA85CB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:17:44 +0000 (UTC)
X-FDA: 85530091248.04.61EC8DF
Received: from mta1.migadu.com (out-248.mta1.migadu.com [95.215.58.248])
	by imf03.hostedemail.com (Postfix) with ESMTP id 77E342000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:17:42 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ls3FVvzo;
	spf=pass (imf03.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.248 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796955462;
	b=E045bMwEKhHq2XBMOyvdm0aZLVrpU3+kkpHcS9R17v19rz/Ay/tyTTfrSHY7f5ttuJWblV
	oC3CSrzObp+FdkGhIFCbLYoAlRwFRIPUcSriErELABxedKLimO/9LF4T1OHkUzS87OrfNH
	Bs95IXqtBXTePYpO+eTwLfx/Sbo8nkU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796955462;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zZILh29yRbRFJdhrOlFhJF/gUhO21k/C41VXxL4TPjk=;
	b=bJK6fWBX47jACrkj68i7ohOt387bFEpBGCpK1tXO66qRpOPkaiXKz2RUMwzqQNmxltp6S2
	DQbJ5umT9nSssqKPHXg1jMhAiZAL399i4lSy+aa9BoHEe+g+HegDNl7/NB4/zkm6ODRrkU
	roSRIasRlPj4c0nTZVMhPlC8WoColmQ=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ls3FVvzo;
	spf=pass (imf03.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.248 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=lpDXI1o4kvz1Xo/h9wJ4Ze2gpLeIrZ0lURHS8s8dtlE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796955461; v=1; x=1797560261;
 b=ls3FVvzoqwhl8fC0LT9YwjqnO2jS2hLoznmoO3dQ68LVwUMjwx6zySQVcPtU4fP4XlpP6hwl
 2Rz2vMe/Gz1Z/I0hj5bHBeR4bZWqBvE7OaCBf2sqnPCSfIGePsBLL7haf3uVWkzx9H+RMjNUiCm
 LNJw2+9oqSmRGroVyDvGczhs=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b98e561349fab594;
	Fri, 11 Dec 2026 02:17:40 +0000
X-Mizu-Trace-ID: b98e561349fab594
X-Migadu-Flow: FLOW_OUT
Message-ID: <affd290b-d7f3-4466-ac9b-f822269e701d@linux.dev>
Date: Fri, 11 Dec 2026 10:17:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: hongfu.li@linux.dev, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Tejun Heo <tj@kernel.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>, Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@linux.vnet.ibm.com>, Haifeng Xu <haifeng.xu@shopee.com>,
 cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
 Hongfu Li <lihongfu@kylinos.cn>
Subject: Re: [PATCH v2 0/4] selftests: cgroup: fix error handling in
 test_memcontrol
To: Andrew Morton <akpm@linux-foundation.org>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
 <20261210173816.eb13aca920d4051e2ef3cb43@linux-foundation.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <20261210173816.eb13aca920d4051e2ef3cb43@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ngebguoaqgmnyzf4btguaxna1b4saihc
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 77E342000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796955462-924417
X-HE-Meta: U2FsdGVkX19CVwqStR4VMEvZYumdNiqq3tyjoOf4Snhn2lYjWlrkF/rKR4oh00TaUGkZLPzubHgdzZktjwBn75oztM7enwLCsUaJHYjSxxvC5OYjRFGSMp8BAatWoTByItpc3q4IGHg29QVBQuVEpR0UbYDUngnSDZTGoFdP0WVeDVxFwSy1ivnNoZlJO3TCsaeCz8E0PFCqDMqyIKMk5Hj+733wal44ATxe8WhKjsCxw+u5oEHQOL52ZQyFOYuBFlYYqh4T7hevHCesayLE312BCkkmwZsR/ipGiAkIXmpb9YOOL5urQqv+i3m2U8yuEuEa4gZj5INvXVOI75aXbh9FqS88xQ4b3Q3CKi/AXRvcw4T4HbhtZuDYosuH4mFc5uy6VwRDZwvlVeGOdKJzz/kb45phRU00SefiK7hRUwJelciZl9Le347Oc+VH51s0jnMjaAqH/KKBqgHtspjoMeYZpHKbVAcNBJFP4l+OdWSnOL0KpkzJOVDjPFXopmpWtt+n3WH8JCeF/K2Y0WSp34RRAyHWQrWJCZJLr1n2jHePcDfRnZOGKETCqL+D6jOksm57N0vuaah4CCWRSCHl6xZns7HwryTyjrOIKz1DHdmmWpcYRK5L3i+igzlf61w8k680SLjcDkVbXKnz3MFYW58Ig7Nob8i5MINZfzKrSNIU8/mPYX+9kEC6o0mahsTXpKqZnMGiK/iyQ3RSvFZGQUUIX72PE+mh/VRpxtMeNLrkE82SR+aUm1wMf0pxOB96lsvX8pH9rp425hwLgv2DVZL7wv6jb4NNtc54kl/zvi8I63Eg6MzAPS3TzgLuIswe/n6LtmMNnte/v9UedAZKHHcSr34GjmxKQb08mg1H0Ke2HixbtARoj+pZWdPlgVcHLgBnT+NgUXUoTUI/i8zeMIgHbYGe1O9HnjuP4m4Ss1SABG9CJzA1uK+RAim7CL1VBQUZym7ywHY4vETWmyD
 oVUKgsxH
 TG8al81TNq7h0peclhm+TwVnJxxw5vYBllUWDmxT5qMPV+HG3fC42/oLp3hNFNrSvYfz8xHY65DqPR05ac+R0tYhdQ1Ii+NHVP+yXE0Y8bx5b+FHzb97khW1dECBj/aZSSqWSUObCcn70KLIdJ9heiGBBgcHoyjbKX8wq87cccxuBZzgXqI8BmuKUw4REtE5fcPiyoyBNIMQAI9US327yd63SJUoJotEdqQE1h2mdqf1rc05CesHAeZd7ml4ngMNCKKeCcKxvvEcPl1AcRzrKFbu+TTzYyqVPow3g60EBJjVg/Du2LQkXO/KseWOaCsb0M6XR6z+XufNdeWcLid+1S5zrBJbsl7SCVqedO2RbT/ESOScY/kTC5UydpL/sGJwx8cR71bUg+4jZfRVZ5xL+2ekxEUA3AjYJF2FqQVxLxOXRDDXou0C7w9sCY5G8yYqc2r87DzQ21xGiGuFO4BKlmjmxbDnHSvf39cNwiYUe/6WV1GYM3V+vRrqB3+A8hfUy4FA11+BkmIAjadWa1Qs9ML5wgrN7T8NxH0unQwjsVjq48+3JfqdTUMoOvA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 12/11/26 09:38, Andrew Morton 写道:
> On Fri, 11 Dec 2026 09:23:58 +0800 Hongfu Li <hongfu.li@linux.dev> wrote:
>
>> This series fixes error-handling bugs in test_memcontrol.c. When a
>> read or a syscall fails, the error is lost and the test reports a
>> pass, hangs instead of failing, or fails for the wrong reason.
> I see no problem here ;)
>
> Thanks, nice easy little fixups.  Added.
>
>> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Does this guy ever sleep?

So many patches reviewed by him lately :-)

-- 
Best regards,
Hongfu


