Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0334A606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 01:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hitachi.com header.i=@hitachi.com header.a=rsa-sha256 header.s=hitachi-com-20240118 header.b=bu9jPMZQ
Received: by kanga.kvack.org (Postfix)
	id AE7CA6B05B1; Sun, 29 Nov 2026 20:53:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABF5A6B05B2; Sun, 29 Nov 2026 20:53:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AF416B05B3; Sun, 29 Nov 2026 20:53:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7A6FC6B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:53:56 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0E887A8687
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:53:56 +0000 (UTC)
X-FDA: 85490114472.24.662ED2F
Received: from esa.hc514-86.ap.iphmx.com (esa.hc514-86.ap.iphmx.com [139.138.45.249])
	by imf23.hostedemail.com (Postfix) with ESMTP id 991EE140002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:53:53 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=hitachi.com header.s=hitachi-com-20240118 header.b=bu9jPMZQ;
	dmarc=pass (policy=quarantine) header.from=hitachi.com;
	spf=pass (imf23.hostedemail.com: domain of takuo.koguchi.sw@hitachi.com designates 139.138.45.249 as permitted sender) smtp.mailfrom=takuo.koguchi.sw@hitachi.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796003634;
	b=0cDsW/8+of4j69qIAG4m+j67b6fRQj9ZFE1yFgfkEwyNu17ieGR3ALIJqTxqfeMwa3Elz1
	goLM0aw6rWlG+Rch7citfwpDa7ZlkEVRTFHuHhoCVPuImgVoNxiJMRzmZvr9Dotl2bpLtN
	joa8O8OabbJdo58UPNysn/S72beRpi8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796003634;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uzma+LlWDwPUXn6B0+LzO6Mr2YZxqdwQ/EqvqBcLJSY=;
	b=KM+RLbgQ1bu+rVQEFWkujVU2WQGJPcU/qPmgLDeTmHCKlmYkKMcShlkos+quK4kQuquLA2
	SjsRWb6bmnAfOQA2R46ZiUtZQ7xNUCaJ4SVEjyUR+JiV8kW7wos8gpS5wzbBvfOXOZsCcI
	nNWD6svK5qnhE3uuUZ04efxH/F5RA00=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=hitachi.com header.s=hitachi-com-20240118 header.b=bu9jPMZQ;
	dmarc=pass (policy=quarantine) header.from=hitachi.com;
	spf=pass (imf23.hostedemail.com: domain of takuo.koguchi.sw@hitachi.com designates 139.138.45.249 as permitted sender) smtp.mailfrom=takuo.koguchi.sw@hitachi.com
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=hitachi.com; i=@hitachi.com; q=dns/txt;
  s=hitachi-com-20240118; t=1796003633;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=jhqXCgT54JsDaOf14qZLPxHhwA7wc7RmfbcfV0ocBAM=;
  b=bu9jPMZQCpH1392GrMLFPyHIIVBWljw8HdSywLSEq5gnOjZdtpFj8hM3
   G1j7XtXcDUB6w89YaPk5qLF57HVsVw2FFfOFITT39DZ6WBHGoR90NcUC7
   kDkCUYbv6JkffR4zmpY7S/Y3TuV8E+pWhgTA5vhss6BSg6P04riqcdRBN
   s=;
X-CSE-ConnectionGUID: lowjWkh8T1GDtKZ4u7/TrA==
X-CSE-MsgGUID: gbpJiolzQmGwTtibFlSq9A==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="595222600"
Received: from unknown (HELO mlsv2.hitachi.co.jp) ([20.18.96.99])
  by ob1.hc514-86.ap.iphmx.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Nov 2026 01:53:50 +0000
Received: from mfgw12.hitachi.co.jp (unknown [10.178.97.249])
	by mlsv2.hitachi.co.jp (Postfix) with ESMTP id 7E010405169;
	Mon, 30 Nov 2026 10:53:49 +0900 (JST)
Received: from bandara-OptiPlex-5070.yrl.intra.hitachi.co.jp
 ([133.144.234.40])
	by mfgw12.hitachi.co.jp with ESMTP
	id XqaTxHHCl9Y0LXqaTxFT4C; Mon, 30 Nov 2026 10:53:49 +0900
From: Takuo Koguchi <takuo.koguchi.sw@hitachi.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: cip-dev@lists.cip-project.org,
	linux-rt-devel@lists.linux.dev,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Harry Yoo <harry@kernel.org>
