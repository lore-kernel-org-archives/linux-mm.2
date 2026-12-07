Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 228D9606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZVVHGlO
Received: by kanga.kvack.org (Postfix)
	id 459DA6B05B3; Mon,  7 Dec 2026 09:47:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E3936B05CF; Mon,  7 Dec 2026 09:47:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D2206B05D6; Mon,  7 Dec 2026 09:47:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 099DC6B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:47:54 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 90B771C352C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:47:53 +0000 (UTC)
X-FDA: 85517466426.09.14B29B0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id CC314A0014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:47:51 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AZVVHGlO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654871;
	b=k10rDeQRY18du8HoyzmlCdZfh/esH5J36clmYVCYuU+uoIyYyOjT4iBumvRRaNC9ZaN4rj
	2ofV35/dutKEFquss22Mqy3UUSyjAX/BraKI6F0LkMbknNMkrJiYYGRUkVVvx+jRzdo2Z9
	Gu76UJT42/jlj4friwRJdlVYftZs6RQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654871;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=32unxW1SqnphnkzzO9+E9NNuEEgcxKBvQ2BklVFduRI=;
	b=4PvNCR83FWhIqPWHW3NSM+epstFkZYHUh1qcYQKe5SUP/Q+AzS/KrEymssaPl+x+2WVMru
	13w7F0w5lolm7cBh4csVB2fwvgeMCfZGEuWdwiUkWrK1N96GR4oTVcwAcrf1USga7jMa8k
	Y71D+7TjjxZw6K4tLbzHLfXLyxTFi7A=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AZVVHGlO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6881A621AA;
	Mon,  7 Dec 2026 14:47:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91E11F00A14;
	Mon,  7 Dec 2026 14:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654871;
	bh=32unxW1SqnphnkzzO9+E9NNuEEgcxKBvQ2BklVFduRI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AZVVHGlO2z+vHsh1eVOuIWxS40C3PDUmktzFsmi2FNskZI77VVdt/A+jdcYdOkac1
	 P44CiZtmjAeD+GRinAz7t/LKyAaDzs/VgAsO2dSBbwQjRuPMVKKJ5KtS1FNj0Ggas/
	 esIF55OGYuAAkfN1+fiurSDjp9CDPpM5ImEoSCfNpq6djBI0w+atJx1zMmrRL4003g
	 F3ufNKwQgQIaXiu3Yy41YKLPaKbCn1JTBZ0FQBpeoYWCkhWma2FQst1w5VoSzb+F2s
	 puuK2OPnvVYZ2E+yHi707GrKG4oVOTSzyOdfoZOYIZGRsbEP0yv5dVNbIrF9LIZtwx
	 4lMyq5VubjOXQ==
Message-ID: <38be5eb5-3adf-4929-831a-13fdeb582d5f@kernel.org>
Date: Mon, 7 Dec 2026 15:47:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: page_alloc: do not capture HIGHATOMIC pages
To: Dev Jain <dev.jain@arm.com>, "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Rik van Riel <riel@surriel.com>
Cc: Zi Yan <ziy@nvidia.com>, Qi Wu <shijing.wuqi@linux.alibaba.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org
References: <20261129142350.123923-1-shijing.wuqi@linux.alibaba.com>
 <2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com>
 <3eec3d9b-bea3-4deb-ad2d-7ece5b85cf4f@kernel.org>
 <DNB9FFSLL159.2Z1UJ6BMHJ5DB@nvidia.com> <axIeWvZRPpIrmbJY@shutemov.name>
 <f5355d9d-5d23-4b38-9380-f1a3e20496f5@arm.com>
 <axM7NP2_6idNMxQ1@shutemov.name>
 <88b7fe5a-a57d-4118-bced-c0978211b961@arm.com>
 <30644493-e9e5-425b-a37b-defc06026bec@arm.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
