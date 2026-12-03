Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BB26606A698
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CqUsbnA4
Received: by kanga.kvack.org (Postfix)
	id D53DD6B05BB; Wed,  2 Dec 2026 21:31:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D2B186B05BC; Wed,  2 Dec 2026 21:31:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C41426B05BD; Wed,  2 Dec 2026 21:31:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9C37F6B05BB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:31:24 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5B86BA059A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:31:23 +0000 (UTC)
X-FDA: 85501095246.03.8AB648C
Received: from mta1.migadu.com (out-192.mta1.migadu.com [95.215.58.192])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2EAD840005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:31:20 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CqUsbnA4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.192 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796265081;
	b=8Gk6IEqWxVQsUFkWxBdLZmvYIfz9ZxAVxBg6vDB55Qi2b2smLabNccU3V43KzzZ3itEyGm
	GUH4YPntlk1PhQ4IvqFNHBEHctcn8jTjSSuG0cux+KTAxN2vlq3uPTYfIGaXjUO49te1s8
	ERmn1k+SClUKFRAeAYxrXC4elyr55N8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796265081;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XHcNeygQRDl+PHszEIWTcZ1mqlQn8ONbUh6uGAg/h18=;
	b=4lWVSiKOWX4V1fEbDQ0DLRcdtCzzD1HT9jsvdm7no73Ww5fitjKIF8QJtQ6LI7aKImJStr
	kergt2OiPQdnmX7cMEBdfqRArKSqy5OPET27Hz4oQi3DCNuV53D7ciEHNPES7PsdtNbr7U
	kSllrJwS+Hk+0a+UQQ3TXgv44x3jEn8=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CqUsbnA4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.192 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Ev6oPfiXYQr4frTlcxrSFHIU+UELsmXSVbPUna+AkYs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796265079; v=1; x=1796869879;
 b=CqUsbnA4xbId3Gg2Rs8SQB+cZLTeG/ihFWoj1PZjJ9ALzOrKAYHggCAtrdc4FJyUBN+c7dMS
 Kl1Tv2HmX7XQF+MTrx8dJqBQmv9SiTQgsTOa8j7BQzOb2NYTtMyjUFr1owQkZAOg03QwQxeEtqa
 MAkfksNtywuxFbGEwezf8G2Y=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7fdfc40a635e59db;
	Thu, 03 Dec 2026 02:31:19 +0000
X-Mizu-Trace-ID: 7fdfc40a635e59db
X-Migadu-Flow: FLOW_OUT
Message-ID: <b64b914d-ce77-4131-a3bd-1881d498f65c@linux.dev>
Date: Thu, 3 Dec 2026 10:31:07 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/mglru: remove the unused scan_control argument of
 isolate_folio()
To: Chuanhua Han <hanchuanhua802@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Wei Xu <weixugc@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Chuanhua Han <hanchuanhua@xiaomi.com>
References: <20261203022545.505520-1-hanchuanhua802@gmail.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261203022545.505520-1-hanchuanhua802@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 2EAD840005
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: q9bb91n4c9hx9ga1398zceubpjkznjhc
X-HE-Tag: 1796265080-231594
X-HE-Meta: U2FsdGVkX18M4PCiv/5C1Z8eVBluOB6Ula7Vwd539BLPWz8AlRWHSl2+HX1hJL6pGkaLwFb0xElLePz8Ccth09USpxDRtimPpZ6dpKGa28Q6zHAClfdsfDm/QqGksvRbsT86vhmDr/pQEjsb2shTRgmlAT29uDr9vnCgkZTq94/djUlqu4LHEzSnMQcptAlh7V0RO+dGsxwnMNq7swKABeZ39i2S0PVLgI41C2zXUt193kHiatzm1lyqjk7/O3wg4GAbdcbf0hUtaDQoVgoLZosg+YV6n/oWBBqoiVuRu4Tfay9TYzoF0Y5POFA5cOqZZ/eL5fGZWbpWEdgEkAKXvvOB82/BmOanB2z/iOUy964wHQu5uR961jsnLJg0URbFW6eV2Rpg9K0GZiQXduoTc5Q2JWbFca+SieNCSpmNUTOw40mtwrd2aqM5jjITFkkdyKFQVY+vrIG4yCZgOWBJTj03Is78s8fEJCW4zDEj0wgg/F2kzK7UmxO6Erp1iJthKg+uT4vJtNRyd8FEB46h/hnn8YtgbKX/a4Tog8jfr4nYyUwscayH48t/rUcg7gjEauCa++/P7Wd7RKN9FKvB8rgNLpxoNbloH/c6DApbWen85+oJJSJDBqVjZZCOVgcDUOBW+VT+T2igfVXkL8OVb/yPEbmVrqvb47iFV1A/3Shl1fulXJNFb8mcF6O48/RWgC+um8yzv3apkGwhFZoJU4DlyYPhSrUYcu748ejZbZb1InrBAUGLT+NcihcGMxPZM6Dn6yC79I6RcRzLEwHFA7P7hjC9zQ/qfZz2D8SyQKoPYLu8cYugf0tjY4x2yrVx+pU8v8TjYwPT/YeCbhLuYiuILDhJdHDvVIQ5AAHiHpq2qspuHV8d6FuwcQZv0V5LcX6aoiu9zxvCy0RsW88Xd586F61yymb9Wh2UhcWlRXNVPUAiA7p/tj9g5PwZxDkzQyBGGwj7gcdcQ/A9f3P
 6deEv2QD
 0QA/RYPTSUrVlLIy9EynStQ3FjFBdw1DqceKxs3Sy1s1RAGRvaS0NYUZCQgv/TicIcQ3HpU1C5PXI9zNFFi6RftJ7GCK+o8viWSo732L5JxAaI7NgXZ+vPUgJ9hnoVm2TOeIl8UTSjvAUByLg8HjRQG2lY4m+RWfaMRZCj/OiQAsvrQIVo/GnB1zQeBed9Stj+BPVlCmMJ5Ubv9LGztmFZOxpL+KxSJoeW54yTtbMqtnKbvedwsIVpdAKxVkPneBqU0FaI0yZ56UkLq8bUbDZctnO90286pv4rHa11GvWFZgrtD/TndvTUWG8dM9Vo2LH5I4Xg4fW6f4aST/faMLwVHrfwCVibo1zMqcyJ63Gre3Tmw+shPLfujhKSUbqy1gkjCR43ek6FFSIUZ9EPtjHGMCbd1EqmMohYWG7bnEFzxJPXwlL+4B+cbq530dTj8O8bmFOiOgcMZ0oVZ+fE97UcgOxIUn/5/1GoSjJCJT76Df60cyBxz4++mpoSZap1xXGUfg/vi0Q001YOiZ04YEmshbfv8WAsBcqCtIs2XySLNtFMZ+skW7HIw/fITxmpVKUaTuR+uvcAvYu0uE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 10:25 AM, Chuanhua Han wrote:
> From: Chuanhua Han <hanchuanhua@xiaomi.com>
> 
> Since commit acd22fbb9f47 ("mm/mglru: remove redundant swap constrained
> check upon isolation") removed the sc->gfp_mask check, isolate_folio()
> no longer uses its scan_control argument. Remove it.
> 
> No functional change.
> 
> Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> Reviewed-by: Barry Song <baohua@kernel.org>
> ---
> v2:
>   - Fix the From/Signed-off-by mismatch (Barry, Andrew)
>   - Add Reviewed-by from Barry
> v1: https://lore.kernel.org/linux-mm/20261202135055.5703-1-hanchuanhua@xiaomi.com/
> 
>   mm/vmscan.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


