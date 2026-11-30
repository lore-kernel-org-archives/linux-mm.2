Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E128606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muWdjdTK
Received: by kanga.kvack.org (Postfix)
	id 2EE886B05B0; Mon, 30 Nov 2026 11:56:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C5E96B05BA; Mon, 30 Nov 2026 11:56:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DC3B6B05BD; Mon, 30 Nov 2026 11:56:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E1C286B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:56:12 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6F15B40B53
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:56:12 +0000 (UTC)
X-FDA: 85492388184.06.731E513
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id A4B93100007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:56:10 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=muWdjdTK;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796057770;
	b=Zs5goNOrYLVmaz5DAp41OD6hmbCu77D1q+xmtc65xd7pMw+pe5GppGnIfztv/1VfygWBDj
	PsG2QC8tdX/e/VqJGxw48l+VJIzbBznm+3KmCdr8jKmZSyUPaUCViRRQ/WGev9Gk0qRF61
	4O9AmDaHdM5O/xdj8AcHqv7AzrOxZ1U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796057770;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=STSMmcWLdNm/RtHUlNDOlk++wIXoE5vZQ7I6K6+JRGs=;
	b=snNd2j3JgQExyXqXPbOPwcUCUSSj7uGuwI2JFH5Sp6B6ppg2CUizOTSG3/jrtSILHBEkJQ
	594miv4uWz+cyBryBrmILrVl5yJBlYquIb4Y7rb/Daxbc425/SQJmNfPklByjYnM8VpNMF
	YJn/oxEmxggV4cBPEbDU6Jccq14QbIo=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=muWdjdTK;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CA14043637;
	Mon, 30 Nov 2026 16:56:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52A671F0089A;
	Mon, 30 Nov 2026 16:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057769;
	bh=STSMmcWLdNm/RtHUlNDOlk++wIXoE5vZQ7I6K6+JRGs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=muWdjdTKFPEziJCkWkYoyatRVrjJKUpiYoAZMWh/00Nyczk6oY6rnsAffDPk3lHiG
	 7moRT1VHPCM8ynpF9MZK/wX8UohvUyWhTNkbTM6XB4UO4mwC5Omo/ZFxPSegSK/9I7
	 IcWxuKHDzXEytfAig4EAgcB93jBllmp6yrQY/T1Vr+zm0badK1MyUFHDfd7ULa+pC2
	 8zYwW2dTAgevIg1thgUUNcSqNSMreTt9rCVyNs0ViLfwPFpMf6qlbmC8P51K9hvRmF
	 MkDPgP2E6ZbkQqNw4dvtnAYnR437Wiju/QeyuJ0hzFZ7piwz+pUNhbufqrC5upLDTZ
	 FWRiiL9qebZ6g==
Message-ID: <43db6adc-e0f9-48f7-8f6a-a219420a555e@kernel.org>
Date: Mon, 30 Nov 2026 17:56:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Zhenwen Liang <zhenwenliang@google.com>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 linux-mm@kvack.org, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>
References: <20261130125301.211855-1-zhenwenliang@google.com>
 <aw2eTbXIkgot0Q14@gremlin> <3914f4ac-6985-4ec2-abe7-1c4d2d4d8c1d@kernel.org>
 <aw2pGNHhf7v0Odps@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw2pGNHhf7v0Odps@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: A4B93100007
