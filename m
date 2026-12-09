Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1AE88606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 12:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFYiMjOY
Received: by kanga.kvack.org (Postfix)
	id 417496B05B2; Wed,  9 Dec 2026 07:00:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C78E6B05B3; Wed,  9 Dec 2026 07:00:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B6F66B05B4; Wed,  9 Dec 2026 07:00:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E14D56B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:00:26 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1CD221A03AB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:00:26 +0000 (UTC)
X-FDA: 85524302052.21.431167C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 391B720023
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:00:24 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hFYiMjOY;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796817624;
	b=xZwmwR+U9/ssSacouk99LNNof/LjmxOmNAfg+6St/3mMq1B/2BdWXko+kgIpwuvgya3hAD
	A5smAbO9Hi+8q57uIJSUKKkJ8wcY9dLVw07XThsHoHpPtqINQCQoGyeXOASkvJ4vWapsF6
	8bjaYslA4lpbGN9bYXZPO79OgJboZgY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796817624;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=urpEP83OIOG3hjL4JAcbjYH2Y10vK9fMuOt3HKqFdYs=;
	b=4hAkOD1q3cOJHfPUno7Ma51jiH3RRqfqlqLhDFtiDmhJc+VzaB7wFJ1XTy5/rHJcSgjGf6
	WPBm+UWB8H6+M8tuv9l+8ZNDeRjCafYF877XGMlwEXtmhAX8r6HbfwESTGq1/yakKVQXIk
	S3jS99BSACNw1PdCdtqfPtir/u54ggA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hFYiMjOY;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8962243639;
	Wed,  9 Dec 2026 12:00:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 876431F00936;
	Wed,  9 Dec 2026 12:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817622;
	bh=urpEP83OIOG3hjL4JAcbjYH2Y10vK9fMuOt3HKqFdYs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hFYiMjOYolWJ1D6i3srri8QdMUeZQknbqyaZDmiPew0RX80YTd9+2etYp5k0ao8Hl
	 9IL7l49fjSOQJ7kiiPagHkMBv1ICNGqywgbckncBzP2rQ2ui/XA/fK6Vq6O6k1dxXO
	 H+zEU2Mj98VR8RfucuphCIjuQmo/iUWxskp1gCoyzbAwxCtbOfNY/hhfyCusOj7syd
	 beNI7MtkL9Bm0uZD0y4MNBONeHySM5wX0P6ePohuTChxANAaUBcLNHH2j7G2RCOOTy
	 r/B19ieViUcgmNR6H8pv3ud9my2qxdfkirZRUAMEqqI8IWN+XN90QlCGckz3qlY6Jx
	 5EMFhngdzrccQ==
Message-ID: <94b83ce1-34df-4757-a9b3-3f7981326c2b@kernel.org>
Date: Wed, 9 Dec 2026 13:00:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio
 allocation
To: Daejun Park <pdaejun@gmail.com>
Cc: daejun7.park@samsung.com, Andrew Morton <akpm@linux-foundation.org>,
 Matthew Wilcox <willy@infradead.org>, Zi Yan <ziy@nvidia.com>,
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
 <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
 <20261209113716.8-1-pdaejun@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261209113716.8-1-pdaejun@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 391B720023
X-Rspam-User:
X-Stat-Signature: 9d55b54ybpxfzg6d1xirhjcb596xos1e
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796817624-995008
X-HE-Meta: U2FsdGVkX1/s0QiYzcOxp0CAuwrhUyBO6I03TOUovVaD/zIfHM34ixgGxEM4G7RVJqK5VNZhVTjBxpUyc3mO36N200BnMEn6DXBYbbBJ48Cpwt5Tg+NPQKOQyKZXWaPU3sDLQ6VG2CAyOp/4heeBSn/cWBH0W9SjhEKAT7vQfGkbTR+QNBTkQuvMx33c7YGqhaBMMHfpQdIUtXDPBFdsb1o1WkWxwRaaRruKFsJykICGs8zTYuTJpewU0/KiOv0jViLNGilMZ/2NMlX+VdNesxMTQ9kzbrSzZ7Y9Wobf6o3hGqQ+VvEPm92BrGSMDH/SlLbAOaSmNvjb/OQMSuA4cgMew8lsZPsK6jqv5Pq91jy70qPrvgwwXS43ZUbz+I4QtP5Mxtxtpd/eZFp8NlyIwM/LJFc82wbUENSn9MScQT2g5KDfKODy92pJ8x/kDvOlyZr4acRTZjwARcsTJ5yAfPHKFDFTjVAj9B6UvzAx1fFN++aI4hfYFns714wclbcHw5s4ofGagfge7dOAVjnmNNGG0OPlbn2nurXNfRmWDc8uxWmIkyiPxLpgpgD04skJdqHrT59JxcX6LiRq/mSGNAOgImWCQshby0Gw/h2rNUJeGlRCGPrruAoJFsddYPb5Fs4ZzZwX91kuSug2Nir60qH8mpGCJEMCLgpHOvZ4Tt3E0Glw3XSTtCprDK0/2PzrOjL2VTJMeDwAR1GkwTdgPSfEk230datX/1tDPoNha818hQhJuMpoQl42xTF/AAPPB++JDTob+Cmc0WlSeBm+N8yWWfNrdXkyCogSef3wEIUkzv3KfNqTOZwaWXw3Eybvny0ccdcNMlS3FgxVaouuafJX+EN6DTEccJQJqGWGWJuc4QKEpeCbyUGuft2k//brS5tP+TyFmiB7da+Bq5cI6C4DLgbLEFqyalgsGmNp5FuI4yx0rlyhhzkP21ThLlvp8pXFFqhunZz8JQYP+nn
 C1JKBlcY
 NlqhVQnwi1/m9/O0fpD+KJxiRQjkqDyq90DIOmib9RyHutDEWiv4jpp0cY1erYdssK2KZzs7MVIq8M3ZkVkmUeiHcAQLSH9HIINIuT8M/6ix1AfsmzBIREVp8MnxISYqE0Vy6sdAgZhc+H2uRF+ZHYn7tyyrX/mgSY89zg3tbtjzv9X/HNRtHDDL0xxhgYJ3+2TjtePRYSO67mn4/6qWHVNdJfhzWVfP7Hc//VmK+eDQUVuiN+lCzO6RYJQsCJDBnWVajYm9fefsLhEMEgf6G5ttqhbwRDUzE2Tvek2s/F4ooLf9ZSu9NbIQoW2spcEM1sq/PG7Dv/1LSEwKZp5LXEmRGGcPRcDf17ucS0AVoNBBUTqCj2wVlzkJ1viqDPo/VxVl9FtgYBjwmSiZZs59v1gvi5QE/T+ieMVRbbc12X90JnYMzeGjGKGHZhgolCLOeD4Q1iABcANtqMP0DhkUIXIIBAerV2J6M+VWpsM5H5ghI8ep2vHHobLZlwPn6CAKt0ElP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 12:37, Daejun Park wrote:
> On Wed, Dec 09, 2026 at 10:29:16AM +0100, David Hildenbrand (Arm) wrote:
>> On 12/9/26 03:08, Daejun Park via B4 Relay wrote:
> [...]
>>> A PageTail() recheck after the load misses a page that becomes a tail
>>> and stops being one in between. Instead, decode the loaded value in both
>>> readers with memcg_data_lockless_objcg(). It returns NULL for every
>>> value _nr_pages can take. On 64-bit big endian it also returns NULL for
>>> an objcg at a power of two up to MAX_FOLIO_NR_PAGES << 32. Non-kmem
>>> folios charged to that objcg then read as uncharged.
>>
>> Why not simply trylock the folio and avoid all that?
> 
> Thanks. A trylock alone cannot close this race. 

Sorry, I meant try-get not trylock. But Lance is right about kmalloc :/

-- 
Cheers,

David

