Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3B2B606A68A
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 08:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZknZ2Jj7
Received: by kanga.kvack.org (Postfix)
	id D6C6D6B05B6; Thu, 31 Dec 2026 03:55:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D1BA56B05B7; Thu, 31 Dec 2026 03:55:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0B0B6B05B8; Thu, 31 Dec 2026 03:55:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8A2426B05B6
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:55:42 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 092F512020A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:55:42 +0000 (UTC)
X-FDA: 85603670124.04.83AF4D1
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf04.hostedemail.com (Postfix) with ESMTP id 225E840008
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:55:39 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=ZknZ2Jj7;
	spf=pass (imf04.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798707340;
	b=4vPKeL7/yHVOHNwPZNcXj8FJiIpO+1VHywN//FU3IIE23Eqg06jwOgRsEJ5Iw4/8UQm2W1
	PjFtjz06l+kaLVOJhtkVuh5OMB2UWI311VrTU6T9wP+gAuVp065beExT+48pfudiRJEMZH
	OcfB7mFTfMQiyImMqMI+SWsFNf4KWFQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798707340;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vnW9lF1G+6TQwxNGiUZNG4jlKIgogNLp+36D05xVrUE=;
	b=gOX/h9W3RLZeo9PaqZRuqh1eB4FCfGIzB42Ji5bigtVkxMennK4qSB2PBeguFVn+5j3WyA
	pDQuLNo/qR6f8AOdIw9JwSI0L4H8XgYIQjcpdLQAJKsVn+Nld1yqmytm0z9ti6wVmG92Wi
	iUIANMXII/PSny1XsBX5AOxnAb2aRtg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=ZknZ2Jj7;
	spf=pass (imf04.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso6970112f8f.1
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 00:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798707339; x=1799312139; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vnW9lF1G+6TQwxNGiUZNG4jlKIgogNLp+36D05xVrUE=;
        b=ZknZ2Jj7z0YFXt5e6mrFZTCEp5yIO7R/4muFJfUpLAphYXd5f3DWiuoCBFbO/PIqEJ
         F6wgQtLka5WYutuaAWq1UNDIdLwIIYKMX8uJbm84EREGEDjuE74aFo7s5pUrMscsvPqM
         os42NodHCx9SwvP2ZdpAdkL8ya7DyIhJOx/D9yraOpy2wHHOwnlq1D0WDrsVwpXfrR10
         6weAbk+g5CfTuPCUMFX1/jxlR2n+Tkuhy4feYenZF3BkHEprPswgyTyGwoR8vmtkqbNI
         SOgD6Un8uJtEEFceEvvrfUvQOEC4Hrk6Ko1z0JBxEHcklzfR7jJw1PE+asZlgcMUEf2w
         vaPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707339; x=1799312139;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vnW9lF1G+6TQwxNGiUZNG4jlKIgogNLp+36D05xVrUE=;
        b=TARjQgq9RusEhrMqaYW+2XSjEaVCr/nE47gpQXj7YAvvBuoewHYSy42vsJHVbGDnQl
         oOINjeSHrd01a5qb1378DKWPU9iC/HFGDLa1w9daTPIUr8vs2naLrsKjQnOk9bAi+QGU
         1EMOeVQw5Fvo6Mqy3YSyWA8FX2V+Z1r13jsWJfUuvT7Ux1nomm9MoqM9mjHn10vsdDyB
         BH2OV2N97wWbM7DrrV9MBINk6PMYIaN94bRZ+B7knOl5cRpQEDSFmnbH7JGK7VmIn4Zl
         dcoi4jO4aFps7c0HN/0y8pniOpgtH3mz5a8aWwHqksCIjUYPW4lpoEpSR2IyWWq9yvvj
         eVUw==
X-Gm-Message-State: AB4q+uFL6CZ5749YfZZUakcnCmgtTT5lNoCEuC0JC79kCxvP2lKnu6zO
	TEGUkIzFMPi5up9ud8R2AWtcH+ISH47OloVzUqYM/+hjLRgHOsRmBRiGHHmT2FElKII=
X-Gm-Gg: AZFdTZc2SuN68CUfj3VbGJeQPsmV3PDibdWvm+YY5bSnGm8Q8hbPM8wJICGQmwBqf41
	yJnND76U21ZedqXj09NK7i0W6ylIR0YZf/ExYhmvE1UfmspASSC6YKkj95SyM3q4uF+LvJAJgro
	qywQI3HnyF+2k49CjB+M6ryGA98TtE3eQbtEIEBaERSYNXhK3qrZ8XgAzff5NQ5NB9hfN6tuFzq
	i7vQky1RPkNsDFsthQgGf77WL7kWQQ2Dx4u+siWltjCZuUVhB2EjKgXJQP3IVgRsuzpz1UCNmz1
	4DNxrsXexJblJcXouU43flwXAVDH/cATtML6XG2adAG3QEU+EqmpxPV/muNg6+gP8tWonHZfHOi
	bi7Af9O+OHTSa8CjhnAuuBWz09eePmkN8RqSea0w7nxypNm9cmXtyk6Uwj2qNb1EWlQ7dS3zbBt
	WepvEoeDTgqM9UlnH25kWaEryMZdUK7kLwCua137uXsjlDBdgvRQzS+P9IDcpbuMeGXqjF6z5vz
	TgNK8MMoNpxgtR7El8Ki/ab3MOFkPHOarnMUL+6tk8J6xraBLsxvOEA88Y3Gvk1Jq6rFu8/QQsA
	iuA5r8Y/6FhIpLc0Ugz9ziCGOFHufkKpzdlThaCVmpp20tfLnObxiBJTSy87Rg==
X-Received: by 2002:a05:6000:420d:b0:4f1:5e0a:4abe with SMTP id ffacd0b85a97d-4f15e0a4d33mr28522106f8f.2.1798707338840;
        Thu, 31 Dec 2026 00:55:38 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm77058514f8f.44.2026.12.31.00.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:55:38 -0800 (PST)
Date: Thu, 31 Dec 2026 09:55:37 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Robert Kolchmeyer <rkolchmeyer@google.com>,
	Roman Gushchin <roman@kernel.org>
Subject: Re: [PATCH 4/4] mm/memcontrol: scale the memory.high delay cap with
 the charge size
Message-ID: <azYYiYTyPLCPGQgn@tiehlicka>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
 <e0a356c2f0bc4db08483e21f4409601e.4@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.4@linux-foundation.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 225E840008
X-Rspamd-Server: rspam03
X-Stat-Signature: 6fqrz3ztwax99j8pmf7y5n3xy3ip5d9o
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798707339-239011
X-HE-Meta: U2FsdGVkX19rxxclhRukUOR1krpI2trLWRTXbLfNtkb6HXC9Ftk6HZBLYRB+Sdt0I16LvrlWzpMsHqxVOGe+e4mCYO31MtB0rsyNV0DNu7ZmrkyyHNDookcy2yzKbapr0FhCcNhoo+0Cda1a3+vFQoN1ocTV/eN4DZEiDoEciHM9dxEc4JuGZFpX5E5vBCZvpTw8ElS5MFaAvGt3gm08ccjxtPAyYF4rrKRRCu6iJ5i2jtVKBm6bExgPUvKMiq99J/wm6EVc2xnvv6JWr7XhcyrcFYpXlo7Kr/639y4edNsWKFit8aBG4uvindZVmZ3/atMm0u+OeOjzzafDDSFC0hWWGlg0S0Xa0wHSQ6woPogZnnK+/V2SoLLWK5rf+PG9HzwcVW0pt6xoKlZvmm3b5AZAJ/WG+nYvK4MUcIU32dS541oQplC724a8vpDjtfZWfaOdXX8PoNKQ9iIXcw7eaw6fx4vYegt8UAQg3EIwnv+zDXseILlb6wI+xSG1wifvyA+e3UuXFlCGTKYj54KrtY/m8lLIQvcNJIxlJzbfXCvQ2Nhm6aKSG1rt282z/FLT08p2j8dcQoqzGJB+n+2L3GRIg/owaqYjutcKLKN9a276N6MV+2OOJnofmCeRHjtQS2V/xe2gEONAsc8HeNj9LIQ8vzZ6MoFRmawqV8iODRB0ClfAWjUzYTvRv1Ikj+gttFWHon9DBSHy8YNQ5cydND5RWt3+AINwvmprYRcw8HFBu1ISgiPd9v2sOUwA/ZQW17UrpIT9rAMjb/9Tjs2XlwKXpie1dLXTAt2fPKd2H49AeQXScZrXLJxYmOQ9xX9NoFoOMTJ5dfmYigO911I6QrcOhFWHi3jOmR55MLespGg4hSCwLZlgHUpOl8TaSA5gYdnM/tqrXsY1FigR8vBCICeq3gX1uzznvDo+ht+0we4o+g8PZn2siifjbosuXJSfUrznQIPD97W2bMw/xUc
 Yft/Tqie
 /YhUmC/g+faiZmbeeF6tFZiiVGAVWQRHpQW+MLSyd2F8ubTKAtkrV9oST9QKfTMr3ZwnmE6Q/df1r2Q6ToBib6B2QZkcoJTaJerJ5nS5aGduI341JXoULWtSX3F6olADpqxUEJXwjP63yV/RNU51TGRl4OqUp2C4cDwqpQEmIzfIdmWiWoMFtx5iHAJ27Ne1Z8CnTRhML17npMhoWDTV+TSPWI0AtSSVD1xgatyliWEomNVVPXzojrOlN9+dDySBt37sJnRQjUN5ytljoTcyBq+vC/QeV6ONkypbilibZj6yzk90DNrBAu5vsDqmEf82zPGfALFXqH6twbBf/WNR3vlJNKvqblbkt8f9dXFargU1xrGDVpy3UczXEVvJ3FlQqJcaVoXUn/dhdFIkfEQrX1/mALY9rB/c5fd2KV0hiNxEJQ2l00tr1OQJTV9fwuhdTbBrzWIukX5UiQn6WC+pCwWBHw+bk6vP6tnrirb0lUfv08vQbwCZ5UvTpTs1lYPQ3Q8pRgnhVrCk00rU5pEptfPkNlOBYgDeGyL+SHw+ygp2Dq6KwXoEpMaY0jYPgEJouyHlTZBB4JjKlvYh9oJWVNCqauqD3Sd2oFPk+WlOs1AuTloQV0Xds8uI7YFn2hKzeYFtBL4lOTxpkKEpadbxFnqliIjM+vCfPWcPbYFTB4Ac6EA4e3lJuPuC2Zg8OcwSf9ks/ccOXuCcspeCYMb6cUCEEnyLcARYME6AtaL7HIvgfLuG9doPzFywUL/OLFeOkd5s5IxjlJpY6zngdHt3Ki83Fimk4NRv6w1M7c+5kn6uLDZI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Shakeel is working on some changes in the high limit reclaim IIRC, so I
will defer to him here.

On Wed 30-12-26 17:38:31, Andrew Morton wrote:
> On a 64K kernel a task faulting in 16MB of anonymous memory took 45
> seconds with four-page charge batches, up from eight seconds with 64-page
> batches.  The cgroup had memory.high=8M, memory.max=50M and no swap.  With
> memory.high=max both runs took about 13ms.
> 
> calculate_high_delay() scales the delay by the number of pages charged,
> but the two-second cap applies to each sleep.  Once the task is far enough
> over memory.high, it can sleep for two seconds every four pages instead of
> every 64 pages.  The task can return to userspace and be throttled after
> each fault that refills the stock.
> 
> Scale the cap in proportion to the number of pages charged, up to the
> existing two seconds for 64 pages.  Use a full stock batch as the minimum
> when the charge succeeds only after retrying with the exact page count. 
> This preserves the existing cap on 4K kernels.
> 
> This also applies to the combined memory.high and memory.swap.high delay. 
> It leaves the threshold for skipping short sleeps alone.
> 
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Robert Kolchmeyer <rkolchmeyer@google.com>
> Cc: Roman Gushchin <roman@kernel.org>
> ---
> Testing on 72-CPU emulated arm64 with 64K pages:
> The intermediate kernel differed from the complete kernel only by
> this patch.  With memory.high=8M, memory.max=50M, swap.max=0 and
> 16 MiB of anonymous faults, elapsed time was 39,256 ms before
> this patch and 3,928 ms after it.  The longest fault fell from
> 2016 ms to 133 ms; these were single uninstrumented runs.
> With memory.high and memory.swap.high active, elapsed time fell
> from 133,448 ms to 8,863 ms.  The 9 MiB modest-overage test was
> 235 ms on both kernels.  An exact-charge fallback completed on
> both.  On 4K-page x86 controls, the high-limit run was 65,085 ms
> before the stack and 63,033 ms after it.
> 
> The minimum sleep threshold remains unchanged.  This patch does
> not repair insufficient throttling at small overages.
> 
>  mm/memcontrol.c |   14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> --- a/mm/memcontrol.c~mm-memcontrol-scale-the-memoryhigh-delay-cap-with-the-charge-size
> +++ a/mm/memcontrol.c
> @@ -2673,6 +2673,7 @@ static u64 calculate_high_delay(unsigned
>  void __mem_cgroup_handle_over_high(gfp_t gfp_mask)
>  {
>  	u64 penalty_jiffies;
> +	unsigned int batch;
>  	unsigned long pflags;
>  	unsigned long nr_reclaimed;
>  	unsigned int nr_pages = current->memcg_nr_pages_over_high;
> @@ -2719,11 +2720,16 @@ retry_reclaim:
>  						swap_find_max_overage(memcg));
>  
>  	/*
> -	 * Clamp the max delay per usermode return so as to still keep the
> -	 * application moving forwards and also permit diagnostics, albeit
> -	 * extremely slowly.
> +	 * A task can sleep on each stock refill.  With smaller stocks,
> +	 * charging MEMCG_CHARGE_BATCH pages can incur several sleeps.
> +	 * Scale their cap just as we scale the delay, allowing at least
> +	 * one stock refill for a charge that bypassed batching.
>  	 */
> -	penalty_jiffies = min(penalty_jiffies, MEMCG_MAX_HIGH_DELAY_JIFFIES);
> +	batch = clamp_t(unsigned int, nr_pages, MEMCG_STOCK_HIGH,
> +			MEMCG_CHARGE_BATCH);
> +	penalty_jiffies = min_t(u64, penalty_jiffies,
> +				DIV_ROUND_UP(MEMCG_MAX_HIGH_DELAY_JIFFIES * batch,
> +					     MEMCG_CHARGE_BATCH));
>  
>  	/*
>  	 * Don't sleep if the amount of jiffies this memcg owes us is so low
> _

-- 
Michal Hocko
SUSE Labs

