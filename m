Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0FC9606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=l/PRQSP2
Received: by kanga.kvack.org (Postfix)
	id C97216B05B5; Mon,  7 Dec 2026 23:30:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C21546B05B7; Mon,  7 Dec 2026 23:30:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B0FD26B05B8; Mon,  7 Dec 2026 23:30:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 45B906B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:30:20 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 55D36140A8D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:30:19 +0000 (UTC)
X-FDA: 85519538958.09.9708C6E
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf27.hostedemail.com (Postfix) with ESMTP id 544E240006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:30:17 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="l/PRQSP2";
	spf=pass (imf27.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796704217;
	b=KiupMXae3XZrCXKz1HTcisoBukn8NMlX4GlMaIuzCLV8HwQ2IcGfgr1JyY9jk9SqMC0AHj
	lDSkFuuDfbzWeTVcyIhBLXH08ftVlrbiQhWynfWbBnGQ8Jd6NsuLM8jvUt3vMFaPAX7vRH
	aP4kx1qggGkWHU78Suv8/kIK3sMq7fQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796704217;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sQl6A/T5JTsnJdhcijDGOEILv6eB0tKxKgnUpXkC8/I=;
	b=rxWb7jDCDK0Erwnu05oNzinNFATzsJeTjP9kQK01AvcLo9IVofVYrSmWmY3X44bDwZPx1B
	wIQebVq1pSatJv2XPqR/36IdmGOkjnF7r/DK+Ie0NLfVMnI1zCAh/a9Pj7SHL26t+KvKnJ
	JX5vTf01Xn3MjzJjAJ1FrUDB7hb5ECA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="l/PRQSP2";
	spf=pass (imf27.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3C3BF1476;
	Mon,  7 Dec 2026 20:30:13 -0800 (PST)
Received: from [10.164.148.59] (MacBook-Pro-3.blr.arm.com [10.164.148.59])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 81A0E3F7B4;
	Mon,  7 Dec 2026 20:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796704216; bh=gGlARpbth03DMwuVtrZEm3lhCGiCzZWfAJ52kXgzqNo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=l/PRQSP2XFdiysEoABbEoHF9AYdlZiIM9J5Hcmwpqs45U7hGjzvKyNx1xhxFQ9IG2
	 KxRSLhWHcvTJnRdPcb8nhOhb7VSroPNsQ6yezFhzAqj8m54IQu7DcIB5orwCxk0EWY
	 QLoTpuADq9tBpC614CMrP6EPEH31AaZe22JhsEls=
Message-ID: <d194f913-d4db-4cf9-9e69-6d7deebc7a07@arm.com>
Date: Tue, 8 Dec 2026 09:59:50 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: page_alloc: do not capture HIGHATOMIC pages
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>, Rik van Riel <riel@surriel.com>
Cc: Zi Yan <ziy@nvidia.com>, Qi Wu <shijing.wuqi@linux.alibaba.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>,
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
 <30644493-e9e5-425b-a37b-defc06026bec@arm.com>
 <38be5eb5-3adf-4929-831a-13fdeb582d5f@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <38be5eb5-3adf-4929-831a-13fdeb582d5f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 544E240006
X-Rspamd-Server: rspam03
X-Stat-Signature: jmuif3jbm6srdzo7646wiatsk4ao9eji
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796704217-322364
X-HE-Meta: U2FsdGVkX18SKbQSZa7q/uxQOeTs4c31hO8YeEik23tngn8Rhmfx5M3X8vphyJnpkt3O+tOz9SSmjXV+C7j+DAk9cd9HFSwfOzytymnpMjrXoAt6vuyVxVaEMVMfBhspyZCKpxkpYX0JJRULgOMRpgUKycYt3Sazgc/3nFHTtTcsv2SJf3Hnblorf5YNVCIEXKuU2Dk5u7ztaecsZxIru+9H+fYRxTP4p/xW+vmKmsw7YhpXZdb/4ueVHONccwSW9nsI+q0EdJq8mAq19pXLGef+MUqxCwZrxJcJDSwCoxfAxOeVp0pexaTIocR1yXc1vyvFrn+niXJZan0Cbu0do7ZlZVYqcJHhci2CWGj9akX96PmwgwGqUKRrpWhVPLtQxorinpE/hxya3Bul8UNkWtgOpC3X///nfHG1XcFxyE+Gf/MgjBBByWL89XreXqmGejEP7o3RfcIpWnik6LDzH8/bNZqm9PhbtexXyMsDmTI5aqd1vFtnEpdm/m5j71ohBvsq/dchqDt/7AOpkTyF0BWLtih1L4tFQuKEgmgNP2kmH6PPdFXcGGDZ3LeKpSM9s+uTBXHK4AErgIKMOxwrqS983Csa1kU4lJ1KIOK9bm6nMIzYgXzQpFHw6F8pI4k0/QH5C2zShOp018yndfqYJ4esaznD9IIxlYDuBSCnBRhCxOTs6OFm4CX3RM895r/8qo6RTWw2y6B1p3b6Q4GJZVPb8VZMFY0GR86OzpQR8DVsXxJnX8L/+sriilLa7w6IJ52F3Drud/nuYHRPTduebYdGzwtCcw5/s+gqMreE9uK1vMsVLbKnF4F2yuW9nU5SB+5UjWFs2sK7VXmOCuGBZ3G9E0Lr6g6GIP/K6wWd2IDfdh4moDF9RWCmSDcEUdBPDy2Ygf5Z/M4Gv0e3fohhCMDtXg4KXV1EZin/H2JMZi63ovz5WBOrUaC5ZpQpyygDtpEJeULiYEHf32vxv3D
 lMfg7M/K
 4nNF6F5fygqXlTQVxYnupBuSHvD6j1a+iBzCRybm8zsROrvddIQQic6YN/PI3GS/N0264tqdKJRtUrYJX0jNZPNxu7WsWkt4UW6/Xb7Hq7qzAgvdGMUqze4LnDGkIbR3TxJG/L3rE34Lh3jj7Qg38SKYE2SRlUwta+Q6cwMv62CpxV+1s1QgbL6sJ7+ELH9Q4ya1bXIZO0h/JFKz7ODwwdW3QfPV74zpEqOFKssOgQO5IFC4nb5Sl3cLX1Ta294KLdV6DEGRNEaVyfPbgBvfvEMdcYqmfXkYgn9gaw7jbG5bv3fz0YzPewVgLdmZKIZIL1dDN1ercGnP7ZqxYXPKwmGXLyGkJztyXQ6eFqs5bti2wSn25tWL4QFQJgLu2I0y+m8T5B3YqTXYO4UmbB42Zchbin4HdASjoKUfG7Eir1Hj3guNUZqVA4MuEDI1G5462yNryzxkvNCUh2ASD6HMAFCYeV2nrM5NpLnF/b7007EzmT17pbxYu9X9PFmhSW/c0IMBl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 07/12/26 8:17 pm, Vlastimil Babka (SUSE) wrote:
> On 12/7/26 7:28 AM, Dev Jain wrote:
>>
>>
>> On 05/12/26 11:55 pm, Dev Jain wrote:
>>>
>>>
>>> On 05/12/26 4:02 am, Kiryl Shutsemau (Meta) wrote:
>>>> On Fri, Dec 04, 2026 at 10:31:49AM +0530, Dev Jain wrote:
>>>>> Looks good at cursory glance. You may want to audit all cases, for example,
>>>>> perhaps we hand out a page which was not supposed to be handed out due to
>>>>> watermark restrictions etc. Essentially, if capc->page == NULL but compaction
>>>>> was indeed able to create the free space, we need to consider the cases where
>>>>> get_page_from_freelist() would definitely fail to get that page due to "restrictions".
>>>>
>>>> I went through get_page_from_freelist(). With Qi's patch and mine,
>>>> capture does not hand out a page the freelists would refuse.
>>>>
>>>> Watermarks seem to be fine: the captured page was just freed by
>>>> compaction, and the page compaction consumes is the migration target,
>>>
>>> The captured page could have been freed independently right? Some random
>>> free could have happened, and coincidentally it is suitable for some
>>> task running compaction.
>> This one my bad, capc is a task-scoped structure, so a thread of the same
>> process running compaction would have freed it, not any random free.
> 
> "task" in the kernel corresponds to userspace thread, not, process. So
> only the task vs irq/nmi can interact here.

Right thanks for correcting. I got confused between mm and task. Two
threads can share the mm but the task is different.


> Watermark checks are racy so if this interaction results in violating
> them a bit, it doesn't matter. The migratetype is more important.

Thanks I agree with this assessment.


