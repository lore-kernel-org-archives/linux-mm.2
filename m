Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4217606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsQKyicQ
Received: by kanga.kvack.org (Postfix)
	id D61396B00EF; Thu,  3 Dec 2026 17:32:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D38E16B05B1; Thu,  3 Dec 2026 17:32:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C4EE16B05B2; Thu,  3 Dec 2026 17:32:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9A3EE6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:32:50 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5061E1401A5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:32:49 +0000 (UTC)
X-FDA: 85504122858.12.AA8848C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 50F2EA000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:32:47 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FsQKyicQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796337167;
	b=eIDN7R93bgwFKTSVNM64notsvGdbmbSgeiyXmNdpPfoYnhutaJUpfNLdA1CMSnDQeOMyLf
	9Zk0rBoj6NKpkTN68V59WUn+COld491jTBJdyd8qugHOkvXAlEVKUxp8SQTxCVLd15KnVw
	jxlUcrahY2rdb6W3/bNBVAkv5q92vx0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796337167;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oPEEO2SMmxgc4ejiQS6wgqo/fKd1s5wCsl1sa0A8kio=;
	b=AZ3rkPWP8BxPMBhqwR4sO2UExo0pQUR0vZonWJ/oCUoRpz6YDMjKvPY/Y1teUA6qb3JErB
	cEm34CnbKK8GoOt24VxOlDqTnsEmwX2pxA12gu5f5oXZIVnP3YyuXiBiSfeCdhiRHsTAQH
	daNwqDPf8bFXM47UwGdzv5QkthLltS4=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FsQKyicQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7842860612;
	Thu,  3 Dec 2026 22:32:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0C061F000C2;
	Thu,  3 Dec 2026 22:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796337166;
	bh=oPEEO2SMmxgc4ejiQS6wgqo/fKd1s5wCsl1sa0A8kio=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FsQKyicQm2Gy20/5Ycy5XlkSGrwOO3UACm5zHHcSwF8m6UrFkOKs9/CT0IAI5uMVf
	 Wj6bRCW2pAGeSvddNZWXf1XcylWcs/r0jZY0A/7Skxm5lY3H87RRtuvlTzXOXenFz3
	 09V7C2efEml5ZnmuyCzx8qr4vN+WD1enuYOeNQhDfNM7x5nE/2AkV9aywiYcAVi+iP
	 q+y6AnwqlF44cIJWH/1alVfrefrn+AZIIIOdoh7dpHA7GdfuYCMAxBzXujTPe6/Je4
	 8tfT5gJ3BI1OTO8yahVBlTO3E6ubjZOsJpLCuer5G+wNCgyQxRRO6+9vu6AFewC8er
	 TKulNFxcVBjgg==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id EB36C198003A;
	Thu,  3 Dec 2026 17:32:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 17:32:43 -0500
X-ME-Sender: <xms:Bu4RayVPn_H3mJj1lrZxOlaORRYjMZUUZlFRkcUEQSZJCQI0TXOCNw>
    <xme:Bu4Ra9ABfWDzIrsdrmjBu49_uaDJ9_Ud_0nRXbtgiUJwprZJhrJAuXBenLYRbflj9
    08FfEoNuXUXyNYlCGReApgwTC03id_5VB5S1KmV7dsCsRp1Nnd-nzY3>
