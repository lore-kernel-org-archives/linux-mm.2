Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D714606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 02:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SnQoXkpQ
Received: by kanga.kvack.org (Postfix)
	id F24A76B05B0; Sun, 27 Dec 2026 21:32:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED4856B05B2; Sun, 27 Dec 2026 21:32:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEA656B05B3; Sun, 27 Dec 2026 21:32:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B68576B05B0
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 21:32:45 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 91B1112037F
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:32:43 +0000 (UTC)
X-FDA: 85591818606.17.C302608
Received: from out-150.mta0.migadu.com (out-150.mta0.migadu.com [91.218.175.150])
	by imf15.hostedemail.com (Postfix) with ESMTP id 9B268A000E
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:32:41 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SnQoXkpQ;
	spf=pass (imf15.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.150 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798425161;
	b=etwtmwbimX+Eho/OD29LjnvxTNS/xTWlDx4RKK7S1nw1eiulQNc+jCq9dI+9V5Otpf5t/Y
	ExhMvwFtvWeQiapP9tfo4Y1cDh9OYzroFz1m46Docogg23X27FBlohsSl2v0y3JOvxla0g
	p5Mkk8xG6cL35/lQBHsG/xI/jyMGT5Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798425161;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fLiG4zXMQB3uuWLhES7dEqpx9oL2S7YzPgZBIvfOWtQ=;
	b=z9uGGeg4Pqyrpxc9VagHyD6Y0KFnESPKs1D/Kfd5T1QdzvqoHr67ZATrqwj7XFGUI3sA9j
	gSCHaxxuCA8VYr2VxbHiiJRBRCsTBlwPtN9CosEqZ/RjAUeiP3O/tC0wBuHoA8dkMinfj4
	ntJTcp7jZjI1L3fMBd0WAk5c45JFTpE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SnQoXkpQ;
	spf=pass (imf15.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.150 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=C1IehlvNSmGMvQFpbg1Nkg+A6tnUBPU01rloPmIdC64=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798425160; v=1; x=1799029960;
 b=SnQoXkpQLgM764W5RQL7fA2Q+RJQ/dxgUSGbNigVh+XlkiDWkII5oGxcw2DQwYW7Px2Npcb0
 kato5/H0gVGxsGHl0LrWIFFTTcw5a/jvcgFl5D9sGQD4gtc/egKEkO++lTWxpeXB6HxJvalRBK0
 tA747v7nwU1pozQ2yVMZWuIk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 69c0c9ced52c96d1;
	Mon, 28 Dec 2026 02:32:40 +0000
X-Mizu-Trace-ID: 69c0c9ced52c96d1
X-Migadu-Flow: FLOW_OUT
Message-ID: <56ed9ba2-b994-42c3-847e-22007f190c30@linux.dev>
Date: Mon, 28 Dec 2026 10:32:31 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/mglru: unify scan batch sizes across eviction paths
To: Hui Zhu <hui.zhu@linux.dev>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Baoquan He
 <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
References: <20261225070727.135310-1-hui.zhu@linux.dev>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261225070727.135310-1-hui.zhu@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 9B268A000E
X-Rspamd-Server: rspam03
X-Stat-Signature: jjmx1htotx9dcztc8jyfrxd6gus1bdze
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798425161-919358
X-HE-Meta: U2FsdGVkX18d5BS7xqet0O7RH9knUobGsYFBDN5/Tfrc6cGiuGyhLDowDhP+zTg/xwvNudtYdMWgkO1rRVarhZSDQSJFJeF4yn8jGIAj6lMrY2IETWDbh1P4S1zAEpdLAeHoK57C9Xa/VS4gjGo7PR8qkXFCtMvpVb6aJDEuvftsHng9Y8s3HluNAWclsDsHPUcbfIVBFAU44Mv4hnqTAZo40XUtfRWpqxRJcKsfRxmmPfj+WHh1g0f2v6bHCr6XQvZJGxrfDMpJkE7eTMClxcLd8T7rjOKyc1JIooaHryiZI/KZxiAMPUHFuZQ6+qLkQeiP+HvSFQwx7eRn/Rl/6kA8GI1+RGAN7+9Ld+3r8bQnD6ooxaE0o0TxzAAgz2J3OIdHxMcXjj1xYxOT261m+3lI1yXLVfW8ufmtBg2kK/h5cZkoJh/bRy81CTOx+YlhR3htn33FIVPUw4t5QUQo1a+lUZ9ZEPtrsnO6snwQaZ+Gl7eo4gshXwLJIaafGsfXcps5G/WF55oz0J4cQbCTqAkftsY7gvb4ySoHy3MlIKdpqufmPkEHkh9SFfRpWBnorCdwCZIZH4UyDgUtkmEt7k5nzet5xR8/sqCQEB9hJZFDLUTFZ6DUohUPHhLTWVjGbZqPxRY4FmO+if2oh9YHhWLIdkVH00NsjwMFEJl+rmFW2GFjwlUE71R6Hj7kbgK236VzWWh2QIYf0jyQkFClpxDSFmWJ2s+/5ie8QQ3ToTtQNvaNrr1pKNfkROpR95s7nGQi/aftOHP23U3CmHA7nuUVX/E3fO4pZnCfLXydkxj7sfh0Rl55IYJQRk8C3IXPgm1sxrK7B6CFTAbHAKiGC9Gh3Qs5u5QN6+7e4xu2IUjJakhlsS7Xl1h5FcWQqqoxAo5RZXTqnCCvy/bLjfeUgBauyJFPv0yxP4MaYO+6BkDmw5ozkQHKSo+G5+NrQtQymaaJgkaEA4x2xzv/uAX
 9F7CYRCU
 ouqotHS9cWUJpc18+LD+Xu7Vj8XKIV59+ZI6QP1PsDNiXND/n7lQvssWFohihSBbooCOHaTSTkuIclP9jiP2NO//NHON4TX8KlVdjZPvp75eZqA4gwqntMM2QtAg1D3ICWt+gbnod1BCeSkkVn/BmZn522fffTvrK4oMcOWF3N3p1bcsQPe4YBLtN2oGQvG2/B1/MuY+pcp/EByVVTM8bI1ncM3ss5dTkufd0INrplm1WuCvbNjE3/r3s8h+zRRh8yYT6Q6vWzi5c21O+FGPQVL6Jlh1V50dn1jiSR7batSd4B3xw2Qp15ErNYlrnhqC7TNXn9Uy8XTnswbZM7XtwpZv/Hrx7w/mrWoEsA3ihO3v/pfudPbxe0velfMeqFGPf2jOz2UWro8Zd94d7ss1grSF08iBU9CsKwbPhLKjGT1iYhXLZmJU9xAReuibjzofZFgNOz4rbqRDhf9t4eKFeWbNvnqYD2bAH5IG14tWsd1KPbFgo03zOWjyshA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/25/26 3:07 PM, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> run_eviction() passed MAX_LRU_BATCH (4096 pages) to evict_folio_lists()
> while try_to_shrink_lruvec() passed MIN_LRU_BATCH (64 pages).  Since
> scan_folios() already caps isolation at MIN_LRU_BATCH internally, the
> larger value does not isolate more pages - it only extends the scanning
> phase under lruvec_lock_irq() when most folios are sorted rather than
> isolated, keeping interrupts disabled for up to 4096 iterations instead
> of 64.
> 
> Drop the max_batch parameter and hardcode MIN_LRU_BATCH inside
> evict_folio_lists() so both paths share the same batch limit.  The outer
> while loop in run_eviction() iterates until nr_to_reclaim is satisfied,
> so total reclaim throughput is unchanged.
> 
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> ---
>   mm/vmscan.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

