Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F4BE606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZHeAUpk6
Received: by kanga.kvack.org (Postfix)
	id 8AB806B05B5; Mon,  7 Dec 2026 21:34:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85BEE6B05B7; Mon,  7 Dec 2026 21:34:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7715E6B05B8; Mon,  7 Dec 2026 21:34:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5A3F16B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:34:12 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DE8581C336B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:34:11 +0000 (UTC)
X-FDA: 85519246302.16.182C482
Received: from mta0.migadu.com (out-14.mta0.migadu.com [91.218.175.14])
	by imf12.hostedemail.com (Postfix) with ESMTP id ED5D64000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:34:09 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZHeAUpk6;
	spf=pass (imf12.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.14 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796697250;
	b=SLKnEQ3tDDDfwNi5PErOuvhu26bIyjAiFfzrjRxrIUItAqPqziZT32/ABn82iDTwX6MuPC
	Wwza2T2n+3Muf/ErSHs6whySOs9xTkY2JRCSeIT3vnZ7glHCxdSKanpDS4Hm3NS3ivVrWJ
	LCBVj/aQ7wxNudJc4ekpDyD9yoXfi2o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796697250;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eE4rbZ30Fj9V4nflJU4pyKJgyzn6gXG7vArpd7/XALg=;
	b=8aNMnlupmjs3ZNHMJohax2aS382NvNRIyW2WMtAZBqf2EpyBXRkOLk6luuI+njFNb6CIIs
	jR/5ZFSkENhlAaNzGlAynWj+cbp/WWuDuhHuZSTnzR3vOj6EzoKZUBrZmmI35aHse6KiLG
	AyiScmeHDU7/xrsLrOfd0NcHTqmnzgA=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZHeAUpk6;
	spf=pass (imf12.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.14 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=mv/0Va2qH04jtyF49KSbZDRHUtGrOO5X95kjbhBuGX8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796697247; v=1; x=1797302047;
 b=ZHeAUpk6D4D77olr5ZGqV9iHI+Ui2hvMykUCDrkkJr1eeZcyWqOzDJfTv/Nb4n2rNWiz57k7
 LLgMzXrDsc1fcKVNzWvRCHrndUm8FgQsMt4sUvYukxRLZtbHENwgBH2ACsZh8R8F9uSC50Ik07r
 FsWq1otX9tii6a4IJF+N5Eo8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ce80e763e33370f6;
	Tue, 08 Dec 2026 02:34:06 +0000
X-Mizu-Trace-ID: ce80e763e33370f6
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Mel Gorman <mgorman@suse.de>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Kefeng Wang <wangkefeng.wang@huawei.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/8] sched/numa: Placement signal for memory that NUMA balancing cannot migrate
Date: Mon,  7 Dec 2026 21:33:56 -0500
Message-ID: <20261208023356.3798598-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179666974051.2841792.680661504294918838.b4-reply@b4>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev> <314B1CAB-97D6-4783-87A4-2069EC03A0D3@nvidia.com> <179666043235.2841792.13416252302668729373.b4-reply@b4> <CE04EB11-F03F-4C45-A5BC-F6950AD2B9C0@nvidia.com> <179666974051.2841792.680661504294918838.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: p8p89xya7ymdtidu8ycguybdhds6nu83
X-Rspam-User:
X-Rspamd-Queue-Id: ED5D64000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796697249-275466
X-HE-Meta: U2FsdGVkX1/k5aW7lf4AQ+uIEjaIkfmk9K+000vDxBOz7Y6+mPB89DkpPkp8g/oU+X9bAXsQmst/fCxZnYqvlhK3f7aD24uto+2FyiVIqCarEqr497owov2XzvDvXEgc5m1Mjjd+x0uHqUofFgZfUPOPRJDZvVAl8GwmnKCU4XSLXUSpRnAWqV0M2YD4VAjcjkOEhDkgpdeTBdL9mMij5XMG93ArAk5EbkLG3IvhWDRjPm86S52Hf914GWA9lm92oiu5F7t3090lwXLQsn8HJTKgg8urUE7kx79GDVvTq6F8YIXPOm54h5gXyC133BttKv2/PAs70+1sIDgrW3qAI9UOqkc3ZZa8oyn/LuE9BBwOXUIDA1vuGgsfD6q9WvD53iAv/Ocvd8BrThOllQ2rbA4FXVaRrJqN17htjVHNJNw9agqT6xaxB8h6ar/3SZoKnpsmqfjRnxMUl2HHAB7GuiAV9EjjPIICAl1mBi6sYDPGhLafVHU7rx7XGMrzfeD3zgM7IRoIUTzj7UEDpvdH7e5f++47IxWfW1KY85WbWApUy7uSfpDp6JbAdTv4AeSd3cUQvhBMTJvpwRizi0RaaDNb2eqmbltmsYRjJlFjUhVb/K6IQntW5y4wAo5vv+MAl0yVQRJcQxbNTdVPzGZJ3m/bFm2m8lkDCvjvaYNF2DHegsEu1B4wfY+X2CcZaDNBt+bnbZ6UCppOKot9khw8ipC7TGCx0m+RpNYUL+DFRM1JxQ0lHEvfeLCltKUtmxwVvud7UBqlFFFXXGgfZ9cJioKLHOtbpZfXeeWu35wDHMfJD1DBo92qMcfWLhRlEKn4dp62fiCX/JDcHHabO8nQkae86olzE0GeOE+XYf8bZETil2MwNqWSHnoIPPFZipS2dHntAxeOyAGX4IqTkctGR3iEHWemv2LvJVusc/QTLhqxRKwxPloz2JsuqIphXV5qvhyqueNGC8oT0mYz8KJ
 FN/L/Ern
 GqDFgrKXXFaiB9p0VwSlJtaEyPflTEIUmOwmV0xooaP41Xeohj1lSJB4fzZZF8y/WeoouxNv0gny41eR1FKlOKFB/dj7C2yKr2DoudFAAn+jd/OQZFJEwWXgZLx8Xk6A4HMKHWbCH+LbZhJZCoXN41ebynrMTd7tVcwJM/baNkmX3738KNGP40LcPHnUqU9a+23iStSzShJO5+ombVRPgCeTQ9EQ8JUXRCwe8coxehnXhAalkkW8oniZmRIY0zstF5wr+bn70qUmzSJTFpJpAEDL0SPWLQgDJ74wTkjQn4hGZp0MPLlIHaTiUFqPZDQzs228vWfizRbLZMmhBHaV/IUL/81Ulgw0evgZ76tjKR/DRan0Qx/1YcjmjklHS7GIYDuN+kZKfr+tGI9mIurQ/cQKK2KhjOu3n88wXsLx2+Yc+e9AKA4Uy7upC3VuayvL85tgp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 01:55:40PM -0500, Gregory Price (Meta) wrote:
> On 2026-12-07 12:34 -0500, Zi Yan wrote:
> > Maybe we can relax commit 03aa8e4f2732 to still allow faults on these
> > DMA pinned memory and use the faults only for task placement.
> > 
> 
> I'd considered the same, along with DAX mappings.
> 
> Although that might cause other performance regressions.
> 
> There's a lot of space to introduce huge regressions here.

Agreed, and that is why the series only reads accessed bits: no PTE is
made PROT_NONE, nothing faults and nothing is migrated.

The scheduler side is where a regression could still come from. The
samples can change the preferred node of any task that touches such
memory, as hinting faults would. The new restriction only applies to
tasks whose samples mostly hit memory that cannot move: they are not
moved out of the lowest NUMA domain around their preferred node, and
within it they are balanced as usual. In the cover letter runs, copy
loops over that memory, which want bandwidth rather than locality,
change by -14% to +0%, and hackbench takes 0.957 s against 0.959 s.

-- 
Qiliang Yuan

