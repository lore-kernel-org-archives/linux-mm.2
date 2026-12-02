Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF84D606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8R/6a9U
Received: by kanga.kvack.org (Postfix)
	id B14BC6B05E1; Wed,  2 Dec 2026 15:50:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEE716B05F6; Wed,  2 Dec 2026 15:50:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2AAD6B05FA; Wed,  2 Dec 2026 15:50:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DDCCF6B05F6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:50:42 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B5E5AA6901
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:50:41 +0000 (UTC)
X-FDA: 85500236682.16.0E2F703
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 23587C000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:50:39 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="e8R/6a9U";
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796244640;
	b=YKZcRpDxrvDfqsap/71ExYgRwzA3tS4goHFcApSClqjMQ9UaljJjJsz/M2xTXueGTYSGBs
	JgUoJJ6CJ+qXpsLc44LeVdlKmgUdZ7fybV100T5pGURrbx0UjlHCXt4sRFrGng/c6riGzU
	0Jz0s+ccsD6J1IT+2XPRKg7kQHni3sE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796244640;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q4GbuTRWSbnEit2I4uIGBIQT8dwM9yHoH5nuf2l0qXE=;
	b=BynB4gnvo+/Q5j0IBzMEzurZZsaGVtVw9yXMcU0g451bIXR6Zp0GKmhI1qsFqTdRVKxJWM
	z5rkMAdQbieDqx2OTeGEb4BeSF9GwdJZ86a3/QzcTKPtOBIi7X8bHz4F6GKSmAYk1ngStZ
	NH9JMO/QOu/wPiNbH1QVq0r9aLsH21I=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="e8R/6a9U";
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 99A8560CE1;
	Wed,  2 Dec 2026 20:50:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CE561F00919;
	Wed,  2 Dec 2026 20:50:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796244639;
	bh=q4GbuTRWSbnEit2I4uIGBIQT8dwM9yHoH5nuf2l0qXE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e8R/6a9Uhu/6FJCbkk0CHSzs11yVcqkavLlbmjeGd65OTNGsyACTLslIKyeNfi0OI
	 4FT62MXDPRFR2bhDWy5VM5+Mn6HmDDvKc3Ugn/4jj4smCM+5U6b0B2IXsBeEZMtH+Y
	 hJVOxRzecP0QgJhzm5YSyTrH1OB80CLls8diNsxI/gmUpwikv59k3ZHp3nRfxdj1xc
	 HCMicOt2SFhk0X7VD+8B6SVZnJuZqKtvG8SfH3cyoBTy2C+nBEMF05ym6soBEaCCXP
	 1Rd4u7UYQLF6gi8+gf93A5kB2RronZU4MuvAH54Ld2k3un2OIwz7XEgz/oVQi/xucP
	 +BbF/IhOulrgw==
