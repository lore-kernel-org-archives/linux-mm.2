Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27CAE606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGQBh1e8
Received: by kanga.kvack.org (Postfix)
	id C65F66B00EF; Thu,  3 Dec 2026 07:18:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C16C96B05B1; Thu,  3 Dec 2026 07:18:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B2D446B05B7; Thu,  3 Dec 2026 07:18:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7DC406B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:18:58 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D0B701201E2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:18:56 +0000 (UTC)
X-FDA: 85502575872.18.DE33727
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 066B6100012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:18:54 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZGQBh1e8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796300335;
	b=pG/BK1kTT0nr1OjC3Juamx9IAU0ex0BimlxyEQgeZTA2ikG6EaMAiPecDyDw98YAz5CatL
	ZbM4+E6tt1OJJgR29ofAu2VSMNhNwPIVirRhgg9k6N/4nvRe3fX43JxRzbkmjd1CwuCqjR
	tR3dZvpQdUl8USHRxqX1Nt7YWIInlmk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796300335;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C7dVknThYnWmZm6/J6PuHUdHuRFF43geNZMlkZXHSww=;
	b=ayZyKv4ZmgM3nSj//d90HDq/+4VAxkFYuPcdExJaDLHONHoKUcBzAnQEJ13GS8kO0xWyHr
	D3PtE8pvo5ucSufGvgblji+nrkeLDReMuPxp0PQfDbKHMZaTsTI6NqBW7vzlhoDEQN5tmY
	FKDn+MQtM04M4BTA0+/rIdK07S1U9Fk=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZGQBh1e8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C1BB062910;
	Thu,  3 Dec 2026 12:18:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0FD41F00893;
	Thu,  3 Dec 2026 12:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300333;
	bh=C7dVknThYnWmZm6/J6PuHUdHuRFF43geNZMlkZXHSww=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZGQBh1e8LyKrUQL9QO1eyJ6dFGICAVEuhQlkKl7BRsFb+XWgD246xPhVZGDFsF7fY
	 wWoZ1ksHHdj8O8KifIVPp8pf+J1sh8bZxYVCZ14tO9SfkdwIFtK5MrIrcWrYxK2/IC
	 kg37no9JVR9trPfz+LFqwHFKhBI119gpPeiiw6aRmpjMAqiu3Y/4BOjX0TIvrOaeeF
	 CvkIHOPCtzImBL3aILZf9SMhWukjuiF6FdbCsutnfF9VwcvUTkfW8QYZlQYTXRoQto
	 qbOBA53hUJyw9RGfWCR004OzdxuGpdMg1Pt9rnBv5sA6EFTeRc3QQmMcy9p32c4ph6
	 /p5Sew5fXJa7Q==
Message-ID: <f84e9227-1e6f-406b-8d4f-3221f00c502a@kernel.org>
Date: Thu, 3 Dec 2026 13:18:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: ANNOUNCEMENT: memcg changes will be routed through a dedicated
 git tree after 7.4
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, Johannes Weiner <hannes@cmpxchg.org>,
 Roman Gushchin <guroan@gmail.com>, Andrew Morton
 <akpm@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>
References: <axElxOlX-36DW-nn@tiehlicka>
 <ad76aefd-e24b-44f5-9b08-4981f01fbf1e@kernel.org>
 <axFcvB3K2D5SSXZb@tiehlicka>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axFcvB3K2D5SSXZb@tiehlicka>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 066B6100012
X-Rspam-User:
X-Stat-Signature: osa15cx9649bxfsftz6xzb1r3peswaax
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796300334-378171
X-HE-Meta: U2FsdGVkX184JECNTdLYwTHxljGt8XlljgwOSN+mMxvKOd911q7P8wG6DC0GUW+4eWf4tSvtx3XlnXXAwZShZxRvQWxSrSdmUrWg1DXxYi5qM4wMEZos78d5f1Bay/KaryoGQVyIP4QuuuuzU6hvYSulwRsMJJnxiopbIP4F1PCErAUpiBpPzic2NwTk9W8mMkjCt3XyrRO0cY+hAD9oUhSLFhN0KlLQafRstNsI12nc8DC58el3nCwFlC1TxwzOSGn08ORgGJYYZ03HrVDlzqv0ZO/GsK96gGQHnjRMvXdl4x9syeRDeodwBTs6u4H0cwpF7EVyjlYMTUyfFxEpcY+eHV+ct6FajV9o+IOJ0FnDybIvSU0jrlDdQPkcI6cRWFCSAjdzLkBtzQOZD83LAcEjUhqZxnIIi72hGvMz0Sij+rMUijH6O7Db2t4i6e2rG01vxwNOKlR+aDGztSuBmywLGQ02VlM4TFuNg8adUsd8cEj39l+C++sddQx9dFG9P9qG8n4mR1oX7o5iygjYylWITd3gOxihJkoDmsyvJsV7yI7Q8gxDt73ENZt8XiQ4rR2jt/tVPdyGwHTkTS/DjBPUPQI9QMAcSMA1eFu6GzG9EeGq2jfNbRFz70zMz1r1B9aLO6sTsjc6V9/49UL83voAZ7LC1v5gTb4deCU+jkAjebk+uAKvHF5Rm3QLOaS05lmtpztQQo/uVF+haanVTJOpuFVlGiTU87Vgn0BlnuXHAm4LL+44aGOW9T6v5+fxIU4fguRtoUbnpvlSa7VFCwSYCWL9+1drU3Y38KJhnEj8DVW3pB7bYwmkd+2Lr6w7sIVZXuYu9r28UUo7j0D6/vN558N85Hy72TKHBPenc3Thfk+UaTBO/rkYwq09R1tpxJzO9Hw6hIV7f7zs42fKHO1qX2zATPG5IoC+YbWEbqpMnmSs6kp7ZTlwPEz0A8BqW71ubEOiWlUrwz5/lIS
 wtvOF+Rp
 NAdEpHkz/Qkzm/VQyc+iCFspTSI+JAcmyDqVXT5ft9EZcakSjerDoy0wkr5odtLz2toNLXdZluTfV4Z/Xprb7JD6h3rm3zvyvfU/JNOkH+6xUZt6oEB+2v+eLfuPNwIZB+4rkcTf/N3hpXuIDwS7jsYRsSO9UH+WtejbVx/dA27tM/QADc91nEqEzvytMQ6PFfeiFxn0/6zE1HJvqffEweemPOGbw7XjZEIoisorspSyu4uxnrgld4ru/LjhGxvUbcnSIulzwe5CVCuDDRTInWDjxcgrm3wbKn6Ov8f3Qp+rfP5rsqB8pD2nGTs4SmVnhl0MRHAVsDu3gUSxZYUGbvYb0t7tlbTdyhJJI4f3iPYFltESUdzDRXhs97/VJM7yhllR6AAWkdarR+/h/acUGUVSyxmHmyNryIVm8mWQfEDx7of8hu4nuRZIvY+alX0MtEb11LNVHMUpBs+dclxPMxBFIqqtGq+Sw3m0C9bR14yflGGHmYpfYdd+beKTOl4793G4TaL0h6bmKk/6OKza/dAau/sKMYKhksLjMwAxb11Lejp55hB0OqRFH/w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 13:12, Michal Hocko wrote:
> [Let me fix up Shakeel's email because my initial post has apparently
> used his old email, sorry about that]
> 
> On Thu 03-12-26 09:28:50, David Hildenbrand wrote:
>> On 12/3/26 09:18, Michal Hocko wrote:
>>> Hi,
>>> let me announce that memcg related changes (those that are covered by
>>> "CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" MAINTAINERS
>>> entries) will be maintained through a dedicated git tree and all the
>>> changes later pushed through David's MM git tree.
>>>
>>> I will send the following change in a later 7.4 rc phase so that it gets
>>> in through in 7.5 merge window. We will start collecting fixes for 7.5
>>> and new features for 7.6.
>>>
>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>> index 056408bc086e..3803c79285d4 100644
>>> --- a/MAINTAINERS
>>> +++ b/MAINTAINERS
>>> @@ -6869,6 +6869,7 @@ R:	Muchun Song <muchun.song@linux.dev>
>>>  L:	cgroups@vger.kernel.org
>>>  L:	linux-mm@kvack.org
>>>  S:	Maintained
>>> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
>>>  F:	Documentation/admin-guide/cgroup-v1/memory.rst
>>>  F:	include/linux/memcontrol.h
>>>  F:	include/linux/page_counter.h
>>>
>>> On behalf of memcg maintainers
>>
>> Are there plans of routing oomkill things also through that tree?
> 
> The fit is not all that great but if it would help you to route oom
> patches through a tree I can set up a separate one or a dedicated branch
> wherever there is a good place.

I mean, I also pick e.g., shmem into core.git, just on separate topic branches.

I can pick oomkill as well, it's usually not a lot of volume.

But you could also just pick them on a topic branch in the memcg tree. Whatever
you prefer.

> 
> Until just recently the patchflow was very calm and dedicated tree seemed
> like an overstretch. Hopefully this will calm down and this could be
> just a temporary workaround to make your particular workflow less
> insane.

Right. But I mean, if we have dedicated trusted component maintainers, just
picking patches as they ack them is the best workflow IMHO :)

-- 
Cheers,

David

