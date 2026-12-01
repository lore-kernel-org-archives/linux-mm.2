Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B85BF606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=QNNUXB8V
Received: by kanga.kvack.org (Postfix)
	id D51B36B00EF; Tue,  1 Dec 2026 08:45:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D02976B05B3; Tue,  1 Dec 2026 08:45:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF0BB6B05B4; Tue,  1 Dec 2026 08:45:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8CDB26B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:45:26 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 12506A8E20
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:45:26 +0000 (UTC)
X-FDA: 85495536252.02.5D84F10
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	by imf21.hostedemail.com (Postfix) with ESMTP id 4D57A1C000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:45:21 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=QNNUXB8V;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf21.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.119 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796132723;
	b=XgrhW26ImB61N6gVUynV96HBSqwM2SZ6j6OlYBCNoqqqpc/uNW61ebBQHtQOPDwLlrDDnW
	nzKSQeqW3yKg9Ai2UpjSWA4uknxo4KzCVFw0eo92+hvNOxHcRnF+biDxalzNUJChdyXXap
	KYNNVpFCS7ErbnpH6Pd1P1oHRUDTNIk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796132723;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nIxAp4bGVa/70hZxZNgD0cRvwKyf5ieQ8Rh4/aZx1BU=;
	b=wdiYYmuDCSffwMmJ85k5LluiXVAZ0/8CfDfnvxPynMTxKd5saFoGJk4DL3plg/oTjgmpDA
	G70Ma4bva89ydZshsgNoXvg2CO6lypqr3K657dLJpasEOdJ6KumgF9JJoeHXEu6iXeMSGe
	j/tps94vhBWGQTOzBaF0olfP4PW8foc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=QNNUXB8V;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf21.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.119 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796132717; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=nIxAp4bGVa/70hZxZNgD0cRvwKyf5ieQ8Rh4/aZx1BU=;
	b=QNNUXB8VbNEylmRzv8z6LqU+emo1neZgOzeypiYQvwGnduOBICjm84TAfUCCAdlXx/HnW3JLaiXZ6Nwp+YeJqEzerWGfU4Q6OvYzwNjVtz1RVQqyXixTU3HuzYAzOXaTM4r5BVX/2kZorBgZZoVsIWa8QMuGBUG54KhXLaJHRpA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045133197;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XG0ViWy_1796132714;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XG0ViWy_1796132714 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 21:45:15 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>,  Dave Hansen
 <dave.hansen@linux.intel.com>,  Andrew Morton <akpm@linux-foundation.org>,
  Michal Hocko <mhocko@kernel.org>,  Shakeel Butt <shakeel.butt@linux.dev>,
  Qi Zheng <qi.zheng@linux.dev>,  David Hildenbrand <david@kernel.org>,
  Gregory Price <gourry@gourry.net>,  Zi Yan <ziy@nvidia.com>,  Rakie Kim
 <rakie.kim@sk.com>,  Kairui Song <kasong@tencent.com>,  Barry Song
 <baohua@kernel.org>,  Axel Rasmussen <axelrasmussen@google.com>,  Yuanchu
 Xie <yuanchu@google.com>,  Wei Xu <weixugc@google.com>,  Baoquan He
 <baoquan.he@linux.dev>,  Baolin Wang <baolin.wang@linux.alibaba.com>,
  linux-mm@kvack.org,  linux-kernel@vger.kernel.org,  kernel-team@meta.com
Subject: Re: [RFC PATCH 2/2] mm/vmscan: don't demote in memcg limit reclaim
 while the node has room
In-Reply-To: <20261130215258.2202513-3-joshua.hahnjy@gmail.com> (Joshua Hahn's
	message of "Mon, 30 Nov 2026 13:52:57 -0800")
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
	<20261130215258.2202513-3-joshua.hahnjy@gmail.com>
