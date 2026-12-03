Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F15CD606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TqHKzYRA
Received: by kanga.kvack.org (Postfix)
	id 141576B05B4; Thu,  3 Dec 2026 03:14:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F1536B05B5; Thu,  3 Dec 2026 03:14:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F225A6B05B6; Thu,  3 Dec 2026 03:14:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CCC2B6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:14:00 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4CE791C392E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:13:58 +0000 (UTC)
X-FDA: 85501958556.04.45E4CAE
Received: from mta0.migadu.com (out-194.mta0.migadu.com [91.218.175.194])
	by imf12.hostedemail.com (Postfix) with ESMTP id 121084000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:13:55 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=TqHKzYRA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.194 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796285636;
	b=THUSHwU7o0z6H3Nmsucn0ILPDVJsaPe7yFdSqyuEqdaL2QA2aJLgEh0urBw/zoZ1+mY7ES
	REo/nsDIe1yCvVom4RV12Z1bzdtr3YbvufUsE/V0P0lk29HwBTCDlLzH6PXQoiInMgEl2a
	Rn5nIabB6oAb2+dEuPNGwyImTiEs9Oo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796285636;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ph36enRLqFVamLUC2Y3h6PMpLEABP+xlpXRi5JM3Dlk=;
	b=vRn8aOiNmhCNKD29S7NV0ZjXvFVGXJk0nmfrGszOPMK+Hs8jRtB3c5E8I2CASQH+7Xv3S0
	nSh8KYa0NQ0f/YAiWBWUWP/JyPjR4SJQCALUrcRaiWUsKejPFImUo5qr6hsMONpLDpLI1y
	9mGgDn1eoBoeWdQVfWbU3+jzpoFbFss=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=TqHKzYRA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.194 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+tMYrSVrVg6DyDV0GOl3J6ew4upUbWpnQhCgBALX28k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796285634; v=1; x=1796890434;
 b=TqHKzYRAbLloT9LcJL91sLc780gQuUB4SDepDPw7WXCPi04cztW9YLKi70Fq20gp/WlsOZDD
 NMx2jz9bNaOeNQMYcmdUmbZ13pEz29uLAWUQKTHBorL28F18m4EOYvr27L7twwDSl8xKfLN2MDf
 TF9y+D4Xos+pgsx465AVuSVU=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 041dbcf3178206e8;
	Thu, 03 Dec 2026 08:13:54 +0000
X-Mizu-Trace-ID: 041dbcf3178206e8
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 16:13:43 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org, hebaoquan@kylinos.cn, kasong@tencent.com,
	linux-mm@kvack.org, mhocko@kernel.org, qi.zheng@linux.dev,
	shakeel.butt@linux.dev
Subject: Re: [PATCH 2/4] mm/mglru: rename positive_ctrl_err() to
 should_reclaim()
Message-ID: <axEkt2w1CdT8ejiH@fedora>
References: <20261202061720.284064-3-baoquan.he@linux.dev>
 <20261202095957.52379-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202095957.52379-1-baohua@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 121084000A
