Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63248606A684
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uDybAR00
Received: by kanga.kvack.org (Postfix)
	id 176D26B00EF; Mon, 14 Dec 2026 21:50:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 127F46B05B1; Mon, 14 Dec 2026 21:50:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03F586B05B2; Mon, 14 Dec 2026 21:50:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BF30D6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:50:51 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9FB4D1205B5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:50:50 +0000 (UTC)
X-FDA: 85544689860.14.B75A3B8
Received: from mta1.migadu.com (out-126.mta1.migadu.com [95.215.58.126])
	by imf06.hostedemail.com (Postfix) with ESMTP id 647F418000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:50:48 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uDybAR00;
	spf=pass (imf06.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.126 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303048;
	b=cj9b9WPPXgaUMsYFT5mEA6yANP8XDzbv9tMBlQOc1dPfH2mJSTm3tOGH6sAVbLROpPZzP4
	igL8jvPQ/3hNaFmHoxBnzD51feB6MBO+G0ZLLLoWnvCXQ2YR9LUym2OvuZPFALyndiBKH9
	uSLWAzSMF/ihNv+tYvvREk+RpQ8GBPk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303048;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5m6QkLTGy1InuTiYAOeFUTzCqW8NppSuFPbWUqBRzJQ=;
	b=iSXkASsq/tCtcTmxjSAr3zXgJ+HMTeLE2vlID2ce961NAIK+admqKSukFgir0SoRfqWc2I
	bpdIEJ1/CU/FiWV8wLvaCsaiSw3XmEQ4wgRzxFpalRseIt13IvH6qKpO9AEXpyLUPy6N4E
	cg0LOqRPKhkbn3EpfLIYZPBw1x8tWyE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uDybAR00;
	spf=pass (imf06.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.126 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ZanYCmIyxdr+DHBoUXunXPlmHvj7/QZTkrHq6OeISs8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797303045; v=1; x=1797907845;
 b=uDybAR00jf2pT6HrFFr8i9xcG249n/i8DjerqvR64jUzGkCoCOiMxOq3u4cY95FUDxNkgMxX
 flPC/K2Ne82uxbkTQoPg5JiHy8jCzTNo4okVeVny8XLiQelmi/U3HSG1GtzATm7z6DH4yFsdDPH
 Bs99s1ELI6QnkY7hofBXIFK0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5559807e4e36ccb4;
	Tue, 15 Dec 2026 02:50:44 +0000
X-Mizu-Trace-ID: 5559807e4e36ccb4
X-Migadu-Flow: FLOW_OUT
Message-ID: <1bf30fd3-831b-41b0-9217-e77dee364c21@linux.dev>
Date: Tue, 15 Dec 2026 10:50:37 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/mglru: Fix a potential memory leak in
 reset_bloom_filter()
To: "Barry Song (Xiaomi)" <baohua@kernel.org>, akpm@linux-foundation.org,
 david@kernel.org, kasong@tencent.com
Cc: axelrasmussen@google.com, baolin.wang@linux.alibaba.com,
 baoquan.he@linux.dev, hannes@cmpxchg.org, kaleshsingh@google.com,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, mason@kernel.org,
 mhocko@kernel.org, shakeel.butt@linux.dev, stable@vger.kernel.org,
 weixugc@google.com, yuanchu@google.com, yuzhao@google.com,
 Kairui Song <ryncsn@gmail.com>
References: <20261214200839.47372-1-baohua@kernel.org>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261214200839.47372-1-baohua@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 647F418000E
X-Rspam-User:
X-Stat-Signature: f3wzqgfqusswe6fqytk6gjjhto17tdym
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797303048-731068
X-HE-Meta: U2FsdGVkX18mO6E4CJAY3JrpSXR+p9pWV+T4JSQupE9qJPwaKq2iMZVRFQW9yrwGWK585v6ZIjz+cnTjNeeHZYpdb69jylY7d7FAmh43GXsWwbFuSxlE1NRKjvnSsrXcle0a0PD3dO6x5YBYIwEh51DIKiy2j3Ha8vLDb7WaoRp6xup+n4B2Gs9IZqJXke+CemXGZsUIL7eRhhIfLqpI/iWVJvjZk86ZLUU9SMY6o9FJa8GHbTrhbQhGv6drbbAjYjdtdeEVS/N3x3akszoS1PnqWyJpQqEZxP9cD8R/L4h+b9myHf+nWlrfRbtgs7HI3u2+wk1P+DHvFxAHTBJ9PB2gyhRJooFjIYs6n2W2LIrghOOElaR9AaLdy+eSDcEdetyqv+exKZfeMpS6XqaoYSTRlkrj1M3rvKOCi2+88UdD7FNtT3BjjqYQ+87MRGW1aQTYGtb/GwHlPj/GPJfPjDKHLXyx646IU5C1drB7wZgl3AUC+huE6M/1P09qXxyP2HFP3alxcffqInerpTjjEOnY3Wt04VuRW5/9nsZvRWa/49L/oKO2bpOrnT/HvOuGEJRHQjws2cd7Br8FFyPK7DXZ5Pwj2yYxFYqcc1FZQa7v4SyR1mIgkuQujYyxaIFzKP4L+Vbl96SuXNqBLz8Go0oV0iHH+oN9o15whHAUxKHgKjQShXiXzqyXoAyJXCztfQf9U2kf27BCnbijifd6PyADORcTAqV3zsgD8kIi/XbmFpsAi43Je0id8z+0mZAcEORf1W1bTj4w+t2B2g0QLU51PNkwl1PeGQ5faH3FiSlYEeeZ9gpWgURZpS7ZbGC0Q+QqwgY4bUsACAyE/TX2E2qI5mv+1n0ihSBYqvpw4pCZqF6M/n02AA5Z7PxoG4D/AzmnNHZW1NVemJlmEOCVTdLpsn9M1JzEy/Ro0bjj4GC1c6arLVOhnrRrTdAWPKqDr/NUPycZ3/m+cW+Ag1m
 HvEQpWIl
 pb7N0SRJFLUvmWQu6pt6fDAQpwx0vPLdFYNtk/HrBDwV5D5JRQf/l2eIhACeK9w7agPTyNgmptK0fMtZJ4rIA9vbQJ7puZLiPLbqcNVWdYsbwk09KzKyqJyU2oS+7iXCt5HztAaCZX87CyA0C7qVSn+isdqTGJto+Gua1aWscvRfVlpaVc1Offt7vKE7TvVHRBVyKb/TFhXheMAyY2TFrt4MFBuCNCGBGh38MHkFqy35XgLI6/wIr9je96Kh9TIDzKY4leE7kOuMPx1Fm8udSja5/YtWOD3FaeLLwVmdVB9pJZ7g/Zo3fwwToRdssmVQ0qAqWR7D5+0zvcLLhE1v+o/0RsB5mr8WUFpF4QtibrfCQCVPxj8SS/TEmlU5SdtgFOKtrQR99P7pF2OHUfdE5Xlzc063mX2nq1aJDS+OB2Amv0vf51lGAAJEaHCs110ScaitrHqKOV+3p2q+L9teqqPjKr0Ts2BJZLxr8rq5crPuqW+84O8fPyFnkSjnNy/sSSulMWO352g8LkmFz0YNk2RCAqksWJniFvhAggq/zKEd7DSS+oA3wsuAB7ufX5cVJnlMYWVHNL7phO5U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/26 4:08 AM, Barry Song (Xiaomi) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> reset_bloom_filter() leaks a Bloom filter if two page table walkers race
> to allocate it for the same lruvec.
> 
> iterate_mm_list() picks the first walker of an iteration under
> mm_list->lock, but that walker calls reset_bloom_filter() after dropping
> the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
> in between, which makes the next walker the first one too:
> 
>      walker 1                          walker 2
>      ========                          ========
>      iterate_mm_list()
>        spin_lock(&mm_list->lock)
>        first = true
>        spin_unlock(&mm_list->lock)
>        reset_bloom_filter()
>          filters[gen] == NULL
>                                        iterate_mm_list()
>                                          first = true
>                                          reset_bloom_filter()
>                                            filters[gen] == NULL
>                                            filters[gen] = bitmap_zalloc()
>          filters[gen] = bitmap_zalloc()
> 
> Nothing points to walker 2's filter after that, so it is never freed.
> 
> Fix the race by using cmpxchg() to install the newly allocated Bloom
> filter and bitmap_free() to free it if another walker has already
> installed one.
> 
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Suggested-by: Kairui Song <ryncsn@gmail.com>
> [baohua@kernel.org: Changed the title and implemented Kairui's suggested
>   fix using cmpxchg() and bitmap_free()]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>   The patch was originally proposed by Chris and passed on to
>   Kairui and Barry by David.
> 
>   v1 -> v2:
>   - Use cmpxchg() and bitmap_free() instead of moving
>     reset_bloom_filter() under mm_list->lock, as suggested by Kairui.
>     This avoids a potential lock ordering inversion on PREEMPT_RT.
>   v1 link:
>   https://lore.kernel.org/all/20261212091933.58467-1-baohua@kernel.org/
> 
>   mm/vmscan.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5f95176f7969..e4847142b566 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3180,7 +3180,7 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
>   	unsigned long *filter;
>   	int gen = filter_gen_from_seq(seq);
>   
> -	filter = mm_state->filters[gen];
> +	filter = READ_ONCE(mm_state->filters[gen]);
>   	if (filter) {
>   		bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
>   		return;
> @@ -3188,7 +3188,8 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
>   
>   	filter = bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
>   			       __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWARN);
> -	WRITE_ONCE(mm_state->filters[gen], filter);
> +	if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
> +		bitmap_free(filter);

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


