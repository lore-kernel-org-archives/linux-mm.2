Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D154606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 07:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Lm21JTAk
Received: by kanga.kvack.org (Postfix)
	id 43E2F6B05D5; Thu, 10 Dec 2026 02:22:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3EF386B05D8; Thu, 10 Dec 2026 02:22:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 303B16B0660; Thu, 10 Dec 2026 02:22:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0EBCF6B05D5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:22:59 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9A451A811A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:22:58 +0000 (UTC)
X-FDA: 85527231636.29.2DF40C3
Received: from mta1.migadu.com (out-225.mta1.migadu.com [95.215.58.225])
	by imf22.hostedemail.com (Postfix) with ESMTP id 8299BC0008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:22:56 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Lm21JTAk;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.225 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796887376;
	b=8CJIfXHuvmKN7iEwrqN590mBqFWenxzvMMlKIjMmND6cba9uwcsZT03pcUp9EAcHq01ab0
	B0Q31yCDcV2jkwQKnzYHkg+an1Qc4J2CXs9gZYYlV1pYXSksuUdzTEwaPqJboVhYxmw2dU
	gOwSW56t+VRBUtKAwlgvVh0pyhMdZeA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796887376;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EGYN6Q5vXhzvCHAviy2zLpYlBeuXyTQOGxTp8VPa0Xw=;
	b=GvxeVD014CwaL7PShWSFRI3wDPek7CRL51JmqYIBDkqLLTo9eFMd4uEybdkgZlg1vYUV+m
	OQKBY3U0GEVVBMvdXnjvCTn2DskhoE55x+Dc9SKVPwy6xIJ3vnDn1WfkRBK70vB+kf1Idi
	5Php43ChjqAwbJ7OJBVZlgFT+8C5Uug=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Lm21JTAk;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.225 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=/Og1Ivulqr717/ne38xJZPHAv5YMGC9G5/qxAoT2ggI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796887374; v=1; x=1797492174;
 b=Lm21JTAkHUyX2V6MAxCp23wxomijIhB7ZnNeLvGCP3jPT4jtiUHPcpHxUPAMGcc0TOwYtK6D
 6hgS50bquR0S0snfRYWm4YD9K79zNsLbMWkuvvLG9lLOdQNVRqE/H7dTuKVE5EJNvz7NxSFtsul
 VEShIrfpaaj6uSjVET3M8Om8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5bf460582d0f4e69;
	Thu, 10 Dec 2026 07:22:54 +0000
X-Mizu-Trace-ID: 5bf460582d0f4e69
X-Migadu-Flow: FLOW_OUT
Message-ID: <96924240-da8f-4c18-a39f-76d672ff16e2@linux.dev>
Date: Thu, 10 Dec 2026 15:22:46 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 03/10] mm/vmalloc: fix a typo in the
 __vunmap_range_noflush() comment
