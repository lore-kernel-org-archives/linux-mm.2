Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CAE00606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 16:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bb6yRfWm
Received: by kanga.kvack.org (Postfix)
	id CE5F86B05B1; Tue,  8 Dec 2026 11:51:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6E7A6B05B2; Tue,  8 Dec 2026 11:51:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B12756B05B3; Tue,  8 Dec 2026 11:51:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7E5216B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:51:11 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1484440151
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:51:11 +0000 (UTC)
X-FDA: 85521405942.11.E0A315E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 4BDEC180010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:51:09 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bb6yRfWm;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796748669;
	b=MYkFWUkN20tKIrBqqSZUAtIZ2MFwfZwDUOveuTFhQU8S08uL4oMjA+9JbTxP5BVeR6x+Ej
	EPuP1crwaaOnMRpQdA/R8pV6jGGg5diePwl9tXkvAjM3sWcpnWKZHOre/vX/sdDnFcQiw/
	dkQ9DJjrfwvGC3Z47zT1M+0uRRsnyss=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796748669;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rs1Yf3/fm1GBKaG6y68TV/iE/pa56UAHfXwvX8gE5IE=;
	b=PMAm+35bEw4F1tf59BEPvezG57VyhVG9uKh+xIInDpgqS6TRWiWVbauLi59Z4Q7yN6W2db
	rec05ywlClG/ZHPdds6zza9Ft2+KGwP5YXMGXf+mQpopQXXZ/zVW7/sd2GQXUXEX2tSNby
	hKCHhTNAAadbsen/cmP1RGlfoSAsQgM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bb6yRfWm;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B4187626D2;
	Tue,  8 Dec 2026 16:51:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 490F71F0092B;
	Tue,  8 Dec 2026 16:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748668;
	bh=rs1Yf3/fm1GBKaG6y68TV/iE/pa56UAHfXwvX8gE5IE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bb6yRfWmMoPL2vUMGYSrf7K9yMbU0ygkMrxOG9S914bq60J1cJWfq+OmfwbC3TvCN
	 latpS8gJ2vRRyFgOnBmNrk5cbmtK8HyKrlu4/sAO66iagfqk0R+PMEazUYn7+OSkmC
	 QocVe2PXRx9wTpq4h1mbnuUt0a4REawCIZ+98yM4pqmY1Xc5K6eFSoEOTOmgIQlbSC
	 nG+EZNs1Lo2KP621Q4wXkCX2V5EiCzOJaXetxiXe4eDJMo9NJ77cZn4AmJ/9qoLDuD
	 svgivC2AaKA4UL0ICrqCZDrDQJNr1K4RmgCP1qyY0LaOW/8bWfXtTbplOjb0mkBj8C
	 NuJ8jkGHjKA5Q==
Message-ID: <f8c7c99d-6454-43b5-bc58-95863bf9168d@kernel.org>
Date: Tue, 8 Dec 2026 17:50:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: set bit 0 of _nr_pages so that it never reads as an
 objcg
To: Zi Yan <ziy@nvidia.com>, daejun7.park@samsung.com,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>, Kiryl Shutsemau <kas@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Harry Yoo <harry@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
 <DNF1PAIBRXU5.3EZ9EUFDLVFMO@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <DNF1PAIBRXU5.3EZ9EUFDLVFMO@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4BDEC180010
