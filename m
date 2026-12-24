Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70782606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 06:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dGZddRWL
Received: by kanga.kvack.org (Postfix)
	id 6CB476B00EF; Thu, 24 Dec 2026 01:25:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67B6D6B05B0; Thu, 24 Dec 2026 01:25:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 592036B05B2; Thu, 24 Dec 2026 01:25:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3BCEB6B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 01:25:28 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B681DA06E0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:25:27 +0000 (UTC)
X-FDA: 85577889894.01.82DB0FD
Received: from out-166.mta1.migadu.com (out-166.mta1.migadu.com [95.215.58.166])
	by imf18.hostedemail.com (Postfix) with ESMTP id 82FB61C0002
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:25:25 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=dGZddRWL;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.166 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798093526;
	b=tB/cRvLTuW3zlYzGknq3QE0XkIs+nkQR7IL9+/bByLz21FB7M6l8k28XF409UPXIuTyfQh
	yJXz/wxhOeB9A9J+JM6WaccBFmttoMVWokuojh0ZfOJrVxjUZoibgPEUgFXbVj91MKD79b
	jqh5XMzBAA20hFDNSuZLt7r7MBj8jl8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798093526;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RuikMftlR/mskphUSVhfzRRFxwNmISL8g8BQG5MfmSM=;
	b=ve5tYrEPfAZgVWOzdjFM6y+HSQIg/K3IPkew3y1v/HrszlK3rWUl+hB/Pf+nZy3v/eItm4
	I/E6i/7OjIvJONSAQLPnV9jirmjNAJNl6fs7c04DjByw41Puf56Ccc3+DWN/c8HFI2Mid2
	3nFV4VplWo0xVkycYNed2NR5U+wvzis=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=dGZddRWL;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.166 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=5uAAUCql4U05JY61ZGW+iF/oUn8B4ySSC+QWEj8HOqU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798093523; v=1; x=1798698323;
 b=dGZddRWLUrlJzzhvI5TDUXvaWvmYfV3ak6oCeLhJcab3akQ1Eb3EpocLNzP5P3vOIWaUjLOb
 GMMZPUma7bff8/W/lUiW09KzgwuJOHjaEcZswHN+QklcHQyFJ8V2/ueIJgyRpmCF0Vb4Sc9bPr9
 VTbzHRQvCWjxnYAOHtCO4PJU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b53c88cc731f39af;
	Thu, 24 Dec 2026 06:25:21 +0000
X-Mizu-Trace-ID: b53c88cc731f39af
X-Migadu-Flow: FLOW_OUT
Message-ID: <b9b25f3f-49d5-44cd-bb05-db71ca865db6@linux.dev>
Date: Thu, 24 Dec 2026 14:25:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH -next v2] mm: let mem_cgroup_get_nr_swap_pages() accept a
 NULL memcg
To: Jinjie Ruan <ruanjinjie@huawei.com>, hannes@cmpxchg.org,
 mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev,
 muchun.song@linux.dev, harry@kernel.org, akpm@linux-foundation.org,
 kasong@tencent.com, baohua@kernel.org, axelrasmussen@google.com,
 baoquan.he@linux.dev, baolin.wang@linux.alibaba.com,
 cgroups@vger.kernel.org, linux-mm@kvack.org
