Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A402606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 03:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eTcTZDSQ
Received: by kanga.kvack.org (Postfix)
	id C25EF6B00EF; Mon, 28 Dec 2026 22:04:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDDD06B05B0; Mon, 28 Dec 2026 22:04:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AEC7B6B05B2; Mon, 28 Dec 2026 22:04:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 837806B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 22:04:09 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 439571A0802
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 03:04:07 +0000 (UTC)
X-FDA: 85595526534.18.9D13125
Received: from out-56.mta0.migadu.com (out-56.mta0.migadu.com [91.218.175.56])
	by imf03.hostedemail.com (Postfix) with ESMTP id E36E420015
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 03:04:04 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=eTcTZDSQ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.56 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798513445;
	b=8L13QgOrx8VDdXYZegPLRcRQstR0w8NsD6tkeFApngT9X5DDlvY4JqcW+T1mjC4DvaB1W2
	7kaApumZ7iHkk6P4zmJA9d/kNmkTYADXkcY5eyr4hZyNTZt5YZyv+JDTk2qI9OK2eV4rtm
	V6+oUfuCfz0rhwNnvGG68f5eDVwUsv0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798513445;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I+S9hSNQGozTbwrLZyoa/hRE31bQQ27qbj1Eh8cDWOg=;
	b=iXefjpV1jBo30Ufyt+aVnV+c0QPIzMAdQa41Hrl1ICE/cUG37euMdtneSYwpxLnBdEbKyW
	fpmYgfCG9bY4wfcKu26XcQOKT9IYGBbH8aRTOzWRekuRevAKTJVCL1WZBvzSpyyExrZ/rp
	Nr7zJEPx/Y2ER1wmzzGXIVbYu3gEimk=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=eTcTZDSQ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.56 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pg8WTob37F5wVjJUnEp3bX7xAOLWkkXELzuVDcwaRqg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798513443; v=1; x=1799118243;
 b=eTcTZDSQtqsN99CG/73xfKpqsTwUffRPhlGeKQvxubpdcOslKq3YFLlQDuzivlOfXGBYTd/F
 ccLgt+16drpGXlmD5knpMBGpROlgWcJvtVhH92eTOCUc7jtAikblkVyvjm5jht9oC6VhjVyt++Z
 VK6seGjj6pROcyL9W3GpE12o=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7e17efc744c2c278;
	Tue, 29 Dec 2026 03:04:03 +0000
X-Mizu-Trace-ID: 7e17efc744c2c278
X-Migadu-Flow: FLOW_OUT
Message-ID: <3eb3e796-a3cb-4900-9f4e-b2a060f87fc8@linux.dev>
Date: Tue, 29 Dec 2026 11:03:59 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: shrinker: fix typo in shrink_slab() comment
To: Xingbang Liu <liu.airalert@gmail.com>, david@fromorbit.com,
 akpm@linux-foundation.org
