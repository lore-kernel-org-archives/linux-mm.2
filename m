Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFB84606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIVzw4zi
Received: by kanga.kvack.org (Postfix)
	id CA7DB6B05B0; Wed, 23 Dec 2026 01:30:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C326C6B05B7; Wed, 23 Dec 2026 01:30:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B208E6B05BC; Wed, 23 Dec 2026 01:30:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 86DD76B05B0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:30:27 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 01FC21218FF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:30:26 +0000 (UTC)
X-FDA: 85574273694.20.AB66EA2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 3AAEDC0006
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:30:25 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OIVzw4zi;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798007425;
	b=z4zXEuFWF7BcxRZFBG4rT/9v7OtWHbAjkX0NwB2vdRNQC5sx3i8Ja5bfbPjpF7OuFVAswv
	djEglucaAxK9kdk0QSK+5VjZY6psfgcy1QfuelrpVr7N/ei3hpbqt4VycJm3srD224OCPA
	jQniPF03npbe5gmSyDynhlKJgsgMV9c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798007425;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QZngAopLc45Y1OVny6xQKONg4jQsJFAuRjyKFfZkteA=;
	b=pvuv4tYu7u1Bg9hjMJiSw/v9Ws6BAXzQmi17LSPvCziu78bucZn59iMaM1RWnfQXHk/vmn
	c85AQedeI6Djgmd6/wU3P2veucaelxKWD/75FcEQpihTc41mPQhRoypkH59XWF+a1Bzy3M
	esAjzDjfDzTRmBadTKyr9e0kBNtgllQ=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OIVzw4zi;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 94B8061595;
	Wed, 23 Dec 2026 06:30:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B1031F000D9;
	Wed, 23 Dec 2026 06:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007424;
	bh=QZngAopLc45Y1OVny6xQKONg4jQsJFAuRjyKFfZkteA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OIVzw4ziVE+a2m+ICbAh5frfHuk2Wem6FYeG6yP+uXRqDZcj0qzhmf62Ymnn4rFsA
	 xUXtxbR62WFQGkd1uzr0qMX1iEZQMNNABt6S0JE27/L0mN6TrTRanNMKllI36YRHik
	 cCPlMpPe0T06PRxzvf82TPjct2wVJ1KQB1gS4FbuW87RQCP2R5gobfraR5FWp8AZSR
	 7GeVlfIYppnA1qu7f8KvXeVCX7D6eiy3GSQsmUQTXRsXj3p683/sYJaheP26odSatk
	 AhtGLUZCFOnYa+0ayPRHH4RGeF0wbEr6Jbnvum1Rstr90jDYdk5m5hoyGp6zMm1iKz
	 4R7BzSYQQewdw==
Message-ID: <178a1655-d1e5-43f8-b887-bfd6a50051ad@kernel.org>
Date: Wed, 23 Dec 2026 07:30:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] mm/compaction: reduce zone cacheline contention
To: Wangyang Guo <wangyang.guo@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@suse.com>, Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Tim Chen <tim.c.chen@linux.intel.com>,
 Tianyou Li <tianyou.li@intel.com>, Pan Deng <pan.deng@intel.com>,
 linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222023932.2685672-1-wangyang.guo@intel.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261222023932.2685672-1-wangyang.guo@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3AAEDC0006