X-Rspam-User:
X-Stat-Signature: wf5fggrttgmts7r89xyb6bmh8xueq7ow
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796748669-208659
X-HE-Meta: U2FsdGVkX18DYNyXT/j0VPmkbrbWVE0e/wfJ9k9CvBH1m/crIeJaMcmp1LQwWEAO5/KdAeBsI0uUyseUqqZ4GovYAJz8d8LYT9ATbZivEjyEdfffL2GnChd8qLWhn2VXz3E27b4CqJimw4bC5uC5TkT0lTk09oHXzRN9aKtLJtrjY7uuztdeKOQyAUETM/TrAp4lEzCagIIThWye8UNFTbpZFeJsoEJcmDDqmieYFrB/us8UbwOY/JV4jgOHIvgE4+tO9M5mS7kk2RSM+OM4bEQpm5wCUY4GnO27CzqGx7faISAwPbPLh+5PGmEQBQE4oLaapaBGVfkEEJg88psqKI7+f2+gsoLfFZuFrLzuc2SqmPq/b+KEmGDVtxkV3MVYGmFSLtd3bAGCr8wHuhENYPRWmXeGVOHS9zYIfNu35cqiphiHhfOqQ7GO22qmdTPfdJ0EDFwDEKAaZIfCQ9KmOi+m5iotdgoF6gIeudWJ+17MyJKYXUc8fE+X1hSlrGqtnavcMAV/mEOUOXHuy/2Jo0JG4tOgaB75D0EL+Jq05XiZ81yjUK2wKsvbID6xvPeUTMqNJ8YnP/4UIZGtRkfndY/sE4w6FMHg2qb5S8q3tX6twSpvXjobNnmFJ/BKe5wNc6T5i9+WvFGJwtI8a0uHwWf/kKM9tRxh0Kp7aUanCeA0+HNExPHEPrI4JnXtYrRS64Q/xA5iX1kShYTjm2QiQfk0EVE5lsc3H0EVobnzPSh/Mzki4hJc3hoKiouLoki9gYpWOEroMqopuEtV+3JkKQlkEdKJ4arCYHfO4aAwoB1IQ23HvCJUTCjwI+mSwi47KTJAnP4YqbW6Jt8JYYfVrl+Z5HIn0JBsU9YuaPPiGmyvG9qFifapFlf/KvNM3BjZjMLPk1bDSp++uwWemGGm7G9/FNNUUGz5vOFeMCNboORfkL6J7Ftiq1HSGBZllg3eq54BL7VGw17fCQw1QYx
 77CS85nc
 qX+dvqBvQIiR/v4DuATtwH583fTzNkNrck2YQBPD+3lOimdsK6XfzjymMkhb+O3cyEVDLPrPW1Xs90oEDUyabXXMrC1FhvXiAhuppaCc/VGFiyGeWlQEG+LA7anmrr9LcPhjDyTb87hnMDtpT5xvwHE/zTcAATOjZ32ZAo9tUA5oupW0D+whi7pxpgRI1RfnyEGPs/ZuMfXNmtyNmqWPI4e26KvbjP/3qlrD5Wa+Gv0pXxwNhqcTTMoX2mtMBUY0MLKKgI93Qu+2XWCjwIO4dMcOIQwPaU1fmM0BPiPbwpl0yLOuyq9zI2KaIZ4NaLfdWHadRsy7nxV+i4CAh078+Oes/yVSrXxcvnWvJ1iHAriEiqA1cehgjgFMzNq3My8v3fNwS4gM3VA3+E8eHl4QUWLPyKrJVFXJH6T0JcszCYW1oihwub86QcZXTp7bR09A7dJ9CBJSaOOzg5FzdECstiEnrwypQsCbTsNmOGJrJlevT+nFp5mv4GDIo4qq5lRm/sFcvgnA3O3IpgO0WwiMVe/lfrcEkPltJXD0v0+OyAwT8NCHiJVZSIPSkQNqmuI4y0PrbuzO2c/PRJOkFw6qbaWUFH7M4WUsUtBHyZFws2G7yDcE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 04:53, Zi Yan wrote:
> On Mon Dec 7, 2026 at 8:11 PM EST, Daejun Park via B4 Relay wrote:
>> From: Daejun Park <daejun7.park@samsung.com>
>>
>> page_cgroup_ino() can see a free page as a folio and then load its
>> memcg_data after prep_compound_page() made it a first tail page. There
>> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
>> objcg pointer. Reading /proc/kpagecgroup as root then oopses.
>> print_page_owner_memcg() can oops the same way.
>>
>> A PageTail() recheck after the load misses a folio that is freed
>> again in between. Set bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages
>> instead, so the reader gets no memcg. Make _nr_pages an unsigned long
>> to keep the bit in bit 0 of memcg_data on 64-bit big endian.
>> page_owner tests the same bit to print "Slab cache page", so also
>> check PageSlab() there.
> 
> Alternatively, can we limit the changes at reader side? 

Yes please. I replied to v2 (that had its name changed and still does something
similar).

https://lore.kernel.org/r/adc09181-d09c-4235-ad35-0d65780f4a7e@kernel.org

We don't want debug features to affect core-mm operations like that.

-- 
Cheers,

David

