Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA9CC606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WGmvtt6G
Received: by kanga.kvack.org (Postfix)
	id C17426B06EB; Thu, 10 Dec 2026 00:14:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC76F6B06ED; Thu, 10 Dec 2026 00:14:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB65C6B06EE; Thu, 10 Dec 2026 00:14:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 86ED46B06EB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:14:56 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B24AE1C3E7C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:14:55 +0000 (UTC)
X-FDA: 85526908950.29.5805F40
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	by imf17.hostedemail.com (Postfix) with ESMTP id CC8994000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:14:53 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=WGmvtt6G;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.44 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796879693;
	b=Nk1O5DTCQHwETSx2ZzoCKvSkuqffjtNHoXtNoJbF3vlTBeesfykWo3hRuJyIX9spsfVS/V
	HsTSBHFH32v3R5Q994Y5kOX5/2LiSvKAIK1yQd/3imhkELH0H59H9osBVP+tUjaqhiNiBf
	Ks1s1yLBfTrFrH7ZSa0oFPqDFNb7AHs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796879693;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r8vAg+rS0VdmXf3+VJElMzReWg1QCpvykQFk/txSY6M=;
	b=rtIIE7pFIkVgiAiXw2uk9G8nAytSSzHvJLHoEleTUf75e73LwSRSHuivcn2gWlxt8+UDj/
	eQOdEIrW7FyapLCBgYrqfkX9yuG7TQLZiT70GW7gXsz12Pd1B6ct/sl8wzo3Dya7QUs+Zd
	5gBupFvkkfVdppn3L9umqFVWpW8rswU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=WGmvtt6G;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.44 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d4d38913so2231786d6.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 21:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796879693; x=1797484493; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r8vAg+rS0VdmXf3+VJElMzReWg1QCpvykQFk/txSY6M=;
        b=WGmvtt6Gcmcuk+/dcMFciuMzJd2GhkoGWei3zqI0pxpjA5mSy8gBtxRWIDISIMDL5j
         MtKUwKH47fuO/tuwq4P4c/kpKYPVkXwnY7lSPxGJLNyToGeBdCZ1IDZ/6jHp0Aci1Irc
         X5ID6lapL+GYVoQEfFH3UrRFFIQoZcZHUW1VvhfZqOalAYdUx4DSZsoW2G3JI/JfNTDc
         yKCtj6XAHkk5R4AFWHf2CZD1+5mwzVVQTcY5dH5/KcSHDy8Zv+bXCxKSKgexdlGnqz0d
         wHTrQJflTuj/wY/QwQ9VEa82DU9H0WUm55FN1L3yyuHggkFD7EZ0mr12eabCQvsuNrOy
         FMIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796879693; x=1797484493;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8vAg+rS0VdmXf3+VJElMzReWg1QCpvykQFk/txSY6M=;
        b=LF8/eyTOR8O7VyjBvLE64ETNOcKI4Zp9tELwq0PVYcJd83vRkNpS7gGfvuwFBkFKN+
         ZHpy9BN1SHEYefLY94aw5ADUuEVk3TiYBqCfzshjd4yrPIllJ/MhqVGRwV7H25V9Tz76
         U2RAy5fbmC+W/XKpVcrD7eeGWLReXNh34A1bdhr94j0jfx47aE4GcKhl6Pxz2AnN6NrU
         EpSBBZaeH0nNLEJ6Y2EWK2b2gW5rFGTRfJN77qia4FI4UAIaRl0Tz0xXqyepuHaekljj
         XiPujtnBpgesr/JbmcMwOjaAftoZO07iUPDU9bUFzH1kPObPPEf70L6Q48FseDqTvrNc
         P5Qw==
X-Forwarded-Encrypted: i=1; AL+hErHrLuBS3LM49CdZlhSJGoE6Lo8VC/gehfL5jRUleOWqYVsp6R6Yn1RCtLevkQGWQJ3M4JThN4AUqQ==@kvack.org
X-Gm-Message-State: AB4q+uEAEK02BNTsJglnmhpQdJpd/BORlawQmjkrTQr6hNdCCKbaDcqn
	Mj4fGLyZ7D7//TCbAYlkcOEPA+MCsbnG9K+IIYCARkUWHn4RmDy3RRh6yNOFRaxFOiQ=
