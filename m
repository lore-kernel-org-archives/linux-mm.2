Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0575606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7HABUhR
Received: by kanga.kvack.org (Postfix)
	id 261AF6B05B9; Wed,  2 Dec 2026 07:09:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 212906B0608; Wed,  2 Dec 2026 07:09:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DAE26B05D0; Wed,  2 Dec 2026 07:09:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DBA636B063C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:09:08 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 62F7D160299
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:09:08 +0000 (UTC)
X-FDA: 85498922376.22.5F9C19B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 88A271C0004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:09:06 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g7HABUhR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796213346;
	b=uLyNsFQ101cVv8gihTY/8I4QkIklJh7UCIN5fzMH7IASQrqMdghzM5LVj07ntSLM0pSQIS
	22yRbiJyidf3HtcdGK+ciVQBKJCC+85GLzz5fNs6s0TmXpkPOgH9vkrxOdX3Zy/z0zKGYI
	hH84SfSvRm1oYHVtYKrDMOdIYK+zP3E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796213346;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e+s2JHZMFTq5l/IYiJtbOP4ev987okE+eXCsd+QQgSw=;
	b=W/y6r7Ax0jNfZU3HhA0LcgqazGfDGNfXH/DTG1tKDqBiwtArYuQKvjz8FkD8OiLXT8khPR
	cgdFM7g8TbO1B8864tout/YvZGDDCUcfkhgVvEB2hKi7w2TwTqrEAPOXP3MJ+MtlUh0oe6
	fTWCecJIv+Ef8J7OP5PJxNSXwsyN6yo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g7HABUhR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F26E060141;
	Wed,  2 Dec 2026 12:09:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AF281F000C1;
	Wed,  2 Dec 2026 12:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213345;
	bh=e+s2JHZMFTq5l/IYiJtbOP4ev987okE+eXCsd+QQgSw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=g7HABUhR+qnA1qfZ2WgQICpBgIX/QKRQpbSP0sfE1hP2WmIQCMeF/C+8lpOBqwDs+
	 FumyPIzYOKqdFhBnYM+K9/3saHFyIXcK3mUh90LIlD21Bcm2sXrRj6QgmIIPNgUzjH
	 GRX+UsEwro0Yudt9OFZLMrW2Gu0aYXmRkgiJwJyLec8KOWWzIidaw0CL15fWYVvwQZ
	 SldgS394kTrpZetHqOhMoEBHrEhjcmxV7F9XQKkLj6HdfxoEdkOTorTuvAsec0G8jF
	 l7fdRDqwzKlilJaNXVHancxZfNZU+vjc7TsUD/YcDe5ivaSRV22jRN1TZrHt3X9hgm
	 VJnhuKN2if4pg==
Message-ID: <a851bc6d-2ccb-474d-b37e-37f2a88a1e4d@kernel.org>
Date: Wed, 2 Dec 2026 13:09:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [patch v2 0/2] mm: kunit: complete the 2009 mm test suite
 trifecta
