Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30CCC606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHTll8XW
Received: by kanga.kvack.org (Postfix)
	id 321BA6B05B0; Wed,  9 Dec 2026 13:02:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D24E6B05B1; Wed,  9 Dec 2026 13:02:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C08F6B05B2; Wed,  9 Dec 2026 13:02:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8F5E66B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:02:23 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1064F1A04BC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:02:23 +0000 (UTC)
X-FDA: 85525214166.11.81CD762
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0E4761C001C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:02:20 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EHTll8XW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.54 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796839341;
	b=fpWOBXaNU/lHcnFFW4KCIIxirFuTkdHyFeE70Y8l0pMd2Xwcny6jsvlpKnuUReo1MP/LX+
	IhR8PkWIshZtKi6FB0hqMFVrkIwoT43AbkJHcGifUy0ZPQONyjWMURyk15g0CaMgI3gH7N
	drdFYZBYLkx3w8TU50hXKqPwXva2/HM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796839341;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j3wBIeghO47KGk4xf/Sjhk8hOyfHnLh3WDH8mnxy+fM=;
	b=eHnBV0ZeTbeY/ucOCYj8/DcB4qDDhs0Qh+JNY15TGV27nT/hg+tuUR1/yUitATgzIZs9LC
	ZAh15WBPEoiXiV3VI9iCOqOIXYm6+8mYBhRMuLczorU10xR0KYzUFs16gIjyVIsu3Jxi4r
	WBIeFYPLbhv5ixPfv+Hs/GqSO/F3/GY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EHTll8XW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.54 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8629ef8613aso472658a34.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839340; x=1797444140; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j3wBIeghO47KGk4xf/Sjhk8hOyfHnLh3WDH8mnxy+fM=;
        b=EHTll8XWuRGIIjSinIrrrN3qPnDxXI5kbLNRsaqIl3opGDaq1FCyDquh/wjD0vBy6v
         E24RrSufSreeWewutgkmxeFSRluOYmKVH4hSzqCSy7CX6Czu/yqkQDzNeCvfnR5S+xgx
         MmLrI+RYNBirsuVtdY7s3+oAkWMm7KwGiD7oqvHZ7GjdzegGUo6rGgR0JTngQWLwdjXA
         WWNgp/jY3cKlyxbFeLPffJwHmYZdOnK49TofwGeT9yd/pM4EwuxgV1QQECUQvuc68kch
         1zPoL0h9k+boh5aPM4xUb/nazpYJfu8xdDf/WTqnaP1q/UE15aHRlUBANCqY+DBx+BeS
         1lJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839340; x=1797444140;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j3wBIeghO47KGk4xf/Sjhk8hOyfHnLh3WDH8mnxy+fM=;
        b=111ok1WjRU84MX70wmRGvsgybQybN+60K3KrPLIu737C0Y1tzThSU8kdjcxbZ69MWx
         6uxG4GOCrlRD1Eu7UsmKgH8uhQtLyuL6+cv853dTBiaOMfXuTa229sLyMDqpgFA4SN73
         tpj5PUoBG7osltZOjoEmfZglMGbhrU8Xpmc5anD5ehtZ6rkPb8OWhsEWgbx9lHvMe7CY
         f3iFN40ybADt1Q/1Ltd0qU7URPn6H1eTY/e9OMP9u1m0UrSaa/oSXZodyxZLEDfHhtKJ
         4Oam9Ultr9g65zM+8ievj3oVL8dqszv4Y0CBIqtWm1ACgpvOqKzxmlMsIwLVingqy9ix
         yRLg==
X-Forwarded-Encrypted: i=1; AL+hErEyYJJ9rMFtyqKTr5Cw++tUIW71ZqjQp28mWu9IeO2uLua8RhK2yrt5PueA70o935lnE+gAJ+kFlQ==@kvack.org
X-Gm-Message-State: APuU4Z9VxxL8oYW9Ms9gzJFLxJ3E09MSM4o+/jFmh8glDbcRwkuTeS7l
	f2pm98kPmxJ/Wcd+VlOw+bXI2wvcpooeXTkMz1PKWphAmbhKpsYFdOOo
X-Gm-Gg: AZFdTZdA41j9xg9LWkYdwkrHg3fcGNMIQtsAtU2iGLOrx62EEkjV71QwfSq4RbmDSvQ
	EWL1mICQjNKWtSfBz9k99IpUh3mG5LmIPKGy6FOOTTQ4ai+q0iU7eyGo+BtCGLlRovO3wiN97gk
	IKj4ymkG3oV/05Ks1XWDW8MyfeVFxa1lMnTMOnjdRCTgoWHym94thu6d3nMLHd61tn18suo1URZ
	I5FB/0yaP9b3VhP+7VV8au3J99p9YtEQZP8bgcVixgm3BCwZsMK3xcKtxm834OFYSRrruCrkNCD
	4E1PjkAwfaArgR3xYDbSoNCxnipHMLtejcxP+qh96U4nFPcgaqWTqqMFJgFjRaeajBcmIHDPtJU
	JXxUFnHcvSdsABcenMs4KShAP2wL2Rw0muUKqKupnmiCdXF+Fitr/+ldztQW7VvSJpYXX3m6cpx
	HFGPmbOjWes65lUTv9+LJ4WKddTycEybALRmxr+XogyDPpyY8S5XfoKRSOwq1HcNEE8uh9p+py7
	bcaqIDD0nW9kd1j9O7p++l3T0pEimduUJA/hXWqD4Z8O7J6dnOechHAWRIGFwuVUobnqpN/BqOH
	wY7WdH0ZAMAJx/Sid7RSF+jkCBpM8PGdphFmPsQ3E2wBtIETtfvC1Xd240FcrCGZoci6i+Xa6P5
	sz1ce5w==
