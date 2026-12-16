Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04838606A324
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 12:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z31ZtofJ
Received: by kanga.kvack.org (Postfix)
	id 263B16B05B9; Wed, 16 Dec 2026 07:57:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 213DC6B05BA; Wed, 16 Dec 2026 07:57:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 129776B05BB; Wed, 16 Dec 2026 07:57:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E83066B05B9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:57:54 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 775DEC06DC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:57:54 +0000 (UTC)
X-FDA: 85549848468.06.53423B1
Received: from mta1.migadu.com (out-243.mta1.migadu.com [95.215.58.243])
	by imf24.hostedemail.com (Postfix) with ESMTP id 296B7180017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:57:51 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Z31ZtofJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.243 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797425872;
	b=dh4qliFlzHaErmFi3d3C5uNp5rVJnF3Y05zE9xdDlpHBscEUh7UDfDc5MtbUGSa4na0wNB
	TjxqoDXsl4mregNkuoBwAlujEZNsBtJP5aqkiMigVD0Qf3faSPzZtFpIRA9Ij4d90edKqu
	4sPVFOCbT+r91d2bMLVkSuIBacn5N+I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797425872;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Bqe/+Fs+fUbGg6hGBGKDF5Yo3iHQIt8zBCmNwEZB4Zg=;
	b=Ux1NxgGS3Khg9fKHAQ2Dyc3/I3pwWTT03OnKZUBghkhtRNA+DiPAxNZnYIKt35wqHz209/
	PTL2Nb5vTiwJSSTYMnNATTyxga/lOokpr/B67oWHvK6T2TJihEWn8iiqk/qFF7nNFYSVA9
	fjxgQ6WoK2TDTBcfrs+ieIeF6uuhn6A=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Z31ZtofJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.243 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=X/md9qt5QDRIp4UqUm8X3JS1WacdLJhvB+//78YWUIU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797425870; v=1; x=1798030670;
 b=Z31ZtofJ1jdN0OgYkznrBd9Umsb0UWThMVtCHpzoBfDIFjSUzTub1deud0gJKjVMcu5HpsLA
 qQD5cS/lUwdq7/Zp9w7cksRxFugrL71IT4TmOeDkVzYn0q0bhgqORQREefPr/qYAaD7U9P8SUij
 dTItFrcXKADJs4QN8s8CalgI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2e63be081ea9da92;
	Wed, 16 Dec 2026 12:57:49 +0000
X-Mizu-Trace-ID: 2e63be081ea9da92
X-Migadu-Flow: FLOW_OUT
Message-ID: <76e8151e-6ad8-44ef-a9f9-7fe3ce0f8e8f@linux.dev>
Date: Wed, 16 Dec 2026 20:57:29 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting
 memcg
From: Ridong Chen <ridong.chen@linux.dev>
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>, David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Yu Zhao <yuzhao@google.com>,
 Kalesh Singh <kaleshsingh@google.com>, Suren Baghdasaryan
 <surenb@google.com>, Charan Teja Kalla <quic_charante@quicinc.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
 <4c75cd3a-b8c4-40dc-a029-6e23fbfdb6f0@linux.alibaba.com>
 <a7559979-0ec6-4220-ac96-3afaa8583ca8@linux.dev>
