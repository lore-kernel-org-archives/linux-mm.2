Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BACD9606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PqyaOcrO
Received: by kanga.kvack.org (Postfix)
	id 8E0586B0841; Thu, 10 Dec 2026 08:36:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 890786B0843; Thu, 10 Dec 2026 08:36:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A6456B0844; Thu, 10 Dec 2026 08:36:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5773D6B0841
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:36:10 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DA35F1406BF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:36:09 +0000 (UTC)
X-FDA: 85528172058.29.A0BF9C9
Received: from mta0.migadu.com (out-70.mta0.migadu.com [91.218.175.70])
	by imf13.hostedemail.com (Postfix) with ESMTP id DE17A2000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:36:07 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PqyaOcrO;
	spf=pass (imf13.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.70 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796909768;
	b=yAoBACxfT4ldIULyZCP4G6PU6yV0X8IcwHVOeME8WvAtft6nWB836qWpQEHETwM/kw2Co3
	cLOYwT5EvexxdixdV8LTV1fNFd/fWNMn89OzzPNhfGdWPICzJLBbzdbOZLTHqjnBRw+RoN
	fBk2Tyh1V33S8FfWQwfydVKKFPQCJeI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796909768;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xS9curuC5GH9c6A2FTL9qqc0ocwf/AlPJ/5Zzw5RsvA=;
	b=WzprcFSHdvJt3x3W3RRo+8VpbMyZBOjVBNItUcp7fdotMvXXl4A3MBXNUkpTSiPuursCz1
	aUxJHtSF25mbzF/3SuYZz8GbmvaHnIXNpIjS5tgzjN6N/3ANfJ0dh9pOQfU4VNs429hgKl
	eVjD2GOaGaf7rwDI5q4cuLTxGMVMDx0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PqyaOcrO;
	spf=pass (imf13.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.70 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=8nerkOj/mu+FvYrqQbYJrSC3gVnwnLuPvNlocVtlU4E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796909766; v=1; x=1797514566;
 b=PqyaOcrORHNCDS8ZTFAoXUnszgbd5JQy2RnhgM0HmvuQapbOvJn5Vur6y1Y59R1D+2wdJ7o6
 /PqWHLMhiTR7U5u17X+3f7rLPyr7B56615hwPBtN+aDT0o+81audXIBQDxvNrABDuKAcqR2nURo
 36J5F13DUDKjhLHgNU7frt4k=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id fdba723e614dfed2;
	Thu, 10 Dec 2026 13:35:54 +0000
X-Mizu-Trace-ID: fdba723e614dfed2
X-Migadu-Flow: FLOW_OUT
Message-ID: <3b70e3d6-35f7-4183-b939-3be4729c2048@linux.dev>
Date: Thu, 10 Dec 2026 21:35:50 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/7] MAINTAINERS: add vmemmap optimization reviewers
To: Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>, Lance Yang <lance.yang@linux.dev>,
 linux-mm@kvack.org
References: <20261209113010.86993-1-songmuchun@bytedance.com>
 <20261209113010.86993-8-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261209113010.86993-8-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DE17A2000E
X-Rspam-User:
X-Stat-Signature: 7z9eu1xnc117c6oiix9whwxujucc8o7w
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796909767-511149
X-HE-Meta: U2FsdGVkX1+Wwt+FolFdsOjkLVl9Zqn8XZqNhlSYoCc8GMgjMTFk23bHfobRUqW+Pf+vH2btE7YBqAOSN5a5zH0Fn32pvAuEg8SxfmcefBBwp29c8L0lrjcXWgfhAqBQqfF9b0SV/3SnU356R2DCkklyNbdAcMyf6UwGiyK8JxeR8C0tUZxMiSv5YVJvFVX5cQC/5uSwcYDDteUp3h+kTrhcUGHAFGTA1aMYl+NDEO9v1eTpif72gb2sWjR2+z6MuZjvUKRmJafSWZ+pPWnz4gbRTJ91dbxAqd8mpVBTrXQy6VIcoQQYW51+00+qb92cHTAk1KL5J+Vc6GUgchpsaLdL4ehbCvdrIZLiqfwwOxqZbFBcp35bfJPU48iy2+pnQhasoNKEO3G37EvOzv1Hn/Y9XlTVNcyJyMSg6QrfzD6egdX3BSwSqF1H3uLwD2Vf3ZUl+mui5LjlG5CgFlDri4Gwr3UnONnJ2tXR2l6NxW4T4duiJbBVD9pE9IhtXOb+dFf9/azmN/O22WCOUPilYfLl8Vlt/A1Ru4L149lTnKMb9JVZ7H+VsSmbKAybZxyvng/hjzhTReC7SXbLJFu5yIPVDdhF/G9A+lqWsCctnV1lrjLvFXApfgEFCkLKmIWfB/HXxgILZfGX+XBjPJlcno4n1asJFVYyTaawS3B6KgreO+kyZA8pqpLRQZH7kJu5IOCUksQqant4qpp4d3713nkrGTQE1nhjoJM+/WMJPxFdx9wIV3EmS5/U2a2iy9KcCI6Ao/zmPpwQaBi7REF4QcRTExC/IlyuWVudYVYmh9yMbxxB4luywOVG8W70XOMlPopXNkXFyWUYCLeChNmsaN/caPWhGzaQlZzZwoCgOmK4+QXAYTKAdQW4W2QwCqLmfIWdoml4VEwD8Xus1ktRl4PP2OpgdaNRb+1dX3JhpliN0+ybrhIBeE5jQqOU9K1Vq3vobiFAPzPBE1XFk8J
 ScOlmPzc
 /yIMiizQLJerL4S2xTu/H5ahB+KxZlgdqJrFqOuvrT9U9TT8l+zr7oKrlnt1jgglODc2GmUCD64yzSYHWVUowqyCqKK92+ZtzYy7n+Lau+iEfXqH2Mo0Fh8fJhSOYP7kwtfhzLxa1lu9nD6+HGrb0VzHh4T+B8bzPnlD4fwftdgRu1NoBQLwFkDv9AtPwhJTjLS72NS/RhrNy3C8LOZx5WSRHKP4vh8nOw/2Czl7iSuYrdikCn44AcrCSUOlekkhGj9dndjVf8PjwBf/aTd/JDofr+ow6kmOW4DtsZEFtmhv0EHGXUx6cBq5wZT7CpS7suuxzuNJpS706YK0VxTP2wXcCHV3XZeH1XuYrCknpFcpOclTyc/k2In7AGDFfTHNKn7hxkDcSe1pRzWJ4WLl8QdeX0415aBkLjkNHcavZeIecX19mB2y+e/BQzpKcDct41BLZxh/UxcfZLHdKU+3zIrkxwM+gmT4LbsMPSq/03D9q+1EKLcJ8lKwhW3WcyjKFWAhBb2KRpuvyfpnsFa0Ae5L7bPHf8ef5wQkVwuEOvxSXcKjRa2+5CsuCRMwECFx8PdjUrILINZKtQE47Ju74IvkfbA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 7:30 PM, Muchun Song wrote:
> Lance Yang and Qi Zheng have consistently and actively reviewed a
> substantial portion of the vmemmap optimization work and have agreed to
> help review future changes.
> 
> Add them as reviewers to MEMORY MANAGEMENT - MEMORY MAP, and annotate
> their entries to make the intended vmemmap optimization scope explicit.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
> Oscar, would you be willing to be listed as a reviewer for vmemmap
> optimization, given that much of this code originated in HugeTLB HVO?
> ---
>   MAINTAINERS | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 422447e55e88..ff2c2118be79 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17616,6 +17616,8 @@ MEMORY MANAGEMENT - MEMORY MAP
>   M:	Muchun Song <muchun.song@linux.dev>
>   M:	Mike Rapoport <rppt@kernel.org>
>   M:	David Hildenbrand <david@kernel.org>
> +R:	Lance Yang <lance.yang@linux.dev> (VMEMMAP OPTIMIZATION)
> +R:	Qi Zheng <qi.zheng@linux.dev> (VMEMMAP OPTIMIZATION)
>   L:	linux-mm@kvack.org
>   S:	Maintained
>   T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi



