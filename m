Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DFF6606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OacaWWgs
Received: by kanga.kvack.org (Postfix)
	id 269836B05C0; Thu,  3 Dec 2026 07:45:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F6DC6B05C1; Thu,  3 Dec 2026 07:45:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06CC26B05C2; Thu,  3 Dec 2026 07:45:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CF2646B05C0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:45:52 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2546380643
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:45:52 +0000 (UTC)
X-FDA: 85502643744.14.EDFDF7D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 511BA10000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:45:50 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OacaWWgs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796301950;
	b=nn7I1iD/MsQsJ03S56LXLF4nvWi/9vjnOrEBodfObI+akpjKV8yBXq8+Qv0S9bmACf80NJ
	/SM3KWcbE573WTnJSqcysMsKQ04pgrrSg5brs/tKJ9bHKcWn35gSDfBaBIlLk2hwxUEPDh
	HRQl8fAS/szjWZZVln9XtdJSjSsx1j4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796301950;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xyrp/ZaKTohv44b8McKlOFApSRqYWw8R37OZBQcvFSE=;
	b=U6SgnGRurwKcj8A8J2MzKRbsgZZJY21oksyeIzb5X42wt1A9vvIDY7AaVjTE3qAyI9NCey
	Q19o1nlHuwBfyNSubXPc//p+ekKT/1Dr4/alREHtk52gkGVDtMjAypn710WoHmLuWWHIwy
	s35IGIgsawcACTfDNrPbK/UeQWud+ic=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OacaWWgs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 79F9A441CF;
	Thu,  3 Dec 2026 12:45:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F7291F000C1;
	Thu,  3 Dec 2026 12:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301949;
	bh=xyrp/ZaKTohv44b8McKlOFApSRqYWw8R37OZBQcvFSE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OacaWWgs/F+BplONvTkaw5cW2uUfs7gRpPX8SsRXqZhlyX67ypLbT5oyae4/FQrZM
	 u/2GntG+RN9rADqp/sRO8pEyQ9oCIM0jNDHh+U3NO7Sae3Fr04I789iaBcv+e0omxm
	 nszylWAshjLQ2qgwL9GVWCRxK1ZDI09n3tagHNlRAAQrcXzKLxTqHNRP01o76o37Va
	 ZedI9MYeTdvcsLmcEioyNwJ1I6G5EVknrEaPyxXmPQVBpge8ZmGhX2Y2SCqB2HC8P5
	 8N/mKUr3AXBR4L7+HEgH6SISf/k8oVZMU0QiuNcjs2gcFClmtzz/32qjjX+QG5K4AW
	 wy0hd/LX9h1fA==
Message-ID: <3a29ad44-4397-4d0b-be7e-75da53f2e7d7@kernel.org>
Date: Thu, 3 Dec 2026 13:45:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 27/35] mm/hugetlb: only check PMD table sharing for
 PMD-sized folios
