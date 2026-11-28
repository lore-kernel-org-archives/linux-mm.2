Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 972F1606A683
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=i3Lrp9CK
Received: by kanga.kvack.org (Postfix)
	id B218C6B05B2; Sat, 28 Nov 2026 18:40:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF9AB6B05B3; Sat, 28 Nov 2026 18:40:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A0EE76B05B4; Sat, 28 Nov 2026 18:40:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 803186B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:40:44 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 153DA140756
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:40:44 +0000 (UTC)
X-FDA: 85486150008.25.E34AEE7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 2E0CBA000A
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:40:42 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=i3Lrp9CK;
	dmarc=none;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795909242;
	b=covofpDlbL/cDW16m03BhnSzs73+3Zc/eYWIUROoa2T1jX47SYmU3ZkicghsxzxUxjORHs
	ibnAzsmgSwgCJ7lqYyyjd3BEntcCYJsOHNgnAVjBzG6xoV7pkJ2TJ51t32FxiiVNIgeMwC
	U6RfeYw+oeGHyGmbi1kOIaZOJku4HyM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795909242;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8PmnhVIuIKY8G0g86sviJVK9YUTagNxD01L8f+dCJ2U=;
	b=UL0A4M0W92wiO/YeUl5darFZ3Yo99UkrMc9QTk10JqFlZOsQPu+Pkb6ztbUOVHcyueNKrf
	pg04Sg7w7vEKr3zwXftEWCf9oQISm6gtLh6L4SZITn+ZhuPIRkedb00GJctpbkRCEo6F5G
	DmCNVvOA15qOuErzlOqAwCSLnjZWZkc=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=i3Lrp9CK;
	dmarc=none;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F10FF447D6;
	Sat, 28 Nov 2026 23:40:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B2D91F00893;
	Sat, 28 Nov 2026 23:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795909240;
	bh=8PmnhVIuIKY8G0g86sviJVK9YUTagNxD01L8f+dCJ2U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=i3Lrp9CKALiBSz+qf46ep3ACeZGa+4Mrol5JQKStAvsRUZANY1VmDU+vRu2tl5UpU
	 1gQUoV0lu2bIzUWx1RprAnRfFdnXvUzJNpLHp/GpvpglY7EYp664QtE973Q04vxSV/
	 5YuJGyTnMRw6CnezmD7poHjsgsh60WcwemfsIDwg=
Date: Sat, 28 Nov 2026 15:40:39 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, Rasmus Villemoes
 <linux@rasmusvillemoes.dk>, David Hildenbrand <david@kernel.org>, Gregory
 Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Joshua Hahn
 <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, Ying Huang
 <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, Oscar
 Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, Kairui
 Song <kasong@tencent.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Jens
 Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, Mel Gorman
 <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 "Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen
 <axelrasmussen@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, Linus
 Torvalds <torvalds@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, Qi Zheng
 <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Suren
 Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, Wei
 Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, Yury Norov
 <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-Id: <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
