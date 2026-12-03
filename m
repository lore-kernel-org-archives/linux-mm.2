Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 960A7606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yh/TcTaY
Received: by kanga.kvack.org (Postfix)
	id A5C506B00EF; Thu,  3 Dec 2026 06:03:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0CF86B05B1; Thu,  3 Dec 2026 06:03:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FC306B05B2; Thu,  3 Dec 2026 06:03:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 627626B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:03:16 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 47CF31C3EB9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:03:13 +0000 (UTC)
X-FDA: 85502385066.21.8A29F2C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id ABCF120014
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:03:10 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Yh/TcTaY";
	spf=pass (imf13.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796295791;
	b=TTWu++TUAibnr4gxmunvsD4Oyc6rNd4eO8S3oxBUy+2xBX44cWa0Jc21VSeiEZ+eUqoPCR
	tUSYmRIEqN1k6xZpUxf2VlbLzDnUTz9aFOiPhveNIKoRfEdeWgvKa2WgjRbbNs17zFc38f
	fLAjOOT3VKppGr2lE4k5yXLZQrAwCVA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796295791;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BUCVKCeFT3jfLV6eP3fjIByEdfGzoqzHhftAejhKqrU=;
	b=00v9DZeIzIyWsOiRlKW6TKOprD7AW1N6P3hfH2qgPrjIZ3EBe8JF6YT5tsnXvkgoj+WKDQ
	pY7yaXnOq9I5pAtwotCG6XMaIzKOqPPrjAWB4RwTmJauAYE6mPtH6EiaUfF5E37mYxX+Nu
	isyCGKz4tQEteD5U+GcDNU7K1n6H7m4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Yh/TcTaY";
	spf=pass (imf13.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0A54D6272D;
	Thu,  3 Dec 2026 11:03:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9861C1F00893;
	Thu,  3 Dec 2026 11:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295789;
	bh=BUCVKCeFT3jfLV6eP3fjIByEdfGzoqzHhftAejhKqrU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Yh/TcTaYLzI4xePJBCcEX24sgbjT+DeoYw0alVg4F6FPtpk7yvs4fpzteACFqmKxo
	 Aazy8rOswSwK77LSA+LVFocpybReKchSn//lcsYwuW5vc3ScC0nsOFQEx1DPlaCk2J
	 kh9cBBkp9izjptevAft/C9g5gs0Y1loxK5BhR34mr8WGvpks1tEr1FqymzGN87vjpW
	 3W7FRSnk6SpqhluRVpITA+NBtNg9wRtoZcn9Si1z+MsmycVRbWT7F5b3litBNbfPnu
	 9Bcq70n/ZdSlfLuQkeCb5UpBWRkqXQkoDe10x+Po8zLBPqOREBZur+qwTlfYUzD7aF
	 fdKqJNhfJ3kOg==
Message-ID: <3eec3d9b-bea3-4deb-ad2d-7ece5b85cf4f@kernel.org>
Date: Thu, 3 Dec 2026 12:03:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: page_alloc: do not capture HIGHATOMIC pages
Content-Language: en-US
To: Dev Jain <dev.jain@arm.com>, Qi Wu <shijing.wuqi@linux.alibaba.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>, Kiryl Shutsemau <kas@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org
References: <20261129142350.123923-1-shijing.wuqi@linux.alibaba.com>
 <2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 9g6ffg9oe5xbasght3zj6cmby6gynm4x
X-Rspamd-Queue-Id: ABCF120014
X-HE-Tag: 1796295790-634486
X-HE-Meta: U2FsdGVkX19i+1dxZ4945rTrTheGr3N0d8DBoLiNjSh6sxq7LgCeKwkkJtFHmFVMeYZPJ/b/IfGg3mOmts+ynYn0qPcuxs5c2CJb5ltcJ6snHK2libqS3MoENh/kBpLfC8akcbyRR+dZyFQa+SdpQyun252B1dCY+LElsZzatiQJu+bIvt34s/LNKcunJJ89knJGRZjXmMSPOlTP1CUVcSYc0rtqcVD4Qwm7HYJPBcP2t9xzRf7I30oozHr2qP49+cTBV4uDTQTJQNDtnOLgzBuVc+ztbs96MustKhemHOhhn6OW9zwuUTJA6o/hY8+wMytQLvuvXrJG9qX20rv7TxbRibNKGQ5g3DPdJUeAr0o9/lc+Py+9E1+qskd+r3CC0vdigOwMeXtFywVhp7ni+ztFMHow5oUqRlMfiX4gAOdII9B7ANfHSYlFy55MMyoOYbs1siwrdClKiH+sVJgjLvemHFi4T9rWc+Xi2t5s65zsxo8zvdtI3mM0XQ7cNqriLa59I8bRO53FQVcSiis0tabyoSx83UsNtqgM8h6bpWbYu5bfPtVWiWHkfTO7MqKRYSoc+fYBrneTP9yqCVME6d6W+8S4kQMxaM9M2fOVkODMTtWDdHuivazgvU5tvM+Uy6hNPbQ0BKS89/ebcE2DobDcjWJqqgYKApdbASPWT8hbykG14a3QGOGSN9PaHODeX8koUuYDBTWIJCp2AMYTDtoLpv0IENCIVfUX7pPXEsVECWn2/3p3o+UoOwwEQcEYGeuzLVUa6CGLaNHuCsUKoVHY+Kq8exWS33pygqxfhixqiWAclHxKbz4XkVHcOghs6jPE4NAtbLRmqujYgNShFjDasTC6aIIULOEQn2V7oxXGMPAh9AaKJGZuzm8Q+1mU3p50vWtZyOJ5we7WPSBiWZ0bpZN/iE23L2h7PsKf17Wn+yhQZnaPPIBtDtTt+bIll2Y5n0jQglbhHFP0Ll2
 fygP/PMX
 6GvhAcDluYvAzM9jD2kcujuveDD7UFA9vslu0muJIqgEZUCXuUJiWBhBkibmvGNfHywOWt3O+z8W6dYYRuNmIzJzOaAn//45QvJUh9TyT9nR3D100TB+Iz2yiNsLo9VNeGNYaOEliASeRzD0T1WQSfL/mm7mMf2LOyoYKfUpcIsmauoGjxK0jqShJUlYD/ehg7JSmIL96QdzIurTZJ00s9TX1yVReL9Hv57X1LD4BEwaKRRGLmfPXq4oTaJuw07mepkae4CJzrcBPiNpOpeI1NHB3M2vIKVXtRgZycN2oyjI/L6ncHNfaVm+hgP2Q56GuoUdcPUq6AGSl9TJOuQS9npE4FAQAzMduB9tIr8gV3LfMPfXnSx8rcdfp2lzLsr6aGPSVygA6KI9jGK6Y/BPaFIVdUaYHEyzZIC/ree/BxSbJ7dqwXZHPvZEtuoVICiVtofUlACrjcBS/q4DQ4U2Olk+PvqBIvEDPJ4qaYcUwiFKxu2wScEMCz1i5VLvo2DJvPZDsAxqposocrttIoIZQ01ak3UQxDqt/YT4XZ95Zz2rtGQ5hGmtsaQgX2iyonVvkD29fKdly7rr5jQUEwuqzvfbb/bdQTBwt5tgYCK5F7Nehwt5OLOSXuqRAPCEwbxlNK5XC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 09:34, Dev Jain wrote:
> 
> 
> On 29/11/26 7:53 pm, Qi Wu wrote:
>> compaction_capture() filters CMA and isolated pages but not
>> MIGRATE_HIGHATOMIC. A captured page bypasses the buddy freelists, so it
>> escapes the ALLOC_HIGHATOMIC check in rmqueue_buddy() and the
>> nr_free_highatomic watermark accounting: a plain blocking allocation
>> can consume a page reserved for atomic allocations. HIGHATOMIC pages
>> reach the hook through PCP drains, which re-read the pageblock type
>> before calling __free_one_page().
>> 
>> The gap has existed since capture was introduced; commit 7e8756d7ad22
>> ("mm: page_alloc: fix non-movable reclaim storm in defrag_mode")
>> widened it by sending non-movable order-0 allocations through direct
>> compaction when defrag_mode is enabled.
>> 
>> Refuse HIGHATOMIC pages like CMA. The page then enters the freelists
>> and the allocation falls back to get_page_from_freelist(), where the
>> reserve checks apply.
>> 
>> Found and drafted with AI assistance (Qoder); build-tested only.
>> 
>> Fixes: 5e1f0f098b46 ("mm, compaction: capture a page under direct compaction")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
>> ---
> 
> I think the main bug is about policy: IIUC a non-highatomic request currently
> is able to take a highatomic page only via the PCP. Once we are in the
> zone a highatomic page can be taken only by highatomic request.
> 
> So with that in mind I think this patch is correct for its scope:
> 
> Reviewed-by: Dev Jain <dev.jain@arm.com>
> 
> But the bigger question is, compaction_capture() captures a page for an allocation,
> with no context as to who will consume that page. So for example with an
> ALLOC_NOFRAGMENT request, we could mix allocations in pageblocks.
> 
> So perhaps there should be a check after looking up capc->page, whether
> this is suitable for our allocation.

Let's CC Kiryl then...

> 
>>  mm/page_alloc.c | 4 ++++
>>  1 file changed, 4 insertions(+)
>> 
>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>> index 2fef4092c913..4443d715df2d 100644
>> --- a/mm/page_alloc.c
>> +++ b/mm/page_alloc.c
>> @@ -735,6 +735,10 @@ compaction_capture(struct capture_control *capc, struct page *page,
>>  	    is_migrate_isolate(migratetype))
>>  		return false;
>>  
>> +	/* HIGHATOMIC pages are reserved for atomic allocations. */
>> +	if (migratetype == MIGRATE_HIGHATOMIC)
>> +		return false;
>> +
>>  	/*
>>  	 * Do not let lower order allocations pollute a movable pageblock
>>  	 * unless compaction is also requesting movable pages.
>> 
>> base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
>> 
>> Notes (not part of the commit log):
>> - Checked against akpm mm-unstable (890dc639d8a3): compaction_capture()
>>   is identical there. The in-flight freetype_t rework and the
>>   "claim blocks captured for non-movable use" RFC touch this function
>>   but are not queued yet, so this applies cleanly to both trees.
>> - The hit rate of this path can be observed with the
>>   mm_page_alloc_extfrag tracepoint (fallbackmt=HIGHATOMIC).
> 