In-Reply-To: <30644493-e9e5-425b-a37b-defc06026bec@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CC314A0014
X-Stat-Signature: d37jk6o6ukgmnyucyycd644raogstr1e
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796654871-387899
X-HE-Meta: U2FsdGVkX1/D/OerIROY9yG+9Ku8WKK29jxyRNbt422G/n3B+5JEHOV86v9b+SIOxUtL0qFa+IztWk6oc5XpMmNVWBj8Xs5MUw5w+WuQF/9i0ZZ5ke/oH69BjYyyvod18kOT/AaxB2TSYQY4fsjX1bBHqetdCsP13GPRJOuMcDB0kgJG0b58VX5GLdxpZMnYcNAoq5XqY9SS25FpUfjwexcgCLCf/pvElnn0aqnW29hKZmVk49ZQ+gF3g5QPYkRIDIhD80scu2rab1eFry5S9l/cpiD+Jg6Iyx1TXcqQhGmWToUfvUIURniif71PNlob6vFlwXkrg7iylbLD1zmqtYt4rXhdnthCZBEQrZ1U74Ah+e+/b0V79mizRbvczclCtdGPrbMhrQRAEPIZVItVzGwtS9xoYI7E6dlOpabZI3uVGZmu6yexD4Mp0CwN63zTNT/naWxJKe+Avn/8hEKQtJ1gCtlXFbQqudDLX83M2aBx6S1hKQT55zWpIqX/v09k8RM4ac7pwnQQbU8T0tXeCzTAbKyIedEGCIlsMpsuD5ZWWsyP2uJYrOs2v6ziFXPsbfg2YtmiFY3XI0Q++LUIh4G02BmWUttnENL01pp4YgqqlYTMRrdTI7UVKYPuTnhRSKXJwRwj9tXc8ge2M4jqWGIKa7S/B8QhHFb25uQ/PF+a6WEIlur1E1W88p7MXmOXnQyXYzc/pAxzKSfv0H2JZMskwjVgAtmIKI9bVnoK9tCfDvzO1mwvdBgCMJ9uNO2LDTXW8hktN6eEW6U0SLzdqSK8vw831CcwktyDb/NmrBkKWYc0mGoofBLTUhCWqaka8ZK+8ONSVTJZXlbaubCIQCmwz0FUmX01z+z1d5ruihGNJhLgVxrHOsyMah2p3JeMjA40go//r3K5eHMMDo1VhtXAJAb9qFlDCR8hu4wbtrUl1KQJC4PDzH6QMwb4W2xXl3vd0TXhJheVIGgtCoJ
 dCRgb7ol
 yPY4GH5qKJ2WL8JKvLb0PCfU2H5+Zsw6Ip2r+PQVKu7IAoO2pNDngS+C5KgkhPAnTSbblgGn8mpiz2mSF9/N8NX+Ynu8GiDAf/Q8ifAEAyXVcJ3S7+LatB3CXT2cUP2rbONmQrq77iZMMSjM/mMBwUgpiWAwmSW1I3ruyEk6TsZNUDTK3ozYdfqpJVD1rjx5eDRbn5W3h+naVYpfxsd3wl3IqLzGhmo5FBN8K6vvdnSD0HWB/5oeoHd6oSpnqMWMWOcbnljAGmCtxIOhSYlGYjv3Ji5nnz0ba2pKBy2SmBiD/NVfKAAanBwpQ96LgRoJwaL0w0/k5K3IvT8NufOkUPl8xxnYpnT4DbwdyOAUFw31MPCm/30yvqzn6T0oVmeO5cSQrbxbSdz3AtXT/C3UfO65Y42EcmOEEWYeuoT737rqlbuUUI5GdjQGAJmcr2p8TnmzgIO4TXFvN5hDTiPIOygl4hrF6p0Xlzl3BiPL1rxgbV/bZRdQr9ax02bc0RI0rF+UsfWxpmB9EURWVpcDTpzxl4Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 7:28 AM, Dev Jain wrote:
> 
> 
> On 05/12/26 11:55 pm, Dev Jain wrote:
>>
>>
>> On 05/12/26 4:02 am, Kiryl Shutsemau (Meta) wrote:
>>> On Fri, Dec 04, 2026 at 10:31:49AM +0530, Dev Jain wrote:
>>>> Looks good at cursory glance. You may want to audit all cases, for example,
>>>> perhaps we hand out a page which was not supposed to be handed out due to
>>>> watermark restrictions etc. Essentially, if capc->page == NULL but compaction
>>>> was indeed able to create the free space, we need to consider the cases where
>>>> get_page_from_freelist() would definitely fail to get that page due to "restrictions".
>>>
>>> I went through get_page_from_freelist(). With Qi's patch and mine,
>>> capture does not hand out a page the freelists would refuse.
>>>
>>> Watermarks seem to be fine: the captured page was just freed by
>>> compaction, and the page compaction consumes is the migration target,
>>
>> The captured page could have been freed independently right? Some random
>> free could have happened, and coincidentally it is suitable for some
>> task running compaction.
> This one my bad, capc is a task-scoped structure, so a thread of the same
> process running compaction would have freed it, not any random free.

"task" in the kernel corresponds to userspace thread, not, process. So
only the task vs irq/nmi can interact here.
Watermark checks are racy so if this interaction results in violating
them a bit, it doesn't matter. The migratetype is more important.