References: <20261224034938.2193023-1-ruanjinjie@huawei.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261224034938.2193023-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: dgufrzbcokqay8yzsqf1xnupcxma1phk
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 82FB61C0002
X-HE-Tag: 1798093525-7490
X-HE-Meta: U2FsdGVkX1/3ckLIxJvViFFKTqjVKw5zQSr+hVWvUFain0mt3lsyTiNChnEH/aEBg5nYRUbJ41qPS0KW1bYFOHHLUsB2m2EI8+ranByRMGB1Zc60VlTJVUp+ORfc205Wv4GVrF/oaCRik9uSUVlM29m0Bh7JLJB9J9ncacsLG8H4Dv9t2lhHgj76pqAz0yNpLBIDZTQ9N4Ss6zj44sZuqSVHK8lOUX+DefUxxFcbtYRRzZ4mkeERtGSIO0dcUmg1dzR7SSX0C6q+L4+KImUbjxmxDrEI74dmM55w/uRWX/Zn39fK9sO34TOW/Ev5BFpVgz6ZfwAp7G+L90sBA/eDdC+25zbGNbghvNcKLsK878kx5YmGKppj9Sg5lck3wMfdZa5wj4l18JOpsHzzoR039SjlRRD6gwPYiSxnV0qhOjKRc/qX4uipVWWCnJbbObRnTUfCG0bYFirtqIXsL8/n9GYcFaKKgCXMUfPoDTKtxRPzOxGJ+f+Miamnx3fixLM/IMw2hLObd0V2jul7RkKp3xOWWipM+Ws0w+RmzIY+/xOXR5QB1NjhySMJQsJYMhgOhohfvdLZxnDOsSinVW4Wd+vfKZ2XN+ZesN/dEXTZsnQqLyWx9FASMsleePfyvyo66lRRjGOsDUCP7Nm8aJkX009WMh/q7FdLGfFyLm/19IVjrwz8Pv4L64DDu4xoWheVEF3PvZkvf/kFN7OrNSzPLDOBsFLbanrmmZYQjwtGKkFQRjRWavPaB8etXQ5IHbaHw7ax7z8ov53Aw70z9yGtWyIJesjXxgpwGHynqrWXaTVgS6Kvjj7fyfZ21yhVaxCMVSsVs+1ICKOUbCKzLwc5uYlyIYKbDjjqTo5TBSX8F9c63xux/pZ1iQTeRh+MmhrJfUnoXJNZO8BgSbAUUyu9XBidc5FwjnYRKcML/+HgRK/33BSiyOTx0iqVL+Eo9zI2KvfXy77Xqv4B/sPBjum
 nzOAP1ux
 cP4PJoIpogo+15B2Gck94nJWiISj9JmXFA6VPBh/37l9R/ro9y88878DYZd5msMEwcPOpuguKAZ0L1IYmxBQaR+AVowu6R9lT9YaVwXbK9e2+5eHxICt5/rELMClO/9hj+t6DG2XVKDcjaRsEy2UwoVR0otzKEixS8KlaOJ4lalOmj3BaEmQJ0D/kR7mpUXOuWt7w/a1oz1nqpwvGDvgtBQcMEaLh8Qz3fHc/HP2yX5MoPo8R7Duh2Krfgb3/d4DVleQxdkNeZ6SmlQWCmj8KGap3iWLMNMuLmdc6A5oBvxT8/oo7arEjvbTHHvXkh78yUJxF8CtHWGF7otfpeyVlYUIYvkx1WQe8AKHF3WuMylQZe7YPCbCiwKZxjQSSiKLwU+S52Hx6Up9sh2K3h6N3sjUojVE80Il4p8jr2gdejb9uj9fpT6NurJRjfbkJj910pbq/z+3i1YHEfYpC9TcQO5GBGTUMuWv2CaG+lfmA1btSXqcGOVpNmb7VgImwEE5TU3kbLno/A3VfcZrwxwSnQNDVQw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/24/26 11:49 AM, Jinjie Ruan wrote:
> can_reclaim_anon_pages() duplicates the swap-space check for memcg and
> global reclaim, branching on whether the memcg pointer is NULL only to
> pick between mem_cgroup_get_nr_swap_pages() and get_nr_swap_pages().
> 
> Make mem_cgroup_get_nr_swap_pages() return the global swap space when
> passed a NULL memcg, and drop the branch. Callers like get_swappiness()
> and workingset_refault() already pass a memcg that may be NULL when
> memcg accounting is disabled, so this also makes that contract explicit.
> 
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
> v2:
>   - Drop unnecessary layer of abstraction, and instead make
>     mem_cgroup_get_nr_swap_pages() return the global swap space for
>     a NULL memcg (Barry Song)
> ---
>   mm/memcontrol.c |  3 +++
>   mm/vmscan.c     | 26 ++++++++------------------
>   2 files changed, 11 insertions(+), 18 deletions(-)

LGTM, so:

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