X-ME-Received: <xmr:Bu4Ra9gsB3DqnvjQKlwgAXmn9qWdHfLw1BRsX_h8wDUMo8T53XnLPki3BxQ>
X-ME-Proxy-Cause: dmFkZTGqLs8mAEv0xxh1mx8rgqxF7XxYxBEDrAei/x5K+DoyDTCXl2LazGw/aE0cZIBDxh
    igD57H/rcwQ66cRjkrVB9Tq3jOZSjjvYR4TTEDE6BP1v+LWGOL2H8HkIZLZWrhOeFxt2ia
    mDjO8u6NntnlKGza7Ku5GwCFK5bfm+qoO3ijaCCIE51A4Y6yIofGlkz7nZOVq7Z1wX+YgT
    Y1ZpfI2fq0IUx/NdIoAcbTaZWeSm2qAzZ0crcsAH+fVhQrbYfNhPWbQ/04rxPcO70S2xLj
    8Lqt12dg2PxfcCT8A3PKCaAzNzeQSOMbIBVOflMwsrma2kfDTHQVs3ONpbu84degiYhpGC
    1LTISGxer1z18+j6KYJ0poWJA2NnDw4osTAS1TwBFsYzWz73DGJiO8s8qAgKcr1e6w58do
    YVvXLTHcA8lYTRKZUMsveCltbWoDKDX43TGszXWJCQLhm59+p+cbSvNi+gZh3CUP6zh9wx
    mBFG2D7SAmbbMgVRWbEq2rJtgt15to9USHcpx80toGdXFFmtLmw0ABxkFU+ve8tGjSMEBd
    GZ0j0xzsLSdKzk71d9qWWdCUL69PWev6+AalZ3svycL/y2bwj/05jvQt8bbbZkgzvI7w8F
    t93QhoOTJJa0cESm5CydllK/zVsZ80wX+cOoVihRY7sa/kpObJN+dpHUKusw
X-ME-Proxy: <xmx:Bu4Ra87csn5iW-rfefKxnJRj_Tj9wxp_7cFi-LukAmXhByoarv3Fjg>
    <xmx:Bu4Ra_8zVfh_jnRypbRB1aLyewWc2g25V6icUMDL8w3GGZBW_zbHFA>
    <xmx:Bu4Ra7_ysySCw31d6MGC2VAUkG4koM4aHKrFB0RdeGd1kjEycBImbw>
    <xmx:Bu4Ra16o-DCMrKxNNSmb25LWjafvVcubjp_C-qeUUnFhKtrvC4MwMg>
    <xmx:Bu4Ra_UIOi6lqc3jUKov5_H8DiGF7azP28HXbCB1EJ4tFfrhi5Inl5FD>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 17:32:36 -0500 (EST)
Date: Thu, 3 Dec 2026 14:32:35 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Dev Jain <dev.jain@arm.com>, Usama Arif <usama.arif@linux.dev>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH v3 2/3] mm: page_alloc: make the high-order watermark
 check honour ALLOC_NOFRAGMENT
Message-ID: <axHtJTlj0WDyXYf_@shutemov.name>
References: <20261116125103.2894162-1-kas@kernel.org>
 <20261116125103.2894162-3-kas@kernel.org>
 <sashiko-outbox-218808@kernel.org>
 <av8GvDahjRIKXUIa@shutemov.name>
 <awh3A3CIwxL5v-1K@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awh3A3CIwxL5v-1K@thinkstation>
