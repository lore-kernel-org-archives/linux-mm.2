Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E341606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQykeYKj
Received: by kanga.kvack.org (Postfix)
	id 5F04F6B0850; Thu, 10 Dec 2026 09:07:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A1126B0851; Thu, 10 Dec 2026 09:07:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 48F646B0852; Thu, 10 Dec 2026 09:07:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2A76B6B0850
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:07:03 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 93E67A82BD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:07:02 +0000 (UTC)
X-FDA: 85528249884.20.F51021F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id C5E5DC0015
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:07:00 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cQykeYKj;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796911621;
	b=2QNDHvFUtxCp9MG8GTxrqDTTTg3OsncPQYrHUOeuypXfgC3ev0LRM92ORWVThPM60hYMew
	ck/6slS92KYTJ3M6GBwqTi2bF1yQAld2HXfDLd2x2gClDp9YUSKwH+EMkkZk485QZ8DV7C
	7htVr0ZLOCI/tcb7yPOSOYfzSmlMakU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796911621;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KlCgz22ZHywCsysTOku3L2q8ZrItrKSueTkJRvmwEqM=;
	b=d6feJ4UObdf58JpoINN6G4SJ/NM0V5JPTJXruIaziskMqc9VFpVSYClLKCgVpDq4PgaJwN
	oQjaUQVk0ohMwW7apZXAGDLmD8uY/wmOOVZfoT5Rvr7VL+8J2PkP23eN126G+5SAF6FohI
	yAuQbK3VedzPQoekXZOC9FJZH4XfWMU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cQykeYKj;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E257F42B88;
	Thu, 10 Dec 2026 14:06:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2841F00936;
	Thu, 10 Dec 2026 14:06:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911619;
	bh=KlCgz22ZHywCsysTOku3L2q8ZrItrKSueTkJRvmwEqM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cQykeYKjI99WyEeR010RRlKFxGfo3zg9XvABR/wE+c6lNu/z6rWe/g/YcyPK2RklQ
	 3w82Y+gnEs+L4Qo9Nc2+Z+BfYJmRH8JhyGg8oNK+16zSmchf3HBWEIiFHtyoRj0F5w
	 ffYxfO9a00ubji+zFlMpohl/h4FI+2xTJlMZcl0AbUJlZA5zQBBU+6cxAbCQnT+mTb
	 d5blSuGZQ+kLnAkKg0ts+xdZnChPBOfnShIV8IEQAo7UIpj2h9Fkktc8ojItUEn/7M
	 kCkeuOj74QzKocJhV2+vvl8HA+3a0rJZoIuM73GT//slXJlQbtf6IfHxvNSpns5b+H
	 JbTcqrbmVj/OA==
Message-ID: <sashiko-outbox-261234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/page_alloc: only take the pcp lock when
 PCPF_FREE_HIGH_BATCH changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Evangelos Petrongonas" <epetron@amazon.de>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Huang Ying" <ying.huang@linux.alibaba.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Harry
 Yoo" <harry@kernel.org>, "Shrikanth Hegde" <sshegde@linux.ibm.com>, nh-open-source@amazon.com, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Michal Hocko" <mhocko@suse.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org