X-Rspamd-Server: rspam12
X-Stat-Signature: ipxsir64z74bfx6fqn5mfgi78ufkwomx
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796285635-954000
X-HE-Meta: U2FsdGVkX1+68460LIboVLSr76baFrSYFEdGxDrhem5hrCfahPqnN9ymTK41ykEKW35/5exClI6b3nOmnBmijD/tKJjY3ZIebjCfFFqO31Cfw8bcAarBhivDOr+gSIl9/l/sP/y4kw5IogKRF4VRAWBe5/sSTF3Gt7t8Uekr2Q4ProlaSLU2llrrQLJPfOgbprZe9buxZ4Afw48zY01zPdQiVWMZP6BJP3rBEdy9gXaAvS3XDdXSyziC4Trsm+Mf4TD88JfUWe15m9Hk29bJDDzK/FzfMsAyv39Dr/Vs7LM8c3wID/MjiM6p1fhS7Ug+LmyWfA6hReMit/XbNM8Qcy+FUoij8WmPqxQR2VModiCXXV/oDNPV6nBFSdxx1VA5J3ZuStfmXZMqIMDWB2+6LNKZMT9lZcRwsmoeBSDzEtbcZkAIjsCoKnWHKc7G1hWng7gvVjE77zp5ByWluhT0x8F4P0r06twKBRw99toiZAfBON3rC4Ig0iDXXhLn2oRHaybr0VHmQAt07fLVl8jq7Cjaf1st4PfG1NFPOb5At4t0fdEs3IEQujGUOXZL07XlPzTnGmte73wXbUr4qzPF5sazYXg2xVKq8KNdneN1pFYZRSeQ+n+MlCUh0EdhDxJCHWMD7a0+Su5uUZ41nugHdGyBqI02+T6xTsOomWdjukFlOCZSwPrU6QMXuXKurQw7iSp1uMaiaiQNpxpL1UySqCyUxc+nleLP05xHsUTiEPQcWruT4cSLVU4InR+BF2Gw53kjm9v0XkFwEMAwtm9Ji8l4wbHErQHLh7UjE9LcbxonkrBolq7WKwPTkXBnJa5f50cfZLKRSJlzNwf0xwZHPCX5q/b1tcWbsp7GOsDiYRJwoP27Bx5kQrVdhj8eBb0b+yQoOiKQnzTAVYsgsCHOmjAjxv1hZc8R/koSKZIGGXBbgClKygNmwfMogfpnLLBROotsmFAhEaxtksDa20k
 sdUyIrH6
 TqZ2BsQikp8KH6X+IvFphUk8URMMICQZGxikHE6IdEyvBUfgS91/apPKVB3z4OynSVHZNHDI8/Z+p3SUckdljNyxY9x//f8bD3rr0b97iPpm1Q07aMSzYkSCjW1xnYFIraLdzxof03zz+brVTX5RkeowNYE1Xjh34WdCIsziNhEqh0I6e4IHQboTKfs714WiQywoLUE+yYq6205tRYc6vJ83HCAEXg4vIkIBjc4AqVdizjr690FAXARp1Vj4CZO8HAMbsEKmYQn0JYm8bCoCxtsAyX2SZ7EOvwUQM0+Ts4wFrgDtJbjZlHOfz9mzmahB4T5xXGducx+0qpi8f3Ki3AUgPLBh+EV4bR1Szn974349M/UXlXzJyYwR84c5tXt+3pbIeulP1Fc2SY5DvtBkaD2F0pWu9WxG6RnEKYB94W6/XH6frYEL8IYi50aET9CHZOdeRSQfKPL6zR4DfhenPCSmo0B9MJO0vDHJFjjQMKdvyLGgaW4BeeUBhqaiYAEIXCE7NA7Ld/TdBFOij/brR512WsoB1wa+QnPaaDkpBEy/TGqno9W7M7NvSTA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/02/26 at 05:59pm, Barry Song (Xiaomi) wrote:
> On Wed, Dec 2, 2026 at 2:17 PM Baoquan He <baoquan.he@linux.dev> wrote:
> >
> > From: Baoquan He <hebaoquan@kylinos.cn>
> >
> > positive_ctrl_err() is named after control-theory jargon, which
> > obscures what the function actually asks: whether the candidate position
> > (pv) is worth reclaiming, i.e. it has a limited number of refaults or a
> > lower refaulted/total than the current position (sp).
> >
> > Rename it to should_reclaim() so the reclaim decision is self-evident at
> > its call site.
> 
> Yes, I agree we should definitely do something here. But simply
> renaming the function to should_reclaim() doesn't seem sufficient.
> Perhaps we could make things much clearer by doing something like
> this?

Makes sense to me, while the naming may need be carefully considerred. I
will think about this and update accoding to your suggestions. Thanks.

> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 443ee5d30531..65a0ae024524 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3483,7 +3483,7 @@ static bool iterate_mm_list_nowalk(struct lruvec *lruvec, unsigned long seq)
>   * 1. The D term may discount the other two terms over time so that long-lived
>   *    generations can resist stale information.
>   */
> -struct ctrl_pos {
> +struct refault_stats {
>  	unsigned long refaulted;
>  	unsigned long total;
>  	int gain;
> @@ -3492,8 +3492,8 @@ struct ctrl_pos {
>  /*
>   * __noipa works around gcc-16 warning for uninitialized use of pos->refaulted
>   */
> -static void __noipa read_ctrl_pos(struct lruvec *lruvec, int type, int tier_min,
> -				  int tier_max, int gain, struct ctrl_pos *pos)
> +static void __noipa read_refault_stats(struct lruvec *lruvec, int type, int tier_min,
> +				  int tier_max, int gain, struct refault_stats *pos)
>  {
>  	int i;
>  	struct lru_gen_folio *lrugen = &lruvec->lrugen;
> @@ -3511,7 +3511,7 @@ static void __noipa read_ctrl_pos(struct lruvec *lruvec, int type, int tier_min,
>  	}
>  }
>  
> -static void reset_ctrl_pos(struct lruvec *lruvec, int type, bool carryover)
> +static void reset_refault_stats(struct lruvec *lruvec, int type, bool carryover)
>  {
>  	int hist, tier;
>  	struct lru_gen_folio *lrugen = &lruvec->lrugen;
> @@ -3547,8 +3547,10 @@ static void reset_ctrl_pos(struct lruvec *lruvec, int type, bool carryover)
>  	}
>  }
>  
> -static bool positive_ctrl_err(struct ctrl_pos *sp, struct ctrl_pos *pv)
> +static bool can_reclaim_tier(struct refault_stats *base, struct refault_stats *cand)
>  {
> +	struct refault_stats *sp = base, *pv = cand;
> +
>  	/*
>  	 * Return true if the PV has a limited number of refaults or a lower
>  	 * refaulted/total than the SP.
> @@ -4288,7 +4290,7 @@ static bool inc_min_seq(struct lruvec *lruvec, int type, int swappiness)
>  			return false;
>  	}
>  done:
> -	reset_ctrl_pos(lruvec, type, true);
> +	reset_refault_stats(lruvec, type, true);
>  	WRITE_ONCE(lrugen->min_seq[type], lrugen->min_seq[type] + 1);
>  
>  	return true;
> @@ -4354,7 +4356,7 @@ static void try_to_inc_min_seq(struct lruvec *lruvec, int swappiness)
>  		if (min_seq[type] <= lrugen->min_seq[type])
>  			continue;
>  
> -		reset_ctrl_pos(lruvec, type, true);
> +		reset_refault_stats(lruvec, type, true);
>  		WRITE_ONCE(lrugen->min_seq[type], min_seq[type]);
>  	}
>  }
> @@ -4389,7 +4391,7 @@ static bool inc_max_seq(struct lruvec *lruvec, unsigned long seq, int swappiness
>  	}
>  
>  	for (type = 0; type < ANON_AND_FILE; type++)
> -		reset_ctrl_pos(lruvec, type, false);
> +		reset_refault_stats(lruvec, type, false);
>  
>  	next = lru_gen_from_seq(lrugen->max_seq + 1);
>  	WRITE_ONCE(lrugen->timestamps[next], jiffies);
> @@ -5193,7 +5195,7 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
>  static int get_tier_idx(struct lruvec *lruvec, int type)
>  {
>  	int tier;
> -	struct ctrl_pos sp, pv;
> +	struct refault_stats base, cand;
>  
>  	/*
>  	 * To leave a margin for fluctuations, use a larger gain factor (1:2).
> @@ -5202,9 +5204,9 @@ static int get_tier_idx(struct lruvec *lruvec, int type)
>  	 * protects the tiers above it.
>  	 */
>  	for (tier = LRU_TIER_MIN + 1; tier <= LRU_TIER_MAX; tier++) {
> -		read_ctrl_pos(lruvec, type, LRU_TIER_MIN, tier - 1, 1, &sp);
> -		read_ctrl_pos(lruvec, type, tier, tier, 2, &pv);
> -		if (!positive_ctrl_err(&sp, &pv))
> +		read_refault_stats(lruvec, type, LRU_TIER_MIN, tier - 1, 1, &base);
> +		read_refault_stats(lruvec, type, tier, tier, 2, &cand);
> +		if (!can_reclaim_tier(&base, &cand))
>  			break;
>  	}
>  