To: Uladzislau Rezki <urezki@gmail.com>
Cc: Suren Baghdasaryan <surenb@google.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-4-hao.ge@linux.dev> <axkrUIjwIelxPTPa@milan>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <axkrUIjwIelxPTPa@milan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xkhyhtqh4ifxtrgcaohw5o4stw9omcqo
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8299BC0008
X-HE-Tag: 1796887376-990659
X-HE-Meta: U2FsdGVkX19E2r6FUw9MQcMbX4s0zyQ/arWu0qYwH7f+KrJuA0hYdTAJhZPb+FLWGECjzpRXhZ4l4KLiJf1geoTvwAm00UZF6Ot8cYlQqrbS2t1F8Cqg3Cp3Itsv5nV7OMknI5XH21ABTb82oIXxTMyYGR6snXrk2G7CBskTmWDobElTAxYgM91VT4QYXfc9QQdzVMiD5XnhOFU5rLgXzO2QGirxt313xZ3Gbh4hsJMiQtPethRIVXTPSIdY3AGIt7qEDD6NDmxVD0yoGSfnbtDEhwfOHWUGzs1yrdq5bigKyyQ/SIT/STQQpxtvbpA2eDLsnHNjBUkTiuP3vhC4mXZEqPbkoSWwZ0kEF+zmR3O9beW1gLqmnyWh8nh6nn6eEHPB7QPIbeyedHxWnQK6bWlVdU8/5tX5j7GqXiguug9zLsSMqbXyIfUrT/PbA9sQpCxbebHJ5yzYnf8vDM4ATV81D0jnp4FWv75nVepsyoWDHZ9A+AO/+9wnUo4ey98iIzNN12l+u498ehslAP3K1AcZ+qazdf6YDzCQiZDJRHOHVCMd3yGaVb66g9NNvm1YtquLJTxdzyqXHY3N99jKKVp11mHefQYYG4GQDOtJ0bWgA9iQS2LbHxoXAG9W5ZSo09DOLfaquHvQA7DLjMhQC6+krGRKeUNgpz4ssVGKawwNyyyosi9PL+eh5H2R71WLLAQm2OJk3f1egRCFMqLmv6KajeL6n1PYpHqHN/PcRIApuokyP6dL1n51HmeVhJzPMBHo9bkTGq4K2ibk/DKM3SLfqDOwX/EgTsZ3JupgdHnGiDRvpi3ipUoMZZbRb0fAy5FehWzHM2PF9vkWygVG/AptoZdaISqql+EdnbD2QePrQBJ6d1+z5KN/u6eC5oynQQ2qyGUYb96Z2uRdRfAQwQNyXf2u8RLKV8YrwAWcxH7W9vL/VVR4MIxudIXw/6rcnvFammknAYg6cgAbGHk
 rwa0qAUT
 F8lYNBXJZtt6XdJpNSiTOPEMCgc1LwP3EqyQuBJwnIEI2PXI6jPF5nzxDbJMU96b5Z5vcY4cNMbLDtGA+GYy+sKoGBBB+0N9OcsagtTdzc9UDDjB6lhqLKu5Ha2JwmjSa8s0OC5CBY2cXlLDxPN44zBFwN9mA4746Zv9DqCsGBVuT9kmgFQ1NuB7hdXo7q5hnVrtb+DvLciXZlg21Xc6SfnpMQbAogrDH3zhAbiSE88/SVrwe+ePcQXoL8epb+xN5TP5V2v3GTWQb9flqTK9oK/2CCa4exDkOiG0Lgdh50+cyYHnP3AsWKhVf48gkSfhLyZfApYO9jmGNGJRVzyb1yx0xtlCaWNO/rVPa/h+pT43ie+SgJROGk0JezWvpS30s356XWFYnKeCd4aFQiauhpWe6W2B49OqEswBc1wTzOJEy+G/PjuYo/5+2naSw2zbsTvN7ZbU3zgMuz4dA86dKBdpWyVK9j0JRQL42w/+36mDw3dhziUudCfgDpAF53GaHBtyR0ihW5j9O55ljsNdvI49milf6Zb6Hxxdiv6EXN23tXYNYldXUUkrZCbM+7CJCmZ+J3apLfRd+waJxC8fAB902/6KqIWHNIhIHOyYtnIPp8aF5QQtIgCZiAwuDVyf3NcygBdBlUobrSwwaHfLA97T9mA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulad

On 2026/12/9 18:20, Uladzislau Rezki wrote:
> On Thu, Dec 03, 2026 at 05:27:21PM +0800, Hao Ge wrote:
>> The comment asks the caller to call flush_cache_vmap() before calling
>> this function. flush_cache_vunmap() is meant here, the old comment that
>> commit 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range") replaced
>> said flush_cache_vunmap(), and Documentation/core-api/cachetlb.rst and
>> vunmap_range() both use flush_cache_vunmap() before the page tables are
>> torn down.
>>
>> Fixes: 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
>> ---
>>  mm/vmalloc.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
>> index 1fe81a7e617b..1580b2c72727 100644
>> --- a/mm/vmalloc.c
>> +++ b/mm/vmalloc.c
>> @@ -506,7 +506,7 @@ static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>   * vunmap_range_noflush is similar to vunmap_range, but does not
>>   * flush caches or TLBs.
>>   *
>> - * The caller is responsible for calling flush_cache_vmap() before calling
>> + * The caller is responsible for calling flush_cache_vunmap() before calling
>>   * this function, and flush_tlb_kernel_range after it has returned
>>   * successfully (and before the addresses are expected to cause a page fault
>>   * or be re-mapped for something else, if TLB flushes are being delayed or
>> -- 
>> 2.25.1
>>
> LGTM:
> 
> Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

Thanks.

> 
> But Fixes tag looks odd.

Ack. I will drop both the Fixes: and the Cc: stable tags in
the next version.

Thanks
Best Regards
Hao

> 
> --
> Uladzislau Rezki

