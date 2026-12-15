Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26C18606A322
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 07:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VOTZUI7i
Received: by kanga.kvack.org (Postfix)
	id F015F6B00EF; Tue, 15 Dec 2026 02:21:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB3AE6B05B1; Tue, 15 Dec 2026 02:21:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA9266B05B2; Tue, 15 Dec 2026 02:21:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 69DB36B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:21:47 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E01DA40640
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:21:46 +0000 (UTC)
X-FDA: 85545372612.16.6E4E4B1
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf20.hostedemail.com (Postfix) with ESMTP id F08C11C0015
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:21:44 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=VOTZUI7i;
	spf=pass (imf20.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797319305;
	b=jCBlFaOnBkfqhPsUKqB2FuByV2aEe+v9YobXYwISbHaFsLvc0u/5M4Z2RlO27EBpst7i+b
	Wz7i51E3yJVBTPa4EfQYvZu8sTin84Hdflh4gXYAnxqKM0N0F8/2tF/3BNSE594CuA23ox
	liOwk25D8hF3OMotAprWCEf1ge8AgNI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797319305;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2dlE9FFKXt0w1jFd4NXNVHWprpLb08tLDhRaZofVBEg=;
	b=s5eweWoZ3pUW+Hu0wxoBVPM/I8tsWQVFQzPCjwxgVNBd5GxioFoBOBSEoVmbLFZk6tMdJ3
	+DeU9uu/KUrq8UCoT9M8ajDkpKCCKrRa03FvDfRUD7o5eHMy6P4JdDOQeuhUesHOYsQJKZ
	17poVTs7tKAQ0x3kBu0xAW2f9yDv75s=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=VOTZUI7i;
	spf=pass (imf20.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 871841477;
	Mon, 14 Dec 2026 23:21:41 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 414DD3F632;
	Mon, 14 Dec 2026 23:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797319304; bh=RLqIW/9u12z+Zt86TGclg2dekurDEOQ+eALnQNyxHas=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VOTZUI7ia4oVpnEOaGKEQYerWcjEJfallkC/Lc2QNczCr/G4MmY0zhnmPvQOs5ZwG
	 Oq1EIfOnu/vA1+UoDldk3k+D7uAQ9dLwtzt5H6Mm8/ZA97s1ECq9aLQN05yVviAJst
	 0oLIUgKf7RO/Az1pwhnP7t3OpTG+RxXH1LOVjSMk=
Message-ID: <83114410-3f27-4752-8474-b805a5bb659f@arm.com>
Date: Tue, 15 Dec 2026 12:51:36 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: F08C11C0015
X-Rspam-User:
X-Stat-Signature: 9ompeg6ors8zhmsr5gmjmur5ufjx6ssq
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797319304-560946
X-HE-Meta: U2FsdGVkX1+TSrBoImrzX4NPL2pDeV34+U9pbqoARmKn5+MJG9de8/6Vr3I4dxGlKJCX+UE2Yvs2oVdOgTBkjA2hT3TVrGtJrilPQrVUDphQFamNV4DTu9/yQqt8ZtvIpCJwZONbXJhKctjBff9FHNZpWKUh2/VTWjUonIufVHB28iKJT6/bsZJ4tJ2FobOmcX6zHB6sOQrpqI/IFibygs7x6dF1RS7PnleFx5DPWAm2D3YwJN+wQESYWF5DXRtsr1g4RxKj/37/7LIIG/1WXLVOMklDGpB0Htb7dwCU/fw3ZBelm414iv3KuMd0G3IFfespJStoNrXpSZJ36URatvtvHSPglbVXoc0puRRlR1tyVFGgCmaQW2a1VwMqJeW2tJQ+l62jmmnS/RkU4pYiNDd4aRQQmjFQzirW0MBT94Lir4IGx4J251Km+u1x9ZpugUiHy3scxcks6KjvUJVxwO90ayVU3HH73/gaDol9/iq6/TIGoikqqO6mbNhG792r6gkLNzOwF0BQ/h/h6dIcFxR2zzz1+o8NzlUrCoCh1a88SvYElK8kImtnWLLVcS6Z5grvB91b3SERjeRxeIWBMt5N2sWPckqRSbkTckBXRwZx2JJJkkgdU03kSnAGCtoWRzA0c+3zzx/6tMxcNysQMlimS49twme89BrNd/oeYnAJEQma4VWSwNZjub+fw5ohsttu7fvqkZu3cBFQWQxD3Q16h7RX69bB0r5orMKAFsSE2baQJ6u0yZxN3CP1dsd946bpJNwO1yJX7uxLDDPECEhOs8XkEe8bBUfmG8WcmK7c0XKj00DPItlHIwdni4rtbOh3lUtNsZkvd7tEvUCej0x7N7/YwDnsCD0iWr4RtwxMnUyANvhoPGzZkTZu2G3RcLBWNjv7G/YKPKl6F0kpq38X7n9gG/W4d6xz7CCSW5ha4gyxVcFUjAVJPWSrXjTujPU3JuHCXaBUCfs4PTH
 wZ9bWFJB
 D/AXuRODFpGPf5ljFsy9+qFco2LUXdsLnM/VzoNaeBwOLm3PdEgvwg4qx00pn9ldj5fAsSet160/begktomQvzcUW1/X39VVolKbcYxnoRo4eQNYkhU91+OCxRrjcQOl/QlfNgMx6txBQfDdCRlFkk2dETpBvXDhHJosSujSdgX6NBWXWaEZnu5T+F+jbg956FZXiK8zYmI0CWk5fum7YoRBLdAW8wvipRE5ilccAWOSS7DF+0zmvXzapE1kjpHWh2UaGrtdR5aYMtrHydos7KnbQurRNA5DsLJwa3ySCrOokHYAzai0dEifbNZZyXl/ZJzHdZbZl5IUf/9KpZGo0zGJEMeoAgNDPFj/7GFF1g9NNSC7zUjIX52NspvD514OlwVuE1SlrdbciQ6LNJgqu2og0szZuuHIPp3MGSOHJ4mp81P1qpaGFqm/DfN74dxGMrRGvVr5mo4yt9fZFgnuogcHFbg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14/12/26 10:20 pm, David Hildenbrand (Arm) wrote:
> On 12/14/26 17:41, Ryan Roberts wrote:
>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
>> zero page. Neither operation needs the old shmem folio's lock, so either
>> can complete before reclaim flushes the old translation.
>>
>> On x86 and arm64, a thread can therefore read the old shmem data even
>> after the ioctl has returned and another thread sees the new contents.
>> On arm64, installing the replacement PTE before the old translation has
>> been invalidated can also violate break-before-make requirements.
>>
>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
>> =======================  =======================  ======================
>>                                                   Cache VA -> A (RO).
>> Clear the PTE for A.
>> Batch the TLB flush.
>> Drop the PTL.
>>                          UFFDIO_COPY takes PTL.
>>                          Find the PTE empty.
>>                          Install VA -> B.
>>                          Drop PTL and return.
>>                                                   Load VA through the
>>                                                   cached mapping to A.
> 
> I think I argued somewhere already why we don't really care about it, and why i
> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
> that's not how UFFD is used. UFFD users either zap or never fault in in the

Assuming we don't expect UFFD users to be actively faulting in, this race
describes a case in which the UFFD VMA was mapping pages, and the kernel
took them out transparently. Surely then this is a kernel bug?


> first place.
> 
> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
> 
> So I don't think we have to worry about this in the context of this series.
> 


