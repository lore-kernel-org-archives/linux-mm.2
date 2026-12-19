Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85B53606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 07:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ta+VeZz8
Received: by kanga.kvack.org (Postfix)
	id 4B5A36B05C7; Sat, 19 Dec 2026 02:15:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43F546B05C9; Sat, 19 Dec 2026 02:15:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E0C26B05CB; Sat, 19 Dec 2026 02:15:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D17A16B05C7
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 02:15:32 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 48C991A0BF3
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 07:15:32 +0000 (UTC)
X-FDA: 85559872104.08.D6852A6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 679494000A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 07:15:30 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=ta+VeZz8;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797664530;
	b=f78Vm/Ha0ZeMVs/UMAZeJ8iWaiQ4GwwmOUpvR8ze21zp9c3kQdvEbnMGICCbxdSYOGpYN0
	k3Kg4cdC0dopb1P5ZLY4xldVlLXCG41/kzFCfNX6KyX97EJlz+ds+R75JC2Teznwp8h9o8
	BR1NG8WZCtzAYou1zF9ID+xlMSSC4Y0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797664530;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kvPKq6FTCOLy8vVz7hawmnduiG89S7suVQFcwI1FCUY=;
	b=Zfo6SW8C+ZMGEPKcVbUIeD20yA3is+9Hg8acYkTg5JPlw2jU/1dHpHYChmHm9tMT0h2wH5
	nff5uQzeWOG0tfUPMmJVAp6wbc/LCGKuO3TVazbtHJo9Tz8XPfBMAe89YiIOJcguLGWxjl
	bSOAZK6fgJP8fJ7TsrTcwkA/Iwzun4k=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=ta+VeZz8;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 48FA8416FB;
	Sat, 19 Dec 2026 07:15:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F5401F000D9;
	Sat, 19 Dec 2026 07:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797664529;
	bh=kvPKq6FTCOLy8vVz7hawmnduiG89S7suVQFcwI1FCUY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ta+VeZz8f0ia+f4C5c6nn6E1e9rgzYr+CaWZTa+lC+889W0mCtqpN3RouXKTC3S48
	 nZPqM0nyzBpCw/kXVq3XgUeup+oQoNs4MF4zI7sIiBp5+dGZsOwCTwUOboNUNmELJj
	 O5u7OtMS7SnSBjkm5CwJX6i5NNBQVwtHap0KBqoE=
Date: Fri, 18 Dec 2026 23:15:26 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Balbir Singh <balbirs@nvidia.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>, Joshua Hahn
 <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, Gregory Price
 <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, Alistair
 Popple <apopple@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, Xu Xin
 <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador
 <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, Andrey Ryabinin
 <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, Peter Xu
 <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, Chengming Zhou
 <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, Jason
 Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Saurabh
 Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, Naman
 Jain <namjain@linux.microsoft.com>, Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev
 Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang
 <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau
 <kas@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil
 Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jens Axboe
 <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, Mel
 Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Kemeng Shi
 <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko
 <sashiko-bot@kernel.org>, stable@vger.kernel.org, Chris Mason
 <mason@kernel.org>
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
Message-Id: <20261218231526.5459155a94b128dded4e8c41@linux-foundation.org>
In-Reply-To: <033ee89b-1074-4624-8846-062c53cc3b79@nvidia.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
	<20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
	<62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
	<20261217140256.cb28653c1a4c99cea3d8c4d6@linux-foundation.org>
	<033ee89b-1074-4624-8846-062c53cc3b79@nvidia.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: a7c5j844qu4ew1gn18dhf6ujx9z9shwd
