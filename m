Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 234A8606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=buTY6i6i
Received: by kanga.kvack.org (Postfix)
	id C00D56B060C; Thu, 17 Dec 2026 19:49:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB2296B0637; Thu, 17 Dec 2026 19:49:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA3386B063A; Thu, 17 Dec 2026 19:49:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7F17A6B060C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:49:07 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 151B71204CF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:49:07 +0000 (UTC)
X-FDA: 85555269534.15.8004F77
Received: from mta0.migadu.com (out-246.mta0.migadu.com [91.218.175.246])
	by imf01.hostedemail.com (Postfix) with ESMTP id CC0A740007
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:49:04 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=buTY6i6i;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.246 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797554945;
	b=I8x8RDTP9ssXD4WO4feceEXPfI73kXOPtI86+VgJLfxT3SxmzFF3PctaLfV0CsNWQhL4eK
	erwT6ZYmTVbI42J+KMCmnm1NVUUa1vb3DySsMJxPKJNyXEHr4RgGFkE3MZe2PN22jeEcGS
	Fblv8Gato+qccZ2Vne1FtOD7YSkgaT4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797554945;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RvA/G8sFxUzKlJb9DKhUDb5o1MGS2Rh4Uqm4me0MT8g=;
	b=56EBDz/zXqw3jQ8YGRan/5A/JkZOhjEEir4TVevq3FSNfIZP31ZTDjjFTbIzUMr9KqhGJT
	Ein0W0VIMfZUKrXKC847foJgLL8d1wYI23eyBqzxYqnuXncYy9Srh07b1TfcnfkJ6qaoWz
	U3g+yyjySXI+l1sI/QZlu5ueQLnz3f4=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=buTY6i6i;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.246 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=3WwDovZTV0hrNE0TvgE7mC8v/noMse6Nl404zJl01Xc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797554942; v=1; x=1798159742;
 b=buTY6i6ic6n9KCMHkQzYGaGawgnw/n0JB6YOnkyJGlZXaCMzibP1UmS6TlWeUNP8xnKOkFiR
 awR97qBL0QFXMdeIUXAMnLgLPjT2aJ1UA+5fypZ8okHoDgndvOa+dOfrtVBt22nlPiy7cy7iLc2
 fgf0cZkiXpoPdFf8MEHubcmM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0bba6098072f899b;
	Fri, 18 Dec 2026 00:49:02 +0000
