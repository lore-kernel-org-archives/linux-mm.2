Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13D18606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 01:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LN4Sg6SZ
Received: by kanga.kvack.org (Postfix)
	id BCF126B00EF; Wed, 23 Dec 2026 20:10:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA6ED6B05B0; Wed, 23 Dec 2026 20:10:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABEB76B05B2; Wed, 23 Dec 2026 20:10:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 749616B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 20:10:53 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CBB5B1A0905
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 01:10:52 +0000 (UTC)
X-FDA: 85577097144.05.DAB0866
Received: from out-108.mta1.migadu.com (out-108.mta1.migadu.com [95.215.58.108])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8A51780004
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 01:10:50 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LN4Sg6SZ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.108 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798074651;
	b=o6TQcc70o1H2OPgoo8juMVDYSDW8KrT+YcEhMqXekyD0LwGpVPGDmg/dBWLS7a8reJ6HUJ
	m4b7IUU0UkkRPUyr4N6iun/fkFC2+KQoeUgGqigZhjX1xBE+y7hc6kdauKuc1376GkwZB3
	0/6m6iZd0HVCkfF5Arne7wW1jd43dkI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798074651;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XxkLBWYVHijeO4JMbIESaAmsQJbXCTNXwpcoI4jALYk=;
	b=wtluY717FMfVljQzyIHM9s6LRshqRdj1AgnYKH1zdH5V/hdc7FAVplUnHsOi4CWox7wyZA
	ucbwIoWSuenfGOitYo6Az+aHCcREqI0MmPXTMndclxCFW9agCaJGY8E8q7sxnxnuNNKPAe
	EzPIhHSkhE8f6DxPAYr0H0xQ40UYYtQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LN4Sg6SZ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.108 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=j2R+SVQoyGZwVFe55TY0/RpTjTzZmeUsP/p+R3P5K80=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798074648; v=1; x=1798679448;
 b=LN4Sg6SZiKhzGeuclcoE+IHmS2ArXID1pmehsUjGxXLLQWmJ2iJqoImXK1S2t3mRRhahqnmM
 wf8uTEICur879lYEU2Kn9czlVZMukdRVV2hm7+i7UEFkZRG04f+Eitik1c1Y+TbR6d6SSci1sTR
 60D60TohJ5KuzVF33+gYOJ40=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 884f61a990a29aba;
	Thu, 24 Dec 2026 01:10:47 +0000
X-Mizu-Trace-ID: 884f61a990a29aba
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 09:10:36 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Barry Song <baohua@kernel.org>, Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Chuanhua Han <hanchuanhua802@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Chuanhua Han <hanchuanhua@xiaomi.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Michal Hocko <mhocko@kernel.org>, Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
	Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Zicheng Wang <wangzicheng@honor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
Message-ID: <ayxxDHnnPA-H9fDY@fedora>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org>
 <ayPzHjoPXMe8kEgT@KASONG-MC4>
 <CAGsJ_4zFXUzM2Y1y-eNYvRTBJYHmdoe2+g6+ukUXFm6Bnz3vxA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4zFXUzM2Y1y-eNYvRTBJYHmdoe2+g6+ukUXFm6Bnz3vxA@mail.gmail.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: zpe3shmstdn1hsnsbo8yk43umgm4momg
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8A51780004
X-HE-Tag: 1798074650-888639
X-HE-Meta: U2FsdGVkX183sIt+2D9kaFX2OPWDg4iiuArIk4sEjJC9OvafetWNYASx75jwdCoMXKwxUT8KsCZVu/tMYjtBFYdV5iDKqcm4VxOI29Hwx+RCY7pIvffyhGzZ6HtqOAZ47ce8hnG0DuSNGBxDoXhUNL56qn44IUhpkv3z8+AqGtWewc5X3EZbWV/Eq6m7idkIiS1v/StAbK04rX3It7gaeLidTF7E0pbZXxzXqAUaQc2W0QCQWnrVdJ32Kgh4n5YvUWr8kpNf8jBr5+G1B0F9hvByf+tMnHzDW71GdidC1aIgevBzPOwit4S37g6kopViTZ4fYulC0h5NnQhvcH9X6cCFVwe07ZCpOo1SpnIuE4j6JJdfC/SYcP8oXg2QWW9Sxo58tY0+IfGNp7zqGIao+uL4sXm01G0XvLWcK/WQyaoivHJjpeHZJDOUHkkkEwolSrsmNDNLj+g9fi+ACJ4OQ0+VJR9lraqCYlgg4JXk3r4jDXTKPxfP0R+JCuksLmjgBOo0AVQDMaOq8ZgH22RLABej8HS7crCMmuxduj41poLJoud72UgP2Ihb5bccSmk6+68Vaq7zPggWs8lApaQsYAI3pc42qkZkQnXIoC4RdF1/9xLP2Tc8pFLUs5cBrCtPOpGEYY/gysYHpL6GHHa7jQGWdVaVKZ1sgFW8Ko2XrrUHZzzCDPnh7rVRoCUDQucQBI0ZNXsBxxorjmofNd+mD5LkM3bxCl8CDEHlbp769csLLU9xUaO2KqKgVEgTxjpU4Vfrfat8CCR5hl0191OzEA1hIEFddokUCNCbKgxpi6gY1XDaBdNm7p7kZTocGbvyMrF7eRILluqgeZceMhSi1B37aj4jEGnI+g15EWbdHVUk6+LsWWy7ZJdQmNJJqEwC/tWg0+wCBfrhRVwTsh3vW5vHIbZmSBcrEiFaivA/VYZuGuprR8W/m99u4t0K8aMUGgVSMJrYtY97P7dBqHO
 0V+1J2IO
 /f/ZOLdT9TKqtgqDioPneoZ8FtbOtVRwZdpY8/rK6YLIRrp8JTUDygkwcF/R2cuht1m2kYPMtUtsvXrcfc068/lw8ZcR+27LnaQGyFphue09yrVZoq83pO+k9oDpqR3RyifUFm+UWj9h5Nyo3ZiqOMS/gvEuXnSoABI77E+qo4/tIz2WrT0k2aBTnLIPark0I5PH4r5g4ZQs9PjmTU92BV+yWBFSvXJc5qT6nHKLu7+heTRjLvI57z7ZFeS/aXt4x05r3x3P07yOSmZCSj83Q7KAG2kHkCf4o8i/EXrzGWJt+rb+a7cn+t4jOaQXHA80gqDCVzBfhdOgDlAgeTEV3k3J0OkKqqzp4dk3l5kVAllvbBTmuSHoWsLlJiDeS1t+n73/TGVzMV8r4IUeJLmpdOk8V9rQbDrDnshZBQsVZtrEOR5nBrR7go8cS4GNDQPbhAc1TAqDI6kpUcxxjRPAHqeize34KBVc0s/sWe5L6ncET5Rk7uZNAVycA5Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 at 06:34pm, Barry Song wrote:
> On Wed, Dec 23, 2026 at 12:25 AM Kairui Song <ryncsn@gmail.com> wrote:
> >
> > On Thu, Dec 17, 2026 at 03:21:20PM +0800, David Hildenbrand (Arm) wrote:
> > > > Series layout> =============
> > > >
> > > >  1.   Preparation, no functional change: should_skip_vma() takes the
> > > >       VMA and the walk, so that the new walk can call it directly.
> > > >
> > > >  2.   Walk each mm under per-VMA locks instead of mmap_lock.
> > > >
> > > >  3.   Keep the PTE lock across a handoff at the PTE level, instead of
> > > >       dropping and retaking it for each VMA in the table.
> > > >
> > >
> > > There is a lot of hand-crafted VMA lookup+walking code in there that makes me a
> > > bit uneasy.
> > >
> > > Does it really make sense that vmscan.c implements all that itself?
> > >
> > > I mean walk_trylock_next_vma, walk_mm_per_vma and get_next_vma_rcu.
> > >
> > > From a quick glimpse this is open-coding too much in vmscan.c
> > >
> > > VMA (lock) maintainers, please have a look if/how it should be done cleanly.
> > >
> > >
> > > Last but not least, it was raised in the past that we don't want to make MGLRU
> > > ever more special. What's the plan here?
> >
> > What I have in mind is, for the page table walking part, it can be
> > merged into the generic walker, and optimize the generic walker instead,
> > so others can benefit too, while de-bloating the code. I had a try locally
> > and it worked fine, with even better performance for some cases, while
> > removing the burden of re-implementing page table walking in vmscan.c
> > competely.
> >
> > Once mentioned this somewhere but not every one reads every lore
> > discussion...
> >
> > https://lore.kernel.org/all/CAMgjq7DzLFcznTqVaRneoN+qa9StPTvcBwHMdLM52ZbfZ-ffEQ@mail.gmail.com/
> >
> > But I think it better be done after the recent cross memcg promotion
> > from Barry and PUD filter from Baoquan, there will be a lot of conflicts
> > with them, and the implementation may have to change a bit after that
> > two series.
> >
> > Also add Barry, Baoquan here, how do you think?
> 
> Hi Kairui,
> 
> From my side, feel free to post the RFC without taking cross-memcg
> aging into account for now. As for the PUD filter, I'd also like
> to hear Baoquan's thoughts on this.
> 
> How to sequence these patchsets is a separate issue, but I'd be
> really glad to see your patchset early to get a better understanding
> of the full picture.

Thank both. I agree with Barry that RFC is welcome, For pud filter,
I can quickly post v7 according to discussion with Barry. I planned
to post it after 7.5 merge window being closed. I can post it soon, or
carry Kairui's patch and rebase pud filter patches on top. Both is fine,
not sure how the conflicts look like.