Cc: roman.gushchin@linux.dev, muchun.song@linux.dev, linux-mm@kvack.org
References: <20261229014918.2637623-1-liu.airalert@gmail.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261229014918.2637623-1-liu.airalert@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: jd8n3qxtgrrbsn7k6j4yfak9jh4wuab7
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E36E420015
X-Rspamd-Server: rspam07
X-HE-Tag: 1798513444-114181
X-HE-Meta: U2FsdGVkX1+g6LDzYFUrSBf9L2hZYU6xYxloAuo0Znxa7Hnqj1RLYABtDOC65lCaKVaGViEDs1lYjgNMlTce6ZW4CcgKmZ2ao1t9IT5y0XUWPC99+iC8rCMX4K0Jhi+qdyDVoyAYeqquiqIz3nzrFLmC7qX6j15ns2hZlf85lVz7rjh+yqmr5wM+GEP5sbqK+F2TMeZctTMl4b52Dit7ZhZGBIc3h36cBHJWt5zE8hNrRcq7gIRz63hevqwGacouWvWLFUgABkfUkh6iDtt+M4deLfupsRidvhzyXoKstaKiCx4q/l2JYkF7Kvn+Y2Ie6P1o+7opvCr61UpVfjGiKv2RbqWw2DW5dHG7+gPm7sPRb/GQOtuLU/uzQOuYT6bRQj18GrG5zXIV0XP80VOU2f5EGbL1o6kTlZ/gA5gX8Xjm2icCz7zhlSOXVyUu9iQ4Qzp54LoQiP4G9CSgjkGK3MdOASX0toLej+g/sedmwbI4XQucfPNZgiBiLxl1OyQZNi5WBFnNlb5V3y7bQwEOIfWwkRHGKLpA3mubg2OigqhcLoVUmEeBw7aFCOeICJfwSI7MHvsrRD1IZhnd6ePUy7HPW0LQUEce8wYFakvNl90gSp8YGpLIf2380f1DukxGnHEhXGlEYpFizdBRj3BgeRXfo1VL3qDKeYIXDAHcHQzQCf45SgD+XSkWdDqZyz3L/+HPtrmrnQ1UCr8lze+8BLtX2wqk6GzfjWjQlK8E7Q+wUjYy28tNe5e9R7e8nwib2dCOk8qR7D+rUgYornrqhQUm7sDVFfmrhNatSdC/xM69TXTBl/3Oe9tBnkSHbsfAQ/mtm2MX8eBnHcdQ8BWv8T1gHhqwJFtK1Vkt4ZOwSSjBeKKO648kpe2w680IWu0JrKonBSSdtyjy70+5d8eiLWe6aoFVbxNtxzI1OYxy18C5i781ihK2HF10jFoQdbaThTM/K3UhQ6j477TXHPN
 ngT14vrr
 g06mj+UlDOZTNliNqaVTyGFuF/ZuQ4+qB7564DACgLVQe8eZtpkOhzxrJstS0bA1mMsabLCk5y+F6IuOoHqwywBJVwyy0IJaBI2y0MitleWE4b+FAxsizqFMKifHqVjfaXATybDDr6blbsXrukYZaUa/Z4kSZfJu4zrsH84Sp3d2dIsolryC5blmqAIr27pI7pzIGSb+XqqIrRURduEsGZ0SoQu0ogMwHZqQ5sKJp7hW/XwEsMEflnkl1O3OWtAIG6Ilro4YPEWPMGMkSYuiTYmXNh066eIHTHZFrk/AkTZ1vXZ46IwyRh+9opgvXpCHgOnBtjEbZnpYQpHuCeI+MO6ut4Cp9OYYBoucm7m/WAgs7uZ5k3R1Mo0y1iuKzeoOH4iG6wd1aEC/HvSM3X0owYd23Y5HB/Ty7GtjJIBc+SxepRUe2MYL+sav+nnrr3TfxUMN4E7Gq8BXQ980M/d3ZjTVTNuxuklZYRSqtNfNuNnrQQEI5vrjqknmfQto9oIljG0/1TQH45pbjOxGFyhdp/5L6QoqZ6wSqtns64bopSABx8VZC3/XC0+kKhAoykyrW4Ns+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/26 9:49 AM, Xingbang Liu wrote:
> Correct "setp" to "step" in the comment describing shrinker
> unregistration in shrink_slab().
> 
> No functional change.
> 
> Signed-off-by: Xingbang Liu <liu.airalert@gmail.com>
> ---
>   mm/shrinker.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

> 
> diff --git a/mm/shrinker.c b/mm/shrinker.c
> index 4fbdade6d2f6..ab10aacad010 100644
> --- a/mm/shrinker.c
> +++ b/mm/shrinker.c
> @@ -649,7 +649,7 @@ unsigned long shrink_slab(gfp_t gfp_mask, int nid, struct mem_cgroup *memcg,
>   	/*
>   	 * lockless algorithm of global shrink.
>   	 *
> -	 * In the unregistration setp, the shrinker will be freed asynchronously
> +	 * In the unregistration step, the shrinker will be freed asynchronously
>   	 * via RCU after its refcount reaches 0. So both rcu_read_lock() and
>   	 * shrinker_try_get() can be used to ensure the existence of the shrinker.
>   	 *
> 
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7


