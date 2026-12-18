Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30BDB606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 07:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RB+XvlL0
Received: by kanga.kvack.org (Postfix)
	id 01C506B06DB; Fri, 18 Dec 2026 02:51:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF7866B06DD; Fri, 18 Dec 2026 02:51:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE6966B06DE; Fri, 18 Dec 2026 02:51:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AFE406B06DB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:51:19 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 16D43A820D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:51:19 +0000 (UTC)
X-FDA: 85556333478.10.5F2EA22
Received: from mta0.migadu.com (out-184.mta0.migadu.com [91.218.175.184])
	by imf28.hostedemail.com (Postfix) with ESMTP id D2E39C0002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:51:16 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RB+XvlL0;
	spf=pass (imf28.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.184 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797580277;
	b=yNv2IkEZTjPVnC0gEfPRZLND0vek8Qsgq4RZZLQjgNVi7gOUcqBZcXIPDHCeN1SpPCfPAY
	NcfV7iUjQii/x2cCbBKdoFTwT+dBCw38dpodME002s7U9Qem8L4UwNaUd2Zjh+fZkIUFuY
	hpe1jko1g99jpzYVvABRPYKB1+NeAy8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797580277;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ILCKWxY8zFIunOmH5r9Tt1x/E8IVeRt0PuAmu5PusoE=;
	b=gUPYzH9esw8m6vohZH2KKI/bOQJHhZmR20+E5IjLL7VnH2e8cO8AOu3P0cd+idNPlW9OuX
	AHiGQX/9iQqn2FfJcGnTowvdr8X9e4Vjv2SLaiebXwY0auJt07s1EI4EwNgBaHS/0/yFku
	xEdqN0fzRGYR5+chSomyaD7UAUVse8w=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RB+XvlL0;
	spf=pass (imf28.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.184 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=qEMu5dw9FT6RCPZEWRQsGZ2kCzlqT3u3FiLElVNnU5A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797580273; v=1; x=1798185073;
 b=RB+XvlL06Gd3l77ZU/xEQ+h3WkMB88Kr8a7qm+fX85q7EP19/HW5Rhknuyh5ON8S0kVkHRqY
 uqB63RvX5HU6wdILPVO4ck8WBB7nNYfT6KYKDYBS8MthfItkle8zERSpOCwQfhh7vkbxXWx36Fv
 cpeoGQLIb95dfb2XWuzUodOU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1227a0b88fd0727a;
	Fri, 18 Dec 2026 07:51:13 +0000
X-Mizu-Trace-ID: 1227a0b88fd0727a
X-Migadu-Flow: FLOW_OUT
Message-ID: <f7a8c3d1-3893-4cf1-aa3c-ce1ddfd02065@linux.dev>
Date: Fri, 18 Dec 2026 15:51:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/mglru: fix memory.low under MGLRU
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Kairui Song <kasong@tencent.com>, Johannes Weiner <hannes@cmpxchg.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Baoquan He
 <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
 Thomas Andersson <thomas.andersson@gmail.com>,
 Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
References: <cover.1797540904.git.chris@chrisdown.name>
 <325c292375541c019afee13668cac90529c5cc1c.1797540904.git.chris@chrisdown.name>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <325c292375541c019afee13668cac90529c5cc1c.1797540904.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: hxn5ei6h9zw9346ku3eaci1qn5wx5xjg
X-Rspam-User:
X-Rspamd-Queue-Id: D2E39C0002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797580276-501138
X-HE-Meta: U2FsdGVkX18s14B+vE/7aT4ZfSovIk587b7/KbtYxBOjJkypI/xC9b/kTWrBsOvUqquqzDn39nwhSf14kmTFh8PDdvqsE8ynGkGDFrmArmEiCiMD0GcMDwpNnFVvoGnYr6rxBCVs5LZml3ZZmHwxdu32qGioxcnujFtgd4J/WQMa1aZPvC714sFh2b9S7YgP5za3d0jnZ+3j9nS0VtUl2kDGha+CLfO5OJUZSlYU09fqG0bvzeVOPM6nVaOJo59jZsJZrVkV+CNDGYqnH8YrB9IL/QdiXfxnhibZySm32OWU33Uz0cn7nPQEKMg3oic+N0iS+yyL1sfbwlrxA1NFUizdfLhwVyngmUEVpZ5JwYAwjQo0AV0uGCi/rqSeMA7Dy5GRRaIgAkhJRSrMGtadBLZ/zTMvdYFVa9Za6+19s3fn9xzgybtbrlm1+imsRlmThESez5R19D0fAMj608+OOIZRFp6truYgk8RPzoVjHujzCOIJRkR7sa9Iiw8R+ctkPUlz5trlN2pPm5ey49983NrM90AOPWGOmkxzrtPwR3PBWLwTJ3D8fVnpYa40RjOfm++VOgeupkti/sFo4LtTDMtqv7n6xqjJIZ4HPxgiPqfUzYmM9WMrzRXpFEz7yG2RhpBaLJKiReSX6votcZUARvS3a3ShJhpjPH9IIMVeTNo1+YB43YdXzVwErZKcdmDKe6vVMr6ePj38enLexlbyuLvTNzFA4zY7K3TiZPalgQphkPf//HE1L0T8cRE2q9h9mohqOPiUjXAwwg4ugUBJoX8jwLzSyOUcjgyzTU+gIlFJQqLS+u8hkJMQ4VreHzBu8LcuFSR5poh4ILKkoUMkgDmd07nhGed//jnQl/z5Tc+IvPG8DTMKz4GOGujRoopH30SLr0bj0i+psarhidOMDELZHAmUUcM4Sa6mDLyaqOzP7CgF4bFPxP7K86XY2XYsr8pHUCxrbgzRdgmKjIY
 HSaUSlGm
 jgJyHP0v/Lb8hKdxelqi13kYrlWcEOD5swJT3qoD08ZepnjeB+m8z29yfIx7XxBVnag39Kz6yEgav+G6fP90MIyLuHN/dcUbz5ZtiERL/R85qHdg5B9LZCGiwcZFvXYkDR0Z+J6SJ5MUZawW4V2YwIQdxEOG6IZZfwyXm79HvtCBBbhLx9ddn+XjRoqC18tmwoAKo63iOiE5ZeYKkiuwmZW3FmQD9EKR0yTX9u0ezjycuzZcFBcy/kDhBPGyX+0GXK7LkjVht3nAlvRj8+QIDRbrM7piXiYKrbTg6DTTK0yQ9G26aGMS5kQaxA2IbLRfeVXhIOUHJMH/VhFl+7AqnBcy65PPqPmFGiol+pjTub37roqdWNZ6sLIA9DkLGxynvKdfjLj9QugoXNIogBPRkLB9z0pi1G/tbAwGxmL4JLk65oRNdn1dG1YnuK5PDO0Jv66FH0XV6zmnJl4KZcd8I71TMaTD54Kq6NTHR8ipUC9PsdxhmRwwREqT6vFe0aKQVtedj6OOdbBXqlS5QxLJqhksvJAcPB417fjDhFuH1EslNJOI0zeGxd5136uooVYV2+096jzvI/ftsfEg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 5:01 AM, Chris Down wrote:
> memory.low is supposed to be respected unless reclaim has failed without
> breaching it. But that's not what happens in MGLRU today -- memory.low
> is basically not functional there right now and we are misleading users
> into believing it works.
> 
> For example, in my tests with a cgroup with memory.low set to 300M and
> holding 200M of page cache while a task in an unprotected cgroup reads a
> 6G file twice, this is what ends up happening:
> 
>                                      THP              no THP
>                                left  low events  left  low events
>      classic LRU               200M           0  200M           0
>      MGLRU                     0.6M         508   17M       10919
>      MGLRU with this patch     200M           0  200M           0
> 
> Let's fix this and have memcg properly follow memory.low's stated
> semantics.
> 
> When every memcg of any size is below low, kswapd has nothing left that
> it may reclaim and the work falls to the last attempt of direct reclaim,
> as it does on the classic LRU.
> 
> Reclaim for a memcg other than the root is not affected, since
> shrink_node_memcgs() makes this decision before it calls into MGLRU.
> 
> Fixes: e4dde56cd208 ("mm: multi-gen LRU: per-node lru_gen_folio lists")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>   include/linux/mmzone.h | 4 ++--
>   mm/vmscan.c            | 6 ++++--
>   2 files changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> index e78a95096e1d..f85fc380adf3 100644
> --- a/include/linux/mmzone.h
> +++ b/include/linux/mmzone.h
> @@ -692,8 +692,8 @@ struct lru_gen_mm_walk {
>    *    "default".
>    *
>    * The events that trigger the above operations are:
> - * 1. The first attempt to reclaim a memcg below low, which triggers
> - *    MEMCG_LRU_TAIL;
> + * 1. Attempting to reclaim a memcg below low while memcg_low_reclaim isn't set,
> + *    which triggers MEMCG_LRU_YOUNG;
>    * 2. The first attempt to reclaim a memcg below reclaimable size threshold,
>    *    which triggers MEMCG_LRU_TAIL;
>    * 3. The second attempt to reclaim a memcg below reclaimable size threshold,
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5bf826741bde..3804cbd37b0e 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -5590,8 +5590,10 @@ static int shrink_one(struct lruvec *lruvec, struct scan_control *sc)
>   
>   	if (mem_cgroup_below_low(NULL, memcg)) {
>   		/* see the comment on MEMCG_NR_GENS */
> -		if (READ_ONCE(lruvec->lrugen.seg) != MEMCG_LRU_TAIL)
> -			return MEMCG_LRU_TAIL;
> +		if (!sc->memcg_low_reclaim) {
> +			sc->memcg_low_skipped = 1;
> +			return MEMCG_LRU_YOUNG;
> +		}
>   
>   		memcg_memory_event(memcg, MEMCG_LOW);
>   	}

Hi Chris,

What about breaking memory.low in the memcg_full_walk pass already,
instead of adding shrink_all() in patch 1?

	  if (mem_cgroup_below_low(NULL, memcg)) {
			  if (!sc->memcg_low_reclaim && !sc->memcg_full_walk) {
					  sc->memcg_low_skipped = 1;
					  return MEMCG_LRU_YOUNG;
			  }

			  memcg_memory_event(memcg, MEMCG_LOW);
	  }

The protected memcgs are not out of reach. They are moved to the young
generation in the first pass, and once the old generation is empty,
memcg_lru.seq advances and they are back in the old one. The second
pass calls shrink_many() at every priority again, so it finds them
there.

shrink_many() doesn't look at memcg_full_walk, so unlike the classic
LRU, the second pass doesn't walk any memcg the first one couldn't
reach. This breaks memory.low one pass earlier than the classic LRU
does. The downside is that a protected memcg may be reclaimed in the
second pass before an unprotected one which became reclaimable in the
meantime. But the second pass only runs after the first one reclaimed
nothing at any priority, so it seems acceptable to me. It also saves a
full pass over all priorities when every memcg is protected.

What do you think? Could you give it a try with your test case?

-- 
Best regards
Ridong


