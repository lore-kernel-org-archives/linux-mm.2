Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 344A3606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=do/AJalg
Received: by kanga.kvack.org (Postfix)
	id 458F46B05BE; Tue,  8 Dec 2026 01:07:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 408586B05BF; Tue,  8 Dec 2026 01:07:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3460A6B05C0; Tue,  8 Dec 2026 01:07:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C92AC6B05BE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:07:25 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E54FC1A0707
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:07:24 +0000 (UTC)
X-FDA: 85519783608.26.82952EB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2298C100005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:07:22 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="do/AJalg";
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796710043;
	b=EB5al84WgcLatrnJi7+T9fIrlqRDqNMDp6fNyIjCss425G8Uq+d7sELx6xN0+Y+qak+07k
	zyUdBvLyvR/mZIMPLT91K7FP80EmMReu46s94p76vSqOWNJUNtOGDPbPhEWD2RmnJyM2SE
	s4/29gxLqHBMhfCq2yhYRK4wApym02U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796710043;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ssPubzJbGqQOnECvfHJGyonehJSH/JmMJqpGiyoDrBY=;
	b=uXS9VF6oQpQBGK/yrp/TSFmZHzbbl5VqDmY47AzLNPS19IbgRBdS35KiW3+St3RFdwAOKl
	KDXv3i7poX4OHX6rUrOmbMkk7dpbBIaRz8R2e47BDCdO96t1x1uoc4s5Fcx5Y4m1MEf6Mj
	4yjHSEpY1Lh/C8WcPC28rLB2QrmK9fo=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="do/AJalg";
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9B09A60A82;
	Tue,  8 Dec 2026 06:07:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E5C41F0092B;
	Tue,  8 Dec 2026 06:07:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796710042;
	bh=ssPubzJbGqQOnECvfHJGyonehJSH/JmMJqpGiyoDrBY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=do/AJalgNa0kx7oZ0SvOJpjLUgil4do+BKX2HBB1D7arOYIZwb7HGLDQvEBE4EflU
	 QY19OhjntX5q/KIwPfC35TiLuLjfg12UZfZz1k4T6Sod3rlORqF8k/6vlDZxSwSk2k
	 gpZJgqIFMQaas9OZmmKc6mTkYLdFHBgwx3fc13fU=
Date: Mon, 7 Dec 2026 22:07:21 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Barry Song <baohua@kernel.org>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel
 Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei
 Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, Meta
 kernel team <kernel-team@meta.com>, Linux-MM <linux-mm@kvack.org>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>, stable@vger.kernel.org, Chris Down
 <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-Id: <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>
In-Reply-To: <CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
	<CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2298C100005
X-Rspam-User:
X-Stat-Signature: j8ctuwz3u4rb9xz6ydo1sb8aubnutmi3
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796710042-408821
X-HE-Meta: U2FsdGVkX1+WU+TuJDLhiTgUVDvaKl8GF/8TK9wGTKDgX8MiRYDKTPl+b8twv796mhG9dhZQiwrwHaLK/pjX3oQ3lMjnGKjdkjrjuhf0+lNrVji9g/ESlBp10mkgGEdj3ZZtPPXPhW3XKKeSdPoQ3pyRSsIFQP+IAMjpAWjbgzUkfQ4T2/5xx/IOAlIwOZwgeFMYSTtvdRM5GezSCHNVsQKCfnFpcfXDczh0rJY6uiM3TwVRuBAvQE/V4t20S8kqsnQvFyFcLJ/JYNhLjMGXiO5bNIFAIISXY8rzVyPQut80Khw5Ht3SrzHAZtrd7s6rvsYBbFfCST93bmDL5mD/buz9z8S/ZerksNU3qBpWDmaLjMkrHjHqtR4d0o8GTHQ7h/Z/3SjD8haMFA2SuWQfA3NOUmn1HAi6Anv8k6ts2TqVboKKHpN2MuQCP1HGb2vs4IpDSO4aYOspriUhO+toCzwZNFjkocVdMS9Ti6ac1h2sdc2NfHTPoWnh8AAAiyGLV5dz0dwfL9kv9zGDChTXC8TRQiG/BFWhUAxISFo4KrLePSid2Nw8pVlnFmp9ShLPzg1InhmFF8T2u3z+yJmAdyQdFxdHQZCIA8OF354g4eEVSehY4R2Q7xEyk6+0Qrv900bxHFwtUiQIcCeNxCL7AsDOnGA1aJmkZjx2eLox3cNeHS8+x2s7iHjudYUwMy7f8JeBdh84S9432jU2gXzkiy26rpJrJtHpGL5LBbhBWR+XBVi3AaH7fPhKmClxTzJsXBwY0daxzf3iTqMYJuuu81jkFlr2sn2TUpftb1QySnpiZ2itW8i02R0QKWoH2Dil9G0VlwmrN51ReMADo8dXat6clvJYf5JCJoWekXtrt95FF09TuH4LF+Zl0HZ/0k6/QEA3eYe2kJQ10Ky4Atqdmb40dDPN9pYi1oHxSbvMVEwt65+2uymPXBD2oJnXXHVxncR0donskgGmo+vsCsY
 RJaVY7GB
 7gak2DT/7juZdTLPxLi7Vl+RcM4T6mtSp/XbT/rrd4KirOO6rZY1HR7X1sotjgBgnL2pg0ve7QGER+VGDpkx/MnG1pyGTK7kA6R4UIF2qNIfPzdHRUYoNeKt9fMzL2SpYyBWCJb/kYwNGkazVZT3OONOtlHsRUNuW6w2qYwI0KnROynmH8BaRJ8rInJAbhzXIaaXcjTIzG6jfNOBQ1EOYrlVPhvLT7kDOaA3X45qmLr0AuSs2j9GHP+X6zVfIXLFRguSw/MAUSaM22JMwiwZqJXOAXt90ROML89nwO2jJgBJaGFPiHdqQrl+vRkxwcCylwMhcBPOngs4zlW1VCIRYRbLLlmxt4Owxs786qwLOFM1Kn4ej31MA0RIpmU/EkSL147iyprqbgkAJAa8OGrEgsJRxcRaK1euTOxtCUFQqGdp/okCL7n2NltL/6ANgGOP9xZiCFOgNKLUURRu4b6TdzDEBTgbGWtCK8g8hTQ0C6tNJTuj77oLaIFY3sznRDL2xET49X05zhykQwDEg+JtHHIjE2yWZDeKW0yJdexfQfd7k4t5hii7WxHbHY7S8QjHH2Tkx9/F9K+Bagkc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 16:22:28 +1300 Barry Song <baohua@kernel.org> wrote:

> > ---
> >
> >
> 
> Hi Harry,
> Out of curiosity, in what scenarios do we actually need to switch between
> MGLRU and CLRU dynamically at runtime?
> This has turned into quite a monster, with tons of corner cases.

Very good question.  Claude:

: You asked this in March [1] and so did Michal [2], in the thread for
: a6a8c087dce0 ("mm/mglru: fix cgroup OOM during MGLRU state switching").
: What I can find:
: 
: - Server fleets which can't reboot to change it.  Yafang said they are
:   enabling MGLRU on Kubernetes production servers that way, and want to
:   turn it off again where a workload gets worse [3][4].  Kairui said
:   they keep a fix for the switch downstream, as a fallback in case
:   MGLRU doesn't work well.
: 
: - Android.  init.rc writes /sys/kernel/mm/lru_gen/enabled whenever the
:   persist.device_config.mglru_native.lru_gen_config property changes
:   [5].  That is an experiment flag, so it happens on a running device.
: 
: - Distros which build MGLRU but leave it off.  openSUSE has
:   CONFIG_LRU_GEN=y and CONFIG_LRU_GEN_ENABLED unset, so its users opt
:   in through sysfs.  There is no boot parameter, so even "turn it on at
:   boot" is a write to that file after the LRUs have pages on them.
: 
: - What it was added for: a kill switch for when MGLRU misbehaves,
:   354ed5974429 ("mm: multi-gen LRU: kill switch").
: 
: So I don't think we can take it away.  A boot parameter would get the
: distro users off the live switch, but not the first two.
: 
: What we didn't settle in March is how good the switch has to be.
: "Works if the machine is quiet" is a lot less code than "hitless under
: memory pressure", and we have been moving toward the second one bug at
: a time.
: 
: [1] https://lore.kernel.org/CAGsJ_4xA3tApXCs2S-sZh2qA9RK_1masQ7nb1NYyCHXwnP9FAQ@mail.gmail.com
: [2] https://lore.kernel.org/aaW6UwI1JuXIgz59@tiehlicka
: [3] https://lore.kernel.org/CALOAHbBRBot0EXmzPNb2zpgC2GV5NfnzAZuosTb-iygjaw3U=w@mail.gmail.com
: [4] https://lore.kernel.org/CALOAHbC0XbvG4OCy94j+ZUyTZt65QB0Y=p1UwKvGcsgcWKy7mg@mail.gmail.com
: [5] https://android.googlesource.com/platform/system/core/+/refs/heads/main/rootdir/init.rc

But this patch isn't only about the switch - it's also about a zone
losing all its memory before the child is reparented.

That being said, the patch is quite a pain for my merging and
scheduling plans and it seems to be churning around a bit so I'd like
to pull it out of 7.4-rcX hotfixes and into the upcoming 7.5-rc1 merge
window.