To: sashiko-reviews@lists.linux.dev, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, Gerd Hoffmann <kraxel@redhat.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-27-9bbeabb555d2@kernel.org>
 <sashiko-outbox-247750@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-247750@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Stat-Signature: zbdc7xpquuoxp1twwfnmtur4nooxd6cj
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 511BA10000C
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796301950-697103
X-HE-Meta: U2FsdGVkX18zfUoibE4bFi/WWL5d0/C1Azb6S9wwSNITxucVNtBT8duTmnXgo3ClAEZnYURWXMjPD4N/vs5Z4u7nfInlPeogJpJHKpSIUET3/Ue5hTGcOqq3PW/eT+E8gfipU2Rgw/k8fz2OEm+CUO2xrcrhQB30iui40UucTenoU2U6RUImWxCGZM1npyAWZldx/aU0i9OmtEcrMeQ9t6XUOrgJzyXY2Sn8i325iYpM3uTHGj+QTo/OGbVsgOMI6Y/Xi2Gq39JIQ7ZhITAar433cB5JZM42AzuXw91kltoIEZLrjKrLvrTG4AlVBRU9Bbsr91UNo+TF9K5jgxzBhJT3gA6oSs2US1y/yK09H6NHaRw2t85JSuUUTdtyGIGa4Wm2SL2Qow693GGynp4TErZ4NvrAyzDBvhye80WR7Slw9u0HkKFC8tHvo0CbSWJnjjPFr624ZgHJ3kfd5IAtyAt+H02AHFYlJQHR9l3qW/PE08YcyIWK6X0rElWkbjP1Fbm+l6T9jLRKNXrA5MzwHQUxX1D9FgYEA65K+9HX9Nc4U7kpGyJlqFSa/89AKSX6usYKKfRj6LFVoyuWSWpLgqKTKnf15oUHgFCW5J8VxRPdPK84I1ummpg+LkthFXshktrKpNwF7eg2XrwQg/qkYrRNfJk+57ybmluqLhMv+lDgv4bxqVoNahWyNcfcfYLWiO/t85RzOYFNg3CFvj+6Re1R/TFvGFOzOPobpqu+D7Ei4etlAYqLxILA5Ff30cjVCCVBhbt0lksaipp5OeYYRhfmtel98VZR9mpbFFYnQFyQ5Q4lib8Fk3Fc4rF9t3Cl0iwZbPvm1Dg5P+hduL2MTKFYYhY6OPY12NhVpFRd3wYYdHbUQGiVoaO+LHHQ93nfYuLeIq6UPlRP487Z1VKe2uXcqpisxlduzneaz/flcLAbKh2Zxcm2McpS4cvfGuAE+8B5enjC+dXq7Nx6INw
 sEPhClJV
 m5ZIyMfA7MhWqs4tB92JM3oKrDVRn6SY2D67fZvW8Dq6OoLub6HLdbGpwV++2dmpLGwdAzvnAD+woJi8FR7uKxwHYZRenA4buS8er7vhbAtlpF6Lyi9RvymzHu/9UxZk/QosXRm//np/3weJaVJ2cov9XtVnF01mSPyQ73vvLAlp3R78r6Wb70JjiD1jiuScpcXqXuWXxEjUEn3vmb+q1oaTVlIGOZP7lbkPsn4x+R8TQwbolUl0/taRVnA+eSL1Szak59YKkSAsrfVXXAMn6XCG+wRShxnyPrg8w6X0aiIjXt5PzJ65N1KZNRm7MppHPCNVwlH25mgV6316uBNw3o+Bq+2b3hgsZsONgW7Heaa1ktQkZu2DcCCjLWuO3Hgny0qxrGnI/1/XtxtCHk786Td8Qj9rHV7whImTZfwGXIA0u763xuVApsu+dvk47MiSRsIU8YfLhM/zr5boZDviPFbX6tEnPgd5Dv8fBSQIiZeQn3OUFn4MKD2Fkv2YAwq2Dzcnkddlc1OQ6RJIiSfX72rikN6grTMPEOZGEvrqH6SvAe6XzGyjife8PdXvuYwXVaoC5PfgIc8C+FP0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 13:29, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: update folio_maybe_mapped_shared() kernel-doc for
>   hugetlb_pmd_shared()
> --
> 
> commit bede3b675b31c20070ddfc902b25a666f7cf92fc
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/hugetlb: only check PMD table sharing for PMD-sized folios
> 
> This commit adds hugetlb_folio_maybe_mapped_shared() to restrict the
> hugetlb_pmd_shared() check to PMD-sized folios, and switches the smaps,
> pagemap, and mempolicy callers to use it.
> 
>> diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
>> index 0d5414392d870..49dad5ae57512 100644
>> --- a/include/linux/hugetlb.h
>> +++ b/include/linux/hugetlb.h
>> @@ -1386,6 +1386,22 @@ static inline bool hugetlb_pmd_shared(pte_t *pte)
>>  }
>>  #endif
>>  
>> +#ifdef CONFIG_HUGETLB_PAGE
>> +static inline bool hugetlb_folio_maybe_mapped_shared(struct folio *folio,
>> +		pte_t *ptep)
>> +{
>> +	if (folio_maybe_mapped_shared(folio))
>> +		return true;
>> +	return folio_size(folio) == PMD_SIZE && hugetlb_pmd_shared(ptep);
>> +}
> 
> [Severity: Low]
> Should the kernel-doc for folio_maybe_mapped_shared() in
> include/linux/mm.h be updated to point callers to
> hugetlb_folio_maybe_mapped_shared()?

Not required. If I have to resend I might consider it.

-- 
Cheers,

David