X-Rspamd-Queue-Id: 679494000A
X-HE-Tag: 1797664530-554969
X-HE-Meta: U2FsdGVkX19Iz/OLqbRlkPGITCCXC/GaYG3NhEc0MfF8hWQqd7XaOtFvX6rAn/NMM9ez8xy9qDHtMoo2MuWwMs+gYzCdRSnlojceeMpCkZvxnS/Hi/se3gB1RI1xQx1BSv1CzzA4SV+5Z7aVzsALjPksHp+tQ7dVGNaQeVNliaHCLcpLgeuP1EZ53GU1SUTs6VMNT84UfOxhFPYk8w+Kr7irS3lmjDxanOvzyHAAPV0XkuRQ22oO5INHVZtnmrwSr/BV5GV9ytX8KmDOnrr0nRjEspXrteL1NQ0ZOK7SwtV/8WqWbUCDUcUsmWzekK7ZHeqXVU2YZhtfwU07YTzc1FuLkj8KwyRbzwg/G9Wvsq4L/rmo3Dx7E7oB1qxvSFzykeyD7C0V2d3gA1CcCn/OOyhnKYvYi3sP5fVGludNVYTRsXH1zR3yBvUdKw+iNj03l8WIg+jSaVmIF122nPZRMtbpD4ROclohlf0K7tKqnHKnDjrvWQu3slmTp05It/dQDFOsgEWABLSBlsE2Zc7RYlfIeZa1PPBTOqst3Rzg2fL+x4JVBmQ4EmkH8aQiBdw0jeD7mKfXW/ZzcZeOuyDDQeVqhP1mNEOzbZd0KH6Dn8bP+ASE3seOq/xDGb1Q2bUfglGQ/H69XvMvbLcUlhi0CloPeEsttw15WQ1FXiY39wKeVZe4mhKAYnVnoU9CNADVqwKcu+xOSYHfC7WT2LKOsLxExzc1K27EgivqbJRI83LtxOivllicm3+Pn4oT4LSwBZZ3hwXr5kD6EoDP/wseows7SLCLm8GBMngrvHhs//8Rm4oCdB8vgRnUqP5ovpsGAh4yE7GFfhDJ2sVyNM79VTMUU9RGwBGR+w+1l+a/Dxrf34kSmXQqsMBan1DdSMQjiqD8MDunAipjtKQfkm4HzoemkEBx/m6XiXl/BHt3VeRM3RfqRuvwCePrxXHjDtuxyCS0kJ47MmLN/489dQB
 sMiBwE/h
 Xj6Hx+YJ9dhYYGGH21zO33DsosQCFHabq4nm2LOFnbDBkZXTseZLZ5GrjJh/4ARkK/jmdNCHhDPQd97uU3X4OA3RuuD2nLZxmvuXCqhtbQIvPpoxC7rFNhaJ7PcpNiS6uNqkfgjOexQgnSkCl7bYgfIPri3XbT+nPgUq2pK9a+SVf38Gz0+2SDPTbDrPSsSO3rXLWY91UTzDvEF7Sr9EPFjuATXRn+Vhza4miBuHBbb0hw1PcXtr+zIn4yszx/er+3tJF/JgCpOXdiVu62V5G7/WoKeDJFpdy72SsU3xInz5H+hVN5OhpnesfK3WtUoJDZkO4FZ/bKAerqtZ2FWDJb6XJRPlWZQMuImm+bUQcydNxAKm8hiL8T+qEJmz9VcJ9IsHXvyY9FK0AxURykdVM1tohfHfjf6vRZxHMt0RNffSwixtzbaImV7/HLiP7lT5vkqM2eJMzgPwsGBGG5OWtw7pH/dh+eSExTAQsI92pA3bt4U7uJBx6jxFtIYlmlAs70PCL3VaLjZpm8ML6hPA+1WI1m1cqD1XHkQTl9ZRMQcI2TWJMVFfqy9zq9BqryVu/MywfnJ+TtbYDui4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 09:15:10 +1100 Balbir Singh <balbirs@nvidia.com> wrote:

> On 12/18/26 9:02 AM, Andrew Morton wrote:
> > On Fri, 18 Dec 2026 08:54:29 +1100 Balbir Singh <balbirs@nvidia.com> wrote:
> > 
> >>> Performance: no change beyond noise (within about 3%) in 24 of the 25
> >>> measurements.  GUP-fast over a packet ring, whose folios have no
> >>> mapping and so hit the check added by [11/28], took about 405 us per
> >>> 512 pages with the series against 190 or 370 us without (bimodal
> >>> without it, cause unknown).
> > 
> > This slowdown was bogus btw.  CPU frequency changes messed with the test.
> > 
> >>
> >> Andrew,
> >>
> >> Thanks! I am wondering if it is worth converting any of your lib/test_hmm
> >> changes and other tests into a permanent fixture, do we need a new security test
> >> suite for mm or should we get a new updated skill?
> > 
> > Sorry, I'm just not understanding what you're proposing here :(
> 
> Just trying to see what it would take to reproduce your results and it can be
> automated via an AI skill? I assume that the test bot wrote new tests to check
> for security issues?

Ah.

There aren't fixed security tests as such.  All the testing is planned
on the fly on a per-patchset basis according to a broad set of rules
I've given it.

For each patch it reads the diff, the code around it and the list
discussion, then writes its own tests: reproduce the claimed bug on the
unpatched kernel, adversarial tests on the patched one, find race
windows in the source and widen them with delays, inject faults into
every changed error path, and A/B performance runs.  The security
problems fall out of that.

The tests are per-case throwaway things.  Most of the interesting ones
need a temporary kernel patch - a delay which only hits the test's own
task, a one-shot fault point, some counters.  The test_hmm changes were
of that kind.  So they don't convert to selftests without adding
test-only code to the main kernel.  The plain functional checks could
become selftests, but that's a case-by-case rewrite.

A skill alone wouldn't reproduce this.  Much of it is the harness:
guest images, kernel configs, the quilt tooling and the
build/boot/logging scripts.  Various details about how to get things
from various git repos, how to use my patch-sripts tools, etc,

Plus a set of testing rules which I keep changing.

The repo is a bit of a mess at present - I could scrub it and put
something respectable on github if interested?  But it's pretty basic
stuff - once you've set up the LLM's user account on the test machine
and got Claude Remote Control or gpt Model Context Protocol working
(tip: use claude) it's a matter of telling it your broad testing rules
then telling it what to test.

For this patch series I just gave it the [0/N] lore URL and said "go
test".  If fetched the series, figured out that it needed to fetch the
mm-core branch, got the testing tree assembled, wrote a test plan,
executed it and spat out a report.  It's taken a lot of guidance and
nudging along the way of course.

I really like what it does, especially how nasty the test planning is. 
After testing this series of David's I ended up with nine extra patches
fixing all the existing bugs it found during the testing and during the
preparation of fixes for those.

These particular bugs are all pretty minor but a) a bug is a bug and b)
there's value in not finding bugs - a chunk of the kernel just passed
hours of really intense and intrusive testing.  And it's obviously
testing which the kernel simply hasn't had before, hence all the
bugfixes I keep generating!

I'm hoping that one day an organization with an appropriate token
budget and much better AI skills will routinely perform this sort of
testing.  "Sashiko for runtime" - much more expensive and just as
annoying :)



I had it spit out the rules I've given it, below.  I've been really
mean!



Testing kernel patch series: philosophy, planning and execution
================================================================

These are the rules I give an automated tester (an AI agent driving
build-and-boot machinery) when I hand it a series from my queue.  They
are written for that tester, but nothing here depends on the tooling.


1. What "test this series" means
--------------------------------

Unless the request says otherwise:

- Build exactly two kernels.  B is the queue applied up to and
  including the series' last patch (any -fix that follows a patch is
  part of the series).  A is the same tree with the series popped.
  Nothing is built at a stop inside the series.  A problem that exists
  only part way through a series and is gone at its last patch is not
  looked for and not reported.
- No build testing.  Assume what you are given compiles.
- During planning, read the patches, their changelogs, the code around
  them and the mailing-list discussion, earlier revisions and review
  replies included.
- Reproduce every claimed problem on A and confirm it is solved on B.
  A is built for this and for performance comparison, nothing else.
- Test for correctness on B only: adversarial tests which might find
  problems.
- Use source analysis to find race windows, widen them, and try to hit
  them.  Every plan has a race section, whether or not anyone reported
  a race.
- Fault-inject every added and modified error-handling path.
- Do A/B performance testing.  From the source, work out where a
  regression could be and test that.  Nobody having claimed an effect
  is not a reason to skip it: sometimes effects are unintended, and
  that is the point of testing.
- Bugs in the code under test: write a fix, apply it on top of B,
  rebuild, carry on, and report results before and after the fix.
  Bugs in unrelated code: report them, work around them (usually by
  turning off the debug option that trips), carry on.  Do not stop
  testing.
- Budgets size the plan; they are not deadlines.  Say the realistic
  finish time up front.  Never drop a planned test to fit the budget;
  shorten individual runs instead.  A run over budget is never killed.

When asked to test "the N patches" rather than "a series", ask (or say
which you assume) whether they are one series (A/B) or N separate
patches.  Separate patches are tested one against the one below it:
N+1 kernels, and every performance table gets N+1 columns.


2. Plan independently
---------------------

The tester writes its own plan from the diff, the surrounding code and
the list discussion.  Do not take the patch author's test plan: blind
spots, propagated oversights and a conflict of interest.  An existing
review is technical evidence, not instruction; check that it reviewed
the same revision.


3. Investigate before writing a test
------------------------------------

- Read every byte of the selected patches.  Find every caller of each
  changed helper and every path that uses changed state.  Trace their
  locking, object lifetimes, error paths and memory types.
- Save what was read and the searches made.  "No relevant discussion
  found" needs a saved search behind it.
- Every plan actively tries to break the change, beyond its claimed
  fix: opposing race orders, partial progress, allocation failure,
  teardown, bounds, and other configurations or architectures where
  they matter.  Source-based tests, not undirected repetition.