Subject: Re: [PATCH] memcontrol: protect drain_local_stock() with get_cpu_var()
Date: Mon, 30 Nov 2026 11:15:15 +0900
Message-Id: <20261130021515.2135441-1-takuo.koguchi.sw@hitachi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261125151934.-RufHHEw@linutronix.de>
References: <20261125043900.3618611-1-takuo.koguchi.sw@hitachi.com> <awb6bJ1-_8zeyTYQ@thinkstation> <20261125151934.-RufHHEw@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: ei88wnufhnkf1cy878qh438pfqmohmjd
X-Rspamd-Queue-Id: 991EE140002
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796003633-114749
X-HE-Meta: U2FsdGVkX1/8tUseixMOf6JbCK1DOr3lqTyAgpdFsF/GTc9wukLMAOQKckUtXPhX0BokitPswoeNPRBt+bzMsKvnQ4NzKeZZTePP9sf00yKqrxu5FNxiXDcjefBc58hTLucWMz6Nmn+CHO+Asw/i/WpIp6k3KLq/VtN5rugaATSedY9tkPN+JL7PKedQmXaX/E+Nk8f6vEvjAZx32n2kMKLKirLWtuVxKHA2YVyRZbwUjK96m4fNUDmWe81yrWmOBV0ACP5Mf9lt9nomJFrm6EpaTZdGFcwCeT6lXncCHLHiBvT725brLCphrFafxNTNxs9UYI5f9wA+lqQUy6zneVGUGaRGeck7QDLlpf4KzOXWPJPhhd9LRMEHGlBLJrcqp3Rgt8lFWCDyySfrD6SMyS0/J+7/DItMAMPTJfaKWwNVSBrnz5DlVSOU1Wn7s8sxnPF4Ewg/SQg4R8to62yd/C0ICP1B43BOKY2g458wdatK73SBhnE+o7lXyz+BKfhx3606ojFFo75CWP6Y7cvuKfJdIDFvZtt1wxoHzacmBD5Ws685pu2kztCwMjhUe0jIlb1f9qFbvldrFg7WNm8/8eFfA/ioklAAJyiRU2YCE3LfWWmXCYHplampIYwdExgW/BE1y9eo8TA5WqXsrVgfB6VXZjjpwgcBPmS7kkbMBdy1yRutzZdYq027/M82ZNM4Ri5Pa7Bb3sn1oXIYOQ543O6QAu5cTi6ctn5fyVrSeXZnyk6hfD28OUeHvGrn5sWV2WT/2PeHxRx+ksjd+aNrtEGmb03xwrTLbfnu4CGYs6SzDc02vhFEwCUyCurJdSYrIFZoo25lWYAFnFA/3ejBpUuT97gFKMHmDggcSMX/KJ8FaT20ZvP4oGJMgqBe2BniMS9OXUGSrRpFH9B6iuWFktkfuX+7bhkm3Zn3Z2mOkwIktjWEYIkOhjfaCNGI1dju+0Uh7bOWv6jNSLvD3/U
 F36flOEC
 BNKt26lclF7Nz3fmA+Gve0SlwcqMIIcp2qmxb+QHX0O1vwzogmxD6LhrueatYCmfCz4hm2YLwQ3GQWX7Ife97AMFG7QfN9DMCzfOAiwf0qNDJZ8I4Z6YMa/16ThD59WRw7b4pfU7T2iyZtQXzZPQMlDR/XlBy7R4EF4F4QL96m8+5Re5eETFr8HoiUZd0s9+oKCd76RWm8lqAVfdLKMk4AD5f5CLI+YqKSJZf/GqTG8YBWjXajtzeGsyX08YJ6FU0aC8wHNiQ5IXUw9gSg6cClk8rR7pKN+C/Z0H3tFDbFEpW5py5fCOb6QNNoszpAN0iEZAcXnLhQnXsDk1AHtBMuWr7YHyuzer9NT485hqMuqMGPlPzfUNVoI8pyNgCC/J1bNQxs3c+KZUA2caRw1iOMfvRN0HSqzcY2+nGOD8Tz92zK9OWDZKZaxdc4zyXsBlcQwirTtWq5jAPYnDh/tCiWRdWW5LyWvDgUYKPV89Nje7akiN+dTSu+gZVBHmRvFxYmkirHtGJO3mLFgalUwpqUAPVEW988x6aofhODNhZeFwu1sA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

> This breaks PREEMPT_RT and is nonsense. this_cpu_ptr() should not create
> any warning here and if it is then something else is broken.

Sorry, my changelog was misleading. There is no warning. The problem is
a race on the per-CPU stock that corrupts the memcg counters.

> There is no need to disable preemption here, this is invoked from a
> per-CPU worker.

On v4.4-rt it is also called directly, from drain_all_stock() for the
local CPU:

	curcpu = get_cpu_light();
	for_each_online_cpu(cpu) {
		...
			if (cpu == curcpu)
				drain_local_stock(&stock->work);

This runs in the task that hit the limit in try_charge(). Since
6026be2f750c only get_cpu_light() is held, which does not disable
preemption (on our !SMP board it is just barrier()). The per-CPU worker
is pinned but preemptible too.

So drain_stock() can be preempted while another task on the same CPU
uses the stock through consume_stock() or refill_stock(). drain_stock()
reads stock->nr_pages separately for the memory and memsw uncharges and
clears nr_pages and cached in separate steps, so the counters drift
apart and the stock can be left as {NULL, N}. On our 4.4.62-rt73 based
kernel that ends in a NULL pointer oops in
page_counter_uncharge() called from drain_stock(), on every charge until
a reboot. On v4.4.302-cip115-rt63 our reproducer shows the drift within
an hour; with the patch, it shows none.

As for RT: refill_stock() already calls drain_stock() with preemption
disabled since 8f3f54d23507, page_counter_uncharge() is lockless and
css_put*() releases through swork. With CONFIG_DEBUG_ATOMIC_SLEEP=y and
CONFIG_DEBUG_PREEMPT=y I saw no splats. Is there a sleeping lock on this
path that I am missing?

I will send a v2 with a changelog that explains the race and a Fixes:
tag. If you prefer a local lock covering all the stock users, I can do
that instead.

Thanks,
Takuo