In-Reply-To: <20261209140603.75745-1-epetron@amazon.de>
References: <20261209140603.75745-1-epetron@amazon.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:06:58 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: C5E5DC0015
X-Rspamd-Server: rspam03
X-Stat-Signature: gic9zc7wq9pird3omtttzmeunig6b77a
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796911620-389575
X-HE-Meta: U2FsdGVkX1/J+wpmCJ+qSPcuHaup8QCBcWjf0wT4ES4Pm259OlBQ5REBjxV3TfJ+FEhwQjAf65pKCNMDbYtc+TD3i5wroQ0/2j/+SEIpajm4oKXPcI+xcFHlhfMCkA9bcdeUNYLZ4yLU/9m2POaBtszXqM4ew5xci5IdJT8gWWFBDeT3NU1hFug/xmyx7j65xptRPzgG3tF7llcnpJHKsMMiDu8+3b56Z2o+xDRhlP7V3UFBbBlOpFTqKwu8ydwIWDAB4yWLQjQmCsu3pFXcToMO1ILhawCOXsnHzbB66TT/ZaOMhehN47q50dHzdrS48phx5Jn3zLlJuU8fUp8co6AdFvnaDUqQQMHhlbwNGbnQhbSjVMZ1xvABz7Ku23CnW5318PUfiKgIcnXbJFuI84SZSc+eXVMHEeEEBDgzE6xlXbHJf1xWLXDro3JZOKaL1AxX5+Ss8VkXg9iw5pFE/bfCtjy05akb0FqK+M0qoJomNJt6X/s3bgXVZTyOoBhzwBwEP+4Q816IZIb35EMb4Rg79J12LlX9DRzd96ZW9M1Boegaxvx4nsieU/Ad/8nz8UJIZKue0dlizZmFQZcw79VU/1CpEhPhO5U7yvcoEq56raCcw412HmIJHVWmssGLPxy0tqAD8ulXIKucELIjBJkmFj6Rv1EZm6LGMLVC9PbZU1D1JosRF54mPpGfPTPFd/HBXlEKqIsC/v92ftwp1Uj/3H79ovs4W9hgymetNdKEvcrDZiWoqVbHPs99aGJ388cEevVCHaI7PucF7yKq61CVuIVtZDWwrKwn04zzUMDiM5XRbacHmQl+pNzjS/YV6hWhYUa2LfECjXMyEmPHEygpyB7fPCXeoi5qGQ/cEqVgXxlO4FQVpTh9ELams/Kdyfvz1EVnooSxvDxa2bC7psiz8e9N0SbcXQ5IJm7S0EauO6sZloVrGX6RL+C7OMZ/ZgkQhX4kttrbdm/bRxA
 QTYhVOnS
 uXSGkP1HIBugTXlIlCKkyRBeUnsQ33wOSdyd+3EJPNjFtk20/s0tBxEQEWzEpoRnzeeRO36hDwRGtHjtFKJBo1W0YcmcviKTw8XozzmaG8Ss0JXDBqt67f+RMR3Tkk2B7H73K5ksJidbUkhn6LuRFuYoTNoH02z7PPm/Wxa53brXxwVnZ7GLJlPOxm3+WLeIaW45wgPUOwsareOYxSfF8pzmEyhcbQUCFDnQL3PM38qj83c+xei6rL2Fi/2ZDAChl4QUNtCT0E4glBc3qJrcoJKYFB8PkFRN4aQbkt9NkoSL1FhOs2kSqSPJvxrhuaGrANMtdlEaaadofH+vY2Jmm+dSvu1nqBWHYFpShoI7DtIai7EA07ObvbZjgXL8pNtu54VjymydNJZO9BJMU4naNm3F3wv75w0+I7SNGs8Je99CeJxFigTIhwP5R37UZbWUk82BzZQ9dMAvCYQjT57bE4JrNUEZ7l2v3UvC0MYk7K5uhBZgG5BdL8Y6LL4MtcKdeHBvkhZVtEqJl0bfuCyDS42OwfL6ckA03QfDY//NZgQ7eP77picflFtjrDEgVZQAlCRBQ/SKzhuf4I+NQlAyjcK9NkD04TI6zzUtSWg/dYCDFyZI9pIFE92SvhD8DD+h6wj/ov1a18EmU6NL0t128ZHa+TcZ1tqSquw6tqSABmIMnWrYyXDHjmalTdzjIHf6ctDIxN7Q3GjoGzmjbYNBEbhztxh+SayzB1ncDAs5nryKNu2Nd3BKyXMJy42bxW40sMxCkAMZ80pKxZTk1KAy0HZ4Pcy8FMIe7ckcCZITO7lIUXTHhh5dFE7LgVT7vM7t5pG6FiNQsGGVbVBkWC1oz088M+Qt+C5EJ/nHRw/ubxXiWMwFE64bUGQc6BQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: data race between lockless pcp->flags read and
  free_frozen_page_commit()
--

commit b7380fc7fee5ddb8a11fac2121f1e66a1885580f
Author: Evangelos Petrongonas <epetron@amazon.de>

mm/page_alloc: only take the pcp lock when PCPF_FREE_HIGH_BATCH changes

This commit computes PCPF_FREE_HIGH_BATCH before taking pcp->lock in
zone_pcp_update_cacheinfo() and returns early if the flag already matches,
while adding a CPU hotplug lockdep assertion in setup_pcp_cacheinfo().

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6b..f410f9db3f608 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -6418,8 +6419,19 @@ static void zone_pcp_update_cacheinfo(struct zone =
*zone, unsigned int cpu)
>  	 * This can reduce zone lock contention without hurting
>  	 * cache-hot pages sharing.
>  	 */
> +	free_high_batch =3D (cci->per_cpu_data_slice_size >> PAGE_SHIFT) >
> +			  3 * READ_ONCE(pcp->batch);
> +
> +	/*
> +	 * After pageset setup only this function changes PCPF_FREE_HIGH_BATCH,
> +	 * and CPU hotplug serialises its callers. The free path keeps this bit
> +	 * when it rewrites pcp->flags, so test it without pcp->lock.
> +	 */
> +	if (!!(READ_ONCE(pcp->flags) & PCPF_FREE_HIGH_BATCH) =3D=3D free_high_b=
atch)
> +		return;

[Severity: Medium]
Does this lockless READ_ONCE(pcp->flags) introduce a data race with
free_frozen_page_commit()?

During CPU hotplug, update_per_cpu_data_slice_size() calls
setup_pcp_cacheinfo() for already-online LLC sibling CPUs while those CPUs
can concurrently update pcp->flags in free_frozen_page_commit() with plain
compound read-modify-writes under pcp->lock:

CPU0 (hotplug)                      CPU1 (online LLC sibling)
update_per_cpu_data_slice_size()    free_frozen_page_commit()
  setup_pcp_cacheinfo(cpu1)           /* holds pcp->lock */
    zone_pcp_update_cacheinfo()       pcp->flags |=3D PCPF_PREV_FREE_HIGH_O=
RDER
      READ_ONCE(pcp->flags)  <-- data race

This triggers KCSAN data-race reports because KCSAN does not assume plain
compound read-modify-writes are atomic.  Because flags is a u8 adjacent to
alloc_factor, unmarked writes also allow store tearing or invented stores
that can make zone_pcp_update_cacheinfo() miss a PCPF_FREE_HIGH_BATCH updat=
e.

Using WRITE_ONCE() for the pcp->flags updates in free_frozen_page_commit()
would pair with the lockless read.  The comment on flags in struct
per_cpu_pages (include/linux/mmzone.h) also still states that it is
protected by pcp->lock and would need updating.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209140603.7574=
5-1-epetron@amazon.de?part=3D1