Date: Tue, 01 Dec 2026 21:45:13 +0800
Message-ID: <87qzg1yv12.fsf@DESKTOP-5N7EMDA>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ascii
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 4D57A1C000B
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: yuxii5zziynb5beyb5ay6c8qgxwherqi
X-HE-Tag: 1796132721-531675
X-HE-Meta: U2FsdGVkX19BAkpJq4GLkLGSpcgy3o5OQynD5/n4eayArQCb2xQkfFBSPZkXirTzFoTRi/mjF4J7M6lQ0gvljl3NyRdTaJV0XLXhr7hIrk+thGOhrt/zY9AAU/C+kjjD0t3nGNNHhWD13L9/NDC+Ta10iKNYZ4wJLYul2VsIDm3iDhzD1oDhtNrdzLSQVAGrbmgefcdBKsCs/VPBUKaAKN/xUjGYGZfBJ0qEDo37rzn4Wma/EDM8JjNqb4wuDdO2IFl5LRWt+7oi6QDgEdcLlCHzww9cgAfCzT+nC3lfLEe8hRI4ALVTanCP1E2Wn8vt//L9OldhQVM90Y7UcmLhWAiuEd1JPvvtJPT81KugDAk8gBdOIUKTeghOJLJ2gSI90GRZCd1K2Zou1iL6A2B0SL+um/Gy88Dxmab/YCPPtah6fv7EPEJCMFWos+w6q8dK10EmBpM+tEKXTlH6dcMmKPPIYWveaB/SbrTg/x4EIEKCRKptzvZjptvx9F3e/p8mP0EnLs4xmFHlYqw9lA8IjuP6PN4X7eOBGSjoEji8uf9xN8XNm2ETEeiPleaUsdbjjk3MmPAfV9vS14BL8yzjs8B4ECEjfzy2BVen4GfRAuJ69y6y3i9CbfzuGZvIETNXsWKg+ro/R85YApmEUwRTDl/H9YjyHBJirW6AZ5kyPILSdmR5gzHtSwYQZJT2E6Yl64as/7bzH6vwQx580MEXWrLOrOqpo1Ja0BenN7Lk/MGvZ+CrmI0CkX2bo6Jljn+WVtdm0jeOTv03lmalBNeFIb1Uizf9PlEmjyd+baFjQOtvVgl2FgTFnjYUn6CV1KrOa15TGzR5jxAMZUkYnLpE/wG+WRxKZ11ZxHaDnqqd5z2fSjm8+SYTA7gfUGpxeTfunFxtCT+uk2peYZsg9TmxsAQ91fHnDeDgxr3er0qgz7lwMs+g9rofOmeKnXHP1TMbMzNK3IkWVEN/9EKfFbN
 ai/CzXNn
 najmtqWmqW0Rz94LaJnQrsbU1lcG9pavfnCYnG1wvOF8xV4Xf3XxdWFKyPmR+ftdwO5aMSYz/9Dl0i16sKK8xUgT+12mXoovwID/ic5nBcumnjDnZzDAzSXGuuEoBaZ8yghieGc2f28DvXnyEPCaC8aCxumktG3W28/g0/CiLwPgpy2kgSPtoJcG5ytCuD/bRCe/QZE8qMl2wxbIravybAduaYvXYVOc4GxRmE6sBFDTdzviaEk7YBL7FRcE12R4ERZAcHo0tK8SS4ubtd9xcErvuGvd/3fcNZhCCI5smC3ugQaszptsQH+XwFGomgMkd00Bm63qJ3q1XLwdtHJ4cdCd7fPCP27uW9WUOCowEDSYYHuoZ1pkxhy81+3MuI820e1uLnuLEe9o5KnQp1N5hh7RzN8up2v8+UnBSBIuhsA5TeHNer5HtTlk26woP221ug4KLWlw8ZaqruDlA7Bflr4vgVRm2ndi6e+OraERgIpgSPxeq1VAYgvP1P9mjqvQpbBXMZH1zm1H3rkY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Joshua,

Joshua Hahn <joshua.hahnjy@gmail.com> writes:

> When a memcg hits a memory limit, reclaim demotes folios from toptier
> nodes and only swaps out the ones it fails to demote. Demoted folios
> stay charged, so it does not bring the memcg closer to the limit.
> It still counts towards reclaim progress though:
> - try_to_free_mem_cgroup_pages(): If demotion can satisfy the nr_pages,
>   pages are not swapped out.
> - try_charge_memcg(): Demoted pages count towards progress, so retries
>   are not used up.
>
> When toptier nodes have room, this is the undercommit case that commit
> 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
> describes at the end. A memcg at its limit keeps demoting its own memory
> to the lower tier with no bound, as long as demotion target nodes have
> capacity to take the demotions. This leads to memcg-limit bound
> workloads on otherwise empty machines to run mostly out of the lower
> tier. If NUMA balancing tiering mode is on, the demotions constantly
> churn against promotion that then brings those pages back to DRAM.
>
> This has been observed in Meta production workloads, where we see
> pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
> continuously being hammered while DRAM still has 60% of its memory free.
>
> In can_demote(), for non-proactive cgroup reclaim, don't demote from a
> node that pgdat_free_space_enough() considers to have enough room, as
> long as memcg can swap. This is the same check that promotion makes
> to determine when the toptier is full.
>
> This still leaves 3 participants in the cross-node aging process:
> proactive reclaim, kswapd / global direct reclaim, and memcgs that
> cannot swap out.
>
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> ---
>  mm/memory-tiers.c | 3 +++
>  mm/vmscan.c       | 5 +++++
>  2 files changed, 8 insertions(+)
>
> diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
> index caf28ca662f75..57a25cbd7741f 100644
> --- a/mm/memory-tiers.c
> +++ b/mm/memory-tiers.c
> @@ -305,6 +305,9 @@ bool node_is_toptier(int node)
>   * advantage of fast memory capacity, all recently accessed slow
>   * memory pages will be migrated to fast memory node without
>   * considering hot threshold.
> + *
> + * Memcg limit reclaim does not demote from such a node either; see
> + * can_demote().
>   */
>  bool pgdat_free_space_enough(pg_data_t *pgdat)
>  {
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index bc7579d47f9b4..cfd40771b4bf3 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -250,6 +250,11 @@ static bool can_demote(int nid, struct scan_control *sc,
>  	if (nodes_empty(allowed_mask))
>  		return false;
>  
> +	if (sc && cgroup_reclaim(sc) && !sc->proactive && memcg &&
> +	    mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
> +	    pgdat_free_space_enough(pgdat))

pgdat_free_space_enough() is much larger than WMARK_PROMO.  Is it better
to use a watermark that is closer to it?

> +		return false;
> +
>  	/* Filter out nodes that are not in cgroup's mems_allowed. */
>  	mem_cgroup_node_filter_allowed(memcg, &allowed_mask);
>  	return !nodes_empty(allowed_mask);

---
Best Regards,
Huang, Ying

