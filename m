Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A1DC606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 06:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SYRoe25g
Received: by kanga.kvack.org (Postfix)
	id 4DB216B05B0; Thu, 31 Dec 2026 01:14:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 48BA46B05B1; Thu, 31 Dec 2026 01:14:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A3766B05B2; Thu, 31 Dec 2026 01:14:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 08FCB6B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:14:20 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9E72680CDE
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 06:14:17 +0000 (UTC)
X-FDA: 85603263354.26.5AC3521
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8757F180005
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 06:14:15 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=SYRoe25g;
	spf=pass (imf06.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798697656;
	b=6VlbvVvicP7LsyGrjptcBJ9dtz13OdDAVufQHMLqSylPC0wYU+OCkU3Fh/0PBO+Cn3A7fT
	aYrA6CgIdg4qIJGKISkod/rXXqMbe5rOatRT/8imFLBPcvdWo6/zRx5rETRkOTHX8KjgYF
	N6DwHoVWEENLkYC4PNLwX/kN/oXSbHk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798697656;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=18pES211sX2glj3B4xKekj8pqyCSJ8T7r/XVPya6WGQ=;
	b=CIqcldWkNNscBoubvYCLG5RWCuPb6ePR8sIUVsmGSbDaBJcGe3Xn7kPZAwfd8Db7/H3zIO
	ZzT9dyJl2nxwsjarA3Ebzyognp8obLk71JqyvXSiSfgPBjSo0/IPzE3xDtJgyoy73fUh+4
	QzaVJXFVMETcXghcSD27oWAJb84fEo0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=SYRoe25g;
	spf=pass (imf06.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C6479497;
	Wed, 30 Dec 2026 22:14:11 -0800 (PST)
Received: from [10.164.19.63] (unknown [10.164.19.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4B3443F85F;
	Wed, 30 Dec 2026 22:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798697654; bh=K0GQhBBqTWcOJTFvB32fSVsW6H4dUMcBrOlhzDCy2H0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=SYRoe25gYeLdt3uYuArSRw8YTOEsWDOf3rTnINTFT9zpO13ZWBhx+1IdXhoEz/+i2
	 xeSD1b0EXUZQti94NaDdfZz4HGidvUGeBvurXW39nhL2+mOjvSb5VYralBropu5ywB
	 uFMQdH8dscx61FcNgyts+yCOgrdlbrA3k9BStVlU=
Message-ID: <0c622c58-3e17-4e30-9890-5b4665dd8cbc@arm.com>
Date: Thu, 31 Dec 2026 11:44:08 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/compaction: check MIGRATE_MOVABLE freelist before
 taking zone->lock
To: Cao Kai <ck@hitmux.com>, Vlastimil Babka <vbabka@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Hui Zhu <zhuhui@kylinos.cn>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261230123826.288731-1-ck@hitmux.com>
 <20261230123826.288731-3-ck@hitmux.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261230123826.288731-3-ck@hitmux.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8757F180005
X-Rspam-User:
X-Stat-Signature: pa65yrhufdybmd5pjby8fsdh5p8cdgzq
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798697655-977106
X-HE-Meta: U2FsdGVkX1+kSoLL03AtZc3yaR2pxpSC83n/Ew5V2SjcP6GYa88swHGu3DmalYqTESoBM2yU8NVD8rG9QfvmSRvSD/RAuck4i0cMH2JJqJ8szJWWHfYiGmWfXXiY9S3QBh1vOCDTcp8hAgxGRGRE91N4PlFT5P9aTaCzPV0DHLJStFbEaONHq6o6SdGEcTUCMwEGo7Mu7TkWUIG1VxddbDkuS9gX/e+ISC7wZ0q6eJIf7WVQDteSfZHp/OYUQ0KG1Yzhg0WtqOX3KLRfSY9yLq1VLboB6xyZ5g0U/paKRS5ao66fenu1qS7ifnUkSmYrPy0OM7kGIM5Nu5QpXri58B1x8sZNR2B5XdY1xqoEKrF8LE3AzKXU4jPivvQCriwOCs2JOL6jH9/voF6GyGdh2Gv02VzYMw131adwHX7KFfVK3cxMq6pc0jp8c3Yn/zco7guI6aCO0oFsaYFVXFDszLIgQLUVu1eqiZkqJTHQGrRs7yegbQCKPI13ZK6yfo3AD9+jZ1s6K24PqvGRmUJ/OvHoAL1XSdOu+bkDgUCVsu2wyx01qIZRfrDup7HwOkk0zzkLNRKBIpJm53te277wPDm7276bqCKpUN9i/j6Q9uVENibM7qTcBdY2PPh4x/vB2rxHRpXOQLqewdcGR/gH0UmT4oaXndiKyLY1Ab5xcLp81mquXlFVv4QOvW5gbCaqPhLWJP/NvCKKhmaX3szJ8+Glvv/frlFqVBIA7PjcXXUYeIdJs1QQ02ZSHCcU95rBPJwf/mL8xXQ5DFJgiei6VMqMzCppqSA9GeszzAfcWy7jExf3zshGCOVZyTF9UN/euUdfhW54xdH4WKQ8PT1G6BjazK5hCDispp/tiWfZGC6ogLYFtox2QM383z/sLGg8u3KR2Cryc2oUfIE4FHhTW+1HkASDJ4X1U6PRQhkRfgtcxyDQ6k83ZfPk7GuOr7teMqgjf2BdXSuxphzlSAB
 UrsYPVwZ
 7qnLX+NA2SK1HUAC+ziWkQq6nV1fPW22fZExhHDptN9mlwHBKZQRlRkje9KrbmquzVap2Cy0XRH2WggTQRpOXPcN1WVkhR2YWDXPbYoyLtUig7CDOXXghwueXheWKUdM3HN3upGz7L1ZPmXAwLIG9Olc+8VXe+Hw4ats318vlkWLtP27KoYaOh7ijS5Dm2jOHpLoHrwOWJIWwyiakii8rBZdkoSAiYMyqUpDuMJw5aYjOynJBe0SbvkrpJwtpuiBrtLouj4nV+BDA67PhrF6iOdKnhp+0QBGG6xtkhKehjjRgyMcuzMTy+c/3IWdqVWcMbgn6JQelEHTV6+2cGTbo3Yzg97SdubrYyyXp1j42PjLasQjFjmmvsXDMgBiZcdgZ9QCWldKF9LDnB8E86gwzsaRG7RfcBq8BuCsulX78Sp67NF3FPw/DxBnwZimHYlw4scMPgfJarcuu7nAoz7ahx6+U6tm7HWv1us9o6riHvxF7QtPHK/e2RU8Smw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 30/12/26 6:08 pm, Cao Kai wrote:
> fast_isolate_freepages() and fast_find_migrateblock() currently check
> !data_race(area->nr_free) before acquiring zone->lock, even though both
> functions only scan area->free_list[MIGRATE_MOVABLE]. When free pages at
> a given order exist only in other migrate types (such as
> MIGRATE_UNMOVABLE or MIGRATE_RECLAIMABLE), area->nr_free is non-zero and
> compaction repeatedly acquires and releases zone->lock only to find the
> MIGRATE_MOVABLE freelist empty.
> 
> Pre-check data_race(free_area_empty(area, MIGRATE_MOVABLE)) instead so
> empty MIGRATE_MOVABLE freelists are skipped without taking zone->lock
> and without touching area->nr_free, which is updated for all
> migratetypes and typically sits in a separate cacheline on 64-bit
> systems (verified with pahole on x86_64 with MIGRATE_TYPES == 5:
> free_list[MIGRATE_MOVABLE] sits at offset 16 within struct free_area,
> while nr_free sits at offset 80, 64 bytes apart and thus in separate
> 64-byte cachelines).
> 
> Keep the data_race() annotation added by commit da6d4940b75e
> ("mm/compaction: annotate data race for zone->free_area[order].nr_free"):
> although free_area_empty() uses READ_ONCE(head->next) via list_empty(),
> locked freelist reorderers (list_cut_before(), __list_cut_position(),
> and list_rotate_to_front()) update freelist->next with plain stores, so
> data_race() remains necessary for KCSAN. Any transient false-empty or
> false-non-empty reading remains benign: both helpers are opportunistic
> fast paths where skipping an order simply tries other orders or falls
> back to linear scanning, while a false non-empty read merely acquires
> zone->lock and observes an empty list.
> 
> Instrumenting both helpers under fragmented order-9 THP direct
> compaction with unmovable/reclaimable slab pressure (1 GB 4-vCPU KVM VM,
> linux-next next-20261221) shows substantial lock avoidance where
> area->nr_free != 0 while MIGRATE_MOVABLE is empty (skipped / checks):
> 
>   Deterministic direct compaction (720 MB frag, 5x 1T + 5x 4T):
>     fast_find_migrateblock():   586 /  1,033 (56.7%; 1T 62.3%, 4T 43.9%)
>     fast_isolate_freepages():   471 / 10,464 ( 4.5%; 1T  2.4%, 4T 12.7%)
>   Deterministic direct compaction (760 MB frag, 5x 1T + 5x 4T):
>     fast_find_migrateblock():   965 /  2,504 (38.5%; 1T 31.1%, 4T 47.5%)
>     fast_isolate_freepages(): 1,252 / 46,599 ( 2.7%; 1T  1.4%, 4T  4.8%)
>   Concurrent THP + slab churn (5 runs):
>     fast_find_migrateblock():   227 /    812 (28.0%)
>     fast_isolate_freepages():   153 /  8,237 ( 1.9%)

These numbers are unreadable, what do you mean by 720 MB frag?
What is 5x 1T? What is 4.5%? Please explain these.

Otherwise patch looks good to me.


> 
> Signed-off-by: Cao Kai <ck@hitmux.com>
> ---
>  mm/compaction.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/compaction.c b/mm/compaction.c
> index 42e490d36..2a1bffcfd 100644
> --- a/mm/compaction.c
> +++ b/mm/compaction.c
> @@ -1604,11 +1604,11 @@ static void fast_isolate_freepages(struct compact_control *cc)
>  		unsigned long high_pfn = 0;
>  
>  		/*
> -		 * Opportunistic lockless check.  A false non-zero is fine, we
> -		 * inspect the freelist under the lock.  A false zero is fine,
> +		 * Opportunistic lockless check.  A false non-empty is fine, we
> +		 * inspect the freelist under the lock.  A false empty is fine,
>  		 * we just miss this order.
>  		 */
> -		if (!data_race(area->nr_free))
> +		if (data_race(free_area_empty(area, MIGRATE_MOVABLE)))
>  			continue;
>  
>  		spin_lock_irqsave(&cc->zone->lock, flags);
> @@ -2040,11 +2040,11 @@ static unsigned long fast_find_migrateblock(struct compact_control *cc)
>  		struct page *freepage;
>  
>  		/*
> -		 * Opportunistic lockless check.  A false non-zero is fine, we
> -		 * inspect the freelist under the lock.  A false zero is fine,
> +		 * Opportunistic lockless check.  A false non-empty is fine, we
> +		 * inspect the freelist under the lock.  A false empty is fine,
>  		 * we just miss this order.
>  		 */
> -		if (!data_race(area->nr_free))
> +		if (data_race(free_area_empty(area, MIGRATE_MOVABLE)))
>  			continue;
>  
>  		spin_lock_irqsave(&cc->zone->lock, flags);


