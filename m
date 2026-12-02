Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0C4E606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhVg7ZOc
Received: by kanga.kvack.org (Postfix)
	id DD4B26B0637; Wed,  2 Dec 2026 07:44:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DAC276B0638; Wed,  2 Dec 2026 07:44:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC2846B063A; Wed,  2 Dec 2026 07:44:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9F05B6B0637
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:44:08 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 24369A7C0B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:44:08 +0000 (UTC)
X-FDA: 85499010576.28.8C5985F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 5409E180006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:44:06 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XhVg7ZOc;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796215446;
	b=yJ29+b5MNOA7tS4bTFugw8Wez1sV0qPGc6IHzKn749dPxPEfMGA8yD7Ie+toUsF9PT/GZc
	Dh3Kr+ACzo2H1pvA32/5XkrCXpcZRBw7CaOTUadWqe7ASuAE0g/m+FybacsKI2+7P0c4QK
	OB+kHVAxH3T3WnCVzm2Ej2bagiLKTM0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796215446;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=davNcFAXzz+Wmv6fDrbII/N49TIeETJmhtGHe+f/u68=;
	b=YizNIf1q2eR+5PpnZb2YyfFvLx1YFCnADOGBw5v8u9H61ZQfDJ4mS8jranWkrA7vAa02N9
	kSebCCrYPSfnD0SVNDYJpS5booTkFY4ygPFRaVaqYiN4i38beM6UC9/anRdWH0XIoMRkkD
	cFVGXF5D80Nc1vB9/qqxCqAtr8aUpzQ=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XhVg7ZOc;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3C3D5409E4;
	Wed,  2 Dec 2026 12:44:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04F01F00893;
	Wed,  2 Dec 2026 12:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796215445;
	bh=davNcFAXzz+Wmv6fDrbII/N49TIeETJmhtGHe+f/u68=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XhVg7ZOc4OZOf7Omx4HqFyt74LN0dcZ5yx2/P2WyHAUJCxTEqupaDvgrX1Sqa8MSw
	 9aj71Ib4hIvQIRVL1C4HQmn9WTcKxToZcGs4Tr9tpwXsbrgjCyP+qlV1JnASIHvuNP
	 7r1fOLhrSKHWI1kWImBBZw9JmBHyWoPHdOeZ9V/RTPDbjFdtRpWLcLP8Xtb7OhrVu3
	 xg1wOgTypPkcuC6XDRmBVfDCXKZFQGgi8DZLv1gsW6ODDGdDKWegq+rxHZ/3hSe+wL
	 awtDzDkDPxrvKTWHojgWvkbMCTEKB3ckXDQakzGXDk7MdhtnLgsE1R74GUS7BTpRfJ
	 yrCuS8UL+wT+Q==
Message-ID: <75585a43-4a83-45af-9d13-0056019cb7c5@kernel.org>
Date: Wed, 2 Dec 2026 13:43:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/cma: fix handling of free ranges that cross 4G for
 multi-range areas
To: Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, Michal Hocko <mhocko@suse.com>,
 Vlastimil Babka <vbabka@kernel.org>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261202113910.1412130-1-rppt@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261202113910.1412130-1-rppt@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 5409E180006
