Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AA33606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDOnTkLF
Received: by kanga.kvack.org (Postfix)
	id 8A1F46B05B5; Mon, 14 Dec 2026 05:02:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 82CFA6B05B6; Mon, 14 Dec 2026 05:02:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F3F06B05B7; Mon, 14 Dec 2026 05:02:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EACC16B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:02:28 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3528C40345
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:02:28 +0000 (UTC)
X-FDA: 85542148776.08.BAFA40C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 91134A0009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:02:26 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jDOnTkLF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797242546;
	b=PeiPNgmKZcHWBcKVi02l56qZK6a9d5TozzW3iMiX/eLegO7EMxggMDR7/zYkdTUhY/5eGx
	0JuxxbhB8EbQnwI+KBs5QF9Kv2u24uhW607QuIJQkLKcjfAUMpFnnKCHEDC9XiLx1Gr3eS
	0uxMv/FJ96RX3VOGoG/Ys9swHMWIFYE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797242546;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9vuv5pTvU/nWB4jlC4cNIlaG/0gwAB9THEPI7DrwPW4=;
	b=ib6057cQFXoPtTwsMEN03DDDiPPO+8Nl3ngM1dvSjeZ7Fe60jObeZanrEqD0CK+BdrhKAA
	dgDMWdoaVp5JMv5SpVy7CcM9Yrd90a0BGZFrwkQm4iB7zg7QkYGvHfPxhsMEwZFnrzemyj
	FxU+ZrU4UHa2Bf9b6Xpso8JVOjbLw8c=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jDOnTkLF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BDE554127F;
	Mon, 14 Dec 2026 10:02:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC11D1F01563;
	Mon, 14 Dec 2026 10:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242545;
	bh=9vuv5pTvU/nWB4jlC4cNIlaG/0gwAB9THEPI7DrwPW4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jDOnTkLFP2ndAz0MP4l0rJn+G+IguC1q3htkpw6mTpHr/yo5PYUWOCePY9Q2b06xg
	 vWxEtFFs4ou/SIY00wE5UOBPRl240BsfSN4Sg0eQ0721JlhhT34E+cWjRtsZpZgr9F
	 yNr5zDQMpQahoOPLFuJLfxHy3O+QB//ls/m9jCrbQgU842tOpVb0rn0aCTNtKHMcnW
	 RQCe5p4hISvf0EYqWyUnyCO/ABDtfMmrX+moQI2UT5oL2Uhqzvft+Mv+Fa7iYszppM
	 0wWh79jypYBQ/oLfGim53hFe0Z22dZCh9u8fYLaBFjWv8sg1Wd2TADQYNQKzOQj14o
	 qNyBuJKuu2z9Q==
Date: Mon, 14 Dec 2026 11:02:05 +0100
From: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Hongfu Li <lihongfu@kylinos.cn>,
	Jinmeng Zhou <jinmengzhou22@gmail.com>,
	Mina Almasry <almasrymina@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Mel Gorman <mgorman@suse.de>, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Andy Whitcroft <apw@canonical.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Andrea Arcangeli <aarcange@redhat.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Guillaume Morin <guillaume@morinfr.org>,
	Yang Shi <shy828301@gmail.com>,
	James Houghton <jthoughton@google.com>,
	Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Peter Xu <peterx@redhat.com>, Sasha Levin <sashal@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	"Steven Rostedt (Google)" <rostedt@goodmis.org>,
	Hongbo Li <lihongbo22@huawei.com>,
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Byungchul Park <byungchul@sk.com>,
	Alistair Popple <apopple@nvidia.com>,
	Andi Kleen <ak@linux.intel.com>,
	David Rientjes <rientjes@google.com>,
	Joern Engel <joern@lazybastard.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-mm@kvack.org,
	linux-doc@vger.kernel.org, Gerd Hoffmann <kraxel@redhat.com>,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
	stable@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v3 14/33] hugetlbfs: don't zero poisoned pages in a hole
 punch
