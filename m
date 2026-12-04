Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FF46606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:32:34 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id A6D556B00EF; Thu,  3 Dec 2026 21:32:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A44056B05B1; Thu,  3 Dec 2026 21:32:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A81B6B05B2; Thu,  3 Dec 2026 21:32:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7F6306B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:32:32 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 09873801CF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:32:32 +0000 (UTC)
X-FDA: 85504726944.14.B71FDD4
Received: from lgeamrelo11.lge.com (lgeamrelo11.lge.com [156.147.23.51])
	by imf08.hostedemail.com (Postfix) with ESMTP id 051AE16000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:32:28 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=none;
	spf=pass (imf08.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.51 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796351550;
	b=W0n4L9nFQlYPyIu4Gyh5FFS0ke0r9sbNzYqMAfuMcZKY6nvtmzjAgS6hjUFjO6DW6F7zbC
	TNwC6PpEs0WVs1Y0fmAZEbvtmGpq1HqhgMlwXaHsJEI5hYhRcSttXleuxVZs/cSK6YcrQc
	I66JwUhH8S0DUkyZEqjB82WxooAZ30I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796351550;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/a4Ozk/kqadXyb0aRQC7puPAN5iq+UsNIRy31lJd4X0=;
	b=7D8BPRSbfeql88ld1oxQhLfECQS5m22NQtKuOTiI46KgKCXbes0nQ8c23r76P+3WUtx+FB
	jRT/rND25Xyns8YmiyuL7S1PmpJvkCp0Tc1q39/27wcpufA1j89ex2ii3kA42fNpp5FIjN
	JdRnjtSly5odOxYOL1/LKWSc5+m1Pcw=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=none;
	spf=pass (imf08.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.51 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
Received: from unknown (HELO lgemrelse7q.lge.com) (156.147.1.151)
	by 156.147.23.51 with ESMTP; 4 Dec 2026 11:32:24 +0900
X-Original-SENDERIP: 156.147.1.151
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.151 with ESMTP; 4 Dec 2026 11:32:24 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Fri, 4 Dec 2026 11:32:24 +0900
From: Youngjun Park <youngjun.park@lge.com>
To: Wang Wensheng <wsw9603@163.com>
Cc: vbabka@kernel.org, hannes@cmpxchg.org, surenb@google.com,
	mhocko@suse.com, brendan.jackman@linux.dev, ziy@nvidia.com,
	akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com,
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev,
	baohua@kernel.org, david@kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH 1/2] mm/swap: Don't warn if swap_cluster_alloc_table()
 failed
Message-ID: <axImOPNAQ8yzd64c@yjaykim-PowerEdge-T330>
References: <20261203142306.468748-1-wsw9603@163.com>
 <20261203142306.468748-2-wsw9603@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203142306.468748-2-wsw9603@163.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 051AE16000E
X-Rspamd-Server: rspam03
X-Stat-Signature: z5tscbmr6itw6jsgiinxxrk4e5w59tf6
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796351548-517016
X-HE-Meta: U2FsdGVkX18xpo9XrY7TrDKnR76ZzysYGPbwc9+fcGV5fudJykgND3JYK16W2Jhp60gc7bebGACG4aNmsBh1QpDeGzQIhlNWieMUwc0NL33RkiVqvOKSuzovwPzHTPlW3aZWvTIXnNFWILLZyw6R8Ta9AKyjTcpxkezXz7O3fTwZmsFmdVOVQox9yxjGvpbHUCrXynw0K8BQqyGtLN2xd7vCpp7KIAN7Z77EQYkQc+jI5uqsrw8vtUD6bGjxZQFjyorezlvhhiKRVQq0ursq2qJ8I5norEvdkWbq54epMneai7yXD+t4z6H7CRx6HutJdVQZkRWD6jJnRMnaIehDh1lOaCzi7IDHEpTE0ZKvBfHiSo3m/o7SNVNk0Xl3IREz2PDCSVGJ4/cjGKDUBaFUWCPSa2+S4hzvx+H+/4O63rM1h3bGxWzznHqRuPATLg7cEL79AeWQgZGArtxr/j/wQNaUC12pRxlVKXb32LIDdqWLgjFwwxfCvZ63IbBDdqJM87rlZSg7rpXGo6GhoHZFSiPJ1AahxD8IYnMSD/VvLxVj5CZ/kBBF/GmtGFCjskdk1ZOxBTkqoJCQBavvIr2x0PuP7ExxPcr090pLgkd0u63TMRV6DNQSxJq2moYuceMP211vz9GaC2h8gf3du+Hypc9YvBif0UKqqKOe2B6NcNYqk7G/e76XU3LHqcXoyEtHjOvgpAQuPYVxEDZcAgrsVnUAAky3E0G/kVVPfzKpyX62ltKe45xyVb2IY8nY9w9wjJj+xQox3KoF1KvmVN0HzP9VS2aH/WASNHTgm10EYZxTEkMmyvwAeV9773bP0HYfGk9yDchMVEMGGxM/VeH+o/3+2y7xsVvx7rGSMQZYuPFCLVurhtgH0rTscxI6Of71REF0+z0dBuX4v8Rm3iBZ9mgp5G6y+i6yfaJ+Y0XocUi9zCr1QIcEY9fVAHTmDpx1SUX/3L0FiFKJVHG9IPR
 vRpAqlqX
 BYRp/CTJjdKps+7anylLdrRJACAd6fumQtoAthbnEeQPbXj5x5fTD8Ap5E6YEdiBnOKRbM23QAZitgrZfZ/jU9AOlhn09BcY3Qd7Z9qjeQKsyNmbJN3TJHTO4lX5FimGlEOYnIaEPgBXMi0wNbJNngMifQ1nnx1aOU84A5dWf1A3s8IuLeb3uefn8JMSH+mW0s2TbwQJ6RCwKwakwWX1EI40aX9IqOOANmlGdAtx855Ul0cr0R2XFa7x4aMWojmxl9HeUjDxu2Qkw/TxRgAS19xib05Gub1W6dq6Q8JC5kegjmzPlrKu5S1uz1NpRgeW+jyOH0UWtFOiXqDFVi56bkXha32IZchNvE6xN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:23:05PM +0800, Wang Wensheng wrote:
> swap_cluster_alloc_table() is mostly used in the memory reclaim path
> and should not warn when memory allocation fails. The actual user may
> reclaim pagecache or slab to free up memory. Even if the user ultimately
> cannot obtain memory, it is more useful to issue the warning at the last
> possible point.
> 
> Signed-off-by: Wang Wensheng <wsw9603@163.com>
> ---
>  mm/swapfile.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 226230dda0aa..b8fc4e25f1f3 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -602,7 +602,7 @@ swap_cluster_populate(struct swap_info_struct *si,
>  	local_unlock(&percpu_swap_cluster.lock);
>  
>  	ret = swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
> -					     GFP_KERNEL, false);
> +					     __GFP_NOWARN | GFP_KERNEL, false);

Hi Wensheng,

it may point to a real problem in dynamic cluster allocation, 
so the warning could be useful.

If it is rare, __GFP_NOWARN isn't really needed(not bothering). 
If it is frequent, it suggests a real problem in dynamic cluster allocation, and then
the warning is useful.

IMHO So either way, it seems worth keeping. 
What do you think?

Thanks,
Youngjun

