Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77B28606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Yr47fvqs
Received: by kanga.kvack.org (Postfix)
	id 7EBF36B05B2; Mon,  7 Dec 2026 01:29:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C2E46B05B5; Mon,  7 Dec 2026 01:29:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B1FE6B05B8; Mon,  7 Dec 2026 01:29:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EE77A6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:29:15 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 73F64C08D8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:29:15 +0000 (UTC)
X-FDA: 85516209870.01.1F2D723
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf16.hostedemail.com (Postfix) with ESMTP id 52790180003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:29:13 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Yr47fvqs;
	spf=pass (imf16.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796624953;
	b=mxs6Oh0G73FWoRqxqCoDqWxN3XwhA2+Jn7l8h8HOUY7gSeh87cADwxhSHRUG8tdckYWh+A
	HQzweOLTHD9hcS/XY0YAdrE9SPPChAUz3Qn+orsS4hkVxTqjx/5yzwSDqcfMJRaGkbZcf1
	DqdvhQosj3GhQd3apIsIcaLeQjsemYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796624953;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EPR2w5uJepfqr80fRNZHKGOQyUhWTfFbvoR7dOlj1Ys=;
	b=fXqhcYNcFqQbO9C5ZBuvGDUNesamEXYO9OEdOLhyzx8g9XEupMXuT+YDPxPYtEojrqu8Gg
	L3K7V6XmMKASNdWYyVpOSXcJxLbGpj/aacSDQPULS8LpigUU2ekorRQW4w1GMQpn/OPWSx
	iOOH2bk1dfr1gl6ujTbd5i4Ed9vsauM=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Yr47fvqs;
	spf=pass (imf16.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7AC5D1476;
	Sun,  6 Dec 2026 22:29:09 -0800 (PST)
Received: from [10.164.148.51] (MacBook-Pro-3.blr.arm.com [10.164.148.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id ADB9A3F7B4;
	Sun,  6 Dec 2026 22:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796624952; bh=w+EfXcJUWi4kJHUuoijvj/S93yTS7oSYD6+StZNnrEA=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
	b=Yr47fvqsKP5GiMYrcoCncPrWM0hQOIF7JO5tG73eDdAtgJgsgg/nxx/8YhwY40RDq
	 8xTWUXum9RPj3xRF3NKyiXGSa5IUBPi0kemLSJfEO4+fWB5YptcbmdwL/NnRa+GQ06
	 AvxzI/nRR+BRz6oqZ/+uo6FatdQpzr/nQUpafpWU=
Message-ID: <30644493-e9e5-425b-a37b-defc06026bec@arm.com>
Date: Mon, 7 Dec 2026 11:58:59 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: page_alloc: do not capture HIGHATOMIC pages
From: Dev Jain <dev.jain@arm.com>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>, Rik van Riel <riel@surriel.com>
Cc: Zi Yan <ziy@nvidia.com>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Johannes Weiner
 <hannes@cmpxchg.org>, Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org
References: <20261129142350.123923-1-shijing.wuqi@linux.alibaba.com>
 <2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com>
 <3eec3d9b-bea3-4deb-ad2d-7ece5b85cf4f@kernel.org>
 <DNB9FFSLL159.2Z1UJ6BMHJ5DB@nvidia.com> <axIeWvZRPpIrmbJY@shutemov.name>
 <f5355d9d-5d23-4b38-9380-f1a3e20496f5@arm.com>
 <axM7NP2_6idNMxQ1@shutemov.name>
 <88b7fe5a-a57d-4118-bced-c0978211b961@arm.com>
Content-Language: en-US
In-Reply-To: <88b7fe5a-a57d-4118-bced-c0978211b961@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 96ssawtg37po531eo1wbkaswrbg4phof
X-Rspam-User:
X-Rspamd-Queue-Id: 52790180003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796624953-296713
X-HE-Meta: U2FsdGVkX19gcjw+qh2ZIr3HopHC5si//hC8263rQZ1Yhl8FJjFJyXghXF7CmacWjOtFCDY4IVQyM3TlvBaAlCEX9SYmA4g9o8J2/Nn3vk4/PLJOfOPDbmYlepFI0Xb/fhq0CSnxQUSfWLqpJIpMRmC8bbCuG4x7RV4+TTlEs3svh+KV3uprt0sE0JHyuJ7igzx340xjwNjNObN7Q2DXRAMWzuPLjNk3wXRiNlkJ2UeEngSaI+l92x/BxskqRXFUvzusYAPyvhuyJdtPo8evv7r4Ok4XCv2g1jjxRHbkUw96cqfpmF/tZ46qa/+637wHk4+stSwaS5MH9+nh7FD8lcUJNO83YjygxEDOWXCrv0sP1lLAooLt0j9GYvfx3Vn+73EH0fy70BoiZM6HhGfijbn9uQWBplCn9RFNUbua4mTSVSV/QHzH4DqlWUIrPi8xp7dCHPuEKVvvpDEragjCbLqAIVeIo9PnLuiRphxnsQYKTUYcGvrfmgTBWy5PAkNgZv1O5+ZG4z/1p0csniv5q4muMNN2Q/IIK7cvqEkM1OCdGsHDiyF4KmzG+W+rdF/T2DkP9SPQULtFjRyOyHoegMLiGo3Q5Tw/JBBof9sW7R5rcC+5EyRNUBoUPa5ksSVOMapoURKPRDIlw32F/UBxQJ1h/DlByMZTgEpxEKv2AQLHfbZ059Nq0V/eZEeLdQz6BikF2p+E/Fs8UEflZAarfQKNKsHvEv89i+RjaxNm6PxMzQ4UJQAqO0bzBq2mTvrppFkcEJbBKt9G5AZRemOjjgwnDwOlUo8Jw2YsAqIWSf7Sy0To9J+d2xnJwnJJ3anjDxIcB2j61qaaF94FpoEWazp6C62nnGxMVUU9dOqdX1g4pMblOwWTBmny30uljerYvSTSWggM1X2qjHdvJbfRIdYDOSvbGIJY/7ELP4VT6LJsxcL1URuEHzRWO7wRbSZOSGYN+ehb/3S/w0ToViz
 RjDJq1b+
 7jdfnAXLtwH+2eGUyBZsu6dcEzrndtkiWfwDpaIhQIevqVt7cDk4eVKk0awhtWnxxu7Hr/lC9D1+3HTDRGCYQrrb1qyjyQpj2l3xMnJD4Twsz7sfod1/WLKp54hgvc/FGSGRRZDzhfCcD70a3oSlw0wyF5zzbaJ6pdWOeql3MXXfD3fHCWQo96aBDi/mELAcpwXq6AYpEgiRKTPVWcQ45GiUnENd23SREkwBLiHciOmz1gjTnXUC5dsToGurl6AD7tG8lTjWIW9eKH4+D1PNqPs0nef5IWkdPrEGTtfSItYFk+Nk8XuA0oqKg497YPbB/N1TfrDuMHKmMK4nn/zA6F4yRVgUdYZctXJB3x7Qyd5hdv1luacLhfX62SNCAYwLlGZ0cz2muO25lcD4yWN6HPE6l692HIVx672mJCfgFPzX1FDMspv3BbHkbnrwYQ5+z07UH803FIK0rJbRpRsKhnqDm2w44QXVk+AJE6qKDrNgeVfywRI97UIhhWKdr1IB6O2yJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 05/12/26 11:55 pm, Dev Jain wrote:
> 
> 
> On 05/12/26 4:02 am, Kiryl Shutsemau (Meta) wrote:
>> On Fri, Dec 04, 2026 at 10:31:49AM +0530, Dev Jain wrote:
>>> Looks good at cursory glance. You may want to audit all cases, for example,
>>> perhaps we hand out a page which was not supposed to be handed out due to
>>> watermark restrictions etc. Essentially, if capc->page == NULL but compaction
>>> was indeed able to create the free space, we need to consider the cases where
>>> get_page_from_freelist() would definitely fail to get that page due to "restrictions".
>>
>> I went through get_page_from_freelist(). With Qi's patch and mine,
>> capture does not hand out a page the freelists would refuse.
>>
>> Watermarks seem to be fine: the captured page was just freed by
>> compaction, and the page compaction consumes is the migration target,
> 
> The captured page could have been freed independently right? Some random
> free could have happened, and coincidentally it is suitable for some
> task running compaction.
This one my bad, capc is a task-scoped structure, so a thread of the same
process running compaction would have freed it, not any random free.