X-Gm-Gg: AZFdTZdqO42wAKenloegkg4MaOPl2wqLD3rfeN4P5+CY5CuEB6IeJZp93ouH2emo6E2
	1Toqty4O/URx0qx5bUIQgynJKNWG+V0ogwz04Wj53x/vkx+rwE2w0br9RVc+yHmHyB5mETIT9fY
	k2pSsSqXdG2Hcnoshd63Tdpw31tQpcGV5S3Oxa/tAY8E7nfi1r+isEoovIPwZgj3yTzdrEDeCuP
	HuD0GqKWHUBuZ++olsyd560mZpJD+p3zoIRDUg5LAQ+TvoL+wCNnUelb7kQ+nMxKQy+N2OIZcX7
	rOIckwHkj4ps1aWZLnhDCEsNSPaoR2bmZwAsiEHMf98beH2JH5OK8erT8TCPt5bjbMzWbwp9oU7
	wIaBXgsOmAC5JWJmjAOO6+1FET3zLrqWw1nEHBZeHwuNf89bPVQuTNiL6owot497DaSMHnUwesx
	XYPY0C0FhSDQCjubMaQnfd1l4mltxGrYqs+PqSo0RndxQXqXFRuh1jzCDhK/Ni5hdWdK6ZjEFu4
	ALIkPnwC7bnVUej1cd9br7BiGJzajXcFOw4x2NP5S8l9Z8XzAL4t92FiBNPckfiYVRtlK+W5Q+F
	bvdSTkfveeVZW4Q2B5UqPpzylmI0E4fgrCdiFX/pfVVslWRngCIZFOljntgWtWE2tmmMeTEF5vY
	fu4SDPIyKEfxvtpTCSUdE77xw9w48
X-Received: by 2002:a05:6214:428d:b0:921:7815:2632 with SMTP id 6a1803df08f44-923c372c128mr77075936d6.57.1796879692925;
        Wed, 09 Dec 2026 21:14:52 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3157656sm34051556d6.24.2026.12.09.21.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:14:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/3] mm: always clear kswapd hopeless when above wmark
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: David Stevens <stevensd@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Gregory Price <gourry@gourry.net>, Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261208-fix-kswapd-v1-3-21028518d649@google.com>
References: <20261208-fix-kswapd-v1-0-21028518d649@google.com>
 <20261208-fix-kswapd-v1-3-21028518d649@google.com>
