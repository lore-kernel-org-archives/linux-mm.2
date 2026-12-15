Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BDB460A2604
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r7MKmNF4
Received: by kanga.kvack.org (Postfix)
	id 6D5C76B05B4; Tue, 15 Dec 2026 06:21:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 686066B05B5; Tue, 15 Dec 2026 06:21:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 59C6E6B05B6; Tue, 15 Dec 2026 06:21:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 31D136B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:21:17 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A6931A81D0
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:21:16 +0000 (UTC)
X-FDA: 85545976152.19.D7AE7F4
Received: from mta0.migadu.com (out-77.mta0.migadu.com [91.218.175.77])
	by imf25.hostedemail.com (Postfix) with ESMTP id 3327EA000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:21:12 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=r7MKmNF4;
	spf=pass (imf25.hostedemail.com: domain of bradley.morgan@linux.dev designates 91.218.175.77 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797333675;
	b=RlmsZOuaAxxHYeqng45UHD/qluG6Idm1HTqGNmpEjodWIr5adYpFpkmNNYJpx/+bHmdfp4
	p500Yk+DbfvcpcS9q25f+GmGNKPg8Up2EmpzJIvK8818lqfYkrLrGEJqZToL04X+prcMsq
	Px3ZdKPbV2wMCq8u/Kq4m3kXNQyFWVU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797333675;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=fPm8A5Gw4cwSY45Hhpv7qy4IIhN+HxNCq4bD2TRj5Zc=;
	b=siQDkW+r1RaJzcDdSM0aQerBWZM7pJdjsqfPDe05ciq9s+qhOBTg56VVvDfiDQwp7EI60K
	4vH1COWe7gbKDfiMnPlMKK4d9GXZ8ElrxahKX5KonpjPEeu9vaRF56f2pV1bz7emIckn5i
	qrmQY9Xs7gKgVmTvj1XqHGZPzbIIa10=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=r7MKmNF4;
	spf=pass (imf25.hostedemail.com: domain of bradley.morgan@linux.dev designates 91.218.175.77 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=FU9japItzURIOH5Xu9AAqs5AXaBl6drDlDfPRHCoFXU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797333671; v=1; x=1797938471;
 b=r7MKmNF4XSsGY5pcBwiqt5lMhphQ1vdAL7+at5hGY0zx7TsYtBHYTACqzS5CGjeANdmymTQd
 Obs5lU7xTD1GRPQICmTwDnrbRqOd2OOeZGYGNHs/EXzLy8anjiEpCmfM+zpE97X/3BdewF8mqHL
 m9c4h2hyI87TByDuhO9H6nA8=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 04c9716dcc03a873;
	Tue, 15 Dec 2026 11:21:11 +0000
X-Mizu-Trace-ID: 04c9716dcc03a873
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Balbir Singh <balbirs@nvidia.com>,
	Balbir Singh <bsingharora@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Yiyang Chen <cyyzero16@gmail.com>,
	"Dr . Thomas Orgis" <thomas.orgis@uni-hamburg.de>,
	Shuah Khan <shuah@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH v2 0/3] taskstats: complete TGID accounting and a lifetime task counter, v18
Date: Tue, 15 Dec 2026 11:21:06 +0000
Message-ID: <20261215112109.2101048-1-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3327EA000F
X-Rspam-User:
X-Stat-Signature: 9s79zqat946e8r3x9c7pdfheew593f1s
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797333672-655614
X-HE-Meta: U2FsdGVkX1/QjG0BFy8RjGtkfNTE5kyRGuHWT/f183RdVrSVOsn54WQSb4b9WnnEyVhsOY0Q8FhKK83Sz5wq+pQiXyfy72D3tX85ipiJgUSwL86/+IBkhxnYft6VlwYETfPRWEWa5Om7MBLmfhXTbDz0mt8VNl41f96lRW7AB7kHPTiKhriM/h3nCM7l/c47TgDbINgisswUUakeoWLeI7VdkNWxGQu6OVIds9XF0JuRYwOeQRHuqh4ivTao+XDC0duRGKSDDz0OldFEoyH09fY8hWnHnccXA45wB4j9/pXq89fAI5JUjQ6qYxn07bNFwtSZZr6lCaZr/w2eKZx1WOanhWpcjvR5MZZaYzKmf/7yctyd0LDoMY1dyRo0qMjo1bvkbZfXUwyXWarpxqdUxLLKbUwC/8OPWpGlLcslvMEPjY5DtyEeMtEYRxbIMHenyeV3CcQ4UBWmg2gBNmsMspmH70q8E8emwPp0kjk2U5kgk0kw51t3esSSnD7FeDboGhH5iuf7++JChzsVF2fHi9+ui+oVN0q6iuLUD6pmXjVA2hUUaM+AyrocxVzs19vLXo/mx0iCNkA8ZSD2TmjiJZ7XfsRfXvt2+Ty94wUlulH1sYv3WgZKIKuKN0DZH9I25DDkOO/l+rOlGE/15YqBB+aypHAJHB86UZiIMj9xmAU0lRReoh4bOwUOrTbIYk/dUi07yuIlEBjYss67kPl3wfsZDHWsUgq3Te6EEK2RaSTejqAEOujYcsluCvwPHEFf8PLNDU1dW9LIyxG5enXOExOkvDuxS8Pbef/vOIDVRYnY1J3o+hLAslpwKJ8EFjoa5vHskllg+qvWfGCni1NMEWOnZ+Q/gohreb0CUqkBaKSGoIwdEd6PRhilHiyFP+Vi0Y8yscqypeUwzq0qQXXgkv4fCUJSvap2op49SO3KsEDnkglmQvxpJYVvl+oDtFqWmwN3lUSUeXOHVXN4m8p
 EfuxoChP
 ZYYeqZMMmoKcdhGyvgMkprmI2Pd5Ht4mFzfAN4ABAs4Wnt1veU0gT5W1hpVXmhvZB+cRcvFTpex0pSR3USdRbJX4MSnaKpIcR5cbMyb+z8lJsKdTYDALzJspwe/6tFW5RgVidzu9ff3A8OsnOZoxur8HZcesrED7Cy1DjTGzMB8gSXYbIWXd5TUAh5gX0M5PZKC2I0a8ooYwUWfLATc6fU9oVPoeljIgPo+4cGr9Im8At3llpDOgFLO78eEnatP+5s/wYeM7HbD7FGBPE6wwvkchppSrhSRz8hZsNCYQ04xwY5bqWxBquqCvMbiAAOfNlylK3SeWntf8ElXa6JItMqxORYgPHCM4lJ7trrRu8sRBBGZF0fmq0S6beIf9jdEqX77TUUhsiWIfz2+SLVWIu1gekXLSSS43bU1ljQvskFfdnu+LFuioS1BrkpjO21fwdMIKn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

akpm, Balbir, Yiyang,

V2, accounting for the review on V1.

Balbir asked how threads that already exited the group get
accounted in the remaining _tgid fields. Dead threads are counted
once at exit into signal stats, live threads are added on query
into a copy, the live scan is never written back. So nothing is
counted twice and nothing dead goes missing, same shape as the
CPU fields already there. Counter is threads ever created, not
threads exited, thats the number Thomas asked for. Hiwater is a
max across the group, coremem, virtmem and the IO stats are sums,
group walltime in ac_tgetime is set from the leader, not summed.

Yiyang and sashiko both flagged the mm reads in V1. Every thread
shares one mm, so sampling hiwater and exe per thread under
siglock was wrong twice over, it bounces mm_users for the same
numbers and get_task_mm() takes alloc_lock with IRQs off,
mmput() can sleep in there. V2 samples once per group outside
the lock. Query path picks one live thread, drops the sighand
lock, samples that. Exit path samples the exiting thread before
siglock, taskstats runs before exit_mm() so the mm is still
there. A failed sample leaves the stored exe alone, V1 could
clobber it with zeroes when the leader was already going away.

Selftest fixes too, Makefile header includes folded in so it
builds against the tree headers, memcpy clamped to the attribute
length, plan set after the skip checks, counter check polls
after join instead of flaking on exit timing.

Identity fields still left out on purpose, ac_uid, ac_gid,
ac_pid, ac_ppid, ac_comm, ac_btime. If you want any of those in
the TGID record too, say so and I will add them.

Bradley Morgan (3):
  taskstats: add TGID lifetime task counter, version 18
  taskstats: fill missing fields in TGID accounting
  selftests/acct: cover TGID v18 fields in the retention test

 include/linux/tsacct_kern.h                   |  3 +
 include/uapi/linux/taskstats.h                |  5 +-
 kernel/taskstats.c                            | 92 ++++++++++++++++++-
 kernel/tsacct.c                               | 23 +++++
 tools/include/uapi/linux/taskstats.h          |  5 +-
 tools/testing/selftests/acct/Makefile         |  2 +
 .../acct/taskstats_fill_stats_tgid.c          | 42 +++++++--
 7 files changed, 158 insertions(+), 14 deletions(-)

---
Thanks!

-- 
2.43.0


