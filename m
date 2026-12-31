Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A829B606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 01:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xjKo0G9v
Received: by kanga.kvack.org (Postfix)
	id 243B06B05B7; Wed, 30 Dec 2026 20:38:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 221506B05B8; Wed, 30 Dec 2026 20:38:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 109906B05B9; Wed, 30 Dec 2026 20:38:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8F6CF6B05B7
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:38:34 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 07C69401F0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:38:34 +0000 (UTC)
X-FDA: 85602568548.17.B1D5166
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 67EE31C0006
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:38:32 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=xjKo0G9v;
	spf=pass (imf20.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798681112;
	b=RP4r6Us2l/U32DyibtuG/Oq3H7st62PwPYgYIaPqDSA4lv7EiPmPVHP+tfb/cIxhXMJ7aN
	ZtgSpilPc+YGF6D5werYqOq0brH+kKaBqqyhWiBwkafqfS9sGDnhbdw1TuRRPjrRxIuYXP
	/O2QjFma27TCKz8D5xMO8iwQ2azKaKo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798681112;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=qCCMYJoCxpf0W0u6aHzXZ3Aziqg1HDG7jE1argGHAuA=;
	b=U7kHtqN7LkYeP5dGockOCQgq6Z14fNFKlCK/b7rBLNoy1qX2YuyO4KOK+ZtoPs3/TJ9cFQ
	Llz7JvDlxxBHSOJjxfuGlsGvucwlQXxR/s3MOVXtZQn8U5KwdAjbtTNq06xkTmtL8sHOUQ
	6xHTpsIErYdIkbKsf60ifCtClchWAa0=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=xjKo0G9v;
	spf=pass (imf20.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B18A74090A;
	Thu, 31 Dec 2026 01:38:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A5791F008B5;
	Thu, 31 Dec 2026 01:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798681111;
	bh=qCCMYJoCxpf0W0u6aHzXZ3Aziqg1HDG7jE1argGHAuA=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=xjKo0G9vIVrbbGJYFf3h0Ts2r8kT0OLrLthLJaEfMgRX2IC4HMKMXjF+g6a/1OZxk
	 ugXHtM/roogza6jexWFPTm5D/uzGx1794HqHlr4eP7dqvzbPumrpVNS7uaBI+EIFPU
	 YYFiyc10YjlxBk3EIFf+/GIj7T8+DOx5Il9DGWMQ=
Date: Wed, 30 Dec 2026 17:38:31 -0800
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Robert Kolchmeyer <rkolchmeyer@google.com>, Roman Gushchin <roman@kernel.org>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <e0a356c2f0bc4db08483e21f4409601e.4@linux-foundation.org>
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
Subject: [PATCH 4/4] mm/memcontrol: scale the memory.high delay cap with the charge size
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 67EE31C0006
X-Rspam-User:
X-Stat-Signature: hrrnn865dun6d9kpqi1ym76txf7iz54p
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798681112-216865
X-HE-Meta: U2FsdGVkX1/G/p7gnBkr9xpo7Ai2mPdAzTibwqfrnQSxqO7nwuauntvfdOYpDQ/mUw1dzrcYD0cyAfkN6H0+aZJUfzMhzwxU0EwXXteN8NsF0XlCjww1obD7kHeBermVJFfF2wwBz3sexfXsqM9vMGz81Ugmx23nVnxRBTxaxmbpUi0UIiPpULmXUwC72ho+OMlLM92xcLDr6/YmlOYm6CUXovu8m5KG2z5GiroIG8UeNW06e7v8O7ts0uMRlgwLgvFqksEdjK5cGjyi6/RSL9Hb10I/IkbqMqmK9zbkFuhx1079YgxsFQijR1y6LD9NS7SkYgc7Ocja4XBlvvfG9LSSXG8fTlhBvtLI6/60tHlS5mfTFqeP+XdCzXh63JfIkgEQbmr48SYZMLrbIaL4Vc0EiYAlo9TlQI7a2srStruOYaE0LkUI/DRQgTaBSdgpjbplch3sexq/JrS0t7i/zw23JGagm24JIdUtxx7ftRNFSOmE0wGd9G8kCPKRIqa9MEdLM5MMxBU67bPNYZCPVJiuX5rQiYyPPDJMUiv0aW6bxRXzSs2kQYQcwScJ3D64Dq6GuoY1m4CZvvXT7Y94459CbQlFKpELmUwqNyS1I1/rtPHwvsduNN7x/1L4v8Q7MYFCpUcjMyihQeHWg1e8mwbDjbsFp/pkPv8ggl6XE4TfNoWqNDnUV82Fk9U5CifFYyXR05wp3eaj/SBaEk7GBWJTGogZ9kzHXRdBK4BC4WbAvZ/JEuM41XWPexepOU1AkuU5w3P/EMkyACLtSi5gcs3F7C9y2svsZ5XOwyF+2SGTDIpyStdp1XtpwXB8q8vDo/KtaGT1fZ7FOeIYLt7f/pAIR9QSBedpUDBukIYwnNJ52/LaveFlYRBo7LKVXhycrs41BQkyzvpfgOPmkjHWt+tt+rIr7+gehjyIDSSdgU+pn/gUzQ94MSXsexIabg6oNwddwjRkZbhVKRC6Mtg
 jRBFUmN5
 QOQSmD20rFcwJSquI5q55ik0ZPintl3ZIBWtXQ/BQ6mE3ICn5ADWqIjhfCTZBK9wid/xCMrd2hBoL/2GAKz7ZGY3Q/RRDnZHwSAcRlDhSgHPcFWQD58GEs8N1/ACIC0zWC0UV4nf7ksbKohvxsTOog9p7Ny6b8l+W+hj/F4fPm4Ie2i7b8I99OFMpAguvfhmHfc8aRHD7mvoE3UX/DEyCOx5v9GL3G4YGq5Ve2D15/wRMlxJDRiUhl3zwq83g55RH48P+LJKg9tzYWeOV5VSJJIRvNKQaiMAJFLE/81n9RgnMBdJU8Wp6wkx0F5awhh6itF1pje1hvXNoRBn9cLrUmXlM6xjBDDBQ/2xuvv7ciZBCeqtMWjC/DbYDi3v3n4tv/rfqSR56Ct6lF6VG8j9ZPcjIfpr8Bbei4MZLY/WWKzRL5dfJwS7OowcWkFf3VNo7I7lNIXXcQkSEXdCkYs2MEZt97kZgX+s8xNcYZyiXEvn9icq7RgsciPdoIY/+J6AQ0pKq88QjCsfPtv9y2eLK+yQ7Dis8t2go0pdXOfcr9mc9/j7dPY2WtxLuI7cyz/soSxnPfc+5fjvma2BLFHT/9/SDFltB8lGBShAdwhITF2+kv1K1+X2aUC9b67kbGe5fU4bXhElkJwOEXh0KK2PdhaaDWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On a 64K kernel a task faulting in 16MB of anonymous memory took 45
seconds with four-page charge batches, up from eight seconds with 64-page
batches.  The cgroup had memory.high=8M, memory.max=50M and no swap.  With
memory.high=max both runs took about 13ms.

calculate_high_delay() scales the delay by the number of pages charged,
but the two-second cap applies to each sleep.  Once the task is far enough
over memory.high, it can sleep for two seconds every four pages instead of
every 64 pages.  The task can return to userspace and be throttled after
each fault that refills the stock.

Scale the cap in proportion to the number of pages charged, up to the
existing two seconds for 64 pages.  Use a full stock batch as the minimum
when the charge succeeds only after retrying with the exact page count. 
This preserves the existing cap on 4K kernels.

This also applies to the combined memory.high and memory.swap.high delay. 
It leaves the threshold for skipping short sleeps alone.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: Roman Gushchin <roman@kernel.org>
---
Testing on 72-CPU emulated arm64 with 64K pages:
The intermediate kernel differed from the complete kernel only by
this patch.  With memory.high=8M, memory.max=50M, swap.max=0 and
16 MiB of anonymous faults, elapsed time was 39,256 ms before
this patch and 3,928 ms after it.  The longest fault fell from
2016 ms to 133 ms; these were single uninstrumented runs.
With memory.high and memory.swap.high active, elapsed time fell
from 133,448 ms to 8,863 ms.  The 9 MiB modest-overage test was
235 ms on both kernels.  An exact-charge fallback completed on
both.  On 4K-page x86 controls, the high-limit run was 65,085 ms
before the stack and 63,033 ms after it.

The minimum sleep threshold remains unchanged.  This patch does
not repair insufficient throttling at small overages.

 mm/memcontrol.c |   14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

--- a/mm/memcontrol.c~mm-memcontrol-scale-the-memoryhigh-delay-cap-with-the-charge-size
+++ a/mm/memcontrol.c
@@ -2673,6 +2673,7 @@ static u64 calculate_high_delay(unsigned
 void __mem_cgroup_handle_over_high(gfp_t gfp_mask)
 {
 	u64 penalty_jiffies;
+	unsigned int batch;
 	unsigned long pflags;
 	unsigned long nr_reclaimed;
 	unsigned int nr_pages = current->memcg_nr_pages_over_high;
@@ -2719,11 +2720,16 @@ retry_reclaim:
 						swap_find_max_overage(memcg));
 
 	/*
-	 * Clamp the max delay per usermode return so as to still keep the
-	 * application moving forwards and also permit diagnostics, albeit
-	 * extremely slowly.
+	 * A task can sleep on each stock refill.  With smaller stocks,
+	 * charging MEMCG_CHARGE_BATCH pages can incur several sleeps.
+	 * Scale their cap just as we scale the delay, allowing at least
+	 * one stock refill for a charge that bypassed batching.
 	 */
-	penalty_jiffies = min(penalty_jiffies, MEMCG_MAX_HIGH_DELAY_JIFFIES);
+	batch = clamp_t(unsigned int, nr_pages, MEMCG_STOCK_HIGH,
+			MEMCG_CHARGE_BATCH);
+	penalty_jiffies = min_t(u64, penalty_jiffies,
+				DIV_ROUND_UP(MEMCG_MAX_HIGH_DELAY_JIFFIES * batch,
+					     MEMCG_CHARGE_BATCH));
 
 	/*
 	 * Don't sleep if the amount of jiffies this memcg owes us is so low
_

