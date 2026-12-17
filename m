Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA5F5606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoiCB4KN
Received: by kanga.kvack.org (Postfix)
	id A43216B05B6; Thu, 17 Dec 2026 02:53:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1A456B05C8; Thu, 17 Dec 2026 02:53:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 909556B05C9; Thu, 17 Dec 2026 02:53:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6DB2E6B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:53:21 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EFC4D401F4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:53:20 +0000 (UTC)
X-FDA: 85552709760.13.1B8E538
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 40DEBC000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:53:19 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IoiCB4KN;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493999;
	b=IA0YyQIlP6amCO17yJDE/x/wtc4Ga1Oe5dzATMrZn51K7RPKAWjArx4ogVuBtAnNvpuwG7
	NWd+noGoEhfLYEw3F5fYmCM2GHpC3tLMqa4JXcge79QWDS7Asbl2AhD+/xRZTgxewIqq1M
	Xp7udTiAO3mFXRlk/P8HRP0QLfZkvAs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493999;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+p0RsrGqu6WFSoHf+4wHii9+qlF/wL0UQbMKZmzGaBM=;
	b=zi6TqOlpsqO848zoYeMQlYFnBKmWe1qb3ZLceZ/YSmw5iJWLW+gOYFbgJRkomFu1Qw97jh
	2X+Za3EpenXk0l7ijKi6Y9r86mfZUQsjfBSDD+KXqr1ajY/rQY/0X6WLF6+Sl9mgbz0Pzx
	VUr2D7f7lUaVUwI2G97Gg2t5EQAvBlw=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IoiCB4KN;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5A7260E5E;
	Thu, 17 Dec 2026 07:53:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFC191F00936;
	Thu, 17 Dec 2026 07:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493998;
	bh=+p0RsrGqu6WFSoHf+4wHii9+qlF/wL0UQbMKZmzGaBM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=IoiCB4KN51t2YMJFFCfzI5mxH0+MH24bPdo9uVHfkzOnvqD7DZ3UjFmBGu6EGOnyX
	 TygL0PX11YuinIHgij5+p8k+Xr6/Leqse4D7DrufVY7NNqgcvEa6Cvg/zZgmhG64TZ
	 j3bieik9vvs+DUx1McF4nsbkmYsFwFE0LPNIggXFu1nqRqo4VMayYAykFZMBOXRSXQ
	 TnC35wwwV7utT1teTv+7DS4TfvoIcA3Ldl5eD+IQotfeuvPmjzRXRXIv3zdIUnM5Rf
	 HbxltqZGdu8ctysauaqnJcND3/dL4fH7033l6uFUckZIJk6BzJtijxCdZf2um3OHA4
	 YE26V5c+ztFUg==
