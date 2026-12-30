Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D217E606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 20:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHDMg8hh
Received: by kanga.kvack.org (Postfix)
	id C35CE6B05B4; Wed, 30 Dec 2026 15:17:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C0DCB6B05B5; Wed, 30 Dec 2026 15:17:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFC4B6B05B6; Wed, 30 Dec 2026 15:17:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7B7BF6B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:17:29 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E9D441A01AE
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:17:28 +0000 (UTC)
X-FDA: 85601759376.12.FD38BD1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 26D92120015
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:17:27 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CHDMg8hh;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798661847;
	b=KAfQCncGYWigziebDfjVihnke2e1LwvoisUq/4v7hIgQy0iro/bGY2ttTLPNctWZbYP1mU
	z/wJqscTWxyWfeHeQe8ju0/viZ4fDwM6MmvmQTyHfQ4qQ+UPY9gGPAzCbeiZKRgCZQpB2h
	TciGF2xbRN/JEIKfakcNiUoxkbFcpuA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798661847;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gt01l0GIXEfE3OdtHjVR/LCksQ4eQlBqpvmj3i0A4JU=;
	b=jqGDdGTGOem2utOM2GBOnU+mZfGaHRHneNH34LPgLDyNCCxv2aCpQaH+V3SysFE52LK636
	lMs7FaVOEUe3BjbG3m3z5KAfdV3e81G77YZMRd8jolMxpiORcdQrSGRZAhVGnBfjYAYV/p
	hCc0N2AB+dwxOkq5nKysFJaPKJAyFTw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CHDMg8hh;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 68AB540C10;
	Wed, 30 Dec 2026 20:17:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 512421F000DA;
	Wed, 30 Dec 2026 20:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661846;
	bh=gt01l0GIXEfE3OdtHjVR/LCksQ4eQlBqpvmj3i0A4JU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CHDMg8hhto3UskV6YdMbaBy/GnT2wmZ8CbiIMGQ/0E74028AbnKEHL6qOwvvEzKg3
	 49e8RR0WOXjIYNIdBLxqqjXCFfZbVSnG6UxlVvr/6Jb0iXO1TXQRhzRCzfn/bXbzrW
	 wHVe8c60iGZhl0PceAKLiTfBsPqTHiYmvI094wS84rfdi+I4BLYOfy9bxvL8BE7Nez
	 6MhxJ4pUY9yi16v0jm/fMhJdcY42cf/eF19+qTlCKsPOHqEpJasCw6J3hSH9MotAXI
	 rxfjIKgnZZwDWL+b/YKVeDmLkraRAAN0MPqTrMJJTlXuh79OrQbTweDdrboYJYr2po
	 3hgYsySs3rLMw==
Message-ID: <8a1d70a1-d4c5-4f38-b1ae-a2d2500c7333@kernel.org>
Date: Wed, 30 Dec 2026 21:17:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/39] mm: end-of-year tidy: drop unused exports
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Alexander Potapenko <glider@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, Gregory Price
 <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Hugh Dickins <hughd@google.com>, Jan Kara <jack@suse.cz>,
 Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>,
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>,
 Matthew Brost <matthew.brost@intel.com>, Muchun Song
 <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>,
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org,
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: eio5u93ge777hdkqzze6zoruxhizpqo4
X-Rspam-User:
X-Rspamd-Queue-Id: 26D92120015
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798661847-649869
X-HE-Meta: U2FsdGVkX1+Mg8OReiWdhSzf5/6/3gN3cq5X6HZRMJmKFXLOCRsLxkwiCT0BjYTE/d5vzm788p86JQrOHAbsopO9gs76rhmH21GmOPpX75uZH4sPP5nJQkbvJUxK75RD4aQOCcl+BF0rmuM2nMctIk1eCChfAG2AyI3fu07sGplUDV+RPrxriOpZ1XQOJZY7HgnBWRlMcQpn7UO9U6yzUzhsqQ9AjR15UuuhSRoTWJMWqqWJdt/vLEI9QG9PpeuPDIWq7CGblVaL/ntCrzlJLiMKL5fp+1TaLbAZsXUhTlMQ4OMV1qaG2qvkDD1Q+LVdMoqwhxaZRPPSS6fw8BOpnyTljQpAsFqiFAwxohwXcpTPaJ2g1pPSfq73+rd0ipp58e3GVDoUVJ8hYmYbY5GCuE/JVpH1yh1UtM/YUJW6qTEhpp/KgjLVvRX1vo1aMTGgJ2zEDSaoYhPno4MHAZ+RkXa4GDJTaXwMf4dtXGHiO5jJkMurbAM3Weo+Fo4k4OsRZyEbra86JJTNFc6e+VF0i6ruI0bcCDZH4IiO9qhhb9Azhve3neaIz622QKjktc0HylOd+s9oBbIYOPNSWgfsMAjO7d0aM2yn+sPjTWPOND6eAU8OZQ3bJso7Z28ju0hEApYSorOMZHtK6mTtDeLym886VVgWP8TV6jNPv1z5mB+uj1mxbIHRnFHT84u3HVFGR9jkTQh721K3/juFkOYMCdkZBbgGYAp8W8WNmca2cyG8VpfFMF4VCyzfIRQrVA41eApG/q0BF6pQ5qbMhLFDzxTss6ul0UQy8q2EjEgeLjmgvItYnr8NgCt31+orBVP0P3i6NQY+KLLEL0X9SiErvo7NObp8EI3JBzu1GPba6elZq1c2o8yYIVnQO5mDrjs6Zkv/xNmwD1+E1NKRDz+oxf1sK6cH96k5RHYK0kSxQqCcd/y+3Syl57Szkbo9Mn4tWJVJqCWcpsE0sVJHk8x
 2MP5QUYq
 Y06iRCv/MLTex3fQPecEY01qdPK1PFSkdMxnKrMWb4w6sdUL0pMjunCo2TPm67yB1mv3utlbY0bbBCNESw4iKCFnVXh5+uHKprqrJ5PMn+haCQOOgC58oCUDECD4Uh4tpRlv47ZBR8A5FKfB+FMtyd/LrJ4Vvt9zDNk6tavq/chLGx2NX0//loD+xj2z2+uRJKxEYEih2od+bKRfsgDEgw7yc5i3Fr+AZVeYJRA/BXXvItYjN+NlFMWUU9jhR6ow3wFi2sxE6IoZMo2ZE6XDNKqBGvIc+L8hkCxkcn9sCqeQrjJe9m3E9BJCJxTHXXn4WDMRKKNmjHxq4/B+s02mIDHn79kEZLZQALxxKEt4G4eQ6LCuNDkTTarMu0OlKKBzTCI0EUHJMU/o/VIq8UiHiawM78s8DF2W2yjIMonXmTS/coNdalAgjCSKwDuyRhAqBqh/8ylCVgyqpGTbWicc1H9kF6Sx76zVEh/hvLoGTO9WchCP0BLslJdYzvQfCCHt11Tj4qJQ0jDlIs0Bk9bCWUiWAHtJksTep+KM614PvxZhg+013+mQj3vK4wA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 20:43, Mike Rapoport (Microsoft) wrote:
> After looking at Paul's patch [1] that restored CONFIG_BPF_SYSCALL guards
> for copy_remote_vm_str() I asked an LLM to check for exported symbols that
> are not used by in-tree module.
> 
> It found some :)

I'll take a look once I'm back in the new year ;)

-- 
Cheers,

David