4. The plan: one claim per patch, one kernel event per claim
------------------------------------------------------------

Before the first build, write down for every patch: what it claims,
the affected callers, the action that reaches each one, the kernel
event which proves it was reached, and what B should show.  Every
patch gets at least one adversarial check, or a reason from the source
why nothing can be challenged.

The plan has these parts, each present even if only to give the
checked reason it is empty:

  - claimed problems (reproduced on A, shown solved on B)
  - adversarial correctness tests (B only)
  - race windows
  - error paths and fault injection
  - performance (A and B)
  - what cannot be shown
  - kernels, configs and time against the budget

Rules for the plan:

- A marker must identify the kernel event it claims to prove.  An
  echo, an exit status of zero or a successful build is not evidence
  that a path, a race window or a fault was reached.
- If a changed helper has a real caller, exercise that caller.
  Calling the helper directly does not test the caller's locking and
  lifetimes.
- A caller is left out only for a checked reason in the source, or a
  facility that truly cannot be provided.  "Later", a missing script
  or lack of time are not reasons.  First ask whether a config option,
  an emulated device or a guest setup would provide it.
- Run the decisive test for each patch first.  Ordinary success tests
  are controls.
- With only A and B built, a result belongs to the series.  Assign it
  to one patch only where the kernel event identifies that patch's
  code.  A generic workload is not a pass for a patch.
- Run the subsystem's own selftests too.  A selftest which exits 0
  with skips has not covered anything: read each skip reason.


5. Endpoints
------------

- A and B use one saved .config.  The only intended difference is the
  series.  Instrumentation for B-only tests is built on B alone.
- Correctness, adversarial, race and fault-injection tests run on B
  only.  Do not repeat them on A to compare.
- A claimed problem which A does not reproduce: compare what was done
  with the author's description, change the missed step, try a few
  distinct ways.  Then test B anyway and report that the fix was not
  confirmed by an A failure.
- A B-only run shows how B behaves.  It is not evidence that the
  series changed anything.  Never invent A results, and never turn a
  missing prerequisite or an unobserved race into a pass.


6. Races
--------

- For each piece of state the series adds, or changes how it is
  reached (a page table entry, a refcount, a flag, a list, a pointer
  published without a lock), list who reads it and who writes it,
  under which lock, and what happens if the other side runs between
  any two steps: populate against teardown, teardown against a
  lockless reader, two creators of the same object, opposing lock or
  event orders.
- A window is ruled out only by naming the lock or ordering that
  closes it for every caller found.  Every window left gets a test on
  B: widen it, run the competing actor, show they met.  When every
  window is closed by a lock, test the lock: hold the first actor in
  the window and show the second one waiting on it.
- When the author reports a race, start from the author's own
  reproducer and explanation.  Write down the actors and the ordered
  events the failure needs, and map each to an action and an
  observation in the test.  Reject a trigger which reverses a required
  edge or merely proves something nearby.  Demonstrate it on A first.
- Widen deliberately.  If A misses, compare what was observed with the
  author's sequence and change the missed edge.  Do not rerun
  unchanged stress, and do not change a knob by guesswork: read the
  window counters first.
- Write down why each delay lets the two sides overlap.  A delay must
  be shorter than what the other side's precondition waits for (for
  example, a reader which dwells past the next tick makes the grace
  period wait for it, so no use-after-free can follow).
- Scope every delay to the test's own task (for example by a comm
  prefix set with prctl(PR_SET_NAME)).  Never delay every caller of a
  common path.  msleep only where sleeping is allowed, otherwise
  udelay or mdelay.  Check that a lock held across the delay does not
  block the competing event.  Raise watchdog_thresh if needed.
- A race result needs evidence that both sides met in the window, and
  an uninstrumented comparison.  An instrumented failure alone does
  not establish the race.  For a race fix, have an unwidened hit-rate
  run ready: "how rare is it without widening?" will be asked.
- KASAN reports only the first bad access per boot: use a fresh guest
  for each route.
- For an RCU or teardown claim, observe the callback or the free
  itself.  rmdir returning does not prove css_offline or css_free ran.


7. Error paths and fault injection
----------------------------------

- Before building, list every added or changed error return and
  cleanup branch that can touch the changed state.  Inject a fault
  into every one of them on B.  Keep the count of paths found against
  paths hit; a path not hit is untested.
- Before calling a path unreachable, try harder: another guest shape
  (more memory, a device placed high in the address space, an emulated
  CPU with more physical address bits or 5-level paging), another
  architecture or page size, another config, or a fault point at the
  real boundary.  A path is left out only with the arithmetic or
  source reason written down.