Message-ID: <e952192e-ba21-4715-8dee-168a14e4423b@kernel.org>
Date: Thu, 17 Dec 2026 08:52:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
To: sashiko-reviews@lists.linux.dev, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
 <sashiko-outbox-274695@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-274695@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: u43t9nu9y4b8ok7inxgbgx7pjub95mk6
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 40DEBC000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1797493999-163055
X-HE-Meta: U2FsdGVkX1/Xnc+kQvPwaTFdQA2Kpn5a475E9xFLMpW6CvH15oo9FXjMFfF2ve/4M3eXtWJ//ueHpauPNtlfjWmIQan+dJUBpCz7hJhKclW3VqWzat2WQt98ycdTGf3mTcG/U+LdJML97DRx67EqscymejyTW2++fg+30QZIuCtI/fN7Fd8AOBiVGWSvkg1r9GY8RDqHhQqAargnyAhfvqz+ouPkfzMOkRlSKssXvOADIPHK79KB2DVwhlTYyDXZdOlJaxuB5lhL4PQ/eONv3Fe2zCbNzxwaxrBrbkZW0bDz3txCqInGWsW1ibvupwRDlOkQuDb6qbsyzA2PJJn9I4mJ2LdEoKd/xfnpdTiPOyU9+8rxU/vLfetQ+KNHIBRJpCE9pg86fYlewKGCIo9+d5KendQb97veyr303vvsmhzB/jGrpa9AMCoPTLos4q1anJ1+tzul6NSYkfgrepdTkLxy+2uNW9Cc1tAokLMsb2Sj9+ylCeixtsB04cRXdSoAhOkSW4rcpSV/M9gyxC4R27vhsu55dpbobYHCMfVxh5f40rIMnyq1dBvL5WJkT6O3lmi5iEiiIu4PP84Ml/f7qe9Utcvo0VDFX7O6jUspjEuU/9ZjZ968h6eU7tLaYEFomKC0Qg/GkIqW8SQRhj+SMRc9xabLZokO/Rq2FX1hVIzm699LY2D5R8VYS33DVyagcD7F7uMlnuVvFDNcLCfTHCFz77OP8wFAsHu/PDCjrH3ibzmcj4hMJepqOFuzbAwmv1PvidZnMsFNNjj8SRPxhIJMT4G6qSwHP7FoQtzVgnYzNVhy39/wdCKnoMWyikUB88mvv8rWPdrqMIrhu8wj+uxknwTu9zeOGigFpP35xBu/WbB0b89jrXmd8Nw0oUHQHM1pj74PTUNO3NwobB/xz1lBQWkK1AGPtTubILzdgOTrY3gH2mxfr2LHl3JvQGyds5wq/WKHUj23rhZtsqS
 Dftgk8sj
 TBtkMfOfPnqMdheZFrp6UDwwpZzEtw5+rKKIGcI1IRLFC7lJTEbsvWwovuh3d3q/9dyE76um1oV1ECfqAx/Ppgtna8FFGOLkVq5xFZUlbPKSsluBEsV58SS+Uv78/w9+U3C6EQgcsHfOnSDk+sQoDZjONbTTXnh69Llg97B2F84QyxFcVuv9Cyme978P1nsoXpvO/4vras6ZFxZZdxEy94VS6X55lpkduit301nxvn3aHBJ/xRv+INgqsXajy1DFww1T8NEWqzXkcwcJt5kRHm0B/G11DzKd6YTNiRNYKxnEsV5lQ83F/oooslB5j2BEQ2pMYL+VQt4ZfDLyESckQJB3hXap+eRg9W0axl0SvYCyzws/6qk3YJ0wocGA+KHouXCfViKeXaIS0/86VpLy7OKrNoku6qd6Tbz1GlhzARujM6Ws0E1gcNt+gJbPPwGywGSGgnMkb4/vbWgg4ejfpdUH9cMgbxMroF4OA7j5jkLhm7d/cu8AJIfG8W3GLpvy9MkUspsDtIZ1ho6yhcZ3DOwZyH5INKQ423/5HgEBHxM+vOpH3em0knScm5YZttltEPP0etlggVY+JcQlO//7cG2D5e4MLyZr33hxspLGmWG8GWcZGuQQTDsRn3g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 08:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: unnecessary folio unlock-trylock in
>   migrate_vma_collect_huge_pmd()
> --
> 
> commit 265b7eda9660bdf5ef14986ae1d2616c35813527
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/migrate_device: fix splitting the fault folio
> 
> This commit fixes splitting the fault folio during device migration by
> using migrate_vma_split_folio() in migrate_vma_collect_huge_pmd() and
> temporarily dropping the extra reference in
> migrate_vma_split_unmapped_folio().  It also factors out
> fault_page_folio() for looking up the fault folio.
> 
>> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
>> index c7c7752657298..4f2f9f5576005 100644
>> --- a/mm/migrate_device.c
>> +++ b/mm/migrate_device.c
> 
> [ ... ]
> 
>> @@ -222,14 +227,17 @@ static int migrate_vma_collect_huge_pmd(pmd_t *pmdp, unsigned long start,
>>  	spin_unlock(ptl);
>>  	if (!folio_test_large(folio))
>>  		goto done;
>> -	ret = split_folio(folio);
>> -	if (fault_folio != folio)
>> +	/*
>> +	 * migrate_vma_split_folio() expects folios other than the fault folio
>> +	 * to be referenced and unlocked.
>> +	 */
>> +	if (folio == fault_folio)
>> +		folio_put(folio);
>> +	else
>>  		folio_unlock(folio);
>> -	folio_put(folio);
>> -	if (ret)
>> +	if (migrate_vma_split_folio(folio, migrate->fault_page))
>>  		return migrate_vma_collect_skip(start, end, walk);
>> -	if (pmd_none(pmdp_get_lockless(pmdp)))
>> -		return migrate_vma_collect_hole(start, end, -1, walk);
>> +	return -EAGAIN;
> 
> [Severity: Low]
> Can unlocking folio here cause a spurious 2MB migration skip for
> non-fault folios?

Who cares? We don't care unless it's problem in practice. Migration is
best-effort either way.

-- 
Cheers,

David

