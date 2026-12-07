Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53E51606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EW+/nooo
Received: by kanga.kvack.org (Postfix)
	id 5C8ED6B05B0; Mon,  7 Dec 2026 16:33:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 579986B05B1; Mon,  7 Dec 2026 16:33:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 468366B05B3; Mon,  7 Dec 2026 16:33:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 08E196B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:33:46 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7F1CE1A09FF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:33:46 +0000 (UTC)
X-FDA: 85518489252.05.43BE3A9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 778728000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:33:44 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="EW+/nooo";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796679224;
	b=uQYyUncAYEh3KNEpsvpZHp1RwuSchA5urNKi4b1qFXkPHWZR6BDBOZXpxbar6DgTThgP2k
	O/OsdJJacqYd+wjT7qX6G4t7H/M64j5+whxViwQYX0+h6tOv0pgxn8ymy8ZX3XsUFc7gj2
	0euSaD1djTAHjmLpADEAfFRx02FEBEY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679224;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vhrII5l3VuJP6S4ZLE3kc5tiyu9TTvnwkol+P6qJVLg=;
	b=VDVnv7EH/ztozbb8C8f+ZfQypTfhixUsf1ab4Og7PcYMn/KSbqoC+upv1y+WxDQ+K4stWo
	iOZbeo79tTVol5zSgBlS/KVbbi+C1BcDkBXZ5YM2J2iqjRgtSN7DJlADhj6qSUYZizdMFd
	uEG5G21gPURMXXvRoWzq2zQTrkcl2WM=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="EW+/nooo";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ABDC04074F;
	Mon,  7 Dec 2026 21:33:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B19F41F00A06;
	Mon,  7 Dec 2026 21:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679223;
	bh=vhrII5l3VuJP6S4ZLE3kc5tiyu9TTvnwkol+P6qJVLg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EW+/nooobesBU6G2dZWUiyzqqcH/P5wvmCYPBriW8CsMD99uvQq1SCLs/mk4kxERm
	 tc1Ee806+X6vs/rdnmZSiCextllZzESuSzcr3WwQijYtdDefn8PDN8yFWXbu3Ozo7l
	 YdCgk24BDCn0KmXKH1A8AZXYKGJxLsZeBjlsckTDA3OtBhgGqiyYmcvPtVlslz2IrX
	 O1/Kgx6UJ75FYM4K967LFpkJcyQzuT6MRK9aos6WA6kGOlkGwOTs4Cs1LVL6HuqorE
	 5SI1ehqjc7drjhDsWPFxFd8DmWxghcVBOY0+u5yFkbzh/iFMhKkk+Z+SGdfz5T85qt
	 ljBkgjGgUUpbQ==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.ams.internal (Postfix) with ESMTP id 570AB198003A;
	Mon,  7 Dec 2026 16:33:24 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 16:33:37 -0500
X-ME-Sender: <xms:IyYXaxhYuYrLItce_p02gai0cINyb7F1m1tZItFkryEqYvO_zfTB4w>
    <xme:IyYXa3DSzLVKzdwDpb_8pJLT0SICTOEAgVeWgf-CdhIn2ylVlCbLy9EvMjOpz4HK0
    v8f8_Kx995T750NmQqpeu683UDq1jA641p7Qu8QtXlqmgvKVI8Adsa5>
