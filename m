Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 889B3606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FN85TgQ4
Received: by kanga.kvack.org (Postfix)
	id A0A9B6B05B4; Mon, 14 Dec 2026 12:35:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BBAE6B05B7; Mon, 14 Dec 2026 12:35:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D1106B05B8; Mon, 14 Dec 2026 12:35:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 689E26B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:35:51 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EC03DA048B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:35:50 +0000 (UTC)
X-FDA: 85543291260.04.72A2148
Received: from mta1.migadu.com (out-11.mta1.migadu.com [95.215.58.11])
	by imf19.hostedemail.com (Postfix) with ESMTP id 8DE001A0020
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:35:48 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FN85TgQ4;
	spf=pass (imf19.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.11 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797269749;
	b=CZxAK/LqyOkF7HpuXiSERUteZLp9Is/+VSlNDaAEZz7hiMEZk+m3bFhAA/Tsnwefsq3TCw
	TI2JbPhVK28OAPZhZ9svdIUtPOaSABrmaMokMVplQW7Czu0NpFJEcdeYqj5L1P00LPwmdj
	PoT0jmCmky+5nD9TzypL82Ga4E9zqco=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797269749;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dFT4u4B03chrxorJ4DqrjWqFzpCmhHEqsMzpqWS6WsM=;
	b=haF1O4kDh+//S3u07kZv1GiKpaE4KGwZV10+uW5ZQ8u4VGfoYtI4qm6R5utf5JIXiqSorT
	UQppomgXUeTxlyDScBUPYdy+8ANR0nK78NyrtIJ8foLqq+zj/QVmN/l5LdX/Hip7sTqmKz
	J+/QbybkGfqPHjYBDuxhQJhNGeJQFlo=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FN85TgQ4;
	spf=pass (imf19.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.11 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=yLcSCpRJZBXA3W+U9sHRniLByD4Ut5nS3tKPldIsGJ8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797269747; v=1; x=1797874547;
 b=FN85TgQ4RIFDUjb8tL/tqqDh6iLs75fUeeeSSHB+HBh1H0qNY9d29nobqCfka7LcRQfpYK1z
 /U5vp7tSRxtkUytX1Luy4OGolha9vSpthuxUb9T62m/gtFbqPv3Oxd5p+912hYCITzHpUaHj4Om
 DbQwZDnEBHcO6wrasNsjbVcM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1a55576a76499148;
	Mon, 14 Dec 2026 17:35:46 +0000
X-Mizu-Trace-ID: 1a55576a76499148
X-Migadu-Flow: FLOW_OUT
Message-ID: <8d7fc9fd-628f-4415-bbce-11f23a7ca378@linux.dev>
Date: Mon, 14 Dec 2026 17:35:45 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 00/32] mm: PMD-level swap entries for anonymous THPs
To: Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, david@kernel.org,
 chrisl@kernel.org, kasong@tencent.com, ljs@kernel.org, linux-mm@kvack.org,
 chenhuacai@kernel.org, ying.huang@linux.alibaba.com,
 Baoquan He <baoquan.he@linux.dev>, willy@infradead.org,
 youngjun.park@lge.com, hannes@cmpxchg.org, riel@surriel.com,
 shakeel.butt@linux.dev, alex@ghiti.fr, kas@kernel.org, baohua@kernel.org,
 dev.jain@arm.com, baolin.wang@linux.alibaba.com,
 Nico Pache <nico.pache@linux.dev>, "Liam R . Howlett" <liam@infradead.org>,
 ryan.roberts@arm.com, Vlastimil Babka <vbabka@kernel.org>,
 lance.yang@linux.dev, linux-kernel@vger.kernel.org, nphamcs@gmail.com,
 shikemeng@huaweicloud.com, yosry@kernel.org, qi.zheng@linux.dev,
 luizcap@redhat.com, kernel-team@meta.com
References: <20261214172425.3716147-1-usama.arif@linux.dev>
 <312F6FC9-E9D7-4093-9751-8B094FACEB34@nvidia.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <312F6FC9-E9D7-4093-9751-8B094FACEB34@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: i8up6muecgwzq9edtt8dt71wi8dgbcyj
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8DE001A0020
X-Rspamd-Server: rspam01
X-HE-Tag: 1797269748-626348
X-HE-Meta: U2FsdGVkX18SZc/Q/k4cxDiWrzLaNxe+NBaeL5vDkxACI0EXvjnmsp9R21r9DjytgsNqASdODXBi/jN19yrsj/9m5pgENFqDie3e8Gyehoo7yeoXtzDRQsfGiif7A/gd53QwzI4E9CMpVSC3XXDTpST7TdKOk9M8xnNbru5V4TMLZxWkQkUtdd8a1L+6Ft3GSG3lh0YS+TE35dLKyaVIFSZ2hBEBC2dTBc1J/ixTngj1SGht3vxlONxXLOJ6Rf6ROoCHX6EX2MxzfGx3w9HdxvhVvMDc4XhY24AMZ21Bf0TcchpmdHNxPVFMqE6bjtaEB5Sq+hM8X5LO/gyNTrHokXprYh4OJ/Rhxqkzx8wlCjFuLnAsOPhLxRJLdTVTE/PU/ZbOpnoHJ5m+xOfV+Wpa/zKUaxAVKOQGLF0GQfJnQhOAC7qyYxcVBDeqdzW0uquiFJJh/xZsePBEshUiv7MwozT8smAcuEDrVmIco8QqDgdeqI0zof+EXFcE6+L/d01dsM0zM9LezWmS95ljkpyepZirZmIxMdAVNeB49ZAS6m1/XpibpwDu/pvN9A16G3cE1pRyxjQgPTCQxPExgCpJNtBtA6tLi2QGMRd1zyP7+lDfn+KBd8ImF/VbNvfahYGA7rjIDs1y6X8Xoq/sbqL4YGd9YwvfCsjejTQTCojWRtGkV+zcNMVAChqed1ERkysX6vRh9/uWgXK5r24yObk/zlZsDee227HccAjXm9WkCp09QwfQUaa7lsTGPVVXuy8wpjw1+4TWsoKiQwK1upGSOC//3mdndR+m/Lm7Nx6gR52g0d4OFzEORmy/C+QVnfE1GGCqG6VwZ5SrMv3o3ufLyMA2lVVe/Wzw3TSk14so9HphMMe1dyb8+dfRG81Fv1FF/Tdht6B7GzOnXmxygGssoSoex1AHAg6hJvz7+cPpyKQPduPzojV0uX6p2qmMJEzAgZN+XC5s66eznNlyCkz
 9JT7fj3Z
 HxqXKxiaXPXAVoodORysr9ULrED5DhXsZj2RXFYJLYa8sRTOd0jcvZimsBxJYb4YYPirF66hmLYT5gFye4aYU6SHfNU8x9zYE6lIGYUhDOcZKXy6a/+uU/sB6MFOwL+lBB+2ogNIJGSfLfgiW6mCyFIrdoH1vjFrif03RimjrYrdJEwJgU2HDunlnaXa2h2iOIdPpP+JdtVOyrOONpCdazLEqqS5QtuXH34/zt/wN00PpEoVYL4em98Z9WuJJnTlt3Oq1m6xS6U7Xr2bbKf+ArfRoWo+RDZkUh6DLhLh8qwUHPtipTxNiwgMctAGcaMQcqn0e+YT0UokexpGVK1QhRdQ6j7MWBtuu2SGLx/Ulv2PcEVggtDn140iFHzQQi/Hbgvl/sKfl62+jZcZwzU9hpjgC5fyZaAl94vPlq/6Z0xOl8hi4MsvCXkGtdIaGJCGJgaKYP4ldf/zBLfnYrfJKu7EpamVYn4v7zjbzTir7ezv7j14=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14/12/2026 09:32, Zi Yan wrote:
> On 14 Dec 2026, at 12:24, Usama Arif wrote:
> 
>> On Thu,  5 Nov 2026 10:38:44 -0800 Usama Arif <usama.arif@linux.dev> wrote:
>>
>>> When reclaim swaps out a PMD-mapped anonymous THP today, the PMD is
>>> split into HPAGE_PMD_NR PTE-level swap entries via TTU_SPLIT_HUGE_PMD
>>> before unmap. This series introduces a PMD-level swap entry so the
>>> huge mapping can survive the swap round-trip and do_huge_pmd_swap_page()
>>> can restore the PMD mapping directly on swap-in, without waiting for
>>> khugepaged to collapse the range later.
>>>
>>
>> Hello!
>>
>> The fixes from this series are now merged in the respective trees.
>>
>> Are there any objections to me rebasing and sending this series next week
>> (with sashiko feedback addressed) when the merge window opens?
>>
>> I know we have been in firefighting mode with all the bug fixes but I do
>> hope we can target this for next release.
>>
> 
> Sounds good to me. Thank you for working on this.
> 
> I will be out from 18th until next year, so my response will be slow.

Thanks Zi!

Yes I imagine most people will be out, but just incase someone would like
to review, it will be there :)

Happy holidays!


> 
> Best Regards,
> Yan, Zi