X-Received: by 2002:a05:6830:4c03:b0:861:69b7:9a2e with SMTP id 46e09a7af769-8643c32de9dmr2797132a34.10.1796839339575;
        Wed, 09 Dec 2026 10:02:19 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:49::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d937992sm2915855a34.7.2026.12.09.10.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:02:19 -0800 (PST)
Date: Wed, 9 Dec 2026 10:02:18 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Evangelos Petrongonas <epetron@amazon.de>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Huang Ying <ying.huang@linux.alibaba.com>, Harry Yoo <harry@kernel.org>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, nh-open-source@amazon.com, 
	Brendan Jackman <brendan.jackman@linux.dev>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org
Subject: Re: [PATCH] mm/page_alloc: only take the pcp lock when
 PCPF_FREE_HIGH_BATCH changes
Message-ID: <20261209175947.3155944-10-joshua.hahnjy@gmail.com>
References: <20261209140603.75745-1-epetron@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209140603.75745-1-epetron@amazon.de>
X-Stat-Signature: 8tpxgyok3gkya69o6hnsna5r1w5j4bqg
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0E4761C001C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796839340-18814
X-HE-Meta: U2FsdGVkX19MkBzJTm6QJaFiybqK5PCt/mlf2HhQzbBqMfc/dOqW+wPUd/skijcbX0r6+I3YRTmdQFmE02O8HDehmIgUaAk8sFLilOSdCC0yC0HyO8up2P+IUW12CfRV5JwE/tNZm6lF3Yf6aJ7HlpjbnCpb7G5IlGV4p8Vs2MCEyGySz1mxzWOQwEtrM3hFcxCYLaDIrNgkzvbCm0WtZqogsnneZeNzvK4oPxkTzrzk0GpQwxPiT+NKiMc7cq4/NivD7pbLk3E7IZnyiT4+uu38CTVFxkb0P43y337yT04c4tbQoTaSi8aeOZmJnukY3iYkI/r6aPqOd5ZQcfi+k3JfCcVJcGqrr98pWsA4kF6bTE1KwNV9IDaBmVr1Da2syw0pIBwtEwn7N+6e1xpqqPkE1d5yoNlO+3U+Iy99ZU1T6rmt3TBm7rPZSQ03QmDAs2PcQCU04DwudFEcXoLVt6VTWkxDW2shQAYjyYPX+WXCyXnaVCTRdtbCKOCBrqMgAD5Q1OqKKcgBhAikzPREZ3sv4s5rZZGBFZn1Zg48hFlB2qGG8EH0NaTZRRaLh6pgayeZ2MHnsM2heMW+3Ii8euf/Lco7DhYAI5uFTnpRzqOZIlj8o/kHAOgoVRsXB6X+zOSHvHSDjEvlUsy5Pq/AhG0h5cxjg/h5ChhlPlTMFEPlSI9EP97vm4A8PKt6zHU+NhjDK2Q+tuKriImVxA6VyMbqqyf/7vFVXQq5vNGgQvBQ1VeKRGCuZd2QXgDrtpR9XCJEwuulMX4tUI/Vjo0dL1ujaITEnpcWcACm5ElOosZv5+tRo9k4l++qoTNVddrsUMkIB0HZSxynK7B445+1gyBMUKaCv1KKIpY5MjugRN6x0NC/ka8NkCgSev/fa3wzOHAfLXrx2iVdheeEfXrgVMinG7gZf9ymUn2hVhvX05cyWqLAaWvgdf+AHSeagXm3Br2haKEesHOMmQRn9Vc
 zGoMmOHf
 09x9AFXPaxXFMjMvjiGcx6N5GgHfKEKAV7aZP+kiei4gXR0oj123U0joqjmVbbQSKKjp7YGBic4pq8+lWFHuvV7wyr0bL4VYNGMBgs5f4f9RQioTOOCyWEsbztFswW7L1+B0N3N95hmVN6T9V7wLdAWoVRsimQbV2MFMSbB/iJ9evqbZj5qyU8sPVAocP4Gi7Yhp01CMJRQwoZ1slvlijj7BTMOB5eQKJdNS2DHwldo/19M+kHo26///bPT910jzlv3neCIxRmE4bydfSXtV2msvpaHA/Gk1n9aK8qHbpQAl4a51wlraGOayM1tWm+x5e2YlOECZuqrSIYb7/AcVCf/fCN0OhDsnIB8B9ufvSuXTJJKeToer/NSB6QhggXKDke5bEdn2z701UQYUzEXlbxFV9zd++LEOLTDFWgx4Llz6UEPfGN9X5E06Yryd6QyUhrCVIyYlMWt8TWrkInpY3lCyiTauNuSOe2kZrGFP1UiFg0P8yDuiS+v9Gecrrm97XjFXcItHIJKmQDPYVyeUG6SMyJLFlt1UuQyPtXR74PbomNWEivRSkyzEUOb35+V2tcPd3yIldMIPyGOfeLh94W9IFZYshoZLzos9fI51yj7vmi5ZI3yz7d3jKSo5N2QVKAM0iFHeV28aCDapzDQAb1Wz2vL3uofDurnAvxzbPvqYxun927dB/U1a5EWImHlg0sYLPOSRBcvAa2hjger7qAWEwJxY4OSLU2sRex78S0gGY1mu9BPE+W4+Q4xGckIWiZt9ndYlYnaeqkl4CFuhTv39+VhJ9SK769lmaMP8oAUuaHmhP3k3p8oxUZwWz22X7tRYrUCk5v18tRQ8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:06:00PM +0000, Evangelos Petrongonas wrote:
> When a CPU comes online, cacheinfo recomputes the data cache slice of
> every CPU sharing its last level cache and calls setup_pcp_cacheinfo()
> for each of them. That takes the pcp lock of every populated zone of
> every sibling, mostly to set PCPF_FREE_HIGH_BATCH to the value it
> already has. With Z populated zones, onlining the W CPUs of one last
> level cache one by one takes these locks Z * W * (W + 1) / 2 times.
> 
> Commit 5cec4eb7fad6 ("mm and cache_info: remove unnecessary CPU cache
> info update") limited the walk to the siblings. To avoid the locks as
> well, compute the flag first and take the lock only when the flag has
> to change.
> 
> zone_pcp_update_cacheinfo() is the only writer of the flag after
> pageset setup. Its callers never run concurrently: CPU up and down hold
> the CPU hotplug lock for write, and the state setup holds it for read
> plus cpuhp_state_mutex. The free path changes only
> PCPF_PREV_FREE_HIGH_ORDER, under the pcp lock, so the flag can be
> tested without it. pcp->batch is not written under that lock, so
> reading it first changes nothing.
> 
> Also add a lockdep assertion for the CPU hotplug lock.
> 
> Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
> ---
> On two 193-CPU arm64 hosts, each onlining 192 CPUs one by one after
> boot, cacheinfo_cpu_online() goes from 36 us to 31 us per CPU (median).
> That is 6.9 ms to 5.9 ms per pass of 192 CPUs, based on the cpuhp
> tracepoint times.

Hi Evangelos,

Thanks for the patch! Just out of curiosity, I was wondering how you
discovered this optimization opportunity / if there was a concrete
usecase where this would be super impactful.

It seems like we shave 5us per CPU onlining, and in your analysis for
192 CPUs that's 1ms saved per boot, which could be saving...

[... snip ...]

> +	free_high_batch = (cci->per_cpu_data_slice_size >> PAGE_SHIFT) >
> +			  3 * READ_ONCE(pcp->batch);
> +
> +	/*
> +	 * After pageset setup only this function changes PCPF_FREE_HIGH_BATCH,
> +	 * and CPU hotplug serialises its callers. The free path keeps this bit
> +	 * when it rewrites pcp->flags, so test it without pcp->lock.
> +	 */
> +	if (!!(READ_ONCE(pcp->flags) & PCPF_FREE_HIGH_BATCH) == free_high_batch)

But we do have to weight it against the complexity that we add. For
instance, it looks like we introduce a lockless read for pcp->flags
which then breaks the convention that is outlined in mmzone.h:

struct per_cpu_pages {
...
	u8 flags;		/* protected by pcp->lock */
...
}

So we have to ask ourselves the question of whether the 1ms save per
boot is worth adding the complexity to allow pcp->flags to be read
locklessly among other things. FWIW, the change itself looks correct.

What do you think?

Thanks again for the patch. I hope you have a great day!
Joshua

> +		return;
> +
>  	pcp_spin_lock_nopin(pcp);
> -	if ((cci->per_cpu_data_slice_size >> PAGE_SHIFT) > 3 * pcp->batch)
> +	if (free_high_batch)
>  		pcp->flags |= PCPF_FREE_HIGH_BATCH;
>  	else
>  		pcp->flags &= ~PCPF_FREE_HIGH_BATCH;
> @@ -6505,6 +6517,8 @@ void setup_pcp_cacheinfo(unsigned int cpu)
>  {
>  	struct zone *zone;
>  
> +	lockdep_assert_cpus_held();
> +
>  	for_each_populated_zone(zone)
>  		zone_pcp_update_cacheinfo(zone, cpu);
>  }
> -- 
> 2.53.0
> 
> 