X-Mizu-Trace-ID: 0bba6098072f899b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 16:49:01 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, "Liam R. Howlett (Google)" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Thomas Andersson <thomas.andersson@gmail.com>, 
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 0/2] mm/mglru: fix memory.low under MGLRU
Message-ID: <ayRzxyb-gbLgaFDN@linux.dev>
References: <cover.1797540904.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797540904.git.chris@chrisdown.name>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CC0A740007
X-Stat-Signature: q5j3ybydgasd5f81u5qs3b9tfraazcgg
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797554944-660732
X-HE-Meta: U2FsdGVkX19ftE6VyYbxY4S5onU3QPW6QTKovR27R6xsOOT1VXbC6Rxy0ygyI5fwfFVmUsQUkpyBWLd9NMRN2ktnLcJ1VqfLb+v2G/CuvmjJ/w/a7X0+K2os3g3CVG+C+rPeGW9t4rxNF3HYtmzDa+ngH+WTyiJy+bgkwsT/z/sWYOpgXu5dsMANjxM5luzV82ydHyIiqRaiiLSuY4et9j5T5CuNTow0W+AABn0Bgbx9O5LEhxyk9BnPMP4Q5smiZCAQe1En5X6Cdz8YIJu0PERXRh/n5jLb66yBvzTtsRj81hJPC0FGn/AEsilMIWz6/A9ZvqBCakVozfUgNeKc+REU5x719RJRlpKF18EUbLvYmPGL1bZKILnT8XylljBp9PTHya2YkC73MwlMzTq0YF8frTXzgqdkqOcEWIMXEvXTpdlvuniIAswDP3NcHjHz/kdVVVOSsfSMCwis3CYTXEGlewMACG697vjT8BxVQFkfHDiU4a+PZ/uYElAcm3Zi3FU8pxYAwGrR+MCYyAmw3adw4Uqy31KQ3pE5aLJXEi6CY1bWGKPI12a8smllUqLOhpijmeZ5QrMgSLFGO1EymBgGWt15vvswnG6AjzYeyh+yw9or9bL7f6QjwgwnyQRKN2Vkf3Yd1cHRg00d7L3ikj7ui74K+yK4RZ4I1+0zR4thK9mCoWRyIJg7jr8hxUEleTTsOxY5IQXIralMS0IfJOxEHixGrVHIynd05Y6e+0UFRdtxsRLpBHo147FB43/rgcTxxzG2Nipjzv+t6ueD9vAZ6hZPiWoBKsOHS9lcncMiEYkm1rZNQT8N6WsjFyrQXksVwt0XqPde3ftayce/pexIoL2/yTYizVOVD3rPlz5CTKJLlcq3Xsgh6nRvsyjp6wVTyhaq2PlRmEKwBRdwlAQpJPqJ1FF+tT9slVHQuDwiP6x+/PejcdAgyn8zAMYoEw8o0Q9yVfMJlsCyGW8
 8nBxD9Dn
 C6PTHQuuiGYuwW+EoBSar4Bx8eWlkvar/gPTCXIMSEirNSVnyexG3zHaHKWJHA45OJn+wU4IKjM3atbL/5p+JQ4iNVGGo+qXQNmQCCpnOUaf+TK5BeG8maiGCgUmi0+8MhWBKqv8f14yDZzs+KEGEJoGvLfzGaRnWy+ByAlDmDrhF9KnBNsPbgU3GMRuuMkuNMCQ3K09IdoH6qf8a31NCqS4VJpvxCqVKjVkLiaxc+qSYqfXOQNiQAwVKbVJ57MvIc8C5KDg60B5C2GzXywEXRsAmcjCruoVpa6z3OgkBHDPlqcHFZzBWNhJP0YLDNYyrvUCs2ruTz0C5j/f7aq2I5QoppJcAS1Bt8EPZHKd/1TNEY3GGbuIKXOqYcgo7Tp/u9LI+bV5y1+b0A8vEnd6GN1lkqpLrG61QImn+3uy8SLF6rNUrZIT3VlKloE/dH10M7/h0QMTCLikShxtwwWhOfb1nmg0XXkENE3Man/E6TOw3nHrMGWldC9WAoL8DNnx82NAWhcS7xC2VeF89L3hHpWfokNn+TtIprQhael9SmN+Kv1l6LLX/cLhQBQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 09:01:20PM +0000, Chris Down wrote:
> memory.low is supposed to be respected unless reclaim has failed without
> breaching it. But that's not what happens in MGLRU today -- memory.low is
> basically not functional there right now and we are misleading users into
> believing it works.
> 
> For example, in my tests with a cgroup with memory.low set to 300M and
> holding 200M of page cache while a task in an unprotected cgroup reads a 6G
> file twice, this is what ends up happening:

What's the memory size of the VM/system here?

> 
>                                     THP              no THP
>                               left  low events  left  low events
>     classic LRU               200M           0  200M           0
>     MGLRU                     0.6M         508   17M       10919
>     MGLRU with this series    200M           0  200M           0
> 

I assume this is global reclaim scenario. BTW does memory.low works for MGLRU
when limit is hit of some ancestor as memcg-LRU is not used there?

> Patch 1 makes root reclaim visit every memcg with mem_cgroup_iter() once
> do_try_to_free_pages() has set memcg_full_walk, as shrink_node_memcgs()
> does. Under MGLRU that flag seems to have been missed.
> 
> Patch 2 makes shrink_one() skip memcgs below low and set memcg_low_skipped
> unless memcg_low_reclaim is set, as shrink_node_memcgs() does.
> 
> Chris Down (2):
>   mm/mglru: actually full walk on memcg_full_walk
>   mm/mglru: fix memory.low under MGLRU
> 
>  include/linux/mmzone.h |  4 ++--
>  mm/vmscan.c            | 20 ++++++++++++++++++--
>  2 files changed, 20 insertions(+), 4 deletions(-)
> 
> 
> base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
> -- 
> 2.56.1
> 