X-Rspam-User:
X-Stat-Signature: 77ztktow3hh1ok76na7dtx1bpwtguy8x
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798007425-252455
X-HE-Meta: U2FsdGVkX18hNVJ9ZiZLEGe7Y0DbTbxD+IyYE6J5WU4ZspcMDdOLkZK3cg1cElP0HdCAS5Jc29tcbbPpETKw8uKgZqCTS9ol+dhnfpeljXGPGJ4EvQZfsgGBEZQ37RDgXJwEi/yxHUWSWnMnxAXpeSQ3eE5uO9IWNuOem6VnZCyK/gwtgtOEoZXYJILasHc4jLiVVK5rjmXYYQ6OS7DdDhjv7xhsm8WgAJOou1fultD7B3mexOQ9qP45BkK09lWVONAyV7b1JvTayPvLWVzSL8G2SO2ntXD2Yi3GcMUPoAMZXJek2wDm41GX2Pu4PORuHd1WWGaPeR2oNdmuYD4PT+cvkdM8lv5ohS88qSre5rWPOG5UdxwAqtiKSFCixro/XL0QhGsbEq2us1LoyeV/iVmwgRzNKAef74r11GZXp48IpaMH/2xXlgcSsQrt48sl4rg+Uq+PbeF4SvO4E3MHBLk3GsqPZ9eywjdL7kJIPv3EdtYGzmEq5+TZF965mMm5xEe3FLIlA8wUpPjetY91ABMgUt4VzaqTXAws7DLNQkiBC6aQdLKaxGQcJmcpROI0x8Xw1GJBUZqkabZ11SkxrYJxg1ci5Lw1IAIb51Vhkj4m7tmtajDIY/M2S5KmsDRW+GsmwHuJDt/URWRACElDr+Oo2ssfLiX3lMIg/M1K/bEX3hmnj6xOBPs47+U4XiV0N+CBlQkUShsH/DhIZBGYYsljUgf4RP7hHGso0g69iJM53qL/6KtR7hEDpkSnY67et12+1Zr6TK57MJHhuKhFxlilaCOOCfMKMQ4/ADmwpL6GiWPZp+98uTm8a4jeroSWzIf4qzGTXJ/Of1KITO6QE9S95c2kXczCpmH9acQRkY9myTZ/LS7Bw6sGNTN81pRMIiTs73XN7lRYiSsQoNYHlu7fK2I/bWXJQdp3x0Vueq3L5FHjAMrtd+ckm++xxhVeuc0rG4U2enSDkqRTPQT
 Ac9RMzRz
 bbWbbELEy9VcXvy5I1+Y9zQtCu1t2CpjN244HExyFoG2sZJNID4gFPrDCjDjGnBMH/yQtwoxqkqDh1CL+XdirKSvCBjBUzKgetEzDARUd3G7dEY2CPxt8N9ismKr7AI7lRUb6tMZqrFBOO0vzN6M3T8BY/b1UGWrG45+1MQaZAFHU4tKxHw04twUNB+Jl27U1Zc4LaE/hiePe7/E+RmI4BRqIlbrnYZ7poLQd8coC3anBdpOyVj7+V/XUR5LKmG10Tuw58EBvlzhOYOmALAxXKWwyIBvuVh2mSsRnxTgUmqLg4Kb1ouN5KJdYGrtDPe6+slMW1F6nBsCXKgb0x7GHgQIvHEjjL3pd0deNvjOPfh01VS2OgkrivKOEivmZKEbc0/cuNPHj83yJlktJ8WadKn2EYhcMWsbBM66oHq/mCznZjjERaonpb3rbtE9sWIjaWaItJpY6EQoLbHu9ELRZOQO1r6VGSiyIXySrVHFPSbNSz2JOE8Aj0t0yHgO8ofwIxqbu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 03:39, Wangyang Guo wrote:
> Under concurrent direct compaction, isolate_migratepages() triggers heavy
> cacheline contention on struct zone's compaction cacheline.  Threads
> scanning runs of unsuitable pageblocks repeatedly write to
> zone->compact_cached_migrate_pfn[], bouncing that cacheline across CPUs,
> and also read read-mostly zone->contiguous from the same cacheline on
> every pageblock.
> 
> This series addresses both issues:
> 
> 1. Defer update_cached_migrate() in isolate_migratepages() using a local
>    variable, flushing before cond_resched(), before isolating a block, or
>    on loop exit.
> 2. Move zone->contiguous into a read-mostly cacheline, filling an existing
>    4-byte hole on 64-bit without changing sizeof(struct zone).
> 
> Tested on a 2-socket Intel Xeon 6767P (128 CPUs/node, ~125 GiB/node),
> mean of 3 cold boots running 64-thread MMTests thpchallenge after
> fragmenting Node 1 (details in patch 1).  Combined results vs v7.4-rc5:
> 
>   fault-huge Amean:  -81.0%
>   System CPU:        -83.8%
>   Elapsed time:      -76.5%
> 
> In perf cycles profile, isolate_migratepages() takes 88.1% of total cycles
> before this series.  Together, these patches cut its cycle count by 96.5%.

Hi,

note that anything non-urgent will be ignored during the holiday season:

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

