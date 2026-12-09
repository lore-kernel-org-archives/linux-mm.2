Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40F91606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAYswej8
Received: by kanga.kvack.org (Postfix)
	id 438576B05BC; Wed,  9 Dec 2026 13:57:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 40F8E6B05BD; Wed,  9 Dec 2026 13:57:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2FF016B05BE; Wed,  9 Dec 2026 13:57:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id ABCCC6B05BC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:57:22 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3D48D16038B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:57:22 +0000 (UTC)
X-FDA: 85525352724.20.C64E993
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 81D5EC0002
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:57:20 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TAYswej8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796842640;
	b=vF0090/kmIyjLH54VHmurub42F80H8zmVoxRtufl6YwVyjo0w15zJdR/k6rnXH+hbwIgyE
	891d4JW4BkZ9Ua8kpsEchCsOWSvq36nxJqjc1flnQ3gxHO1cRdXFJEfCtlBhsXj29C84B8
	qubg4VpgKL6Skz0YkBuuJ0dS3iiye48=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796842640;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f4HOlXX3PUbZ/yXHNabBapaoTnAzKtwtqrtHgdgW0sQ=;
	b=XwcX1I4bJbTsikAdb+lx6+3v3zfcV4oPkJ3OUd1KQHcgTlEekSCoXxQJdc51HqwKArahPt
	/0S4n4/ILPVLKpWw4RuZ9ZXfwFCiKY8SRuV1dFRYA818gAw1llqjex/XhH4E0CGMHSHcqI
	Pa5uxiahDEQPPhKdHAsQVemxXsqVF5A=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TAYswej8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 226CE60E5C;
	Wed,  9 Dec 2026 18:57:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E6A1F0092B;
	Wed,  9 Dec 2026 18:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842639;
	bh=f4HOlXX3PUbZ/yXHNabBapaoTnAzKtwtqrtHgdgW0sQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TAYswej8pSU7ZsUGVZln4ZPcpIKMnda0ji58FvrqDYdW6zc0MfN6YRgBPJ/0xrNIu
	 XxYmY3eCZtzO5Nqlm5/6fRb3DSqbYCvTV69vXaKefM1y4ad3Jh7ZJHsYXiuYY5bC0L
	 SgiHbpkN8CT991n9zYSp4/froOWU04MUpXDocm8JTUHLrPs+rzLxitSwB2jXYhKJPe
	 h5kC8pz7oey3a+CNjlVdQgGY6c6/dlfdBUKGiSO4AKSIz7pWSvR4yCtGm/RPknII6P
	 nOwnBTu5vioSljOKMecQ3WnvowGBOJbH8O8h+LpgjLl/ZcRunKAdQeyyxCUZYkYydl
	 VQkO1K7Wk+8Ew==
Message-ID: <df97adb3-f6a8-4420-b78c-20e13aee8aaf@kernel.org>
Date: Wed, 9 Dec 2026 19:57:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] mm, page_alloc: honour defrag_mode in the bulk
 allocation
Content-Language: en-US
To: sashiko-reviews@lists.linux.dev, Alexander Lobakin <alobakin@pm.me>,
 Mel Gorman <mgorman@techsingularity.net>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Usama Arif <usamaarif642@gmail.com>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>
 <sashiko-outbox-259336@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <sashiko-outbox-259336@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: xoh4mogu9hyi48n7cdsorawmzk8qdfh5
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 81D5EC0002
X-HE-Tag: 1796842640-404452
X-HE-Meta: U2FsdGVkX18ejR9+/tua9sj1eJAPbNcvvKz7h5RtVJTOo8RtSjmPSRBsmkv1PVqn8jUFx+Qyu6/sqAC4kmttlQTREBP4Lxi6rDKpz0cBAOCvmq8yLjUzPFFuvpl05P9oU0g6KcDsyGd6Y6JSIp38I9QcZa2KSz9D5FeuIgiQoDQAd0N1Svi1rs+OyB5Gt4gtZSrsoYa+FBG1Q+4igmzYw1lkLcP1Wj2XBveOjNrYoIiTbCq7Oxfb1WDQbneFlji3EVbJ4bEG0HzIpvN9XgpCcydGkaHvKj88LLHrvVbok2geMq8r25sd2K+PR7DnpmBTykhZvzrdvGc20BUM4Wz1fk8Ul4xsHlZoMEDNs/IkadiJ3lR3VhRl6RnaRbuU40lgZSWoW6ttAOKBMsoi48CliR0KVQaw0Afvgtl27gqJBnzf8Rmjhrvnk/QQJlSKJa0rjSivC+d3GVmQwq8azGNw+jPl8m9Wn6unY04hj+TCb42rAfWyfjOhyuJfBm6svkwqmdZFlOBhRG868ds9AZc1KyXwxzCfKGvDea+uyDXC1ozDoxoZKwc38qKMW8mDCgch1LWfRJi/eGg3V/b/ERCFESZV7NfaQp4wu4rk3z++iLmAbf0Kr+1124yIuwHtd8+1o9QQgjaTI8mzjoTsYTz0n9nKsNdM005xKno9AKffJbLOUSQ+ltDWRA3tsFGBlr1MAPsVL+kybdlpPnU7XYCRqg3iV4uxcE9A1f+uepJByTVD+a6y1mGOYWtbbFUCFs6Ail7H7KkDEdWNXjOV70T4WbIJ7XhQRw7To0oj0eAvfaAIo93pAkXcDhoED4Er8oy1mw8YQF1yGrCDwi9guqeG0y9sWb7de6M+0mRppxxm3PvTk8jSLoGKXFENoOPsUxlZLiEIHc2vGu9kr+bnyIdmQtUSqQEoYFzF77N7MWRjULTRv13iKQz5Px8sD4uMBckUSIuEPWw1iV1Ii3Mulyf
 HMf4lrNP
 RdjmKLtYu6/nTknOkJ66v9T5FNh46m/UlujP8UdDBoIvYxWo+qQc2lAWohJu98GqYGJNuPSNTA6eo/LeqemMw740kO4UHROF09Qcv0KZai+8uiCh8qrtu1dKZ2oRKLg4WrHpnymtz69YRhmThgEbK7zZXcRvLqZpSjlfDdHlRlOxEPwIK7D9H3504nXL5CWCzk0yvTXBAWQVn12FBdCs+Mid62fE1fTrShAUUrUgLnuSxzFjFwqzTgE4vf3mAmchk3K+kjKvlasV1n61hKePcfnyeXwLgRO6TpDqDhYcTxp8BiDKK5rBsi1xH5pVrT9o2hXHti/1NzbPAq/qJz5/TD0a0ib9eiBGf85Bxpfz5KtqrRrbj5EZkSsaTux8fuqqZFxSkHgnl6IxNMO8i2YBkqm+sFqeaXVfuo2cfpAUMsWturi3zmGG9W7rKDKzIqeOnT+HWSMg/7h5hd2icqcxiF2w9QoPGw61EqTBPLgu5xcxL7rznrpIK8u3nnBoIJPL8YPAPJKT7GVvZGD9KbpSqaiZzFBFNuwPAdeeHKO5vm034j+g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 19:12, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: alloc_pages_bulk_noprof() skips ZONE_DMA32 under
