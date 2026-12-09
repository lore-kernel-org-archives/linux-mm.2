Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB62B606A338
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsJZ2AI/
Received: by kanga.kvack.org (Postfix)
	id E326E6B05D9; Wed,  9 Dec 2026 04:29:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE2BF6B05DA; Wed,  9 Dec 2026 04:29:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF8A16B05DB; Wed,  9 Dec 2026 04:29:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9FDB76B05D9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:29:28 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2EA7DA034B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:29:28 +0000 (UTC)
X-FDA: 85523921616.27.B30B3BA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 6C0EF1A000D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:29:26 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YsJZ2AI/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808566;
	b=607i5v80YeAZ7S+++qw2IF3/FzzI8RjPbIYUJU+VCJG6gpxLrDZAyURsmG2hRo8RKlzEeW
	5k7+s0vGVAy1FYhyarikDWetBxV2uSEq01P+83WEgl7EbN/xxqOueUUFvEYaTtmwg4uFZR
	u6p/qcXqBKtscuUvEzYjfuK/x1pUgPs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808566;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G/JvbSjVsFNRTvOxQPY7sW/QWQ39fXGJY0seWjJ/gFc=;
	b=UeSISOrqQlpiMQlYKEqh6+veUEEHEIl/SQm/yCeS+1iWuXW+qgXbdzzFfombbvjGjVSwTz
	bTI254udL86iVKKHJvC1T688Fmzj9YQe1j345U4E9e4hOm93/oZSDHMSsvS6zdXYi/nWPM
	2fPo6oRgmXpXrCVFLP/ig5Mv1tFz8kE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YsJZ2AI/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E93E7620B5;
	Wed,  9 Dec 2026 09:29:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FD641F00936;
	Wed,  9 Dec 2026 09:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808565;
	bh=G/JvbSjVsFNRTvOxQPY7sW/QWQ39fXGJY0seWjJ/gFc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YsJZ2AI/zrhm5dQvVxYQJJeWjUc6DGXkgVpXq/PBO7nqK40sW/Ns/Ec3kH5L4tOoH
	 5LDuF7uLnZliPoJgH+fp88JuRzH4SD3iaEshmraxw5BdTRqId1Y+r1ECXbmOLXotjo
	 Cmj9mzatqIbkNW1N1Umqg5uOGhBFKs06+MmWWeYQZt+6qlDlMuIjcsip9eKpieQ2uo
	 YOU65Lke0E75hX87jFtafxxWBx5Qv6mzmbhSgiOc5yj/UVCa2g2SImSN4e9mGIks6X
	 xI1ucB2C8hVeNt0cYmukYRy+d8eWVkl49/9VUoLNUWf3j0A7ZhdxZgmo3S/MOhFfc/
	 LYG+K28819thA==
Message-ID: <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
Date: Wed, 9 Dec 2026 10:29:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio
 allocation
To: daejun7.park@samsung.com, Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>, Zi Yan <ziy@nvidia.com>,
 Kiryl Shutsemau <kas@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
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
 Sashiko <sashiko-bot@kernel.org>