X-ME-Received: <xmr:IyYXa6sMz7bLf73brbSNBSfHxPhWgbBpMBSLLgakLbYCo8eekAgpY-0XfwQ>
X-ME-Proxy-Cause: dmFkZTEWFAlMsUEb4w/JSCg7klctYhM2CSQGIeN4g0gOQWojWDQqrJOMkyRumy6uxXLAfu
    ymZBn60zZOstJJT4iMCPKUFYgQR6in7L+uD7UIU+imtQVT1Kpu+l1bU/vjeji7Y1QCqSVA
    8O6HHfels+7FgnWVX5kgxUIpr7gIDKzvx7AOPeFMv6Enyhyt8e7Tk8jfuZ3OzWGHXVKnWP
    SByqst3cPy2Q924fkXqUKbjjf3VuURTrxZEVK88eBaZYox783vEWj5A5p2RG6SU/wQXRb+
    dNQMRfc2zz9g9uzRWRLS6K4XKb3FmoxxnetEHrfS6PbLpa9QBoIwp6kcr6P7vNObrBQvVW
    r51sYlWrr7pb0NY21lqSiKnwDWTlSmJGRDbOPWkg7SGXG1AJYNN8c1L9sb7D5fOz2znVCz
    8uprAWE5IPXFoFrVR82E0k82qlQL9uV9A8IUVq5CNxeiRKsHRZnBzhS3nEhvj4cHuik5XU
    Ssa5OnSl4Qihg25WlfmhbwV+lrDsz+EPwzvC312sZvMz8h1hLZdMWrpDZHXoq0aqcrux9G
    K7pI6Q3WJRqkQsf7fvQ6uyddO6xfXGUBiqGRT22rXmu1rAoBviPcd9EBH3mLDXQ6skYp74
    HDwq6NP4lIEnl+7zuATCy+S0LhH3T+RVO29XCC7iRJpmT46Todi4m4x3cmTg
X-ME-Proxy: <xmx:IyYXa4Dnc0-OpU6-04eNQxNNvW9YEnZtQvgLSjvt8AYcOWQYcQx1Jw>
    <xmx:IyYXa02hFSttUzF5FbjMHP1OweABsoRO1jfSTZCUmX3Wv9gfQkYBiw>
    <xmx:IyYXayfYlsv9CQ6yB21wKna9h2rvoS6IhBz_V2cdIY1MFVdee13IMA>
    <xmx:IyYXa2BoY6-u2TiqDz9fcu8FwBt-kmjW_Q-k5yTVn4-416sAHyCYSw>
    <xmx:IyYXayTSamvSSViBfVT4VE1HRfUxKV_F9KX0xtQJ83YhtCyPUj9s6ILp>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 16:33:20 -0500 (EST)
Date: Mon, 7 Dec 2026 13:33:19 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2 04/31] mm/shmem: fix commit limit bypass with very
 large shmem sizes