>   ALLOC_NOFRAGMENT
> --
> 
> commit bcb9e5780c28040c22e28d1a031b5556d5af6d0a
> Author: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> 
> mm, page_alloc: honour defrag_mode in the bulk allocation
> 
> This commit adds a call to alloc_flags_nofragment() in
> alloc_pages_bulk_noprof() so that bulk allocations set ALLOC_NOFRAGMENT
> and ALLOC_KSWAPD the same way single-page allocations do.
> 
>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>> index aa905f8e48894..79c236636ca74 100644
>> --- a/mm/page_alloc.c
>> +++ b/mm/page_alloc.c
>> @@ -5227,12 +5227,14 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
>>  		goto failed;
>>  #endif
>>  
>> -	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
>>  	gfp &= gfp_allowed_mask;
>>  	gfp = current_gfp_context(gfp);
>>  	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
>>  		goto out;
>>  
>> +	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
>> +	alloc_flags |= alloc_flags_nofragment(zonelist_zone(ac.preferred_zoneref), gfp);
>> +
>>  	/* Find an allowed local zone that meets the low watermark. */
>>  	z = ac.preferred_zoneref;
>>  	for_next_zone_zonelist_nodemask(zone, z, ac.highest_zoneidx, ac.nodemask) {
> 
> [Severity: Medium]
> Can setting ALLOC_NOFRAGMENT here cause alloc_pages_bulk_noprof() to
> repeatedly fall back to single-page allocations even when ZONE_DMA32 has
> plenty of free pages?

FWIW I don't think we care. Bulk alloc is designed to be fast if there's
enough memory, and otherwise there's probably reclaim going on anyway so
peak performance is off the table.

> On CONFIG_ZONE_DMA32 systems with defrag_mode=0, alloc_flags_nofragment()
> sets ALLOC_NOFRAGMENT when ZONE_NORMAL is preferred and ZONE_DMA32 is
> populated.  The zone loop breaks on ZONE_NORMAL because
> zone_watermark_fast() checks aggregate order-0 free pages.
> 
> If ZONE_NORMAL has no free pages for ac.migratetype and no free pageblock
> to claim, __rmqueue_pcplist() fails with !nr_account and jumps to failed:
> instead of trying ZONE_DMA32.  The fallback __alloc_pages_noprof() fails
> rmqueue_pcplist() and rmqueue_buddy() on ZONE_NORMAL before using ZONE_DMA32.
> 
> Because ZONE_NORMAL stays untouched, each subsequent bulk call repeats this
> 1-page return and three failed ZONE_NORMAL->lock acquisitions until
> ZONE_DMA32 is drained.  Hot callers like __page_pool_alloc_netmems_slow()
> then degrade to one 4KB page per call with lock contention on every packet.
> 
> Continuing the local zone loop to ZONE_DMA32 when __rmqueue_pcplist() fails
> with !nr_account would preserve ZONE_NORMAL fragmentation protection while
> still allowing bulk allocation from ZONE_DMA32.
> 


