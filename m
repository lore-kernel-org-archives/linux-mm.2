Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5BFC606A326
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 12:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=ej4S75g/
Received: by kanga.kvack.org (Postfix)
	id 101646B05B0; Mon,  7 Dec 2026 07:14:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D90B6B05B2; Mon,  7 Dec 2026 07:14:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F31326B05B3; Mon,  7 Dec 2026 07:14:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C355C6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:14:45 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 15F881C440C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:14:45 +0000 (UTC)
X-FDA: 85517080530.28.EC59F10
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	by imf10.hostedemail.com (Postfix) with ESMTP id 1030EC0017
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:14:42 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b="ej4S75g/";
	spf=pass (imf10.hostedemail.com: domain of peterz@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=peterz@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796645683;
	b=HhHE0uqAiMMP3Bd0O0mmS6NvxPSpAEGj50vDwB8OP0l3HRXi53jctSKenjZyrw/3Ri9C9y
	uAvAZYAPJq29kFw9bn1W3t8drkqj7L7sIqrNTAEFTqWZYjiMpiiRQTBf9R2PXgMuWxCf52
	8r5bKlsYP4lxhOZnS/iOsyAT3jiQ+u4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796645683;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J8Z6BtcCIvUziVZFhMk2QNa6etOuOaylkwOHLAW16bg=;
	b=uubb5iwwhnJ9VCuko2TbBKK7OP3DM435QBLdLBkjMK2Vbb3vUicWOQQTkbJD2hRaZ/fjiT
	QKSZMr21/RRpiLkNW8pCJgYiqjrwwJ96z8j3XiUvEJzPK0F1dU3KaCXfpFc5TIeNHAhcru
	t4qxfDzNyNOW4UQCKtg1b0Tw4uYMa4s=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b="ej4S75g/";
	spf=pass (imf10.hostedemail.com: domain of peterz@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=peterz@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=J8Z6BtcCIvUziVZFhMk2QNa6etOuOaylkwOHLAW16bg=; b=ej4S75g/GWY3wmcPVo918XdfVy
	my0F+Y9MiLeddAw8hhyox5zPGLVhPZaPxJ+t6MPfRyQMzfSrqpN1YhhlaFJ2ueEPttOSKkdLz4Gl0
	9nfLiXaTncZ5waAIlbLj2/2L8DAIdzhN+Qsx3DRLJ/mIwxxg7vw1q0LHb+uD0i/uWfq0ukz2LDy1x
	bHI2Pv1pfTIn1zRJSMIkFkqWOSwTAFE0WIfHPY8O05vnUI6eDJUQ/KLfvv65eyLZc4QjaPgONcPBQ
	LJVzyosiRX+w4xyMCU3ksEQpczCgmnKLJLavTfCkOaSuRlyjR6cSKVRMdfAj69WCdtVm47mm69Ryw
	wLRWq+Zw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXbv-0000000AjfL-1qC5;
	Mon, 07 Dec 2026 12:14:29 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id D80A6300178; Mon, 07 Dec 2026 13:14:26 +0100 (CET)
Date: Mon, 7 Dec 2026 13:14:26 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>, Tejun Heo <tj@kernel.org>,
	Vladimir Vdovin <deliran@verdict.gg>,
	Gregory Price <gourry@gourry.net>, David Dai <david.dai@linux.dev>,
	Balbir Singh <balbirs@nvidia.com>, Lee Trager <ltrager@nvidia.com>,
	linux-mm@kvack.org, sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] sched/numa: Don't act on stale NUMA placement state
Message-ID: <20261207121426.GP2668564@noisy.programming.kicks-ass.net>
References: <20261124070011.2498455-1-arighi@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124070011.2498455-1-arighi@nvidia.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1030EC0017
X-Stat-Signature: p5ne3zkdadbc7xs41t8998t7u9sr4fxd
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796645682-73309
X-HE-Meta: U2FsdGVkX1+YEL0f77+AoScE4qLp50M5TlqdJ172ztCsV9heTiizIu67uAwfBWCxjpB9uLYutTzkVa3sR3WXZu+Hh2kC6NrJ7oq3oDWA6yiy+LL1bJO8MhMsgOHPABzE9Rsblb2WdauEAwgq0Axlus19/FSJrK7hYAkmZiqj4cFJcKsMkHNFsh+Fm/aJA/nCDDUVXxQtiPGzg8kjJUys0tZIikPDqpWCWQTh6gybryLx9JpdEKxvSsF3Wbb9PupM37YP6G0R//wdu96mNiuwv+s0ANeWEPhbrUxxoEERf82IQRqJ5vdlym0ggIjRcL210fQ3bW+pwHAWXiQrAsGl0YoR13tj1w2JOJIIfXqk19xOPr9OoNHeVS2dYsqWYYpuuBwaXqSFjy985x5UDE+JOcapZK0uJqRKgBFfsM16RZGilIyR58J8OfFcje5b7G7J396fvU4U40jC6JPUt19csXP0eBaNthDRezRlNkcMzfy9/mRH96KRg1ZSSn755DeXcUWlS0jQMUqozp/QTMhzls2kb8wUQ0T+Gw8mRp/qCzifXI9MVU2Q5VqHEERMAYSdqD0HbIks4HXft0B9PGI7oD7Ev2txOeAdf04eQbh8khj2PYdK73zOg2O8X2GO7Rh0mrCP1FnvsKDFZ0HP5d+Mw7P4+E/9nT7DZ5/pnRsQZNR4vOdHBwZsErsW8UHaegZkhGjv481+9EmW5fudBkP8xUOZMkG/Qv6IeO4IKyTSUNeLcedb9FleH1AuI3RDIc/gRNaOf4yobgxdX7NoQJphTA4932Y5CUoh2mjR28FCKueRz+luCBbH8yzIJ3imbs6qtl54a1vtUWGLKtqn0F6LA1Gx3axKD4SdhM8FOOWIheuOyYTk0YL0C86+L02f6zAfQKDsJ9Dh/szyO9NLtl8HSg+kAgLd9DJjQ8QPG6wAVqXD8HuIP2JhhVqS0PIKLNZFMT19F7CWOsyZM6WTyCL
 7D1AWqsh
 Q9aAwtRxPwRgSS8DP5IFT7jkzSNrERzdftHEYRzV8AbOVUpR/j9BZAzWUhTU3E/+EhuafYg/DIXXVwVhI6Y7mOY0StO+adfNfxIiAviPVUIrpo9n8uPLyllOOembOCyFoNicR3E5tDXiuiOXjlgkaVb4KGq1kPQ20H3K2+QOFeBO/K3oSvNICHj8TM+j8xdR4kVC1oTjCBTnlfnI8Dn/FJ5Wxq82agvP9+eJGQ67Evfi8OSvW/l360vtiS0keaN54AAuMB8+ECQg8qTuZnPI7uAe8Bsh0Ka/UeL63mlXaaeBr0socRSPn/G/DEhI7zTWfxGNv/l6iQQAcvBuXz477l/fSiqdGv6CZLEeWzP5ve7ctyYc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 07:59:06AM +0100, Andrea Righi wrote:
> While working on NUMA balancing support for sched_ext [1][2], the review
> pointed out that some of the NUMA balancing state a BPF scheduler would
> read, p->numa_preferred_nid in particular, can be stale: NUMA balancing
> stops updating it when it is disabled at runtime, but never resets it,
> and parts of the fair class keep acting on it. The agreement was to
> clean this up first, and then build the sched_ext support on top [3][4].
> 
> This series is that cleanup. It has no dependency on sched_ext and fixes
> the fair class on its own; the sched_ext series will follow on top of
> it.
> 
> NUMA balancing maintains the task placement state (the NUMA fault
> statistics, the preferred node and what is derived from them) from the
> hinting faults. With numa_balancing=1 and 3 (NUMA_BALANCING_NORMAL set)
> all the scanned memory feeds it, while with numa_balancing=2 (memory
> tiering only) top-tier memory is not scanned and only the folios
> promoted from the slower tiers do.
> 
> Switching numa_balancing at runtime doesn't reset any of it, and:
> 
>  - with NUMA balancing disabled the state is not updated anymore, but
>    find_idlest_group() and the fbq classification in the load balancer
>    keep using the preferred nodes, as they don't check whether NUMA
>    balancing is enabled;
> 
>  - PTEs armed for hinting faults before switching from 1 or 3 to 0 or 2
>    can fault much later, and still update the placement state, migrate
>    the task and migrate the folio between top-tier nodes based on that
>    state, as if NUMA_BALANCING_NORMAL was still set.
> 
> Patch 1 gates find_idlest_group() and the fbq classification on the
> sched_numa_balancing static key, like the other users of the placement
> state, and makes task_numa_fault() drop the leftover top-tier faults
> when NUMA_BALANCING_NORMAL is cleared, keeping the faults of the
> promoted folios.
> 
> Patch 2 does the same for the memory side: should_numa_migrate_memory()
> keeps promoting folios from the slower tiers, which only depends on the
> memory tiering mode, but no longer migrates the other folios without
> NUMA_BALANCING_NORMAL. It also stops a task_numa_work() queued before
> NUMA balancing was disabled from arming new hinting faults.
> 
> Patch 3 fixes the choice of the swap partner when NUMA balancing
> migrates a fair task: the task running on the destination CPU can be RT,
> deadline or sched_ext, which fair should not move around and whose load
> average isn't updated. Only pick a fair task as the partner. Vladimir
> hit this with sched_ext in partial mode [5], and Peter suggested
> checking for the fair class rather than special-casing sched_ext [6].
> 

Thanks!