Content-Language: en-US
To: David Rientjes <rientjes@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Sarthak Sharma <sarthak.sharma@arm.com>, Johannes Weiner
 <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261129212551.1812084-1-rientjes@google.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261129212551.1812084-1-rientjes@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ur9rt5mmyxjheg3a11zdwdhwu1849e8w
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 88A271C0004
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796213346-417892
X-HE-Meta: U2FsdGVkX1+ZHOjfA07nWMdoBENn4ZeU4ANwoJS01LuGrwCvj0ce3QyUzLctcIuiYf+cnS7VuC9ojuAocsAJ3dyARNTo1FcT1DF8xYnnGEqMipWvg+fUulh7wdIQ0CSnI8NaWWUdJnEEsa9TTdLzdf2sqFHQC//sXEyWcW445EfzdS3RjLvpEo2JBdMrraEygkGFIeZK2G7HKzYYOaHw/Pfz3zq5pZv/68C5NKBahfCbEX4ZRqV8NOEO1KifqDIE3uC7OOPtR4aeSy6qbnE4X5Eq7ycnscveksrrRFF9Lxf1jVWOxS+RvCrkAqSPbY6gR9wKUNmNWjG9zp7RnTsdaJsFIKW1UZ+pRg2hU9e2S/7o/GTXZybeHWupryhuUxpyWIpqtu7uTJ6AVQeiNhIqAeBvkdnFgPqX/s8QaYDVFNFEsDD3CthnJmCt+rJh/nhw/Hvr+agXQ+/kC4rWKUb0aYkBeyzYYLf6oweS2yXbTLuRMvFwYOBodwo7DIdv6AnD5SEhLOO7f71WdC1+aqnLo0iKfOX9e59OqOiUOWPH3uKZIKktSvDTeqtx8gGK3MAwGTapOzslN0EqGTGCTR2AjjoWqRKe6nh8kVcEzg/IGUM5IXsaO8diPV2Ts+oz8pNZF4p9E417GaQXsRYQaR6u60zs0HwBC/rJO3PxHkMwioGiPp+dQ0Sa5soT1FjyRMBoq8BXNs71QkpykVm7LtBc3WAFeRmwkCJiSb2KU8A1kInltO3pMdIm8hIOs2BgJGPhGIKruNZTIMw+V+dfao0QeZyTRUt/bruKK9Re4yjHXz0f0MxOVVLXoFM1boY2BkcZqYdT+ZlNX5PItS7hk3orJvY/96lUkpscSIcn6LtUEFXpgk4il+pA9bI3KIuxhLX4cjlPtHTGm9F6FJFFk2OuABsBJ4LED+7cnY0FRLwyxukHv0a/Xw6Gx9Z536O2ixeV2xCXRlJAcbErlsZEw/4
 bdA4S7u0
 bIwp5XQ1gIhmuehF5NZA8hhwWLoUNC3Bl+YMTUIYvwj+TI0bkwlIv+8y8mUCdvqld/OnopPKlHGm4zyaYF2aYT0qYqlagQbHYfTVLkvHnYQsqSoohzsudDmxAKj8haI5YJSJZEdEIsEF9Lro3JwMm1jL7qyHlYb3VQQyK28RTQyP1qRUJ4OA2Q9YRzoVf7QPjNHVhGYd+Zr9Hcw003aBUM+w+RvHNnWEZWuMKW4Iqmwf9nT0iRQJ+sS/aAjDaoD5OWaGMWg11bSPr8VUlouQLaVUz0zrAwKwTeJH0hsejA4a4XEyhqk6M/gl3EY8cxgRewecI/g+EU9OE5S7l7C32dE2090s1oGfWl/7kj/MomdXBCX13NZB0Yi2sea05OR+EQNuYvI10uTUgcn3/hoSGyrKRJSKTDz87J6f3UxQu0dy1eVPWE/dSHkit+bDtzyh5SmaOFE3gzbdELbUS8HApKOkkik9bwFOkUBsiDDrlJ+yl2JY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 22:25, David Rientjes wrote:
> Follow-up to "mm: vmstat_kunit: add synthetic benchmark for mm stats"
> staged in mm-unstable.
> 
> These are two additional tests from 2009 that we've been carrying
> internally since then.  They were converted to use KUnit just like the
> vmstat variant.
> 
> Christoph Lameter (2):
>   mm: page_alloc_kunit: add synthetic benchmark for the page allocator
>   mm: slab_kunit: add synthetic benchmark for the slab allocator
> 
>  MAINTAINERS                 |   2 +
>  mm/Kconfig                  |  26 ++
>  mm/Makefile                 |   2 +
>  mm/tests/page_alloc_kunit.c | 490 ++++++++++++++++++++++++++++
>  mm/tests/slab_kunit.c       | 614 ++++++++++++++++++++++++++++++++++++

At least for slab we already have lib/tests/slub_kunit.c for functional tests.
I agree that mm/tests/ is a better placement thank lib/tests/
But in the end you'd modprobe slub_kunit or slab_kunit, which is not a great
way to distinguish those.
Could we call it just slab_bench.c? The "kunit" in filename doesn't seem
mandatory.
(analogically for page_alloc while we're there)

>  5 files changed, 1134 insertions(+)
>  create mode 100644 mm/tests/page_alloc_kunit.c
>  create mode 100644 mm/tests/slab_kunit.c
> 