X-Stat-Signature: 5y3w1xkbyj48im9rwcshoru6j81uxf1z
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796057770-847969
X-HE-Meta: U2FsdGVkX1/K5aLE45K1RadasryD4rrfE4G+ovx54R2eGxJY9Yg7T76M9QOfNBoqGeb2vu2m6LMMOfHaoDufT3OaFuQFSVZLUOOPeVw/pQykN471QHDboUEXNBzLRg47xm2M/mrhr3n3Dt6bV+Iw65YYIrjWHIgEULE9+xA+8usgrdwKn/JqyhZU4KxHqFAGMlhmSgWN9GCXmsphvAvJqKZHMxMGlrbZggIeJcE0xmEm0E/aQIK9Sd75QxRBFsk4Wd+8MVuqKcvrbOzT/QY7YYPaCiz/zgSwIOYuvgy8XTwjVOniIO3FgLjE+KlstKcA4N0gCu8UmTqsr3kim5OdnAGhB1a+9M0iNGe5GDU1On5T5JycnePItZYux6ClVZdKJzrwpZfQX0kOIGPAptcYbxrk2pFwg5JyczZnM42hqWWfWbjiKjddKt2gs/dn6YBLUZRuPXGJSzI91cdKoN5p64nOi3wJsw9+Qg8bxmDxaw0yM3/hngEVIw7SZW7TtWGbAOctT1knf2rWfIYMiqkjXifNRjki2xy/7hCAWmgZt2wdbI2DPzMmLYTR60rYy6gaNMbfejwkLKHqNvvheRisIbHTIz+WC4fW4egw8DVxyTfd1dsjf7dw4WUXI0rMoMI4235BPqZVTtCHgudafay/Pos8P+BROhi9if5vC3geTp/GkJPaxfJWK4mNJagyyeQreY3ESDhmO+IcOU1WHAuidTutxFwGLodu64K44BNM2lH0T8yTXhaAnJekGZiXOmbzw2nXSsyE3BTxfYoMJCkCS2FRAJEhgPm5mSGYWJXAFT7VMfr+/CHRWrGd/ar8KvmBzgriQNj2dg4V+SccXbdEMtKcs4AkEwJo8yYNwlg4yj9NdDIVpVCheFqsT7dXRSoeD5mx9M5GqnMK8gqRX1VdKJKd+hGASo2axuAYDmA6/ZL7dPHzG/yYL2n3X919VpxSImYtI9dcJiq+SmTRAUj
 KgKUJ88X
 /6czMuXrDSZgTI6nHCsbYntqI9bGdNWm7hrSz84J1Gix+boEDmKp9Yr19R262daix8l5Ca+SCX1TRYVgNOpnWMdBLY6SAR+WUlHzEAlRDvfMWmJfDB9diaf3SMGrSeOyM3VbMp277SrTgvIx078Xudr+PYnpoaXpsLOKfODwLWr9yHH3cO/EnTnSoKtgmzOkBBYfczGcvqP0guR6ioM0XXiSZD+AzzJyrEWTRFUCjTO4qNwgXtF83d2t61z/7zZWXPzlpquJJr5dU+xaumNvr9YxdynOGPe5PRNF+ug6tfLWm7iPLOryMsffOBAt/ccmYgYAXGg+bUB2QLNS1wx0qLVr0gFqCXowpT3COrlacIJtB1LObz0nEJUKyyvsk1Vg0BqsPSy3N24ZT8mJp7M7joXDOTFzEp3oyKmYIG+n+AR6grkmkJbM7mCcGX7d34rkpuqWRkPenWPavsOYvs8sEe6EC6vPlYZHAAgMBdG4Gtd0W6BFf2Gcm4uX4pfyJ5zheUBx6M7qmPsU4gBSJub8i1QrRbKmBiJY2Qr3e
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 17:50, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 05:48:31PM +0100, David Hildenbrand (Arm) wrote:
>> On 11/30/26 17:06, Lorenzo Stoakes (ARM) wrote:
>>>
>>> Little annoyed to have wasted my time replying to v2 only to see there's a v3
>>> already, and also already taken, but anyway.
>>
>> As my length comment in there spells out: this can be yanked every time. I
>> applied it before spotting your comment on v2.
>>
>> So let' please have a v4 if stuff here needs more changes, and I'll apply that
>> one instead.
> 
> Sorry I'm extra-grumpy today... :)
> 
> I thought you would be reticent to for stable commit hash reasons?

Primarily before the merge window. I decided that rebasing and picking up
trailers is more important :)

> I guess you
> can keep the commit hash but still change things like add tags though? Or no?
Will change the commit. But that's not a problem.

We really only need stable commit IDs for shared topic branches or just before
the merge window.

A learning curve ... :)

-- 
Cheers,

David

