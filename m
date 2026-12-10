Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2C62606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rovGf/ji
Received: by kanga.kvack.org (Postfix)
	id A0EC26B06C1; Wed,  9 Dec 2026 23:35:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C07E6B06C3; Wed,  9 Dec 2026 23:35:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D5076B06C4; Wed,  9 Dec 2026 23:35:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6AACB6B06C1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:35:53 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E3316C065C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:35:52 +0000 (UTC)
X-FDA: 85526810544.10.CA13D17
Received: from mta1.migadu.com (out-119.mta1.migadu.com [95.215.58.119])
	by imf17.hostedemail.com (Postfix) with ESMTP id CD64E40007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:35:50 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="rovGf/ji";
	spf=pass (imf17.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.119 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796877351;
	b=AGWah4jmm3rZrluPgQXNn3pgeulZSJTZbEzgbP3l25+CfIQqohwLz+oTOnWQC2LHpoaO11
	R0jl/ft7Y3COR/Oop0lPQjb5VsswifLycajAUkptvMSIhVp3dY+MmVGUk8uzJkUm88+nAW
	PvUtC2dEb1o9yPoQ9mb4N/IfhJpPA0I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796877351;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yaC+1BXTS6U3K3o4AvGKrh6j9icHGmRNMDWFhk0zDU4=;
	b=OgJ6vYg6xM95m1SRVxfKGTPPtdylD73n9YyhAgYgUscCiscZw1R+k4e5CONWcKu9n93m7z
	b4q423RaW6vid6sn5UNkf8phQtrcJbXRsS//KIUSmL8lv9IrvCg7dJJRNw24HyAj1lX3AS
	1AREnRnQWL9lkTel/GdQRmHBYYOMPUo=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="rovGf/ji";
	spf=pass (imf17.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.119 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=exwazMb7oOt8N0RcpVvMhl6RLHlMB84p0treZySw+s4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796877348; v=1; x=1797482148;
 b=rovGf/jiMvWYCbjPuyMkWpnfxMSvDrbr2WoibHfVN1cD5G/3a/91iRDDI5a/T9LbJsWEbT8a
 3rMeV0jgGmuMdv5QO+5QvhPz8qeZmRO9izSPokIhRkHoL9jdFxcwKfnYhjizkhuqfpwjDzc1Dma
 R/6KhPFdiTB3BUijJ/GFB57g=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id df8a9d946552f8eb;
	Thu, 10 Dec 2026 04:35:48 +0000
X-Mizu-Trace-ID: df8a9d946552f8eb
X-Migadu-Flow: FLOW_OUT
Message-ID: <c89f4908-c7d5-4007-a4a2-946ad8c32474@linux.dev>
Date: Thu, 10 Dec 2026 12:35:40 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: hongfu.li@linux.dev, linux-mm@kvack.org, Hongfu Li <lihongfu@kylinos.cn>
Subject: Re: [PATCH 2/4] selftests: cgroup: stop sending uninitialized stack
 memory in tcp_server()
To: sashiko-reviews@lists.linux.dev, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Tejun Heo <tj@kernel.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>, Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@linux.vnet.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Haifeng Xu <haifeng.xu@shopee.com>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
 <20261210-for-selftests-cgroup-v1-2-b433dc24dcbe@kylinos.cn>
 <sashiko-outbox-260003@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <sashiko-outbox-260003@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: aw4c5ggtni66dj8dqiwng71z43yicgdt
X-Rspam-User:
X-Rspamd-Queue-Id: CD64E40007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796877350-227173
X-HE-Meta: U2FsdGVkX193z8CYlGo1ttMXEWtVj5w3Lsru3b57rm59lMdeputBIUZ8kJWjnWXrmkQQ4+o02Bekh94g8sb5smhoF3DFrGrM7MK8un7Ei7JrBHrF2Wc7t07O29BApcKlanH2uGFz8wbjGU2xkIpLw3sc1IaUQMlfdv1rzlsygItssIJaSjo5002cTNlMbZi6BYq04kYD+4lAAY1JlmzeL/74pU0dTobq1h6Y95G44ST1Cpwe57QxsIt/8fj0rz6oVwrCEXFtKDfeacH2QEW/tXkIvl0xWVzuOABx1w7N+d7MNMh16kTyMIwr8Y0mx8REw/39KZMw85kYfcdE1ZE43Ex2Du1FpuDwLrhHrLCybYt94mPKvp72oEAkcSDGc+h3T0cGjaYp0MpRg42qIS39/KwYg8yLyYLR/ohhBiVrS+f1hjimhlD95u/HOE7pOx+sb4eMDE81dnLpk48DpmB5sPsLA/0xnq7XgXPzvcDWEHkufD+QrpW/O+QGRYtKmzDbTdGQsbRPSaFyZwunIRtqkRv1c7oVkO2uCZ4o4NxOCfsC3jiBtjDf9OE2LopQJVYnSQ1R9L/U1ZQfXiRW4ZkdcR0Tlv021MHWSJRbjQ7tgPqf3d5Jd7n9nIVKW/JMdfIPUbngbO12YpYH2w46VVE7vyPC4kQTl2GlnLe58OG0ED6W3oB4Xbgo4t01uVcFb+znErxPh+rrN/io0H32hSUlXsuK9E2C6779poqlp38sCvPfDv/Wv2mKXNsKliaPVS1dK6894eFl+52SgFrvls75yRKv57LnS8csj0JWagyNcaumuKyGwQ+vvqgjuCFWrc87ZQBw/nI0+woyDG30Uf+jEhF3ZLJM49qxS6X6WYniWHQsaYFF088+fTTfnBoCjbh4qr3lzMipz774sTUOnUPtQ16x9hy4NNe6LMeGhN5pGmXgflH/d6LWbQZaeVf0y2io89m205WnFmJsGKYx9zP
 3sLFTiza
 kWh1jg0//XQfmnPgx1Izpk/f34mxeXH4qkJeJjET5rOueZAGYRPKaexoALRXbkFdvmiznl2kwDp35UR3CJqXEmZwHVBLYpqnQTcUl3K1BjykomoK2LEY1kzXDkvuPxPrPSxDM7Wlze8GmOpwN3wIOj3nzGgIb+vn94ihsV9Nh0nc5D/A116wOxWFNkZL8JB6v9dilhyyXA7NFxLlB1DBhJrtjqDzdzxMwiVHaVh2gNeggQQ4cZCY2OYB+SN4VD7P4cqcJxu+aIIrdF+fzCXbu4hU8oH64hfKMFG2WZFpB+M/mpL7PzhB2qwPqbJxxw2q+eYkMPOQNjgI0DWQbb6xo5yv0mAzo/UhbUGlWK8S/tdBVSGjzHpmjUG5bB0b9gk+6aOXwveUyq0qphMX9X+ER5UTiJ4lnR9BBALgNYwOgkKeCt0LZMnVLD+HeP+N5Q8HAxz4s9jCQv1UW39BaWZWitvyNMMkMsAKlCMPqxKXGyQJJdm3zGcN2Z7X4MO5BVHxB270ltdjA9t1kzMdjEy4l+3uKiN84b14JN4xRjQFdpH81IGALxvUF5JYRcsVmZILmNe8/eHZO0s9yU6U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 12/10/26 10:45, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/cgroup: static const buffer in tcp_server() placed
>    in .rodata
> --
>
> commit 947d4b696be551995d327501f3256f685f9a1fd0
> Author: Hongfu Li <lihongfu@kylinos.cn>
>
> selftests: cgroup: stop sending uninitialized stack memory in tcp_server()
>
> This commit changes the 1 MiB write buffer in tcp_server() from an
> uninitialized stack array to a zero-initialized static const array.
>
>> diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
>> index e91bd6f452a1d..d1619b25c1165 100644
>> --- a/tools/testing/selftests/cgroup/test_memcontrol.c
>> +++ b/tools/testing/selftests/cgroup/test_memcontrol.c
>> @@ -1315,7 +1315,7 @@ static int tcp_server(const char *cgroup, void *arg)
>>   
>>   	ret = -1;
>>   	for (;;) {
>> -		uint8_t buf[0x100000];
>> +		static const uint8_t buf[0x100000];
>>   
>>   		if (write(client_sk, buf, sizeof(buf)) <= 0) {
>>   			if (errno == ECONNRESET)
> [Severity: Medium]
> Does declaring buf as static const put the 1 MiB array in file-backed .rodata
> and break test_memcg_sock() on a cold page cache?
>
> tcp_client() snapshots allocated before calling connect(), and tcp_server()
> only touches buf afterward in write().  When those .rodata pages are not
> already cached, faulting them in charges up to 1 MiB of file page cache to the
> memcg without increasing the sock counter.
>
> Passing values_close(current - allocated, sock, 10) with a 1 MiB discrepancy
> requires sock to reach at least 4.5 MiB, above the 4 MiB default
> sysctl_tcp_wmem[2] limit, causing test_memcg_sock() to fail.
>
> This also bloats the test_memcontrol binary on disk by 1 MiB of zeros.
> Dropping const puts buf in .bss instead, avoiding the binary bloat and letting
> read faults map the shared zero page without charging the memcg.

Yes, the analysis is correct. "static const" puts the 1 MiB buffer in
the file-backed .rodata section, so faulting it in from tcp_server()
charges 1 MiB of page cache to the test memcg, which makes
memory.current grow. As a result, "current - allocated" is larger
than the socket memory actually used, and test_memcg_sock() fails on
a cold page cache.

My earlier test runs did not hit this because the test binary is
normally already in page cache when it runs (just built or copied, or
unpacked from an initramfs). Those pages are already accounted to
another cgroup, and a page cache page is charged only once, so the test
cgroup does not see a new charge. The problem only shows up when the
.rodata pages are cold.

I'll fix this in v2.

-- 
Best regards,
Hongfu