Date: Wed, 2 Dec 2026 20:50:25 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Kairui Song <kasong@tencent.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <axCEQ6dTrixtVh14@gremlin>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw1i4o4RrVpUg3L4@gremlin>
 <aw1lKtNfLdFQpm9b@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw1lKtNfLdFQpm9b@gremlin>
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: z8u9ytmh6jf148e6nz9qro791765nnh4
X-Rspamd-Queue-Id: 23587C000C
X-HE-Tag: 1796244639-515165
X-HE-Meta: U2FsdGVkX1+E7T+hdOmK9ILQSW349swFVSYVukTligjDs0dLbiFO5NPBTpnytYLZpAYOvHW8WEMCShFuSEHUe0dHzPNc5cckbJzT1wLSQ1KyJhIzAT4ggktLHBizvQ/daKPP/kVCmtQ2KGgIoblhDBxvayPPJp3fzoC+KKfeAmlAG14hp68ssxULfk2cmHq6K252KcX6uPGMTBgYHvMP5uQqWyExvxQG9LTTtnvS+t76ZE98Mm8iFiMUcot3da5lUz4ePO0ChzRrxdmouxDPpueqxkylYDehm8/+CtmYoVU28P/qOAkw2CTNVDH+5ZaZ3ycvnev5rR3sMyq7UKDBbvC3fPUZ9GiGSr0IyYD55qE+9WhBipZZ/48WIvg7LpV1mnjTzhbo/D5RTqEn3acE8A1FdqL+jp0jM91peRXGdBX7KJaF2mTOoi3IOT5KzRFKNWisTigI1AHmLP5a3IzXdrI5/bK07ih4P3WSCBv38M9YqcYrG5UcNHiz0kzxRUZnJiAmpimuLZXFhzCzWcnzIv3VPeR82nkVG3g8+gUDUGu1SxYuZklkzpjumRaGrwmoJdVeYZuCGCEjT6yRjCzJLHKse8yf9h+cxFZrnpVMRbkh4QgSLhvczYZSLsSSRcTL8kOkxQj5Pa2FnGDj7UUbTpwc/UwUbjVA5Ymx+HJOTUNxi4anRo7cy3iL3gm8cdNFT9QqE8c0/L1G774DPzfHh6DAcIeTOp2pIS+CSzUOReRc800yhteh8e1TM1mJN8bv9dq1SYYIbemzRiuIseKQ7yih9iWhawOt5M5alKXER324CPL4rIf+prg14jGfXm3JlnALj81NN4HeMYgWmEN9eZ5dONYOAXot5Y4wKnxTfnB08cJzaQC+pROddbPtL6HYld7XgoL0M6QNJetLGKLsFL5yowQoy2LhUDbR2WNbhAkoTJN3N4x+jS4ChWzN6zYvEdBzOPFlrBFcnV7jvkX
 RCGrgiwF
 8AfktyF+8eqYpORWDaP8RIL2Do4pLCTX/bz45htM23lw+H/HhVYRuDepGbNp4kU7SzbklcLqFBE2VMk9oQqjM7pnOOR+qJ1mx/NosT+hcs3tPgRRZ+gMI7a5oUFEB5cLme6d1hvCR3Sp5hkFsaNUUlzkt6Rt+yZTtUmb7/WaU8Y4QWQjHY4ZeaPWXRjA1F4Fto+UndrOLX2UkUVFmexitm//UQgKxbhtpgFWRnCz9LUfW/wOHF1O1w89xEv8Pcle2x4hzXBoiGa6QYnFkur4zyXeK6FLUXBGKbZ9joTtq35sOdc+vEywfQRdzGm0Dne2kSHhlUdZJpBJmQmZ6l93xrc03B+Vx6CC0MnkfQszKIH9UzuOQx2ubK2r8in1sTGCRp273rijjoA65mCzCOTbb++frUETXhlbeJ2yNvl7C9cUE0yvc4dbaWwuB+OY+TpAypKsQsoA178kAGHZuu/dgZncny4x6K7NZvzWAGaeLr1R1he0s9ukGy1rEo2jVvHXuxmDd0QL1QhyTf9ImBV/ekaUTCSAmEfoCQowepXO8gY0kUUC1Pftkq2LAxciTA9C5/z1M6yF5Ye4NB6RZPZrOXGT4ETKQGHVvNtxOFVJsgSbSjgWujHXnThvWAQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Yuri - you may have missed the below because it was sent as a follow up to
original feedback, thanks.

On Mon, Nov 30, 2026 at 12:20:00PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 11:51:02AM +0000, Lorenzo Stoakes (ARM) wrote:
> > On Fri, Nov 27, 2026 at 06:01:17PM -0500, Yury Norov wrote:
> > > Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> > > nr_node_ids describes the runtime node ID usage.
> > >
> > > Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> > > actual number of nodes is typically smaller. All nodemask functions
> > > currently refer to the MAX_NUMNODES, which adds a substantial overhead
> > > on every traversing operation.
> > >
> > > This series switches the kernel to runtime length of nodemasks, which
> > > also saves up to 8K of .text for minimal config, and accelerates basic
> > > nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.
>
> Also, in general, this cover letter is pretty incomplete.
>
> What is the motivation here? Is it purely cleanup? I mean I don't think
> anybody's hitting perf hot paths because of this? Or did you encounter something
> in a real workload that was impacted somehow?
>
> 8K of .text being saved is also surely neither here nor there also? I think if
> it's a cleanup it should say so because 'saves 8K and speeds up operations
> nobody cares about' isn't hugely motivating.
>
> What are the user-visible changes?
>
> Is MAX_NUMNODES retained and used for something else? How do the configs change?
>
> What testing did you do? I do worry about somebody somewhere making assumptions
> about MAX_NR_NODES that this potentially breaks.
>
> Also can hot-onlining CPUs or weird CXL stuff break anything here? Do the locks
> suffice etc.?
>
> Asking claude to dig in it seems like it doesn't touch anything like that, also
> probably worth saying that in the cover letter too.
>
> >
> > Thanks, given the current AI-generated fix onslaught I'm not quite sure if we're
> > looking to take anything non-fixy further this cycle ([0]).
> >
> > David, what do you reckon?
> >
> > --
> > Cheers, Lorenzo
> >
> > [0]: https://lore.kernel.org/linux-mm/a2f584f6-e382-4876-aa6d-d5a34de6ee59@kernel.org/
>
> --
> Cheers, Lorenzo

--
Cheers, Lorenzo