Date: Thu, 10 Dec 2026 00:14:48 -0500
Message-Id: <179687968876.3270528.4449009915210036182.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: kaugy31tywhjdh1m1md94iuqanymdsji
X-Rspamd-Queue-Id: CC8994000A
X-HE-Tag: 1796879693-373085
X-HE-Meta: U2FsdGVkX18lcOhdQS6OOBY+6BzX8QGZhpCdfwuQnJBTAfe87DZnJndKeuQpDQVcTq7SSK7//SdofIsvSmmQleJhQ8p6gn9xGiBsf45OMqs6QfP1d5wh+xXq/r+2iQQFA2UVPsdgEdx0o6c7z4e1wbmUrzX3rjxBgUgvUbYntpkEjVZYnoaUzBuzACmtwvqClWB1hZ3JIAsVfZm4bC0dE3fjW1LMjbVHAsiTKhqUSC86fpPL13rZFFkZwx3+Hg/95ckdwXYav5Pc/Of+0FSiGeISaJXsK6w7kg8pWROAUQjtTfzUko4z053HmE15XA/jub7Uw08aN+f3lnV86kUq3pLoT+xp7IJR7niztAfYSInnLggSPe9MgDDsye2pBVmhr2dpHCXRfvGu9rYlk5c376wfpnZXIykS+cXyKSnf/IQHAak8GIZ/Bnc43QmWbJOm6iAesxqMsAjK4+YqDFtZfqW8vd/AODHCkZv2H3oIhvg5dSSt0oNlK4fwzNeR84vIcz+dVvHQ81vDqXoHG7kRkhYsCHmEpeWqUGrzJ+CdJMfV1bC+8FEvIzlFHx+WswV9kX8/6m8BuzdBEU1l9rZhquRhooej5+xGpx4LO8MGanGXARSLoTeAUJ39ysTlVdh2hKcLXMrCKYiZC0BjvFk+1dhdkgUsEyI0M7dGCknGGcjKyXPF1N3Ahqun/rdBYkyWuSp2anVKJ5bpQTbtQJ5QoGyL/Q9JJZTdRqUwk+koj5mvNPJhggvWwSDCk21X9CPpCo0Hi1TOCWpkQxFqX/Id4BAV3TlXWSPsYZXCK8iV7RdwQWoM2RjsKCW3GeNzYIRUBJ+A6BgSF7JrtpkDL8QxeSOR8JSyT06mSgcfqkQDAlQ0G21JLUVrmPNwBXKIZRoqONcuOhxZ4XU44+PaDs3yEV4fHRAh5juqnYrr7NVFiGUXx2A4Vf/V6ijjvyPGgr2FpqZ8n4YMcpvAYwh/G6L
 p9us8hLv
 WOhyXJKh4+k01gIUBy8qTto1+PVVQ/5lg33aSzZO7WcwTI7NqkYIlMuhBq59riLvcOnC9NJnxaDgLkydUM0+026gyb/4pFJBGMpwa9xpUWzR++5H6q7+nEyRDbdmVT6CgyadGS2Gil9tWXIvvTIVfVDrjO3HqO7GW5tT6G+qjD5C3bfN6uet+mNtdo1eUC56S4XM1NJPmxjP2kYlumSEcQSgzYgB5UogY4nb4FYr4ZrqoGVGoRwX2m5UyZAS0fIMW2nztl3fyyBWjgpBvOEQ6023ZpL7tDo2sqUaYoOHG0Bxx1WYb/YGyQ7G/aai9uAB8rbeoIW5pkbFmU/xBhiSC5tbXATBbmgxA3EEGYmKba1WJxjCV9PtckSU6e249SLceUJ7TEOBntxG5r1K/tMOt8dSdU5txr1V86gfNYfiHPolRejKcDVvFqaLtc9ktsXDfUbFzkwUtbGEPpWkr84XanvRNbejFZdoa6hYT/JngD/9sxvMzwEIhetHpA6JKg/lOvejcbLfjb+pGYnbcVzzWGjuniJkXj15QwJFDeGPwaoEccfmGnK4qrbvqZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-08 20:45 -0800, David Stevens wrote:
> When freeing memory pushes a zone above the high watermark, always
> clear kswapd hopeless state (instead of only doing the clear on
> multi-node systems). This allows kswapd to wake up immediately the next
> time the low wmark is breached, instead of needing to wait until the min
> wmark is hit.
> 
> Signed-off-by: David Stevens <stevensd@google.com>
> ---
>  mm/page_alloc.c | 11 ++++-------
>  1 file changed, 4 insertions(+), 7 deletions(-)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6..f4f6658d4e67 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -2938,14 +2938,11 @@ static bool free_frozen_page_commit(struct zone *zone,
>  		clear_bit(ZONE_BELOW_HIGH, &zone->flags);
>  
>  		/*
> -		 * Assume that memory pressure on this node is gone and may be
> -		 * in a reclaimable state. If a memory fallback node exists,
> -		 * direct reclaim may not have been triggered, causing a
> -		 * 'hopeless node' to stay in that state for a while.  Let
> -		 * kswapd work again by resetting kswapd_failures.
> +		 * Assume that memory pressure is gone and this node may be in
> +		 * a reclaimable state. Let kswapd start the next time we fall
> +		 * below the low wmark by resetting kswapd_failures.
>  		 */
> -		if (kswapd_test_hopeless(pgdat) &&
> -		    num_node_state(N_MEMORY) > 1)
> +		if (kswapd_test_hopeless(pgdat))
>  			kswapd_clear_hopeless(pgdat, KSWAPD_CLEAR_HOPELESS_PCP);


This exact change was being discussed here:

https://lore.kernel.org/linux-mm/DM92ROTIF1U8.26CQNH7ZPEBG@nvidia.com/
https://lore.kernel.org/linux-mm/20261019201321.GJ371161@cmpxchg.org/

Interesting to see Sashiko triggering on this now.

I agree with both Zi and Johannes from prior discussions that this
check should probably be dropped regardless.

Sashiko seems to be simply reporting a behavioral changes as a
regression, which it can't possibly know from static analysis.

May be worth trying to collect a little data on this, but it's probably
fine if we reignite kswapd here

-- 
~Gregory


