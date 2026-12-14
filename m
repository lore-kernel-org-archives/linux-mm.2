Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4714606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PIYnmdUH
Received: by kanga.kvack.org (Postfix)
	id 7370F6B05C3; Mon, 14 Dec 2026 17:58:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E8506B05C5; Mon, 14 Dec 2026 17:58:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6266E6B05C6; Mon, 14 Dec 2026 17:58:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3F1C26B05C3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:58:22 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BBB21A8656
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:58:21 +0000 (UTC)
X-FDA: 85544104002.13.E30E601
Received: from mta0.migadu.com (out-62.mta0.migadu.com [91.218.175.62])
	by imf18.hostedemail.com (Postfix) with ESMTP id AE8851C000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:58:19 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PIYnmdUH;
	spf=pass (imf18.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.62 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797289100;
	b=Tmb9XUq4mC3eXFx+Zj4KcZu7m68QuYxeg8cjSKc0Qi1ik1j4M+iuP2leogvqmdqRBts0vA
	O8+/AXfEDdtxD6TM3ocEXsch3OXRZdNkR2WnUwKv2I4o1N0r0Y16FTYnoTIVmnR7+JuUY8
	fJQW9c+e/pJokqmJw5d4ug1Nz6OuTwM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797289100;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9N2LQDAGHryv86tTbIZa8fuyRHnwZv4BaX6jVv+UxQg=;
	b=vpcycEiSKe85hROpkpnb7IkkSuyMFikC7B1PxOXe69vW0wMInhiJrOil9zTYCc78dV1/dI
	odVF92BkVghtoG6iTLJORKzERMveIwCb7jBe+sLb35kOOHBVsUu72bJpOS0eDFsvXLK8Zh
	Dwj3mo/gRdu+q2Y432C3tGGtOCyM/Mo=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PIYnmdUH;
	spf=pass (imf18.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.62 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=J7NbHbIpbn7k7lpMZUhGvEefWdVlYql6QS7fVHB0y3Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797289098; v=1; x=1797893898;
 b=PIYnmdUHl4sMWbMtzs9c5KRcaWrXSzQ8OgNcuNOxCf7CwccAH8+keryZ7kRWgmcM99TNLj6P
 RvlsLzrM4JL0+UDYVegh8yTOuyh6eS2C9SN3jrv9EVl/XDqhdRTQ6gEVe+Yoeu5whXnvuaxih5D
 jBhihKc96M9QiZlaE/+3grwQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0f75c8c925c9ce32;
	Mon, 14 Dec 2026 22:58:18 +0000
X-Mizu-Trace-ID: 0f75c8c925c9ce32
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 14:58:16 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, "Harry Yoo (Meta)" <harry@kernel.org>, linux-mm@kvack.org, 
	Tejun Heo <tj@kernel.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Hui Zhu <hui.zhu@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
Message-ID: <ayBznxHMi6BUPFsh@linux.dev>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
 <sashiko-outbox-269358@kernel.org>
 <ayBZyjb15ml0JZ2j@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayBZyjb15ml0JZ2j@chrisdown.name>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: AE8851C000E
X-Rspam-User:
X-Stat-Signature: rwi4hwwrhbegf5ahdcdeix5ygzciiqa4
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797289099-741473
X-HE-Meta: U2FsdGVkX1+MukWInUh0xxzlbgrPHq7zAB8CquKdxhqB5KOHLlRAzElP6BRv7ixhNC4Vi5RkQG5iHkxbWKXw/gpYGc4xzJpkomLVkt9aeOiddLuNRQMrzgkVlUwKVp56+CTdALZM756AbwCpmLVhJ2nXdt+ujudZG/1DOtwZqTaGN80TaxuXckuXXSO6ZRbVaX6BwiOx4vkFmPSLQNvBFRtCwBJyqo9GLUaKYelte4FOizrd8SzLGOwBsnOl34Avnw44SS3x+hLzCP0m4qzNKaDT5gQ9MTgXegGAtKVjLATDcOm9c4yvUqn3HOWlM3liMvifYgYBemKE8ORLV5X2akIz0ykkqZZeh8F6iz95Ga+W5b3C7XiBnk7usOG0S7S98jbIXpz8bXFuZ8LDyb4vpSMh6b/PE8M0IMCV/P681gkgzNo6/oGv3eC/nRPVWDT7IJlpPDVsY3PZLrIAmGWFgiHInu70txMPzZfmlrDd2CiEu1xoTE6VJVDGdEiF6RuunKJYOsJYEaJ4vivb8LED6bzXGrjVgDcGPFJChlRccYxjkKKutj8az1jcbeTqpUmgjwsT3isd35w9ZAemJtdSSCH2vwaXenMJYEpDGd41yreOmKX6l0CFNjYj+HofVWJHqIt5uE2DetTBXXgMFRcRPVvEjpzbebMRugi5HA3NosF9PIdLDRU+FvUf0gQC+m9X55outJu7ChRV5HbczKkuLIXRXxt23NMJUJob1hhdJk8HLK5IQGNN70KVmu5pidUQGbp2jAZP8V5VMIEhkyf0Tah0q4wJFjzsEMYTzOKRm2p17XCK8TOtxqITM2n+KSamHgCWPmhZto2HBxaKARdSPDN2H5oReIMaGz8pM2GeK5IShUPC/mnrwX+iXTmiiVSDuAM19RBT1XuabRktNwW7N4dfVw4G5b9zjjTZILYBG62aWP1xklQRdlQHnCXerFbPD4xJ9sNIxZAixg8hodk
 sVj3HNig
 Bgh5UYBwfG2OPlI1y3brqadZ5wrthkztDcgMAReuZUL9wCODzV7ojo9FzDlkfpVW6d6YGQ0At/m2OqJBZb0sHDoKRskEN/VsPIUxOKu5xrU1b/73NeOBytPE3dAj8Z631ENLnlUbibl9dw7Lxcynjph9KThV6hPXHOovZPD+ytWfs3o03XxMT3UjtsB3GZlyMzin2VV9IJsYjSaJGJilD+VD1j82jsukqMKtGzmuOhMHlIExUIEc/Tgw/Ia5TirdnHGOvnvUH0kMqBXREXXT/9XPfvRoP6silDC6oTDzbRyLiM7q4ONL1HLJW7sMLa4BOF0gBNU7JoqxMuTCGsrij/hdhXPyuosIMhYhNvwSMc+MVlVeUm4vNPh62V239Z18D7EQl3QeoQ1F2DuZithELHZP57g/qSnmrHWlkLtBdqt7SrfeMXEnMwFpkIN9eFmnhcXFeU0qlNrJDhCcB+Uv5X1x0y2huEO3JU8yh24D/3z7AQGvhogt4EEYvdgh2Dnijv6UlGcflPH32RQheHaVIDFTcrclLR0OB7b0lHhKbMJ3E5Uc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 09:04:10PM +0000, Chris Down wrote:
> Sashiko's reports are all fine and don't require action, this is still fine
> to merge.
> 
> sashiko-bot@kernel.org writes:
> >Should css->flags be marked with READ_ONCE() and WRITE_ONCE() in cgroup
> >core instead of wrapping memcg_is_dying() in bare data_race()?
> >
> >Bare data_race() only suppresses KCSAN without preventing compiler
> >optimizations, which is intended for diagnostics or heuristics.  Callers
> >like get_non_dying_memcg_start() and __lruvec_get_live() rely on
> >memcg_is_dying() under RCU for stat redirection and live lruvec lookup.
> 
> CSS_DYING is set at least a grace period before the memcg is reparented.
> There's also no repeated load for READ_ONCE() to protect. So this is fine.
> 
> >The underlying race comes from plain read-modify-write updates to
> >css->flags in offline_css() and kill_css_sync() racing with plain reads
> >in css_is_dying().  Wrapping only memcg_is_dying() leaves direct lockless
> >callers like __memcg_list_lru_alloc() and css_update_populated() unfixed.
> 
> Those don't go through memcg_is_dying(), so they're separate from this.
> css_update_populated() is smp_mb()ed. The list_lru one can be marked
> separately in the same way but it doesn't block this series.
> 
> >Using READ_ONCE(css->flags) in css_is_dying() (and sibling predicates)
> >paired with WRITE_ONCE() on css->flags mutations in kernel/cgroup/cgroup.c
> >would properly mark the concurrent accesses for all callers.
> 
> Every css->flags update is done under cgroup_mutex. Also see previous
> discussion of this here [0].
> 
> [0]: https://lore.kernel.org/r/bb111514d227930662791327906e8d6d@kernel.org

One thing I noticed is that if you include your reasoning in the commit message
or the comment then AI / sashiko usually don't complain about it. It definitely
cross checks the reasoning though.

So, here if why READ_ONCE/WRITE_ONCE are not needed is in the commit message or
comment then I think sashiko would not complain (unless it finds holes in the
reasoning).