Message-ID: <axclpzoxqe8FUmH-@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-4-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-4-9aad65727632@kernel.org>
X-Rspamd-Queue-Id: 778728000F
X-Stat-Signature: e4mx7mywzejhfjtkp1s4igymrqd73sde
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796679224-96849
X-HE-Meta: U2FsdGVkX18ZNCQvx8QPd4duxXcygVbeB0bkaOV5rh2murerZdAqlrvlRHZok/NTkTGGqI4n1V1M9KDDKSiAiu2Ts6loOEZ+pBF0EfR7W0MJAcGe8OHdA4f/RPQ6+eSXZvK5/HjHWXTdMC5BA88mjhIVbJZzUhSGnmmzxS2rhEWuDE3DCySfkeAgOf+Q5MCYRMihwIjk+GNr1cOIyldtJKuoS2G3NzigeDq7afpA38LOdfVt99ixG1lDo/KL5Tq9lfs7NgRIOCELNib4ovCbn2G8nHfvf41gGXkgCJK+4n+i5UssSvXZ3g4CjEG3RNoCzLmzBja4xTz6u7IbLiXme2bjK6i/ptD1kJ1gHFPufuwU6HFOuZ+FPktUwmgHpugJXb2xBBAJScWr0MYl2e5jcsHkJQHB1y87UVBDyhdtJ2P7ZkH1HFpxD4Zm6+ezzk/3mpKHdMK6MCZNl5N47idUXnWgL1gWQlSV7GxDW98Mc1UJ8y+Ju2o+33/XLDh9gBsbWpAL9jvs71WKJp33kVEvaNvW0qPy/WPBl3ScNv2K38YV2S9ZlnNWublQxFCHzj2yIM5eyIPGG0PDopPrl3itV9gz/I9eN7kOs5XfG/1eePd04HsTAVGfvq8XPGGR7E60VrInK8hUqxrCuEGui3gqYmE0rLLJPifgrfzQGK7ryepTGeVXuNLlco4rTnu8j8+prIqCeNLm4sNF8TCvjtBrJvKqokCXP47DaLf83PK2L/CztQjqT+bnpBSROYTrjsWO+w2oYzBGM3lbHLyqPVZ+nJDcsAEZ+S99BgCDv1NYtsur44OqRofeugksjKT77nUsl9BKZU3DRvaiBVaKAX2AowgPmQ2ePqP96xDF5UlmFIgYRA3QiEfYYSsIHYzMjOtKC214GiyfXq9f5WzEfeZk39IaP8ZlIMScai+nwUSWAlrj1mDWboCGyMYvabXW/yqNypRVFNRYLK8hl6Tehi+
 WaNrvGXu
 0Wy2iMEsQfWX+CZc2S+KnDoGkNT/Fwxe+QRxF0KyO4gQ4KUo3XDnfZnb79STAiHBd/DqlGsjMdNZ5VrmcfqGOFrHjGvpf9a3GI+RNP61lTJRCNkbOXmAApmzvl7IJX5R1+L4qoGuNJdfD6yPgR7Q+AEK/FJN9MfmpCCXkhVDiAkx7o+7P1uf7Q1IvbvJcOuxjVu67cbcmUvvvnu2oeYQ6JiACdb+0VTm4v0LleRBcLH3IB7nVq3LQHsXYFengDHKu/iNWBVPjqAz2CAQ03/Qb3qhbikALn5jvLzjkmj1KSVU6SEeEGMnWLpbACllprKWpLhjVzynTMp/plQgdiImCf54EGztHwyDEOix62HC2vbMsrAblVBDhUoLM6fOYKmkF/Otx+QtlyfnE6KX+Rmk71BDdQ5G29KhIy7pPaLnVe95p7CT3kBvOPth2/d5DeFVcfS/Oq4VnHESTBSEtPHrM5jS/6Tqu6K325jhJeDGlMC5ACFFkUGemvgoj7M5XwqVMNRd3gY3a1t7iKHfuI1y+ZEEu6mt5hiMvoYXNrVjmrooghe1zuNNudyJkfVcvn/R65NCWKfilyk46Wn2GS/d8nwW6i/OAHhtXdIPJe8bkOTRC3uU5mzF8VZNjg2jwhj8VV4nCl24lbT2u5WgWIHOwml4lvRmqueRps+Bu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:49:55PM +0100, David Hildenbrand (Arm) wrote:
> VM_ACCT() uses PAGE_ALIGN() on a loff_t, a signed type, which overflows
> for sizes in the last page up to LLONG_MAX (MAX_LFS_FILESIZE on 64-bit).
> 
> With the default shmmax and shmall, userspace can trigger this through
> shmget(IPC_PRIVATE, LLONG_MAX, IPC_CREAT).
> 
> Consequently, the resulting negative count makes __vm_enough_memory()
> succeed and lowers vm_committed_as such that it will go negative. This
> effectively disables the commit limit with vm.overcommit_memory = 2 for
> as long as the shmem file exists.
> 
> Let's fix it by avoiding PAGE_ALIGN() and just using DIV_ROUND_UP_POW2(),
> which cannot overflow. We now reject such problematic sizes with ENOMEM,
> like any other size above the limit.
> 
> On 32-bit, VM_ACCT() can still return numbers that don't fit into
> the long that __vm_enough_memory() consumes. However, only ftruncate()
> to 8 TiB or more, through an fd obtained via /proc/$PID/map_files for a
> shared anonymous mapping, can trigger that, which requires CAP_SYS_ADMIN
> or CAP_CHECKPOINT_RESTORE. So we'll leave that alone for now.
> 
> This has low urgency, as it only affects systems with
> vm.overcommit_memory = 2.
> 
> Fixes: 09cbfeaf1a5a ("mm, fs: get rid of PAGE_CACHE_* and page_cache_{get,release} macros")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Oh, my bad. This is a very subtle breakage. The other PAGE_CACHE_ALIGN() ->
PAGE_ALIGN() conversions seem to be fine.

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

