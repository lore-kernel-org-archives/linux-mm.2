Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26E85606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jEQ8nQCu
Received: by kanga.kvack.org (Postfix)
	id 4D8A36B05C2; Wed,  9 Dec 2026 04:24:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 488906B05C3; Wed,  9 Dec 2026 04:24:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39E3D6B05C4; Wed,  9 Dec 2026 04:24:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1922A6B05C2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:24:30 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 19311A7D3A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:24:29 +0000 (UTC)
X-FDA: 85523909058.21.C850AA7
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	by imf30.hostedemail.com (Postfix) with ESMTP id 7807780007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:24:24 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=jEQ8nQCu;
	spf=pass (imf30.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808265;
	b=2US1+wJkiaysD5XugWpIUdxx+Dk4NM8uEBogrt/pAmCRz0GaSv/4yvcCoCxY2yolLLqh1w
	D7LYI3C8ySNWFqIABItzSXwiYHGwjQ1qCIUBM3PCJub38iR5e5l+sq+wD4Y4sMZoEJCld7
	aSJaPUyJ+XFMM1lDUbeWc53IDK6F34U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808265;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/4yPgLCVcwPhm66xKOQJ17xzYxzrkdLNZzMIba7GO8g=;
	b=PUvifWt0rhgd2dc19TgWN0zidqCW8ATJsZu+BLWL9tNlLviIqVLgWOkLLqMm60AvRgPtWe
	W5bI4HWNGoLZPZyyPpuiuM2n4TLt9fT22aeLC1pIkpc0EPnADge6E8nsgFO0n99KySEz0q
	ur585hXrquVbwlQFZr8SSx6BHMi8ZvU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=jEQ8nQCu;
	spf=pass (imf30.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796808259; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=/4yPgLCVcwPhm66xKOQJ17xzYxzrkdLNZzMIba7GO8g=;
	b=jEQ8nQCuavoIJOnBV+VCNdfyqHW0XYOf9JevQNC8XLNeS+gaV+MIUpROqE4zjX7BMz+XWFZvxFv5SFoL6pT+eWB0jIMUZE202yA7h1MRUU4dDUoBS5GKxraccH3/S3WZGmcG6PN/yh7TWtcPq2cmOY9HErcXmO0qSzjrFNdUwKw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtHO5x_1796808257;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGtHO5x_1796808257 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 17:24:18 +0800
Message-ID: <68d2faee-30fa-4060-8da6-4ba2a9757a3a@linux.alibaba.com>
Date: Wed, 9 Dec 2026 17:24:17 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Docs/admin-guide/mm: fix shmem THP policy count
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
 linux-doc@vger.kernel.org
References: <06AECC7186CC8C70+20261209075345.1319618-1-zhaozhengzhuo@uniontech.com>
 <fbdc7b8e-f132-431a-b69e-e47114883c2a@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <fbdc7b8e-f132-431a-b69e-e47114883c2a@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7807780007
X-Rspam-User:
X-Stat-Signature: f69y118sde19snrhp9asunqawinr5g81
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796808264-771599
X-HE-Meta: U2FsdGVkX1/Fd2Am6vJgMlLOnBt5I8lsyovmDwQR9T+mNoYHdKaJebNZNj52MPl5C9nBLVMOZOyB5sKDOHHXKohHrePAzwlYT/cPi8Dl74Q/HdyXa7q4nPc6mpxTeoGzKtMToTnf8wRJz87XP9fuartxBe27Z/C1ftxMzMvZ1JdDv1Kb11kr4UaNNWxjpxPH7qrdQ+uJpJuA3cO/T6wL3F53di9rKVgKmJzSbV44X0MVp6hYZ63Bgo2qnOdh9GROQ3ViDQ5Zhu01Edp4Q62kCoPpN1RQCEYZoyzA6cY5ByLK5gG9fDffc9Xmou+SMghJahFKiVt8jJi/+I+1O4F/XiTDKz32GBLxC6Wk0vd+5zojFHN004gWe/rCKhJVNwJpecyWchQPnpQDlz2EgICeTQxBZJ1r9NnvPtReImJCNfplDWO9EgmyJSBiT4zQTXFEq2UeFNaDD2N9pIIiPr9r+5y1xmFEdsfoGbmlIB6E/jFELGu97BGajtYkQfnw05yMLTcx+KEVq3yFXzpUGjwO2tOrcinfagqOEBFv2z3UE1BP9y7LmyWAn1g8SeW3ccoP6/Y8CYxIIq6Y7uj2Hb4YTXBMH5tx3T5AwA7r61xXVOAP58ftywg56aFNqOtpzQMEFXQjgWJrGSdx/fvQaxlFjaSCd075z5HvyBNz0k0cHMFAR+t4VUvb6dIiQdVZtz1nFTH235QByyO+5sEhu78TkrbuqkHttnwhFF5L8/QgxDfGqZizDhwDvLUah4WEnknLz6WEbA7GMzxrEzwPFQ36iHbMnsJ/P34SairkliYmzBWanNjKGNT4do5yBE10RrB8mES30HKcE2i+EFAYW31j/MjRFyTxAL5HNJKif5fuk8PyqrEyzuUIzLKllq1yEmgqNVrFdq6Mb1v1tjlJLBQjtwBg/HLpuiP0/vBoQRD2hhD/8Giu+dBAENyyiA4SfFAY9cliBXDG8Scw92rJxAP
 46+6eRp3
 Y8R8/fUGLFfmW3fvEqXu34IrABR8XA/GTq0aePcHs/+DJPUd9yfpAU7F5mx5Z3FM42W9cC8lGFYhBtc7z2JatRWnGZ9iBGMchuj2KX5AhzA3d/dYH9vsBVB3ElCanQcjjFtIS5DNze5lk11H/lD2qAKJGmf/uJOTyX3x6OyshFx2HuRCIc/KhPPHAKaE3u/jO5v4KHTb0mXfX+u+xeXDXVwfgxpTI9W3pXA2o0C89NL7rXkdnyrCtJtoPOfQxLz54ZNT0u1u170jQ1T1fV6FnLTU0Vlvfv7rvCZbQOFLU2OS3lwmA+UCblAZ8BFA79CY3bMrg009JFgyxKG7VUt1kh9pGgYJBLQgHZG6n/H5gk+lPW5749grmP1GMjs55ilmE4a3T4JcGKZL6esLo0gfHf/f4VI9P/Nap2FeD1YmCmoPSwfYjjKNOSX54nk+c4Hk8VAq06U0MSQCa1gjmAnCpgj0FLuHPpB8ofTiaIQPGQldViJ4emSbNVWpFm8c9L4wfpzk3fJieY+RzXNvMrAy0wvLqcg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 5:13 PM, David Hildenbrand (Arm) wrote:
> On 12/9/26 08:53, Zhao Zhengzhuo wrote:
>> The paragraph says there are seven valid policies for
>> transparent_hugepage_shmem, but lists six, and shmem_parse_huge()
>> accepts exactly those six (always, within_size, advise, never, deny,
>> force).  Fix the count.
>>
>> Signed-off-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
>> ---
>>   Documentation/admin-guide/mm/transhuge.rst | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
>> index b187d618452f..fd427d44f822 100644
>> --- a/Documentation/admin-guide/mm/transhuge.rst
>> +++ b/Documentation/admin-guide/mm/transhuge.rst
>> @@ -389,7 +389,7 @@ is not defined within a valid ``thp_anon``, its policy will default to
>>   Similarly to ``transparent_hugepage``, you can control the hugepage
>>   allocation policy for the internal shmem mount by using the kernel parameter
>>   ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
>> -seven valid policies for shmem (``always``, ``within_size``, ``advise``,
>> +six valid policies for shmem (``always``, ``within_size``, ``advise``,
>>   ``never``, ``deny``, and ``force``).
>>   
>>   Similarly to ``transparent_hugepage_shmem``, you can control the default
> 
> 
> Yeah, why not
> 
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> I'll pick this

Sorry, please drop this patch. As I discussed with Lorenzo before, we 
agree that the 'deny' and 'force' testing options shouldn't be exposed 
via the shmem kernel command line.

I sent a patch previously [1]. If you want this patch, I can resend it 
with addressing Barry's comments.

[1] 
https://lore.kernel.org/all/eeb806b057f2097a4d8d2edcb9ccf850aad8f38d.1789701677.git.baolin.wang@linux.alibaba.com/

