Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3A9F606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAdspGGr
Received: by kanga.kvack.org (Postfix)
	id 94F006B05B3; Thu,  3 Dec 2026 21:27:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9000A6B05B4; Thu,  3 Dec 2026 21:27:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83CFE6B05B6; Thu,  3 Dec 2026 21:27:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 557076B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:27:08 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C67D34023C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:27:05 +0000 (UTC)
X-FDA: 85504713210.05.0C9C21E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 30EE31C0004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:27:04 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GAdspGGr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796351224;
	b=TLQKgbut40DV1EofG11f32YjuSlCgKLr8GRAZMJI8QlpplLWNWDQBvTcOOxWTp2h6OuVUR
	mzIzUNc1/92mVD6+i9M5LtrekuGM70eUWeciS3LbSTKUoTP3g01tNk2hTeQLseUw8ILRyP
	WXxTqWkJpOqaZbkTL/8eyJytaibjeKQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796351224;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xL28kGMcgSsaJNrG77D6OSESgkYQDJaljK8FDvzYktE=;
	b=cImuDuLwTWz0JjVXPcZKhFXwZIIlgsxJVHpfLN3kIKwi/wW68VCalN/ac4IymQCTt/IkZK
	BllG38R6QwcXRrbwxXtTPDLxg/7efRZmYxP2Y2GLQLNi6uu0ilpBECrIZCNDXMzOq/p4BT
	jCnrXyo9fR4ANLqk9hDqUB6mjj//nEw=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GAdspGGr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D75D061354;
	Fri,  4 Dec 2026 02:27:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7981F000C2;
	Fri,  4 Dec 2026 02:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351222;
	bh=xL28kGMcgSsaJNrG77D6OSESgkYQDJaljK8FDvzYktE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GAdspGGrKgXwJddFD+KhnsXTFDk46228KEqrcRbT8x1rGT5w3aN5NcKZ8C59pdxjB
	 MWJByWBSo+xQ23W4eUiiX2GAzkLHJwPcIHmLmj4ydEPev3hIPTUNtBaV7yIea/fT6k
	 B7z0+D14D56qUf+xD0DaifSW1XlEU+CHWTTD/jXPUbVhXETPWFj895L3eKygceddgO
	 n7whT3JtaV42aU1IA5HQRf1gIykYXP6biEB86NRbgaDyYwCnKU+1E6jaGX/pfM4TVD
	 vyMZrX2uG2Ywka0oxEEgENxlzaORO/RyC9nl4b4RGpH7YJL8lXLHJHWNwS2qhqxDqc
	 UIfvb6OhOjrvg==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Kyuwon Cho <kyuwon.cho@skku.edu>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/paddr: prevent address wrap in action walks
Date: Thu,  3 Dec 2026 18:26:54 -0800
Message-ID: <20261204022655.740410-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204015323.739742-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 30EE31C0004
X-Stat-Signature: urnybad9qh3nbf9r9pmd9r33m1ycd75e
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796351224-497149
X-HE-Meta: U2FsdGVkX193RqOgO3ey1V/yM8nRtgQiHn9x5WgCHgLuVEyk0RVfcTOfKsAvjUuX9r76+qmgaVACWPPSnl7E2URICkDs/zUzCKbBoik971BKh7lVKdtW2kl2TG6mtj8cILIov3C8s5wv0nFXlULZmrnY+OYqR+jpJidnRcVJZo/HhkJOqliXkOQq0FBq6rSpAQkpvICaZrwRhxJs8DvXzfcg92H8l7QhW6BgWg1Bp4OYj/q7PLPatzGc6t1V893fZp/12zTI+NtPpcJ47m9pgeIoRqjYSRnAw8XjLhXjIdwf2p9z28F1ir2pHIeSnn6ztYpMnFFOOoVAsfPR89+sAElDTMRgxT3QqgMyRS/gmNY2HhVzFxgF3p6pA7GyyXzVaxkUQOMYhae0GXarKz1L4T9nTtKeoAWa3xmGlkoqI3L61YLn9PBCfbp0yzyQ/9VqvW9NAdn97qnHRcGGulDvvIbMOMM8pbEFS9nojQGQDyvB6ojSLyH0FfUAFi63O+rmLYiMHVa4aqJ9SKdBcRZNQxkrvD2FZoRogQuTUnC3BV8ZCpp3845Spg1+2YE4+Awu6PQdU05VsLm090Y0nh0LUz4auw69jJBhCa9mPhGvrX761HZlgLAAROp9XUHozyyI8mpY8LGs2SuxHJH1OTuG9nmPxxXr16YedgWtHI9Oy9J7DI8zJIJAjB32CUbFMh62tjmc4nvmwzLYStzZb7jiLJj8rwd6UoLiu43aiReOWJDA/BuNdQP4JJ10NpRCgXTD+fSh51vwXwQZ12niVaLDmgnLyeomTTcLi+/Lda5zwulHQ7PzH5HDF5q5Uv/FBNAqK5wlk2ZFkrM8Pb9kKxjA6XGbNQdUXhz/0LmBlR+sq0KzZASNwvLx5wh4u9/L/evJxX4N0vpSFN/I43OqTtC+BqV0fFLLo3xNVXyTChED7uz6m7BJiSi1u2zVbgKZTdnPcSNtVGuawoQDRCl+d8D
 RLyTF7U0
 N03ghC+Lizx1mQ+YMKalfU4fPCCVAW/ZJlB/ETOyVwGVLhBmC7EXT+hME1TGR68TnFdj4pU+EVxukBnPk82SktFzTEGMr2EOAxnrceGpYZibMrh3ZvC/DU1QqQ171aoCzynGl27l4ZDLLPQdOzA/8pSvF/WhciFEf3yvQdqp3D6Cd8PUsYhJgUHbGXqES5BmqdFuwLcLQndCwCjD2HdUWFodHVn4ANRmX9arFS58o80sBJ8MgHnNaMjqWL49gZGCTdNdseGLjU59KcpR0ciIIkU07TzMQlAvATGGC15Gg56QPLnJeX75SshRBPU6RS8cVE7t/T34M4rKAWcXj/uh+T23QYNxt2mZBLV8yi4gPHyeiIv+QRXW3U2z6SLou3yh85pDowe4+HD3BRgjLMtzcKC0npRmf0wz9aEeNZq+afD+VxCWp1RjWrlPdQ13n0K/fiNtAf9B0ZjuGrRk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu,  3 Dec 2026 17:53:23 -0800 SJ Park <sj@kernel.org> wrote:

> Hello Kyuwon,
> 
> On Fri,  4 Dec 2026 01:43:55 +0900 Kyuwon Cho <kyuwon.cho@skku.edu> wrote:
> 
> > The physical-address DAMOS action loops advance their cursor by PAGE_SIZE
> > or folio_size().  A region whose converted end is near the maximum
> > physical address can make that addition wrap to zero.  The loop condition
> > remains true and the DAMON worker scans almost the entire physical address
> > domain.  Control operations such as damon_stop() then cannot complete:
> > 
> >   INFO: task test:117 blocked for more than 10 seconds.
> >   Call Trace:
> >    __schedule (kernel/sched/core.c:7437)
> >    schedule (kernel/sched/core.c:7529)
> >    schedule_timeout (kernel/time/sleep_timeout.c:75)
> >    wait_for_completion (kernel/sched/completion.c:153)
> >    kthread_stop (kernel/kthread.c:760)
> >    kthread_stop_put (kernel/kthread.c:781)
> >    damon_stop (mm/damon/core.c:2207)
> >    kernfs_fop_write_iter (fs/kernfs/file.c:345)
> 
> Thank you for finding and sharing this problem!
> 
> > 
> > Calculate each converted end once
> 
> I agree this is a good optimization.  But not related to the abovely explained
> problem.  Hence shouldn't be a part of this patch, in my opinion.  Please split
> the change out to another patch, and post separately.
> 
> > and saturate every page or folio advance
> > at that end.
> 
> Makes sense to me.
> 
> > Apply the same cursor handling to pageout, LRU deactivation,
> > migration, and stat actions because all four use the same open-ended
> > addition.
> 
> Doing these all in a single patch could make it difficult to backport on
> certain stable kernels.  Could you please find 'Fixes:' for each of the four
> uses, and make patches for the each fix?
> 
> > 
> > Fixes: 85246435b249 ("mm/damon/paddr: support addr_unit for DAMOS_PAGEOUT")
> 
> I think the fix patches would deserve Cc: stable@.
> 
> > Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> > ---
> > The issue was found by an LLM-guided test generator that we are
> > developing as a research prototype.  The reproducer configures one paddr
> > region whose addr_unit conversion ends at PHYS_ADDR_MAX, starts a DAMOS
> > action, and requests that DAMON stop.  With the patch the cursor reaches
> > the region end without wrapping and the stop request returns.
> > 
> > Found and tested on mainline fe6ff8d5d675 (v7.4-rc5); the patch is
> > against the DAMON next tree at 88b4c437ff4c.
> > 
> >  mm/damon/paddr.c | 46 ++++++++++++++++++++++++++++++----------------
> >  1 file changed, 30 insertions(+), 16 deletions(-)
> > 
> > diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> > index 2292f0d1aca9..cb67e0cd657d 100644
> > --- a/mm/damon/paddr.c
> > +++ b/mm/damon/paddr.c
> > @@ -36,6 +36,12 @@ static unsigned long damon_pa_core_addr(
> >  	return pa / addr_unit;
> >  }
> >  
> > +static phys_addr_t damon_pa_next_addr(phys_addr_t addr, phys_addr_t end,
> > +				      unsigned long size)
> > +{
> > +	return end - addr <= size ? end : addr + size;
> 
> I'd prefer having safe case first.  E.g.,
> 
>     return addr < end - size ? addr + size : end;

Thinking again, end might be smaller than size.  Maybe below?

    size < end - addr ? addr + size : end;

Thanks,
SJ

> 
> Could you please use that?
> 
> Also, as the code looks intuitive, I don't really feel like this helper
> function is needed.  What do you think?
> 
> 
> Thanks,
> SJ
> 
> [...]
> 


Thanks,
SJ