In-Reply-To: <a7559979-0ec6-4220-ac96-3afaa8583ca8@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 296B7180017
X-Stat-Signature: nx1d1skd1p87swzyo95x7kwxsstcj7co
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797425871-846747
X-HE-Meta: U2FsdGVkX18a1oWTUH67yN77PFjS87TpDPlbX75IIp3nVJpVadM3Nvr8TBHLiZ/2BDyC8oAr/UhYjT4wpzNMXlnR/SIN+Azd2oiBFcBQ2yV5q1RxJ8zhiCw/TCHGaDSowjvaDAADOi/u3uoW09tPTuB7HYiG3UCKyyEPIFvso7+e9nqRlUXMxO2y5Xj9o97WEFnphJFG7pn/P3C01r3mklldcK3lg3i/XWW1ol36dq3zwLRLbpsV6oXPU9hIgQykswybhVTwL467uw7N5c8JfGY1Fl8fLdAgtdg1yo8uJLPODqxUvOPD9OZ6cUQpcSWOym1MmTtjJgM0QZUsGt5Gnan4vZl5iCa3O/nAnNcxbHhghjdH+Qzqe4sBI4sanH85AvytbAuJcL87WPjvFV8bezptE8ZQzi/GS4WSYrCYIGkluQdeNFaMkVIGoBJug/SaFO22uXypy/ttopnEy3mPMbLjZQksKrvwkGWTlq6Jd2WwXsOwTTRUs+LO6veXIZNTdPkE/5QzSxZKOLkfYJ1FHZQ4bcqnOsB7KiwLDx1NdxLHiFmpvqDAUMlabDHayVMN6mSojys23MAEy1EbCFD4g7KEv4LYS9IicKM2g4SwIrQNl75fbekLbi9eBwnXbdQsuNEbYezJrNo1AcO2AjDj9dJ5TMVpOKpcby00KwascEwnD2nu61fxgv9UY3AV9qN1b4su5ABAUiEbtESsAmKmZFkyAtk3uCnkLe75p7rVQMcEHET/6XzFoBDD+Xze9K/x0RyUq9UOqTDkV/woQ/Eq5rh1pypjnZ8KOCr7K/7+VXf8usX9Grp0yqoLzzV1Bea6uNMKAkqWupSbsEpESHOTqMqZ1CbQxalp03M3Vj38QwGJHHbEaA/XjqPwey0rNqpIAlvd5/ABi6TKlVuzP2ag1HuR8PGDLJvgPax75SuMKK98pWpGsP/0LBaYAD7rIr9IOy08gYjxZnkoFm6T4yc
 otBsk3Vd
 MfqYtygKzjtUyAG8ldZ+VYEOxCK48BSdtpgv4Z3LQ/r9KlU9Qmsnd6u/gwaOyU/iUB/mytAvpupUHCW97Ys1UEJB/jagZ4Mj8N2/9qZtnwoLGlGhIMgQIJW4WimIMU7/1Qg94RtlNVhwAEz+UM7Oitw3/KTOw4ujxXni0pVWj9T+LFgtetaNybPA6s9g9s8a6LKRoeddQ2x7EFEylI7VyZruAFh3rTYzJmC6pRivbXPpLnIfrqeIKUZRpLHcxdrOQ+zT6LROoazm06iJb/4Wsh8eSTxvhJzYc+sAF6APOpxRh0fufnt2INALF+R3sPg3AoHyF5y8OVnanme0z+PFcfyR0dB6CGSTDd84V+pq9Sww2iTEjSuWSjI/4YoZ1dysnPcvPqaAQp70WV7aVjyu6ZhmGAkgUQ+i/VG0p1wMS7W4h85iUpT89FRuYnuql0oDRuSeJHYNOjJNMeqz27CY71ek5wNPbZz4OKzR9/2dXOX5VeknyUtjVvJG54jLPk0wOSZzUMm1d7HqMCDSw1qSHfj3WMa4V1RbEWJ06
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 8:28 PM, Ridong Chen wrote:
> 
> 
> On 12/14/2026 4:11 PM, Baolin Wang wrote:
>>
>>
>> On 12/11/26 3:36 PM, Ridong Chen wrote:
>>> From: Ridong Chen <chenridong@xiaomi.com>
>>>
>>> lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
>>> decoded from the shadow entry matches the lruvec of the refaulting
>>> folio.  When a folio is evicted from one memcg and faulted back in from
>>> another, the refault is dropped from the statistics entirely.  This
>>> happens whenever file pages are shared between memcgs, and also when
>>> the evicting memcg has been removed in the meantime: its private ID is
>>> gone, so the shadow resolves to the root lruvec.
>>>
>>> The classic LRU accounts the refault to the memcg that owns the folio
>>> now and only uses the shadow's memcg for the activation decision.
>>> Reading a 200M file in memcg A, reclaiming it, then reading it again
>>> from a sibling memcg B gives:
>>>
>>>                                workingset_refault_file
>>>                             classic   MGLRU   MGLRU, patched
>>>    A kept                    +48648      +0          +48643
>>>    A removed                 +48648      +0          +48643
>>>    read back in A            +48648  +48643          +48643
>>>
>>> Userspace that watches refaults to detect thrashing, such as Android's
>>> LMKD, does not see these refaults.
>>>
>>> Account the refault to the folio's lruvec before looking at the shadow,
>>> like workingset_refault() does.  The per-tier refault stats and the
>>> workingset handling still require the lruvec the folio was evicted
>>> from, since they feed that lruvec's PID controller together with its
>>> eviction stats.
>>>
>>> Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
>>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
>>> ---
>>
>> Good catch. But I don't think the right Fixes tag is 3af0191a594d, as the 
>> problem already existed before that commit. So I think it should be:
>>
>> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
>>
> 
> Hi Baolin,
> 
> You're right. I built ac35a4902374 and ran the same test on it: a file
> read in memcg A, reclaimed, then read back from a sibling memcg B
> (with A kept or removed) gives +0 workingset_refault_file, while
> reading it back in A gives about +33K. So the refault was already
> dropped there, and 3af0191a594d only moved the counter before the
> recency check.
> 
> I'll change the tag to
> 
> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> 
> in the next version. Thanks for the review!
> 
Hi Baolin,

Andrew has already updated the Fixes tag to ac35a4902374 in
mm-unstable, so there is no need for a next version.

-- 
Best regards
Ridong