Message-ID: <ax--nQ9DiokrBzYR@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-14-c58829b0625c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-hugetlb_fixes_2-v3-14-c58829b0625c@kernel.org>
X-Stat-Signature: pzhum5jcha7ygca49o1zsktj5dgypa7c
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 91134A0009
X-HE-Tag: 1797242546-838739
X-HE-Meta: U2FsdGVkX1+HNrGMMzNJgSkZ9v5yv2l9ni/lIxQwhz7eLo+ER3aKb8RRpXh7TlgRvu61B2PBfMAlq4HIQzyJtHmgeXJytlJgSlU5De5DbgvsQ8O9m3osf3XlpUaR+z13BfmZ3unYQliNo+sJZKd2LFQ8nzR5u+ZuI6kFoahqPsbU22P4ORzA/F+o+xmFsX21ScdVLT9vHcf9p17IVeIgNvit35qkIOCLeEQO97k5flFIfMXRldleOppXHWADtODn8UzV4dtRjMr/P8sBiu4Aq6NfPl8XjeavlTHsJlXG1/a1/r67aYzh+5u+sUTlFjSE3xDrT9OHj0a0aQnJZl5wHAVxaN0ORxb6DeCTJEZO3xq8nonCck5INh7EE6yTEUagN7RIi8d/9WG+wa3YzKab7RQfqvEELvXGUerYodvaUWU4pq4F3i3DTt18Jnx0ciC2NJPyajT1W81BLhb51Gv21D+lFp5jIhmkZfa8ugJHHAWDE+2RY195B9bLpbkxf+MwCL3qAV0E8P4Om/QlLMxZIitTck4b+4e7Md8qDGplijx9bJBA3Tcn1rnreJJvTWdRV+2GmRlIajNXqa7SWulnDCyaTGqzD7nH82eqkrw+L0iqK6w8gvrh/HbIL/8fZQgK8hI9tAvZ3LN0mW7ecMApZQWk0EvQ1brwZ17thIy/B3ZmpB5uX8Kum3QVrQIn1wFCec23OBtqDesh7xYZpILid8JaQOHW0OI9Q8MiLN6emK/DXgSJdWhHdeZtOBIJhBvgPm8wpH4NPIMqYzBbz1JloA8xY4f75YJ2ddvTQIvmw1ihht2ip2nt5bID5UDdx6R2d+ObIGaClHxtQAebJSKIpEEA/FtU62LNxflRcTLpTIPIQmz9t9jz97WM94WJKangtkhIi3k/UBdG8hyer5TAq/ekE5phQ8DU+f9/OHFU2I6p+6NuVewO3rJmii2bEauH8vaQSMGZvP130mxDK9I
 HgUN0Zs+
 hx1q1lwpoAE6IC5QneqsMAZslTDemriRDtimLOTIPoCjZh7jVsmp2Ptnzbzg1JchRrNCOk8G45BNaTeGvMeJmMsZMU4AvUFV71Z0sxLEyXIPqaDewbeK6j0yoHHRWexgE99S3ZeEzF6AvOj42egkTaRg52756H9zBOp3CKKPClpidJiHwee0Haj0Nzo24ODxya2e0VzBr/42uzQuXWE35h9Jl5esO3JpppOiMDnYHwQNKYFKDiE4A7r6g0bztdEk6dunVMt6zhrRmYf4NWnPM5F0q7MYlIuYY2jKX8doApd9CZVd3CgcX6dM3RTt4q8ze2nmwrufJqNcd7SowEwHjfmGlqgxglKMl/q4TJTRl0nqnzJF/LAhUYRe/7w8lS+6JMowJPdNpyG/PBwicLszZ4mc0P4C0EeBe0yIdBgOSFthqqMpVl4OBovXEKFMeaARv2bogXM3F7ABCEX6mi97Tv5qqDpzO9yY2xGSHL6qh9pMXc19LseTiFbDjuIcYAVtZ7BupH2yX7/6AVt2rtNcVRNnNO2M6rIqkOZdaAdsubBjQmC8wWPNxFoPC5/V317JCy1aE4/y+gZSXd30IkFUiovMTIA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:50:06PM +0100, David Hildenbrand (Arm) wrote:
> Since commit 8625147cafaa ("hugetlbfs: don't delete error page from
> pagecache"), a poisoned hugetlb folio stays in the page cache, and we
> must not access its poisoned pages.
> 
> However, hugetlbfs_zero_partial_page() zeroes the partial folio of an
> unaligned hole punch without checking for poison, which can cause
> issues like machine-checks.
> 
> Let's fix it by simply not zeroing poisoned folios. We don't really care
> about their content: the folio can no longer be mapped, and read() only
> returns data up to the first poisoned page.
> 
> Only zeroing the pages that are not poisoned would need more thought, as
> we cannot reliably identify the poisoned pages; that is future work.
> 
> Note that a folio that gets poisoned concurrently, after we checked it,
> can still be zeroed, and sync'ing with memory failure handling is also
> left as future work.
> 
> This has low urgency, as it requires a hole punch on a poisoned folio.
> 
> Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from pagecache")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jiaqi Yan <jiaqiyan@google.com>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs

