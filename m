Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A90EC606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ISnJONR0
Received: by kanga.kvack.org (Postfix)
	id AE7D56B0788; Thu, 10 Dec 2026 06:04:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A97EA6B0789; Thu, 10 Dec 2026 06:04:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AE0E6B078A; Thu, 10 Dec 2026 06:04:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 74F276B0788
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:04:50 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7391AA812A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:04:49 +0000 (UTC)
X-FDA: 85527790698.13.E5DF4CD
Received: from mta0.migadu.com (out-167.mta0.migadu.com [91.218.175.167])
	by imf19.hostedemail.com (Postfix) with ESMTP id B45FA1A001A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:04:45 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ISnJONR0;
	spf=pass (imf19.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.167 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796900687;
	b=4SZ8Kn4UptxOtYKF7rJD0KqbwhssLBZdfFl/v7b9CVyi4zKYx7ICot6pUdko8ErVV1V354
	bisyZBY15pqGaMqovQFDIU4nOwKbmWseMIvdB7hPiEiWb4dJEVdkJumubCp9P0IhkfCuSx
	JhdC/yrPx92Bfoei19F++LCv/8ab6UQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796900687;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iIjLZimYaMNB9Xl8RaQ1syqoqG6w05w7w4N/tRTaKEc=;
	b=EuNIPHeoS/IEu0G+MuTAbNnO6Dr13F4SNqH8lYkgibe5TsTcJrQU14y8Ij650dLT9SmQwY
	5FbGwfMlJGC88FOcdWkas4cqHAvNzm5kNAl/aObGV+/OPLEimbAIvfWZP+Q0rZPe4CzAXt
	GNKg55uzsNg+1s3qCtdyoug2CkfLz98=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ISnJONR0;
	spf=pass (imf19.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.167 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=YRilSSRdCbPAGJCKqDJ3HtZXeJStzDt0JZJAg+o3GN8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796900681; v=1; x=1797505481;
 b=ISnJONR0/8it7qdbp9gymlUrwZVNKnOqW7mHDMjsJpMh+qbxbANfqndafysNMx/npeRf9FJv
 pu7WuM7EH8sd9qOaXchok8Rw0Epj5VfvcQBj8jcw5EBAt8hvUI5bGEdjELYhvmozFGf0yp5CQxd
 CdyEj60HkRhKgvj/Fl4bKhP4=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id aeb526237807f02b;
	Thu, 10 Dec 2026 11:04:40 +0000
X-Mizu-Trace-ID: aeb526237807f02b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 19:04:36 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Nhat Pham <nphamcs@gmail.com>
Cc: Chris Li <chrisl@kernel.org>, Kairui Song <ryncsn@gmail.com>,
	Luka Bai <lukafocus@icloud.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, Barry Song <baohua@kernel.org>,
	YoungJun Park <youngjun.park@lge.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren =?utf-8?B?QmFnaGRhc2FyeWFu77+8?= <surenb@google.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>,
	Wenchao Hao <haowenchao22@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Tejun Heo <tj@kernel.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>,
	Yosry Ahmed <yosry@kernel.org>
Subject: Re: Virtual Swap Sync
Message-ID: <axqHN68Kjq-KuSau@fedora>
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <awfLp4H_pyefSM5v@fedora>
 <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
 <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
 <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
 <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
 <CAKEwX=MK-YxFNhmTB2j=LtKq+DLyPiMpPvAjTD2YBAAnYsaw3w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKEwX=MK-YxFNhmTB2j=LtKq+DLyPiMpPvAjTD2YBAAnYsaw3w@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B45FA1A001A
X-Stat-Signature: t5tq8j9h5cr1k67bj7y18caeeueyt4no
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796900685-216997
X-HE-Meta: U2FsdGVkX1/gvqCvICtBmMEeQiI3Uv16cdrRV2BjtPCkbYWUbaUb59Mid55ZMV7zZkXzlCz9gc77YngZNvXAG0vpeJ6/towtlqtPbwimV0kVj34zpriOvQJrLfLFewYQOUdemc0OnLDLnhpzDFvlZfJKTeKKNAW9EOalPXUljaUFta4oTj8i2pme0YPBTR6Uq84vKw8s1N2YNhuZ+LJBl1P5XTjuPYO65Fz6d4o7zxq7Tik7dVb4wWYVCNq8toeJAZJP7cJ2uFq0hTO9M9CXCF7Q7eZddjv8+N2TO2OKSPrhILsz8BvlnQ32D4il2+P/L0e4ZH9rA09hpS5PiEZ2Tzf2kT200NWt7GO/m7OwSAXlz1SNvoUvbE0KWZQxSZjiNAnoPY2182nKKK0vc91aGVb3/Q0QR3yiEX4c7FaY/KKsUjFlAI5iladGGlFWqzLpht/cTSMZnbgPd/TLntwCywanZXAsR+JNwKZ5ZUQg0/iAFGom4+nT3mnGsapsarBPQr3Jj52PcU37twG2PJaaRylRe6HsiWuqW3+U1iXk0iRghfinPuqPAqBx77gZ9H2HSceHV/+As+SR1tn6pfTOwWpHpZCRdjK2eg68u6azp64+LmyqpU57Mox49XoHlXG6RjZnc01FfRfi0PI3zltUEMuZViW7TvvClj94XU1cX1JhM/0QRCbHXVaY0AMlpvLATfyPQ6bmv4OE+vZP009dwF6SvmDX/50r5ogg330pSdlz1gHkQrnF6lAWl7y6u/UNRXsDzHsTmufYPry4IbeAUM0pgBbMwousufKBQhPcvOcUj86rcw077u5b9lJN3o724XaYGiEKWLzgFVnw7ZP2HjCY5ccbetmrqTbHTYpnAfxZw8tAJxGQWa4xek2ihmbNJFWX1JF1BFYs7xn85/7rY0OxwxiWtBfXlxfm8ySqI/Qp4BNst1VAasjA4uBmgyqEQZoeKGZVPS/tvb1cd8Y
 5FuhZBe3
 TFf+5sDbOmIyQbemXNIg22d5+zU5Bsm/e8BQuT6xc8n/3KtlUk4zwN2HuWtPCFJfUa63/pzM1aJxXRku4n+1UTcsgibjlvNqO3wS1gfbyryS7KnKRNDNR6dmYWcYA1fctl2D/I6/nO0F56iO9QflTeiQu6QDQLTrzha7frb4xvq1XEf9MabNEg8uABtvaPl+S/JqsXSH+d3UpSzP7r+x+8+5RawdSbmYPZBl4MK/sM9vICOezMmVpuGX2TlS6D05TJHOMoLfFvB0NtcTLGln05Kka39fTOvu7K29Msccnz0Lf79jTtSN6IYYseL3E8GNGCgrS0AWQOPd4yO0RcCQDh+zsQ2xWxYauq6f5JXXaEp5FfJdNTJ2s+yI6EcD871xTT1eoJYB55moMc1UiOXO5awarySy6b8g1Db+p661YhqVZkgTRcmnOvDuVfLw8Bf6FU50IjrM9RnYQN5Ooco7QZj5XGDs+hpGiw9vpu8e+6f+ub22Rxg1HVr6dLuSK8Jzmjb8zO48klnMc0Qlf3os3Y3HOt8eP7YRDNflEDtrXf7HZW4jNC1AI4WLkSy8AWUXzvTEkHmI3l5ALSzR3zYUIVGc5/aJvgapIL+l491hI3++zGwyHDNYoRnM2hg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nhat,

On 12/04/26 at 11:58am, Nhat Pham wrote:
> On Wed, Dec 2, 2026 at 5:47 PM Chris Li <chrisl@kernel.org> wrote:
> >
> >
> > First of all, I want to apologize for the spamming created by the
> > repeated event invite. Bad idea. Never again.
> >
> > For tomorrow's discussion agenda:
> >
> > Chris & Kairui: SEE principle:
> > 1) Simple: Keep things as simple as possible
> > 2) Enablement: Enable and serve more real-world use cases.
> > 3) Efficient: If everything else is equal, faster execution and lower
> > memory usage are better.
> 
> Hi folks, thanks for showing up yesterday, and thanks Chris for hosting.
> 
> Regarding our resolution yesterday to come up with a list of core
> usecases and feature - I'll reach out to Baoquan to see if we can
> build a consensus on the core set of features first, or at least the
> non-controversial ones :)


I am glad you say so and agree to collaborate. I am waiting for your
message on the proposal this week, hope you didn't go off on vacation
for Christmas.

(TL,DR)

While waiting, I spent half day to adjust the xswap interface as vswap,
retesting the whole series. Because you said that's very important to you.
As I's said always, adjusting interface is quite easy, now xswap is
created at boot and kept always, and it's 8PB big.

As David suggested, we two will work together, so I reset some patches
credit to you as author including foundation (phase I), writeback (phase II).
I believe nobody knows xswap/vswap better than we do currently. Any issue
reported to you or me later via patch contact, we can take care of it. By
the way, I set all charging patches author to you, and I own zswap removing
xarray part (phase IV), you can also take phase IV over since you are
zswap maintainer, I believe you can handle it better.

About size tuning interface, I own it now, we can discuss later. For
turning xswap/vswap on/off, I still suggest adding one knob for now.
Because it's new feature and not so stable, porting it to distros or
production environment may risk. With a knob to turn it off when serious
issue emerged and change to take the normal swap device, that will be
more helpful. And back porting it to my company's distros is my plan.
But w/o a knob, either I have to stop until one year or two years later
xswap/vswap become stable enough, or I need add distros ONLY patches to
add the knob.

In last meeting, you asked me in what condition you can win. In fact, what
I want to say is that I've never thought of a total win. Community collaboration
isn't a zero-sum game, where someone wins everything or loses everything.
It can be a double win. The approach I've always offered is win-win: I provide
the foundation which is the phase I, and you do the writeback afterward, phase II
and III. As for removing xarray from zswap, we can discuss who does it. Right
now what I have in mind is that we can work on each stage together. The
foundation can be changed to your interface, name can be discussed. I am
totally open minded. I never want you to lose, whenever you contact me to 
talk about collaboration, this is my plan. I don't want to own this
alone, we can work together to make it, it belongs to community. There
are a lot of tasks in front of us, swap tier, swap ops adding, etc, etc.