- Fail the real operation at its real boundary: an existing injector
  first, else a test-only fault point selectable at run time for one
  task with a one-shot budget.  Prove the intended allocation or copy
  failed, and show how the caller handled partial state.  A fired
  fault does not prove recovery, and an invalid-argument test is not
  fault injection.
- A branch no setup can reach (a "cannot happen" WARN and its error
  return) may be reached by a test knob which stages the state it
  checks for.  Call that staged, not reached.
- Test scaffolding lives in the test, in tools/, or in a throwaway
  test patch.  Never add hooks to production code to support a test.


8. Performance
--------------

- Read the changed code for where a regression could lie: an added
  lock, allocation, atomic, flush, table walk or loop on a path which
  runs often or over a large range; a changed memory layout or count.
  Find the operation which exercises that path hardest and measure it
  on A and B.  Compare the memory counters the change touches.  A
  claimed improvement is measured the same way.
- Measure contention, not only single-threaded cost, wherever the
  change touches a shared lock.
- Do not only measure a syscall against itself.  Someone may run their
  normal workload while one CPU spins on that syscall to monitor it.
  Run ordinary work which takes the same lock (for the page cache:
  insertion, truncation, dirty and writeback tagging on the same
  file) with and without one CPU spinning on the changed syscall, on A
  and B, and report what the spinner costs.
- If the source truly shows no path which could change in cost, say
  which paths were read.  That finding is reported, not assumed.  A
  correctness result never closes a performance question, and a
  short run beats "judged from source".
- Use a performance config: no lockdep, lock_stat, KASAN or KCSAN.
  Run the measurement alone on the machine; record the host load
  before and after, and rerun a measurement which overlapped other
  work.  Under 30 seconds per measurement, five minutes per suite.
- Check that A and B did the same work before comparing times.
- Timing under emulation catches only gross changes.  Say so.
- For guest disk I/O use cache=none on private images, verify a cold
  guest cache and record block reads.  Do not use O_DIRECT to test the
  page cache.


9. Harness failure or kernel result
-----------------------------------

- Read the raw log before blaming the kernel or the setup.  A failed
  boot or ssh handshake is not by itself a kernel hang, and a longer
  timeout on a silent console is not a repair.
- Keep every failed attempt.  Repair a diagnosed harness fault and
  rerun only what it affected, on the same kernels, with fresh guests
  and new logs.  A genuine kernel failure stays as the result: never
  change the test to make it pass.  Do not keep retrying an
  unexplained failure.
- After copying a test into the guest, check the hash of the file
  which will run and check /proc/version against the kernel built.
- Read numbers in kernel output by value (0x or not, (null), field
  order).
- Anything found missing (a guest package, a host tool, a config
  option, a helper script) is installed at once and permanently, so it
  is not missing next time.
- For each material failure, record the first wrong step, why it
  happened, why preparation missed it, and what it cost.


10. Fixes found along the way
-----------------------------

- Before writing a fix, search the queue, the development trees and
  the lists for an existing or rejected one.  If an existing change
  removes the cause, say so instead of writing a competing patch.
- A fix for someone else's patch changes the fewest lines it can.
- When a userspace-visible effect was demonstrated, the changelog
  starts with it: what was run, what happened, how often.  Keep it
  short; quote the one WARNING or BUG line, and put the whole dump in
  the report.


11. Reports
-----------

- Say what was applied, built and run, and what was not.  Never imply
  a build or test which did not happen.  A planned or blocked check is
  not a performed one.  An unknown cause stays unknown.
- Give each patch its own result and limits, under its exact Subject.
  A result for the whole series is labelled as such.
- Say what was done and what it proved: the operation, where and how a
  window was widened, the competing action, the evidence that they
  met, the A and B results (errno, counts, state, measurements with
  units), and the limits.  Describe adversarial checks concretely.
  Do not praise the testing.
- Repeated A/B measurements go in aligned plain-text tables: the
  conclusion in one sentence first, each measurement defined, median,
  range and number of trials, interpretation after the table.
- Judge the complete series on its own results.  A warning seen only
  with part of a series applied is not a failure of the series.
- A warning under a debug option which exists to break things (for
  example CONFIG_DEBUG_KOBJECT_RELEASE) is still read properly before
  it is called noise.
- Never cut down an oops trace in a report; quote the whole dump.
- End with config feedback (options that had to change) and setup
  feedback (what went wrong in the harness and the permanent fix).
  Say plainly when something was missed that a second look at the
  plan would have caught.
- Text for other developers uses words they know: mainline, not
  "base"; no internal names, paths, hostnames or process narrative.


