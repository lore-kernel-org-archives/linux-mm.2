Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93572606A321
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdQx4eDJ
Received: by kanga.kvack.org (Postfix)
	id 93F336B05B1; Sat, 28 Nov 2026 18:03:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 917366B05B2; Sat, 28 Nov 2026 18:03:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 854936B05BB; Sat, 28 Nov 2026 18:03:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 212E56B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:03:01 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B1218807C8
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:03:00 +0000 (UTC)
X-FDA: 85486054920.18.C101E1F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 071091C0010
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:02:58 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MdQx4eDJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795906979;
	b=qMSkCnY86ulloIm1SL+T4lmh13ayZnqI6DAvD6N0H9qB1FiowUSfutNuSXcVKiLLvSCt8y
	klUHp7VrM5jx8E2uC71T/zzb4WDKvxRePobTdTpd7T41i34lvi9rb0Hfb2jm7odEkFIkNZ
	oAiK8lJo3k2lyPa07bppiHTMFchSqO4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795906979;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TRAVfOYu3EbEU3rN4GtFMEZg2AgnLOrfcQMMQijGdSw=;
	b=BfgbaC20wzaUggu07yLuiMkIcinKWLP9d0Fz4FFDcL/CB90kTbT0Gk0wMSYhGhRwBZmPEt
	b4py+9hulI1V6344F8bzBAewRZO8QX3c7bgdeO9IH+RG2ZeTqJTabxchZ4JEFRSd7xQRlC
	rsflNeAf+4Rz1Bju+lNKyemMNJEpHPM=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MdQx4eDJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 805B76116B;
	Sat, 28 Nov 2026 23:02:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84F6C1F00893;
	Sat, 28 Nov 2026 23:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795906978;
	bh=TRAVfOYu3EbEU3rN4GtFMEZg2AgnLOrfcQMMQijGdSw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MdQx4eDJKyDlVE48C8kXvZiC4FzVGVUtXZxc/GOhKKjTpos84SSzYhPequXZ0PFNT
	 qigIGILI8d6vdc30WeanECW1lFMmzaKrp3Z79u4w+x+WokMra5V88gWa1tQVtpbdjo
	 jAA0UvOjTJMPw7yxRcDClLMRF/QPk3GlqIdPk4lmaKExK+leWGPiqlFFxJxwZ/I1Lr
	 pZHu70nsG82Gvaxmg7qJzL1+WXZMKc/+u/r1DUPfrhpEn2Yr5aDtnllf0RKgtBk3uP
	 UdI5DR3VbJCRCNQheB4U2nwc8ZbID74ALWNc1pi6/o43zWODx7kCCvR3JoDDjRzQOF
	 lSXvuDILdAWww==
Message-ID: <sashiko-outbox-239132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/11] sched/numa: bound cpuset trace masks by
 nr_node_ids
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yury Norov" <ynorov@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org, "Rasmus
 Villemoes" <linux@rasmusvillemoes.dk>, "David Hildenbrand" <david@kernel.org>, "Gregory
 Price" <gourry@gourry.net>, "Zi Yan" <ziy@nvidia.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Rakie
 Kim" <rakie.kim@sk.com>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Kairui Song" <kasong@tencent.com>, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, "Rafael J. Wysocki" <rafael@kernel.org>, "Len
 Brown" <lenb@kernel.org>, "Jens Axboe" <axboe@kernel.dk>, "Peter Zijlstra" <peterz@infradead.org>, "Mel
 Gorman" <mgorman@suse.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org
Cc: "Liam R. Howlett" <liam@infradead.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Mike Rapoport" <rppt@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Suren
 Baghdasaryan" <surenb@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Wei
 Xu" <weixugc@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Yury Norov" <yury.norov@gmail.com>