In-Reply-To: <20261127230128.111933-1-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 2E0CBA000A
X-Stat-Signature: hhc3xkd6sxz9nddg1dkk7j38nzpebfw3
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795909242-426132
X-HE-Meta: U2FsdGVkX18Stg1jSp5TJbQ3REyP67B13XMHC/dbDVO02cwcUthVJ5mAUo11QoBdUYlHmgpb62LkPzNiBUTFUvGpH2X1dQqslXYK12YJIrfffB3Cct8Rxh8sCgssAOxySEi1vkWximlzC8dVdtPqDB6bCVWaQ2nyOax7crppLmdHOELPYax+USW5JaVsqzh2nixqRigLSrOu1SjofXhmmAocqdWJFsnN2pYv/PnRPEaOjYUKAXntKSA28oOwFKFkhB02AczivI0JdJBJm2v8rqSjygLKHLyMpumuoECIoG0osQB865uoi/ngds08eJsFc74FJk2k/MFwxGAMBMRkGi4BJRp9i8woPyvuDxU/mHT1XzHpR/uwWAy7bdJugF+/u/5VdXtSLZhMzI6aHFmE6KgzcyiNWQgSEJeoVJOApUm0Fi9SN/+rOfwoVYyw7C4R6idYkkDGmzbTmA5Tpvs5saUyIniBVI8PsVDLEeS+oxIg+HzulmsolPqcBCY0V7faFYB2pz8pkQ/wFrzbdpcYShvnvbXgJ1KSl984vtXZ2BjqKdd/40DmfYb+y2hws6onQfKTKWS4aqctveu3+N3l3CeD8/TdKHrurLX6n9jk9ZRIDPVB5wdz88mi8WPuUYN+zjInV9bW/irZpefRbFsPdT2afBkJbxhnhmGfoML/i/abKYsLOq6L8kEb5H3SWEelxk2ms+XnSqhnkYq8rQYLyv1ECZLEuO9CAl/EpbtT0T8RmLVT5oVKhTCF4yUrxFGH1UFX2JT3K6a5HlZrqi9vv1SX3Om9maeWpwxS7x7a1YdAY4CXRZ8dQVkC2P5ZBEardDjPMwRvi+ojMcZlbrzfRQvni1MOulB8xrdtrEOIsP5zxb9Dx7fP+MhBJ+JhClMjWosuW99mpOfcmGNMakWpN4Cf0IfG9GCie1UqJ02fW9AD2aHo1ywnyHc+OkAM3+vX1dRNqV9+9JLESbdKZko
 H6MKogKw
 FdHk/U1n77CkucEhcklLJlbM+2dcO5rum37jPH6Wbo+Td9ugRp1TRYahHiXM1hnG3L9bZufhkm5ntMd2q+w1uBVYCkZ/tvG1yxqV68vkSMn4ay57geRvwgMgg3yJbixx4HcfmXXUWGZ2mCaPxmk1SnWEBSyCIGbUi+427bdhVXAqfkF8+fNYxu6omj7/CSXZhErjvsRxetWfBsODQ5LWIyJ8c22ct0aFXA/RWLCDegPeDd6P/tymSgygd7lL1Z0L/WIXE/ABgxEgoym2m7FpwpfRnL/v2f2784l/lIYfcYaNvzHCRqezjOxkDZje29HDJEJSCaSSIxkInnkSNYO30mviir0o4+XDwP8GRw7SaebfGxmqvSxOVk47eS0Dg2fPdTQDsmZKDVI4DVR/2gr3v036SBxY1MZZp6teLUeKwCymibIZC/+ItsANboKZK+qNPizMMYfTHFfSLcG3nrdlPr/++i7lw79iR+4OGkAyFoKbcCG00SaSJdzHessZHOJ133xXRCtyGfTNLwdfFet9tcGODgeyaWaTrRiWtkPQ2Jn4rqIi40bM+voWI1p37Rhb4KhljOdfVIeOprSTQbc46qCbxSEuFupcexdhXg9QUmhrXlg4stZbWViH0zZnaAYKHe4OERCfYxHX7ASw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 18:01:17 -0500 Yury Norov <ynorov@nvidia.com> wrote:

> Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> nr_node_ids describes the runtime node ID usage.
> 
> Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> actual number of nodes is typically smaller. All nodemask functions
> currently refer to the MAX_NUMNODES, which adds a substantial overhead
> on every traversing operation.
> 

Thanks Yury, this is a worthy effort!


First thought: mainline Linux defaults x86_64 MAX_NUMNODES to 64.  But
99.9% of our users say "well that's crap, let's use X instead".

The below is unreliable and very approximate, but my LLM's scouring
turned up the following guesstimates:

Who                    MAX_NUMNODES
RHEL                   1024
SUSE                   1024
Oracle                 1024
Ubuntu                 1024
Debian                 1024
Fedora                 1024
AWS                    ~1024
Google                 ~64
Microsoft              ~1024
Meta                   ~64-1024
Tencent                ~1024

I suggest that we change mainline's default so what-we're-testing
better represents what-they're-using.  This somewhat offtopic, but
wdyt?  Would such a change affect this patchset?

> This series switches the kernel to runtime length of nodemasks, which
> also saves up to 8K of .text for minimal config, and accelerates basic
> nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.

I'm saddened by how many instances of MAX_NUMNODES remain in the tree! 
I'd love to see that become zero.  But that would involve using
alloca() or its equivalents.  I think alloc() is neat but I've always
lost that fight (LT), never really understood why.

Series looks nice, applies cleanly for me.  Sashiko said a thing
(https://sashiko.dev/#/patchset/20261127230128.111933-1-ynorov@nvidia.com).
I'll continue to monitor, see what reviewers have to say (please).


