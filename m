Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 436DC606A334
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pfsg8ySv
Received: by kanga.kvack.org (Postfix)
	id 55DB46B05B8; Wed, 23 Dec 2026 01:15:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 533876B05B9; Wed, 23 Dec 2026 01:15:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 449656B05BA; Wed, 23 Dec 2026 01:15:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0B7AF6B05B8
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:15:13 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5F010A05D7
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:15:13 +0000 (UTC)
X-FDA: 85574235306.30.52E4925
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 78D0AC001B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:15:11 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pfsg8ySv;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798006511;
	b=E7ZZyyHxeGcNIuJs080oY1XCLOenCVfJ+liJABTYSgOugKHSCJjw23u3AqlWDQHzX+tZli
	RKBKzpXnvmDU5drE+XsfWLI778InFvXt5unbczLVpqXpOw0YlInQJVCKpF7ggyaP5U9/nN
	IQUmyjy/io5O5wAasAeITVnrz40Ka2g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798006511;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aLQRT10ntO6oXa46G6n5WpZxT23CqasIF2gQhKNOLZg=;
	b=dD9fsztz/4MXE/kc9rmU72yGgUc2dMClHvIxWunsge+c18R2lqwdaXPFeZNhZnntaoGJve
	vuf7jm0Ni7QP7uz/9JYy9EivLDpZuA/eQ7UShzfxPIXwPhLGyJjGyOcPhgxCYSxeVjiaf1
	hEfjsGJCEGKAuKXXstlqHuBDyHz6LOo=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pfsg8ySv;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9BD6B42292;
	Wed, 23 Dec 2026 06:15:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E6581F000D9;
	Wed, 23 Dec 2026 06:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006509;
	bh=aLQRT10ntO6oXa46G6n5WpZxT23CqasIF2gQhKNOLZg=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=Pfsg8ySvVLsQ5QT9dTk0HO7u5Oz9QTqEITzBlYsxo2FocegXn/tCAZX4j7vx03V+O
	 rgcCmQsbqIH1ElvMX3B6mA8BjQk5q0A9mJdrpyXv2RSz4NTBEVpZ38EdwttBmXVC2x
	 ZglAhY3X1OUk/RdqRAonmhh00y4oJXSLpji9F83M2nMVs8jSoSZIlBKG0PbVMJSYOC
	 2LY7PxF1mMc9orZWccco+1whXO7ENa02VbeDuxjctfEE9ugUhoqam1/CCSqhhOdPR+
	 mt0xPZhv9L7R/FfZK0EWZoZ6l2rMJ32gXp56KwyrB2u+wPuzoJu2XG+bp7yCWXYqSX
	 0DYvnHgM2bRHg==
Message-ID: <2145fb3e-ddb1-4308-b0b5-391cca951288@kernel.org>
Date: Wed, 23 Dec 2026 07:15:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/hugetlb: mark boot-time gigantic folios as not tagged
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Zhenwen Liang <zhenwenliang@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
References: <20261223053956.168184-1-zhenwenliang@google.com>
 <1e3c8d10-c84d-4409-ba04-773104df7b2e@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <1e3c8d10-c84d-4409-ba04-773104df7b2e@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: by4gxpoinhm7iamycd5onogf68ofh7hp