Please feel free to send me message privately or publicly, I will be on
standby. If you agree with my proposal, we can start now. You choose to
take over which stage of patches to post. I have no other plan in kernel
for now, if you do go off on vacation, please let me know. 

Below is the patch list you and me own just for your and your team's
reference, the v9 code can be found at below. As you can see, except of
three VM_SPARSE related patches, I leave some trivial patches and phase
IV to myself.

https://github.com/baoquan-he/linux.git xswap-v9

Baoquan He (21):
  mm/vmalloc: support vmalloc-backed VM_SPARSE areas
  mm, swap: refactor free_swap_cluster_info to take swap_info_struct
  mm, swap: use a VM_SPARSE cluster array for xswap devices
  mm, swap: let the command line set the xswap device size
  mm, swap: add CONFIG_XSWAP_DEFAULT_MAX
  mm, swap: add xswap grow trigger on cluster allocation
  mm, swap: add debugfs counters for xswap
  mm, swap: prepare the folio-less allocation path for xswap
  mm, swap: drop swap_folio_sector()
  mm, swap: drop a stale xswap physical slot range before reallocating
  mm, swap: publish the xswap backend owner before its reverse map
  mm, swap: skip a NOFS backend for xswap physical writeback
  mm, swap: pass the folio order through the swap slot allocator
  mm, swap: allocate a multi-slot range without a folio
  mm, swap: pass the folio order to the xswap physical backend
  mm, swap: keep a per-cluster backend record for every swap device
  mm, swap: encode the per-slot backend record
  mm, swap: add accessors for the backend record
  mm, zswap: index entries in the swap device's backend table
  mm, swap: release a range of backend handles at once
  mm, swap: only run the xswap backend hooks on xswap devices

Nhat Pham (22):
  mm: xswap support for zswap
  mm, swap: widen swap_info_struct max/pages to unsigned long
  mm, swap: create the xswap device at boot
  mm, swap: do not give an xswap slot to a cgroup that cannot zswap
  mm, swap: prepare the swap IO path for xswap backends
  mm, swap: tag a swap table entry with its owning xswap entry
  mm, swap: add a physical backend for xswap slots
  mm, swap: support swapoff of an xswap physical backend
  mm, swap: use the xswap physical backend
  mm, swap: fall back to disk when zswap refuses an xswap page
  mm, swap: reclaim physical slots backing cache-only xswap entries
  mm, swap: enable large xswap folios with a contiguous physical slot
    range
  mm, swap: enable THP swapin for xswap entries
  mm, swap: split the swap memcg charge helpers
  mm, swap: do not charge zswap-backed xswap entries
  mm, swap: charge an xswap entry when it gets physical backing
  mm, swap: don't gate xswap on the physical swap free count
  mm, swap: do not retake the cluster lock when uncharging an xswap slot
  mm, swap: uncharge an xswap backend where its record is cleared
  mm, swap: account xswap backends for cgroup v1
  mm, swap: drop a refused xswap backend slot range directly
  mm, swap: route xswap by the zswap eligibility without flushing