X-Stat-Signature: 35q4tuc49fftsht7c1d1z1yd7fxrczmi
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796215446-266627
X-HE-Meta: U2FsdGVkX1+1zEEsX9bnObChSSYQPsuo+n3f8lJzNdxSmhm8nGx7e34B4gtnDTWPzKjUE5fw7KBU1K+Y5M/v75W40LnvBfUN6ZKLfUkPmAoxT53IOtIT3UvZ9f6hOV+lVNUa8q8KN+PhH+va9Yxx5cev/k4/6tdLC2S/nq3RcJdiwi8pUJcUu6RaVUI5k46JZsRetHrEKfBQ0bo/6T9yorWbsF2wTbZdTqdTK8ElnYNWFugT+0K2OdkrxN2+EAQByQ8NvzBAwG3o8/ZrO7f4me57qr/1QBYEigDrH75QcCidaCwR0uYzcH+BKGoZNlhXGzLL6j9+WF2zMxDyJnev/Gvg0DAXIUaavfZJ/Z6qJILpoYgsSmCcjuuWGDgl9Pse/bOwWehZLxhPf9SWtrkTVQ0e6IptN8UTZ8Cc15oFiqXz/fg2FTD2pQEueG52oJWesflTcrhQT9czz+mKjMMOqA2QCNgnA2Q4hPa4wQo+WhkF7upNsVu3+/EJTz+w+KrzOl8/0Iz0lO3IU9i4m7JGcVkDmtNVBLfRt+LHCBFArBWiBqaBCzVsZJjbg2PHOF6ZZpZ4EY2EacG3gjqIJ3y6YiIlD1wNUztU6wClb3RTqwnA2yBlzFYl31fGiZF7ZrlQVr2EpfZ9Be4qNg18jJJyzvsbs+S0kHc+MmfFEWvZcvAfgfrLo9ALKgeCUtS6E9oyvswlQMg4wt40PCPtAlmU3+CsC+qr4Zwd/+ISegopigBiiQymsm0N4QLJPiok9yLg76hqvl+PV2gmsUY8uG4bTqHgXWaSmZf9O5Cg3HsKqtTNVG7CR1bBETwDkCgpGkSUuJbYsFMQBFT6MRVA5oWSHYaPEftaSgDFOJak3drrNAqpK+MjkzH7qE0TVCgwIuYfJNV6SwPEFdtPQ97Q7RSWCV/B057iRvTsRPLI+zGOVcIe3i6xZ/wQmk3mlFY1SD5z9cn/JJux7DhX+WH7EkH
 2h4m9HAp
 /P7jw5IhMRWqEjRAAnt2Mx9Ro1lQVWvCDr0Or3ywM/bYUmOwhXgGVe0jG6+v6I58tHOTw+oAQUzTEKjxlq5zBNmXiCvMrsqBdHi6idEqS8R19DbLtcp3E6L6of6+BWYqHMK7F/RWd7wNRpiFal1QHT7MiHGzep2IqJcc7UdcPlkYDLcDXhAju/YTCqq6PAzwguP3dTeDArPG+4wlRXuNzgNn7MUFuhJYTg1lQ8UfBrLFY/RNOzAYGSK92WK+tnwwfHE/CDGtnw6TdKacVfrQkfmXn5R87VZtZSB7C8hQeoutk42g3R7TLd8mQsNyTwPG8Jq4LRwjFz0gf75WQkr8uy1wwcovUGe/emBhjx4h4xv99f8Wf2YY0kKVuZ9Fcdf0pBwipC35/m33wBnBJzgSD0+FHVxFmjTrcVq3sF0qaZs+g9iKBDjVpicQOAGJp85YRZPapFOk01ICuakTUJNmMdJlOI/FMHYbNV1cE1//KOk/g12grv6Mmj/zN0wG3HHYCnQymzwe54gHVe1kZfaCqJRjmy3qc4BiiGyqh5xDu0PgDRF09qXclrLKYbck+9Tilfjum
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 12:39, Mike Rapoport wrote:
> From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
> 
> Multi-range CMA areas are placed only above 4G. cma_find_free_range()
> enforces this by skipping free ranges that start below 4G, including the
> ranges that cross 4G.
> 
> On systems where RAM is contiguous across 4G, like QEMU arm64 virt
> machines with more than 3G of RAM, the largest free range of a node may
> cross 4G. When hugetlb_cma falls back to a multi-range area, it cannot
> use any part of that range and the reservation fails if the remaining
> ranges are too small.
> 
> Use the part of such ranges above 4G instead of skipping them.
> 
> Comparing a phys_addr_t with SZ_4G causes warnings on 32-bit builds, so
> make cma_find_free_range() a stub that returns 0.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-59c2cbb5-4dcf-49a5-90c2-72f5b734d510
> Fixes: c009da4258f9 ("mm, cma: support multiple contiguous ranges, if requested")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

