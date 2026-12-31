Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26094606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 06:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ipx/8mNB
Received: by kanga.kvack.org (Postfix)
	id 137536B05B1; Thu, 31 Dec 2026 01:16:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C1336B05B2; Thu, 31 Dec 2026 01:16:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ECCE36B05B3; Thu, 31 Dec 2026 01:16:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C33CD6B05B1
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:16:27 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A852E40220
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 06:16:25 +0000 (UTC)
X-FDA: 85603268730.25.30B740A
Received: from out-196.mta0.migadu.com (out-196.mta0.migadu.com [91.218.175.196])
	by imf14.hostedemail.com (Postfix) with ESMTP id 67EEA100003
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 06:16:23 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="ipx/8mNB";
	spf=pass (imf14.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.196 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798697783;
	b=CbFlFXuRD9wHelDCMltUdkTP/kbQ/WaaHfGJTcBs0S74Xvl5ehdzN+M39gReTcjo4kt1Ek
	K9+CBkGUxc3QbYW+rkAfjBieFyPYnCq8KK5nMcypu/fpR4dN6NBiB2Pq42NUKkw72o9VGY
	df1Fzc8BoAa6FNB9Sk5OkfmL1PXaJHw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798697783;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zB/dhy+8N0oLzBqKuz5lvSLjrCqYztzOBLu2pVKv3ig=;
	b=gxlpbvw37HbvuMVH6bbguxhyAJYryh0l0WfsO59JMAnqN/iiOJbqT9+d6RtB/0ptwpyoGd
	NqnfHEIhTOCiqJK5dK9ZIPkyad/XS6bHYmnYAvjizIwyAmqolWHMg4YAqoIrL0xiAJdx/u
	hVANFWAq2nEgKx1wYktndR9ElVTCjU0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="ipx/8mNB";
	spf=pass (imf14.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.196 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=fncI1gcYZpvXuXmKB3hBf33NCVYeiPfyvYAWvpTfUKA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798697781; v=1; x=1799302581;
 b=ipx/8mNB67ASq0iDPWFbLNqWXPXIu/nM5T2J9QlPzaExOjhgKnIHXyor1O4dfMb0xrjogOPD
 US0vTdgWwx2zWjjq+iVIYZoW6qQpuks8jrosa1MTr7joNoQ+iy6NNuJ/o2dg6J6fQAd/+AaS9UG
 UMxOsJkpLyG1n/L25lSQ8SmE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 03f9012c8820ac11;
	Thu, 31 Dec 2026 06:16:21 +0000
X-Mizu-Trace-ID: 03f9012c8820ac11
X-Migadu-Flow: FLOW_OUT
Message-ID: <00a7ef82-20c6-498b-af1c-97b5912fe224@linux.dev>
Date: Thu, 31 Dec 2026 14:16:09 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] mm: mglru: make reset_batch_size() lockless
To: Vernon Yang <vernon2gm@gmail.com>, akpm@linux-foundation.org,
 kasong@tencent.com, baohua@kernel.org, axelrasmussen@google.com,
 baoquan.he@linux.dev
Cc: hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev,
 shakeel.butt@linux.dev, muchun.song@linux.dev, harry@kernel.org,
 linux-mm@kvack.org, cgroups@vger.kernel.org,
 Vernon Yang <yanglincheng@kylinos.cn>
References: <20261230103725.3728042-1-vernon2gm@gmail.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261230103725.3728042-1-vernon2gm@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: bp1a7pi9sdpbr96h3u55dmeu8antr9aa
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 67EEA100003
X-Rspamd-Server: rspam01
X-HE-Tag: 1798697783-247769
X-HE-Meta: U2FsdGVkX18yEIbvnmXBEO+9dFgBN0EnmW7Zpf0tmJBVHjc5f0wtQD3dtLI8C9Q18CJlUfSeJsn1Pz1VdDoowS0qNgwXgEln8Bj09gdVl0ToeUQFFAGA6RkPwFYVtx0z2QKuLTOV08GTIAoXqaqkbPp6kcHrfJL5HeRHcz9vPH60MQ62vFX1osy4n+80Vo+ZjLDTyalK6HPIM4PjR3LxE3C/ejH+VJf4dp9kiQjnrlhUMPMA7KyoGrm1Ed6muQ4K7FXQobFGNYCMrNtaFHwW74CauxIc9PkHXbQ31b5wHoqT/bj3GjsLXxfbJUifaPSuMt8Wga+XuViwH+Yd0SliNq7ere/wU+HvhZQgVS1pFmInKvYMiFo28F6Mc4qbjWjy3G/AUco4ZzUGuWVMMbRToaseLhJBq3TTtITTH8UN/Rv6lU9q7ma3aG0GSK/iqb0Erb5QvZv6NesryKYGPAvYm7d5Ub3/pbbYKJVjZX+U0LXGfBz10GoH71mVhqTLj4rXilS/ZxEHloVAWRvdxbHu6wRfYMyPG/LYfsRWN/fUmndtzJGBdDOCFNVWYWLzdAwWoFYBSHQAzZgrZzikPQs/bcnEx3bMDpS0W8VaPX3dOszEPJY951n9BBiAqKnMPpslt/dkn0u9v3yL64m8lCDXabgvqSt0wA376fqgQgIHxIIuSGA4/eajP0yrvM1nqbKFpAqXIcFlSu4W0fOYDlmBtoIMBLxL1PHT2TzuE61C1rmSD314S6cpHlrXYM+Aax2r2C/WfuYdRZmaMR4kIhpVH2Ma255Zc0Z/U84XHJPpA3NbmxxEir4HTyalBMN9BMZG/rQNDkhsmaENQdfBNM47NyqI7EahICtTv5vAZxteTnxSKfute1F4xGIdmsIuawYjvUZHXG6KQBPCUIlYEvTkb4zOzx+PpXT6jq0lgGdlwDxtvHizM1ZFITh+21+W5lK3auyIZrIZ0MR1Q+5UPm/
 JIKz69Td
 oCnktZzblDI0UREc5puczrK0/n4PDbQBds4SQu+lNT/NZq2eEnNgsDMcrcvcoypPktIZpV7D9NyOPNs+8l+deE3tzTA2yKF7V6mWJzpSspeWqrFDuG2xDFIV7RPcXktxb6SBIpc1PfKWrOrXFDVyiCBneEFt+K2/5hbjLa+ufxUo7RUHGxTgwv/04/ip0fpsGLLb2JEMnK83aC4MfXebxTSWY9yzWDxTzLs3MNa1bsGvjlehJpyMzFSWotbLYO3I0ssW3dUvm7lOQAslE9pU5QMosTQClXUbi+cwb5pkeP+9kRcp1znX4rWbwli0+D4h+UN5pM3B/rKO/QzzGil3XhBSynyfYOnZCNYmfKDS0/Vhh5Lhe+Xj4ovUkuiC1zR9lOxllJNOG7lTm0v474ESFiu/2ULhdeziNcnN0EuA8AqdIU4QIlnOd7d2i2KtmiWKHoq/Z/bko9hayS0hoyVASj+xQFUbdlAR2/Fs+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/26 6:37 PM, Vernon Yang wrote:
> From: Vernon Yang <yanglincheng@kylinos.cn>
> 
> Since commit 89f1c798647f ("mm/mglru: make generation page counters
> atomic") converted lrugen->nr_pages to atomic_long_t and
> commit 2f024fd54c2c ("mm/memcontrol: allow update of LRU statistic
> without holding LRU lock") introduced __update_lru_size_lockless(),
> updating generation page counters and active/inactive LRU size counters
> no longer requires lruvec->lru_lock.
> 
> However, reset_batch_size() still acquires lruvec->lru_lock via
> lruvec_live_lock_irq() even though every counter it updates is safe
> without the spinlock. This causes unnecessary lru_lock contention
> after each batch in walk_mm() and after lru_gen_look_around() in
> evict_folios().
> 
> Convert reset_batch_size() to run locklessly under rcu_read_lock()
> using __lruvec_get_live() and __update_lru_size_lockless().
> 
> Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
> ---
>   include/linux/memcontrol.h | 12 ------------
>   mm/vmscan.c                | 18 ++++++++++++------
>   2 files changed, 12 insertions(+), 18 deletions(-)
> 
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 886ca2fe6210..29bcdb2f77cb 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -1568,18 +1568,6 @@ static inline struct lruvec *__lruvec_get_live(struct lruvec *lruvec)
>   	return lruvec;
>   }
>   
> -static inline struct lruvec *lruvec_live_lock_irq(struct lruvec *lruvec)
> -{
> -#ifdef CONFIG_MEMCG
> -	rcu_read_lock();
> -	lruvec = __lruvec_get_live(lruvec);
> -	spin_lock_irq(&lruvec->lru_lock);
> -#else
> -	lruvec_lock_irq(lruvec);
> -#endif
> -	return lruvec;
> -}
> -
>   static inline void lruvec_unlock(struct lruvec *lruvec)
>   {
>   	spin_unlock(&lruvec->lru_lock);
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 1dfc383c559c..1deab2184ea3 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3796,11 +3796,15 @@ static void update_batch_size(struct lru_gen_mm_walk *walk, struct folio *folio,
>   static void reset_batch_size(struct lru_gen_mm_walk *walk)
>   {
>   	int gen, type, zone;
> -	struct lruvec *lruvec = lruvec_live_lock_irq(walk->lruvec);
> -	struct lru_gen_folio *lrugen = &lruvec->lrugen;
> +	struct lruvec *lruvec;
> +	struct lru_gen_folio *lrugen;
>   
>   	walk->batched = 0;
>   
> +	rcu_read_lock();
> +	lruvec = __lruvec_get_live(walk->lruvec);

Ok, so this is still safe in the reparenting case.

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi



