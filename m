Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9AE04606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzoFXtjR
Received: by kanga.kvack.org (Postfix)
	id B7C956B05B2; Mon, 30 Nov 2026 07:18:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2D816B05B3; Mon, 30 Nov 2026 07:18:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F5B36B05B4; Mon, 30 Nov 2026 07:18:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7B9076B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:18:13 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0CED31209EA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:18:13 +0000 (UTC)
X-FDA: 85491687666.11.C216670
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 45B79A0011
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:18:11 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hzoFXtjR;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796041091;
	b=5R2km5C0ltsjvfey0kLmuSYM1ESIUNWpOfhHZzX2qGRrsU7OD9GzQKxTjABsOXD+SxFiDI
	pUTTtE+6wpzl1vdjUjCMIeDnLoL6s+R1RY+d97Bg8YK930BAG9K0HYl5eyL25AMCd9A5We
	wSMnuxroIyQ1NFnYWooVohSeBgfKjc8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796041091;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ttma+bXylCyD6H1htlUA/akyR/Ls2AO8oF52KUOltr8=;
	b=Q42w7xXs0Y/DDIIK4iKYsIR9RqljkDu6XK7MGlmNHm5gL0ofgkAsNUO0EtgLX2mZB9A3Y0
	PArBdbu6GYpBfrP5gc0m3mva8tkO6TPN+oaHHzQm+QNK+dLe29Z1j3BzfHiaMIROlMU/ar
	WSsCKjvD5SWte5ZDikJxz7XscL7Qv0g=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hzoFXtjR;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C17F261C65;
	Mon, 30 Nov 2026 12:18:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC20D1F00898;
	Mon, 30 Nov 2026 12:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041089;
	bh=Ttma+bXylCyD6H1htlUA/akyR/Ls2AO8oF52KUOltr8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hzoFXtjRaiRr8zY/D7wIDWZYPdNZy3wQkmZIxfg9/npAtihDp3ZXGVg4M+i1rbyo+
	 DBVSwA/B0/gniJnXK0/OCUE5G05tlCtVvjD4+WKILxeNoUky+giUbrhiQrQv4l5nhR
	 ttYiXzhahg+9RpzdqNthdBhWnDKYzDUQ8UjBX956WBKaix+89xfxNN4YMQKKEXf1Px
	 yciyzdQTIa2Sp/Gagr05QCSVAB0YPnTMQMeZGY8DIiCPnHS7WWbGf2Ncq1Yarcwa2x
	 QclkLO7y6YPcphrHsKVES23Ts5UrDD5OGlnJsnE6Y4t95Z2E7QhuDNqYG59gGgRGyK
	 Y2901s3MPwt+A==
Message-ID: <8e3cd089-308d-426b-a40b-6f5ec545ec7a@kernel.org>
Date: Mon, 30 Nov 2026 13:17:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>,
 Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>,
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 "Liam R. Howlett" <liam@infradead.org>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Yury Norov <yury.norov@gmail.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw1i4o4RrVpUg3L4@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw1i4o4RrVpUg3L4@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 45B79A0011
X-Stat-Signature: kys4ns3of1d7bktqaoke391yd74su75w
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796041091-625883
X-HE-Meta: U2FsdGVkX1+1j7qjgX8SF383K1oZmrAGnjXBITjP7ju1UY5xFt/ljVAbvevZ9O4WM8tmixtR06whLnJDbgKR0yvovog5gzJt527U/TuCKy5o/pJRiX2R4S3x+zd67H2w6uFQcKzEvKQqQeuQvTUjerlwSDKVwiGBW2pJNKhK0mC6RqC4X2oFY8h6l/PNVUxvUWLJ7AtRgedf/U/vfFkIarRddBHWaNK545IDc3rL8t5XQ1xNJE5PyPBWsSqXGgb2ewSqS24CJvKngxX2V5lgZ0lrEeErJRb8WqY1/FsYGmF/lL8NAjkwF0pIQ7ZkxMEkdHAqb13tj9z1Z0K5Rs+nOU1Anme8foBhCn56WxdWFSxyNA15uta6BEb6yEnQ9nz6bIuKUK9M2wlryUbAt//qxm5rSedIPc8FxI3JWtanC4Cd8CKZ88hHtTDpb1/d0UnMBaelT7koklL3lBxl3OWIwvnXRttU779a/LdQFcX47//9EMwSvVCS0eRQm/SVrPhmk2byn4btlFlWlkiqDzDwzFLR+NwpTbHf2cICQBW+CNPnrj00ZvJ0bc64AO/jt1NvqhUQLqvTkESmcD5vAc6PsWYMSLrtWKuqbv2FAL/rlN6ACSp1QJZaABmlauDbPwxPDnFhczXs6ISBvghSV2DX4rpjYOMc5TrNJ6hTsHmkiBqJGRExo67hyfieX/ziTSwNYIBcjBVyPwKmLoIJzLdredVcEqbLOAaRdj8duKR+V/jZP/EPDLULl8s1B2vKlIMOOGXSYH9s+NzdSCCBiEpSjM7uKeAqI5EGCQH+TcWyXUiSDhKUCXJCwmoeVDrku0a1+ef9e2KFYLe4kA5TPe9PcG8uVKpmLun/gADI04JnRdEVbz+S7hh66/E7fY/gIJ3p0Nc7rtm8Knqb0YkPqIdUeSUCLddv6W5Cro+70ItMcfKOnPyU+nmLKNuA2bE7UT/5wVQSt21OiiQrxeolsN7
 acDtcEqH
 e/0sIBoNaMEygnuyc265F0HfP8jlWlnFayz7lFRmNBDY4m/9YxlyEV5dAOMKaj758Y8P3X+MdDnr6aE8pe7XCydQfI1cI7hOjdT1Q4etgHfpGTxKLRFejw4r9Y6AKKUXI1AtHcl1AddWQM1YrCHr6c7eagtoLY3ZxVGrnPsP3EhNTRWpPqkaOJpFJc9eQkb4DikO1DLtROAQMzb8SwBq813w5ZQet7LOLvcL4hNQHHsBwMX8Z+RVHiqquSi1ckL/mA9qTS24pAr7IzO2Wk3JKJOsRabOttKsVZeKyKPztOYKgqRKa1FwiH3WlFNu2xqHzYO+7mfOsPVIUqenYeNHpY6km72OvsbHFMAs5TS6ZUVQxIpGk2dBFNMPo9BOdPg0Tjsg8oBdzjdNdo45veFGkiZmmznyOyHYx5HhNWAqvRX+++NVOzCl0tTM+ql+X43PxJRFvMwWr5TnkPS0uvZyLPq/+6cq45emxULgZYP4uYUGAeywToJT34OHRe2VZbjnuusfM06kAlZjY3qdJav2Rt3jfgb9rxkwp1a8mEWxkQWoYBHbOCsLT5Sas05DlBOKXV2tH8ak6RW3rGfKGyeZP+CA7qAslzdTDA3Jw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 12:51, Lorenzo Stoakes (ARM) wrote:
> On Fri, Nov 27, 2026 at 06:01:17PM -0500, Yury Norov wrote:
>> Nodemasks have a compile-time capacity of MAX_NUMNODES, and
>> nr_node_ids describes the runtime node ID usage.
>>
>> Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
>> actual number of nodes is typically smaller. All nodemask functions
>> currently refer to the MAX_NUMNODES, which adds a substantial overhead
>> on every traversing operation.
>>
>> This series switches the kernel to runtime length of nodemasks, which
>> also saves up to 8K of .text for minimal config, and accelerates basic
>> nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.
>>
>> Yury Norov (11):
>>   nodemask: add 'small' and 'large' compile-time sizes
>>   nodemask: pass nodemask length to node search functions
>>   mm/mempolicy: reject migrate_pages source IDs beyond nr_node_ids
>>   mm/mempolicy: preserve full-width userspace nodemasks
>>   mm: switch to runtime nodemask length
>>   MIPS: IP27: switch nmi_dump to runtime nodemask length
>>   ACPI: NUMA: switch acpi_map_pxm_to_node to runtime nodemask length
>>   mtip32xx: switch next_online_node() to runtime nodemask length
>>   nodemask: add nodes_copy_and_extend()
>>   sched/numa: bound cpuset trace masks by nr_node_ids
>>   nodemask: add cpumask-style operation size bounds
>>
>>  arch/mips/sgi-ip27/ip27-nmi.c     |   2 +-
>>  drivers/acpi/numa/srat.c          |   2 +-
>>  drivers/block/mtip32xx/mtip32xx.c |   2 +-
>>  include/linux/nodemask.h          | 122 +++++++++++++++++++-----------
>>  include/trace/events/sched.h      |   7 +-
>>  mm/hugetlb_internal.h             |   2 +-
>>  mm/mempolicy.c                    |  55 +++++++++-----
>>  mm/mmzone.c                       |   2 +-
>>  mm/vmscan.c                       |   2 +-
>>  9 files changed, 123 insertions(+), 73 deletions(-)
> 
> Thanks, given the current AI-generated fix onslaught I'm not quite sure if we're
> looking to take anything non-fixy further this cycle ([0]).
> 
> David, what do you reckon?

It's not a lot of churn, so we might just be able to squeeze it in. No guarantees :)

-- 
Cheers,

David