References: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 6C0EF1A000D
X-Stat-Signature: x3dbif53d4nx87ger5w5otzsoety568j
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796808566-147448
X-HE-Meta: U2FsdGVkX18EiM+YO5H3aSeAq8nBhxj89dv/WsJlx8D5n04aN5Img93upQl7WcuI+SCcVPPPoLfL0G0HbOaxhxv6BTJrar4ekMp3Cm/2mAE18QutrKgQIzIVbZimNcKvt0i5tadPsEo9jfAgZwpO71hQtvLA+1Yw6iGmKXraXfS9dUSrvaOzAovW833haUZFGrpF3zdogyS69rK76YrKbIiXYNgl6uO5NIZnb62vsEjp+/zckRLQIyImm9viU5MCkPRjqfWmIouKTgURAn6Z5XcbTWuC+48OuZsyEuBCWXuCev0gErPW5vUhD5FTBjUd//BsI2dOepJItIekPARZBI+9QM7Is7hGum+nGRXkPplZ1xjiOt52jmLwektVwTzzA+cIfE3nz1zvA8IVS7w3a5lVZhvvi8RjwIewj9FcH3axcBl0HTfkoi0OwVfilGWWlZF0NLqjwzOELB+DL+GIR1lfDn3B4WPL3zQWnJdlOxOV8gcDvHz+tLJTh5ov2vP3gMSnGvsLnCLaGr9KL9DrC2ZtSohcG2f+II7bjMF/JexKH/deGWZzZB0TPeOtuQ2cj3zRUh1iRSyNkzMljs07OV9eGS56sN4BLR7jL2vVa6ALRGx9NPMOVlvm/wQnPBwH4nLYQMbgI+LgVNfGcVQNS9l61+dKDQga5wSul8m2DkrNe7XfwQe2V//aS2zPfJCsy9+mMKCEwbAK6Ge74cQHQLlHbWeQ7ZKYDah+DV4zP/Kwpi6xeQzjOu1ANyCPPQLMm7sUkpkPKSVkU1nFcE0+1tPfP+4qHYH1JeFUenq8fRDVXolx2owwJqnO3pxHaJubykLrbEWw3LRLT61AXHfKYWCSIVNDQrYSYQD5G3s9TsZ4bQuqggF23EnmG6o0I2U3BQZ2Yv9INGAN4Xc2HgOT6CUmFkeFqi2TFiIO6D5v08LHbDJ4piBrCIqqYqV5dQgMkp/bqpPBf6zP2TKonkc
 fNNTAdxd
 CGT1zm06XR+lrI2zj7Q5aTTdvk7KyUBJIox+jEpbJJBcKoDpocSvWwB3JF6MH/cu8Q5lkH1APDnDfMg3gQ1V5rK8PM1+C0MHLz9fZvh3Od1Bkr4MgdN1TkoDcF60oFF+6cX/eXhm1bF5fEz4wbstUrMskt0KUWi4JjSATNSXQYhX+RG8RRIRKKZ4aiXsZqs26mLfqY2mrbnIuha9hrCsKLQQWFKuwVQBAqGU69eXaYCEeGyiHX2GWQ1c75D6iUHg0ngicnaTZcfMN+INpu6Dnv6+gPJYT1atsj8OzqlqJGIg5yxIadKUD7h75vsvO5ZqMiaBbvauMjlpL2omUkc/QWylm91VF54MbrE2/iyL1yXfkqE/xYHbZPmMvvumxQQx0k9+Xf2WhcqDun7TtfG2UUcTVt+sf5+g/9Su5A82ROAiMIO+aFQ0Vu1qeDgzPopAeJM4dzVZzBze0nihIH8tLfrsCOoA2y7sg0CEmixlBZ8udTxGo+H6Tj+iFN3V85TMgPIx8T7LVllGf/zH4Kf1vFCaVcA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 03:08, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
> 
> Reading /proc/kpagecgroup can oops when a large folio is allocated at
> the same time. Reading the page_owner debugfs file can oops in the
> same way. Both need root.
> 
> page_cgroup_ino() can see a free page as a folio and then load its
> memcg_data after prep_compound_page() made it a first tail page. There
> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
> objcg pointer.
> 
> A PageTail() recheck after the load misses a page that becomes a tail
> and stops being one in between. Instead, decode the loaded value in both
> readers with memcg_data_lockless_objcg(). It returns NULL for every
> value _nr_pages can take. On 64-bit big endian it also returns NULL for
> an objcg at a power of two up to MAX_FOLIO_NR_PAGES << 32. Non-kmem
> folios charged to that objcg then read as uncharged.

Why not simply trylock the folio and avoid all that?

-- 
Cheers,

David