X-Rspam-User:
X-Rspamd-Queue-Id: 78D0AC001B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798006511-492102
X-HE-Meta: U2FsdGVkX1+WdV8yAYlX+SqBASoJK5USf697BewDSKhuZ+M0TbG4bCQQw72ADgNyrQMmBbNzFxo7gMomkIKMRmcvD/vgZ56TqSeD0BlwRkZ1JBQPhfuhnLDDS1eaFezcHSut5S81O41HtAy13eMe7ICEH+WlNEgwcoYgZ3d9jBmk50BJqIoTAnOs/GF+X1N2oii5lGvPgzgUwzS/EnYMq8JEpDaz4PZTBRWPlL8NZopbtLO7HZqmd5tU3KJVTojWjTAK+VTuqSmLK4fKXkmzuNmOJB87jDnDJe23IAcdIn188Lm3oicB52VPttC6/3iHeHzsqXEJfBCOQ8UF+n2PyvMcbUQzQ61L2Iw3Hsc88cjpoeaMtlH3abFPwIwX0qrsCYLDr4+4yEdhUbbFuXayjDGgtoCE5JDJX9Qjh7u+w6hyr5WHbi5pp771TFOQ0vRd1xyPCyGAFYSBBdTo7f3ZxrH/0d/A4jGuBRAXIqT4ZONR0MD0xoi08D8JBYJMlO8rjjMEt6GoUq8tN6M0IMhDTo5sCv/Qw/Ca25OWkIidXY3pfIepj1HIMPrGKFb0JzayQJjbaQtBmuw+Yy6QdTp1Oelvyf4D/oLjEvrlA2PFtVNukJTx81AmmVHM7Uef+qLh2Sd3RF+3NvuHcpmwv1HR9it0qMHihCa2Hnq6f9bYfwRSG2115udHS675fgPzgkk0DMj9QLBr4tM3lekh/3d3jjuH3feCvMVa+2/PcuamzBUyGKYgDhVXjwGoNLK4m3fPAlmulDVkZWzfKxvmJwDwIv0crr98NIsauVo2Fkk/WFsb93zflICW+dTWvOPXCxtQ4unk0M65IXjjv2MBperitNU8D9xzyf4emFv9ZvZcxgXniMWf7ElNCVRb1NpJB6NunTq3ZN3qzJXlyfGVnmAZWDhsyxxvbl0l7Sma+5kSbkUb2VSnkoy+1VInToAHheKHkM1hYf/yvvmIDXe6eJH
 YO0m1GJI
 KFUH6KYCUj+0xTuegXvsfvFPkd0F2xBgEZNbECXko7Oqz+MCWkPausXDx/nnCB34a4vwwP15hFaUNTsO5BBtE5Vj8OK5eWyipRmzGN7k+nE0v17Tw1IXfL57pcrJfaDHMUiFENrcSC08MpdpalTX8Ctq+QNCoQ/AHbyTqbolEokuwKoYHFSqzFDDzPNUp74IzQYMsWuLnT4NX3qR5DvHWjwKVbRHOHhIXCBrH6VMWWXz5gSf1rmAgDbmKy9l4ruPZKpX6fZcoRO3p0sQuEwx7nH0V2HVknDcdP1/LCz1OaVk+x5O9Xz7XQbeyh6fQ0reTH2Zw/qiSviRiA29xjvEQk7PM8jaDRs6czpfZue0XKZWHcPIoWQ85D/h/dRHmEzNllZFdYSq3txrkbUHGWHzqQV0ESTJ0qwdC7gfVkh+RwSSUYubsRFCP6e1Es+6iP2scqjs7/19i9ihwHP6VMY1dQy31RF61lmudkQPG509nzEPrgumk/YjP6pdaRl9jYD6I26tU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 07:14, David Hildenbrand (Arm) wrote:
> On 12/23/26 06:39, Zhenwen Liang wrote:
>> Gigantic folios reserved from memblock at boot never come from the page
>> allocator, so their allocation tag references are never set. With
>> CONFIG_MEM_ALLOC_PROFILING_DEBUG, freeing such a folio warns "alloc_tag
>> was not set" in pgalloc_tag_sub(), and demoting it warns in
>> pgalloc_tag_split() and again when the smaller folios are freed.
>>
>> Clear the tag reference of boot-time gigantic folios, as
>> __free_pages_core() and init_cma_reserved_pageblock() do for other
>> never-allocated pages, and clear it on each new folio when demote
>> splits an untagged folio. CONFIG_MEM_ALLOC_PROFILING_DEBUG enables
>> early page_ext, so the clear takes effect.
>>
>> Reproduced on next-20261217 with hugepagesz=1G hugepages=2: shrinking
>> the 1G pool, and demoting a 1G folio and freeing the 2M pool, warn;
>> with this patch neither does.
>>
>> This problem was found with AI-assisted search for siblings of recent
>> fixes; I have reviewed the analysis and the patch.
> 
> There is an alternative fix on the list.

Ah, no, that was about memory allocation tags, not allocation tags.

> 
> ... and this is not urgent material [1], so it will be ignored during the
> holiday season.
> 
> [1] https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org
> 


-- 
Cheers,

David