X-Stat-Signature: cgx1kab1fgfh34n18dww5uaardaswxzd
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 50F2EA000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796337167-122236
X-HE-Meta: U2FsdGVkX1+GHsjufT0PXohETAebmgeFR7H3z9J9YrtD46lZAnbDqOOkIdkA0dk8R6h2EkYfJuH7/pWBeQg0JrlKwNU44OSDqhjYAF60Xb7ZSVwyQygWwAAnZHMMA9vRXBthbm5QQgHj5FU7hX5Oc2qwya+hUAtVOhmOr9rQUH8/rpLros1I8J/nQD3mDVR/TckpAYnuzeHHWQVIj/MbnEPI/oybUA6Qb6ZQN8DB6SNFn7BhTM73DlO1qsRQis9rTWQrThBEuvIi/em+sE6Aujj2xr8rK87vfAkyF5sJwETbi0oWiOAjbBavlFnHp5rXeB/gZHKAlFcgOLHDiacLLqHTYlcXvb6PIJVtGohCpEJZllctJiZQZfgKZFZWYc8tNHH+esiz6AlPC7raiFmwxCgk+Qr9kXQ/sbApjGX8YFpL+2RqTLViCQXH2sCcsV2EezcXDWpVJ4QhyZIENhqOwedCxtz3Pwr+hz7uZLneYYxHTzQd2ezWnfXvew0d1GmMmvPpeO6oa5Ey+tkuA9GXRRukTOY3aZJOIR2jnu4fxkJ29FfKUm6yxJVZgbuspx+Qkf2ppz5YcPMM1tdqx+V/4DohetvQG+qfdk03BFbCjpS1ek3OPmlqx98qGnGXs8Jb2MRkCDCRzLyAGlKFIfgsuKCCdEnSMZJ0Rfgqrztqygk9omakevjZ1NL3Tp45pWFI+Hv3tIRGhh33pmOo7pi6KN6aWJzXDbo081W3PGtgUxFtU+ogRIG2Zypncls1VmQXKnGMfkTRkFO7SMFrAfmPJ0rbNVwSgUto5+TtVFvtC6dvbqhXoSudYTbbqmyHyNwVsPUn5EjN5/WNevkInDFgYB44d+8K+7W7SzgKxJbJQ9dWCNDPT0D+RPFUQ7u0ylE+2cSWvHbOIYzzRwNVD/7iVr0Dkn46jpPIcIWG8fVwEKQjtZnEE2TqCIqmfwqRH96TgSdoWmVJc9xVHJgiXuM
 4iJRivjo
 Zrk9RXnwC3sbltiXrIg+7APs68Y4iMJHDwPjRdsd51wl61L61G24UIPKWZL4Wr/FRuw2yfRVq2STp/z3Tvtt5khCsjlHFzlLhrTa1sqxpCr4w4g6gXxQhyr8pwM53RZwzLPBCpvHACFYekqoWA3VARlyiH6VrqrpasyP1kCx80XiE8kUkOE/9K1Iw01drg2eACEI++c708jouSKSe7jBkpxuMwcjNYdLmhrrGroXzAlkr4wZu3RiRxZi40eHFXx51aP7SmrALCWGoOnoIVmJHPH7E8wGRlWoGKSUzZrFGL5zAuLISTqrOdWnnj4dukkUbnbTbPMl/bDI6cQ8eBrYkogBy9jTCOPJ0aP5sVvB5egFIi9cjYXFR0GdlTSqZQ+KDGoE1aOU4W0epMHhr15hebOFaBYVhhUgaOe1jbF8gl6hmNpd88WS9a1YDWYinLnTRl1lMV+LlV6aSMdQrQXn2ihIk9a+H4AgW+rfFY3jhvmtXI5D4vf3VPnCEdDoAlE7qICfv10PrR2Wa4BKguAtO/DhE/HG/q8jMqhujg2FTMUPxxR7KH+tbL7t+OQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 06:39:42PM +0000, Harry Yoo wrote:
> On Thu, Nov 19, 2026 at 02:25:10PM +0000, Kiryl Shutsemau (Meta) wrote:
> > On Tue, Nov 17, 2026 at 12:51:34PM +0000, sashiko-bot@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue to consider:
> > > - [Medium] mm: page_alloc: should_reclaim_retry() counts unusable
> > >   migratetype pages
> > 
> > Not a regression. should_reclaim_retry() never filtered by migratetype.
> 
> ... actually I had the same question as Sashiko. It's not a regression
> introduced by this patch, but we might still need to fix it?
> 
> Looking at the hunk I was going to ask "what guarantees that
> should_reclaim_retry() doesn't keep returning true when it should not",
> otherwise seems like a similiar issue fixed by commit 4cd78a2dcfb ("mm:
> page_alloc: make defrag_mode retries follow the promoted order")?

It keeps returning true only while reclaim frees something, as for any
non-costly request.

At order 1-3 that is real progress: reclaim backs off for
compaction_ready() only above PAGE_ALLOC_COSTLY_ORDER, and that back-off
is what reported progress with nothing freed before 4cd78a2dcfb. These
requests are movable, so what reclaim frees is in blocks they can use.

What they miss is compaction priority escalation: should_compact_retry()
is not reached while should_reclaim_retry() says yes. That is the same
without defrag_mode.

Filtering by migratetype there would make them fall back while reclaim
still makes progress. defrag_mode is meant to run reclaim and compaction
in full before falling back, and to fall back only to avoid OOM.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

