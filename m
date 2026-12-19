Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC87D606A337
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFq62qpP
Received: by kanga.kvack.org (Postfix)
	id B51D06B05E8; Sat, 19 Dec 2026 08:10:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFFCF6B05EB; Sat, 19 Dec 2026 08:10:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CED06B05E8; Sat, 19 Dec 2026 08:10:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7E3256B05E8
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:10:23 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EAF8E160C52
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:10:22 +0000 (UTC)
X-FDA: 85560766284.21.E36B256
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 4F07F1A0012
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:10:21 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OFq62qpP;
	spf=pass (imf19.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685821;
	b=DyVd0cUKlJAaJKTHoqGTcD2M+q7DYCC4AOR5ex4HiiHInFg+ZE+Qv5q7NHQfi2rVbHm6BE
	pLS1jhf/vIkHLcAKjs54cP3ARXn+kVEf8DuCqt7rpRJJKLDjNJXBoHxVa1rdTnvavKmhrm
	HqVtQfv4MNubYg9PdJ0PaPUTundJovY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685821;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xCjG0K86Furv165vFcynfQMHg/FCZuo5S3DlPEBK59I=;
	b=BjUOX2Ih7J7FlxsksR2dBNtnCFtKTI9ak/LEk6eLZ7yncAQt87AiKibJqkIMYFvCkPEJHt
	0yUDowifnvFQQmL86sMCpSuLfWO/G/90f5X2/dle18E4EOPQDrsAv6+Husnk4YR2kniFJN
	r60NZibmsBAc1+V9/kZeAUymffGhTgU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OFq62qpP;
	spf=pass (imf19.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DC6A460F3E;
	Sat, 19 Dec 2026 13:10:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 312C51F000DB;
	Sat, 19 Dec 2026 13:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685820;
	bh=xCjG0K86Furv165vFcynfQMHg/FCZuo5S3DlPEBK59I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OFq62qpPrmuIv8ntmHLIMPrMMtlcnXYDN2ItcTs9b4NllvYeVd4RO8YsA8SUqqj2O
	 1tnP+GtWtLKV178Ok/pbRW+GSaa8AH91m8wy6EEFU6RMk8BtSsL6DA85RZr1DUN1yM
	 MfeczDDK6mQt0av2H4qmtD60oGV3iuczZzvhh3HNQmjHfBQChNdZfhguLeX9JDCm0h
	 npuUZLFyWTPn5gUGjCzZdpvqyCdYoSfsMTSFGf+3UlNyIL5Pv8egZ6yiQZwzBIjivt
	 OZuFpMRR0DhWlsqKG4nUNKoz3jSm1F3/IHx4McJS7xGUbsBzckLSGMTmE9DbhV5GCB
	 ACiT3kGn5Hlbw==
Date: Sat, 19 Dec 2026 13:10:18 +0000
From: Harry Yoo <harry@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Tejun Heo <tj@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Hui Zhu <hui.zhu@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
Message-ID: <ayaCGwbvS8NX-jjz@kernel.org>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4F07F1A0012
X-Rspam-User:
X-Stat-Signature: mkyqrup7ueyak7isa5cg1dqemf4myy5y
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797685821-607442
X-HE-Meta: U2FsdGVkX1+jC9xDGyO+pem/XeARW3xmTImGw763RCtH3BS3vFcoZmFLA27BJHGi2H1Zkqd4R7bwUm0asj+PPGMvalmq+3bUEYukzUlkrcnY3T9E68y5k4sqOv0EZIYsNzzLp8qNSvTry/iIWR3E03mcCGK5qwg3xWkCwopoNGBpyiHmkIc5Z+D8yuPMoBWPKBrvjYcV8fsoM6b6IQjg5gouT7J3QFGo3iHVtW3aKyGXB/r3TbayQQzJdjxlA9GU6xSqaAcpBkXfL6ifa1uO1udviV6q35IVtc/AaenK5WRCXYGvAzWasohR4cNA7r9PjWHmomCQlAorFJSMUgkZuZnUSw8yudw+WHGzECJbv94OCyFyZDwsltBI0yzvpjL+lW5lvBvjW1wg4vmwz7uA38yhuvRaNLLOsek8su7EPl0d1Kcg/jZu7QnbDEJuhp0Hl4FkPUF9/uyYskMLHcPf/qFER3RT4nkmYbod5O6oYSEXguVvEWBSHgDu7jsuZAmA37y8hVTRcsF3LUXpCjO+CvP12MsaPTQp36Zggoy8iYihN/j+nV3XNURa89B/FlavbxXuVC8WfMZL5xw3sMBEsQ32/5ga4Czmgogr2GmDO78biwEDyxCvh6/C/ibePvGQHXDDCLplSxJ5VVuBv1aDGGKCo3mTRlV/VHLU4JFWBSoXbywXc6wV397f/WRoQek3fwjVVey0uPxlOOWzMRhkv2iBEsKbxeGEG1lSfUGstMh6XjX6yuNxHqFa55+/3LlrsozpU9KAj57PUK/ot3cZvJhorRJnbie5x4Zq17z3Yt7eUmIb/3QE3B3HH1ksrm+rygTZNO3OOEjPFan7HBx8VkR+yfbVS4TfpltoU9np0KXaUJy9grRK55x/boPqc3AhjrShA8TRpoG6KXMfxLgOIu8QjXxE2LXhIftz5Tua8kGGAC1NfHT0YTFFiQjwIJdXWWd1kvgTaDmgvGIruXF
 gNe0jo2x
 R/CM449xgni8qs33z1JMqL+q0YBAt+44g7e1BqsHULfdK1Jr11mVLI3oORPvHzS3erOWnsV4p+VxnZiI+eMZiESocyUFfioxwhcCqZem3bgUj+JWhgzzUjK9T5h9WDUhdIgMDEWJJw2GhSIB/QGesY333PVI/oydSMJZleBH+J9vo0vOc/ks/+nWiEWybQLg9kbkNi3vBBFpgnzu0h9QXaeW6KLW6U7g4oaLpUFFtdomyWo+uWztc621wt1kGARlR2YchNT61SMmROXAiwgXYuHIOLfJb4QxL6Yb5nCscUEDsRg8QyguRU/B3v3YqNDMNttdSEqWwIIHdXZLCJQF297TB6c19wxkOtAsB+9IcWDuFFCtPR/hW0zvjljLw/ZNIh4+qF4/mgm6D9w92ftQEm1gZiydzPQmE8+k32Fb2YWhMIvmOx6kBE2AG7O9q4Z4cdzps10GuXTZ/EF2YsKJv7Nh5i1XPJMexHxFjwtQCWnDfWgUcnbiZN/LDGAAhTFZFqjAk4frhRiZzzm9tlBHO5aVfHfRA34LxZvrWyozYkPznDuU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 08:26:52PM +0000, Chris Down wrote:
> While working on another patch series I found that freeing memory
> charged to a memcg while it goes offline can
> 
>     BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0
> 
>     write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
>      css_killed_work_fn+0x76/0x320
>      process_one_work+0x59c/0xc50
> 
>     read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
>      mod_memcg_state.part.0+0x66/0x460
>      uncharge_batch+0x17d/0x2d0
>      __mem_cgroup_uncharge+0x64/0x90
>      __folio_put+0x12f/0x220
>      anon_pipe_put_page+0x15e/0x170
>      anon_pipe_read+0x2b6/0x6c0
> 
>     value changed: 0x00000012 -> 0x00000014
> 
> get_non_dying_memcg_start() and __lruvec_get_live() check it under
> rcu_read_lock(), and CSS_DYING is set at least a grace period before the
> memcg is reparented, so that doesn't matter.
> 
> Other callers only use it to stop retrying a limit write, reclaim, etc
> once the cgroup is being removed so it doesn't matter.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