In-Reply-To: <20261127230128.111933-11-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-11-ynorov@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 23:02:56 +0000
X-Rspam-User:
X-Stat-Signature: ckjdzt7d8ckqg1hrtkh9ddbq8pn379y1
X-Rspamd-Queue-Id: 071091C0010
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795906978-279824
X-HE-Meta: U2FsdGVkX1/pZTGedXNewlpbbTYApf86Ojde28wUcBH19uXbPS34MH9Q3lAPfCxcOYIbo8CVlSs3kfGZ2Zc9hFsw4206cfIwzrjaFfwJo8LGyIl1FE4NP9xhI9fgkD5rL+HCA0N7oqqyrvsP/VRhnAeAgNiQwexwxWfR/5s4pEEH8uFzWAZysreVsmgTPSJ3+IpLpeR8UlMqhA/sIb5GfTray435PFn/svSp+NZWquWwpEV7mSFC2lE/ijE+S1FWrWZGg1WK/t1YkG6YrD/4Bc8pP/zBwk1PODCh1YeS8W0lyfAE/wiVPtJf2SbX5JYIiOVhmBjU4L58AgrBoaSIy8Jd56X6X19gFWHAOB2+X6BOKCpuSDrjQeaWZ4He6PvG0WxHi14LnoYj+bAqFtbYbxverYNZhhqZmFqZvbRQp4v14mJF3mElghHc2bIla2RSLeAOTteAwphg+0IaCMuIHoWDupKEPdquKMa93XJiBEulAma5aDHD5qM+OBtS77dZtihmlh2JfsKdpVRelVJ8CTqlPXStgm8sMzx/aCQbvb5hyGdk6U7DV3ZsLUKtorgLe9Xu7SjETABO2Vjx0vnoEPwT3W5oUJ2UeVNAqxoFB0tMYQdv3is+2rYzEc1pisy7WbV7h640zy0OFhsWR/431lt+V9j46BlUejTZVi0u+iJgDsJ5wNKKAFOD4nhD4A0w/0Mx7hB9xi/cFJAszODRRoL5Bd4EIuKxOE9z5YH6YDiSqAPD6kfPwa0y6hoSAqATERu5/QrWXzkzN7LeO5Ebjc5j57E5sGKcziMBFolmauuzrML0zUOXrHpZ4afhLkh9Oblr9T9TshonPDI3gAzznHLjkp1gE6PhxPDQJnE8mQtkIyafJoeIRN81CQ3UvyiXMIfJvi0eyy9OZ0/Lc4P5M/vS6A6VuiOPTz8BhMgsIop9sqAn5iaqQlPrOZV+S1/EJl18pJGDnv0399qY6Sn
 zTNYQkwi
 y6W/mIJ67XBbGd8XsM0mmO8hul++YGJF61LZOcgdZmkGilkXdoGa9nDYb3uKcWYdTLYvE6Ent6APlKJT2+VJ0IGzI31q8kSNnUOkyFnWGzbG18DXsaMRuz4rFY2XvWp7oM/n9T2HSKCuhhS0LLt4lcFjamvagaD+bRoMQZrELMQpEFKUWObSh2ZIbiA14IENguDnN18sgAEZJWLrhY/woxwEXEft1H+l0Zr4a2nK5Inv1Jke/OpWbETPcIPg+ZYfttlLwkrfI9Hm34zWmyWEkyaidAEGT2fFactspGrumxdG7AnvA3/tdoLcpE1d4L2WhZMP69qD1BGkUSZDLv+3tzWoGTEuFXVATrzEq7hAVFiFRbaw4fn55MGHMWzbYEHO7tbkLaZLMWTEn5sNrIWORdSJo8z8/zFHTSuG+qfydhnJqJK+0B4iggltkeRBPurerPSY6Gs8wkrFxXFmgd83FUPDSNvz8cySDWyLNaIo929QXdIJnS9lsPWbDCoaJdI2zwu5c9/27+x31+rz2Zbn7t1/YKxs+bFgqLiakSNesKnZL+akrphcvw2kfN6uSqtzzp/xTAZrvuSZ9Pud7YmQbaBV5J1fxI13UH4JVHgCu/ZjMVqFliNsuGXBWLL2V7LYVgQavaxn2UZ2iG+RGeaF/ZcaI+Atc8XqoLZiFjdPnPidpIOwwYkF4a+MFqz9wpN/IHTXhQ/uzl4OrsV6w/Z19gyubZAlTbyb0eFTa4Tmtr7T/5KPrP6R5WyymfcXR3p/X5VOkgjsa74iq2Iwcgvmygj/sxWOk52Dq8EBQrNHImMGf3D46HGjksZ8P5ueipIs0DyQto0vwd7i9xIIfSY9Amll1bbXcKk8Gqh+yfjKadY0eGwfJjB0gM0e9DpRtCxi9D3kRr5O438ZL5K9gS57qBzQRgjfPCG1JKm1I8/Zdp9dxjIu3RMXpLhZDRg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/numa: unresolvable nr_node_ids in
  sched_skip_cpuset_numa TP_printk()
--

commit 9899bfb4a5bbc8bb11767c04c29e4c3bd6fcb50c
Author: Yury Norov <ynorov@nvidia.com>

sched/numa: bound cpuset trace masks by nr_node_ids

This commit updates the sched_skip_cpuset_numa trace event to copy
mem_allowed using nodes_copy_and_extend() and pass nr_node_ids instead of
MAX_NUMNODES to TP_printk().

> diff --git a/include/trace/events/sched.h b/include/trace/events/sched.h
> index 535860581f159..38a2a10cba429 100644
> --- a/include/trace/events/sched.h
> +++ b/include/trace/events/sched.h
> @@ -793,8 +793,9 @@ TRACE_EVENT(sched_skip_cpuset_numa,
>  		__entry->ngid		 =3D task_numa_group_id(tsk);
>  		BUILD_BUG_ON(sizeof(nodemask_t) !=3D \
>  			     BITS_TO_LONGS(MAX_NUMNODES) * sizeof(long));
> -		memcpy(__entry->mem_allowed, mem_allowed_ptr->bits,
> -		       sizeof(__entry->mem_allowed));
> +		/* Clear unused bits in the fixed-size trace field. */
> +		nodes_copy_and_extend(*(nodemask_t *)__entry->mem_allowed,
> +				      *mem_allowed_ptr);
>  	),
> =20
>  	TP_printk("comm=3D%s pid=3D%d tgid=3D%d ngid=3D%d mem_nodes_allowed=3D%=
*pbl",
> @@ -802,7 +803,7 @@ TRACE_EVENT(sched_skip_cpuset_numa,
>  		  __entry->pid,
>  		  __entry->tgid,
>  		  __entry->ngid,
> -		  MAX_NUMNODES, __entry->mem_allowed)
> +		  nr_node_ids, __entry->mem_allowed)

[Severity: Medium]
Does passing nr_node_ids to TP_printk() break userspace trace parsers readi=
ng
the sched_skip_cpuset_numa format file?

When MAX_NUMNODES > 1, nr_node_ids is a runtime C variable rather than a
preprocessor constant.  Stage 7 stringifies TP_printk() arguments directly =
into
the tracefs format file, emitting the literal identifier nr_node_ids into
print fmt where tools like libtraceevent, perf, and trace-cmd cannot resolve
it when decoding raw trace records.

Since nodes_copy_and_extend() already zeroes all bits from nr_node_ids up to
MAX_NUMNODES in __entry->mem_allowed, keeping MAX_NUMNODES in TP_printk() w=
ill
still format only the active runtime bit range via %*pbl while keeping the
tracefs format file valid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261127230128.1119=
33-1-ynorov@nvidia.com?part=3D10

