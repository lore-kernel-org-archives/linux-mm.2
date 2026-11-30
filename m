Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20546606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoItVSve
Received: by kanga.kvack.org (Postfix)
	id 0713A6B05B2; Mon, 30 Nov 2026 10:22:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 048306B05B3; Mon, 30 Nov 2026 10:22:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC7526B05B4; Mon, 30 Nov 2026 10:22:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C7E376B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:22:52 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 68AED1C4370
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:22:52 +0000 (UTC)
X-FDA: 85492152984.24.90BE9D3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id DC317C0012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:22:50 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MoItVSve;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796052171;
	b=TGEhh0wfuEu2emd4NbiQUrmmUzAmXji1erBxOMV1xsz+OTXqP423v1FKbLgZBnMvFKb/X6
	bq/lfkDWbGwcUZIQfpNyYLdPzszZc7DDZU5W42cS4aACKDIWeEIeDpDYwEJPr1hSjX0T+R
	rSYEc2ZHsjyistrOH1sTTasUeuT9xJ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796052171;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=kdGB5rzNKvmWEe4PTuytwclBYlf2FYs/mdD7i6faPVA=;
	b=NNmnku4/lc1HZJ90WazQJSqIF5wDD3efaZRqu3rM2i3yx2EorwMSLZ6PuJ9AovP18sEN11
	P7rzqwO3GVimdKE1vxPFyGQiqYJyfsQRdOY0/09ZAT3PGp9tChE3x9Vz+jmPYs1E00kRHA
	zZfZgPTSa4rUKPcs+6iEEgbP4IgS8Vg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MoItVSve;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1BABD403A1;
	Mon, 30 Nov 2026 15:22:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9351D1F00897;
	Mon, 30 Nov 2026 15:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052170;
	bh=kdGB5rzNKvmWEe4PTuytwclBYlf2FYs/mdD7i6faPVA=;
	h=From:To:Cc:Subject:Date;
	b=MoItVSveJkpurVjMfy4H7Z+8ptVvM4eRVbTcfy9bkwh6Im+aL0Pkgrmr/23XLB2Fz
	 uXEK6pQXXC7ME01bR8OrtS1QohLRKvoWnx+pSpvuU7zshxx2aMEqblV0heBXwBYQ/v
	 4l9h0qBFHi1xOzTSZLMxNFmbcoNF1/UXLX/KFOAzyMPe7a/tQO9Gfp9a8d2S3jnSjg
	 FfE+kv+yZkK4s0qWYkWW5ypmTydegBhG9jLWD+chENmiKSOQOjoD+w3r6LW5efSF97
	 ZjDLD6rBay5gB35hOQMD7miuUlsmG1JW5TcRESqLVK4Nw7E6P3WeCMNx/9jgTxA5SI
	 myAGdwqBMfx1A==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH 0/3] mm/damon: treat DAMOS core filters as a primary target selection method
Date: Mon, 30 Nov 2026 07:22:38 -0800
Message-ID: <20261130152242.90137-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: DC317C0012
X-Stat-Signature: d8fm9kqn6j3ceecmoouxw7tyodg45k6k
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796052170-319184
X-HE-Meta: U2FsdGVkX1/6pldbFqNkdiXbzX4z5vcuXJTge62NE0Zmt8Xy7WWP86QFXJdU8RADE32U3oKvzPG4cEqUofFUANH8uPgtvVJI6yuYylcGWZAfu3dO3P/R83jpizLk7EjaahX7F2dopGHE1tOKeNOW6SuCz1igBlJf/s8NhVrvyWLlb6R3NMrlZTSa3ZK+wAn+ow59Q4DahOD5prmnRIXOqCe/OE5U1blkhn6+29enTfCoMyAKHBX9no51LC+l3OixzSRd+ZkXipUQVTiBbo3DlljeMWTFL//4WlMUyrK+pDssFDaIMudjDewRkC91Ey0yexmSXJFnQceeyHJEqYltAAjud9i9QDeqA82aE7ucOXcV+WPoifwIXZ0HrUUXP2p7RjePJUJO+exyzZcDmUdxej8YCyFebVgDoa1wLguaVoCChXhkMKsfPHosPSQZWOOuZoRFCbV3TglmSOAXRG4itCpK1BcWrLjK/rFif8+qnrwBv7It1d+gAAaOFOMov5f7W/1F2iGq/wIp0/vgyNyTs1NQJZSliQ2Pio8lyne5bph/mFv+pIgpPWN/9FGQPUdl3JvII/Y0qHpxksv7fYtXjw/1fCRQimdP2Hkhy5Lg3ghrGSNOwfbOqVFPCtk8EyrsPY1dfBby5OAsok21g7mgTZLXmpiI3zk4SZLkau1am95U+TltOdHn05MMfvQls2W4DOb3Izdglfkr+oT9DVyKiLicieLM9eGTGK/ZhNemZT7a8fEXcQznxPamEEf2fz8YarTor+njaeT/OTueRDxBj2+fDorMhNp62b9Gwt4p2B4BiStIBst1crVMY8csUGw0B3uFcrlfc33Z005ouygbGPE5iNHoKgHOTSwd7HNuDOp1zun6qHzrDD0vpBMfj5YsiixTigT0Rg7W7YdVNnpAzpqsCHEeb9/gkV8e4Hp1szzUVzj0OEZ9pFx79W0sNjYUOjAxyH8hsXsMtOpmCGO
 Fm4ur+wL
 UutpV95fvjkc2UryEvvrMpHyMT1Q3wQca4QSiMotfUmB93n5ydgf0HPsm9Ia87jTAvzLKR0yGXjMbCgXfQaM00IBR30eeowroTjyEHUZ58laUD6yn4Y0JiFFeLrFHwNU3EtPXk1VJNgWptQLdImLFOZWZUVF1JqwFK2NbtCe+s+rcF4HsaPeUV0xQBGTe1ofmCtZ8K/h+b98mBt6riH17hFiURMhIAtRgY7tzesCclo/IeMcF+WaCoU1C6vA9B2SVQP80PXIa/yw+ZwHzuMrZnBkr2pXcf/e+nzqWaYb3cbji+cwFdLhP6xJ+v3QucmeavGgm+tVKk9zikpM2dEXqtzLvJ8e2C15ASOCISYDmzlfAY+kDT1B+zduAgndCVUTyUB5ZlVASKyap7blwJgjFj3JC2qKeAZPgPasF0KIRBs0QgzXVydEaCH1cdA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS access pattern and core filters are treated as a primary and a
secondary target selection method, respectively.  DAMOS target regions
are initially selected with the access pattern, and later evaluated for
the core filters only when needed, in the middle of lower level
operations.  DAMOS quota goal type eligible_mem_bp is ignoring the core
filters.

There is no real reason to treat DAMOS core filters as a secondary
method, though.  DAMOS stats treat core filter rejections the same to
access pattern-based rejections.  The core filters are effectively
applied for every operation.  The duplicated handling of the filters in
each operation only makes it easy to mistake.

Promote DAMOS core filters to a primary target selection method.  Use it
in the central high level place that DAMOS access pattern is handled.
One consequence of this change is the behavioral change of
eligible_mem_bp DAMOS quota goal type.  It was ignoring core filters.
This change makes it aware of core filters.  It is difficult to imagine
real users that depend on the old behavior.  And the new behavior is
more intuitive in my opinion.

Remove unit tests that were too duplicated and will fail after the
change, via patch 1.  Make the promotion via patch 2.  Clarify the
changed eligible_mem_bp behavior on the design document, via patch 3.

SJ Park (3):
  Revert "mm/damon/tests/core-kunit: test the size charged for a
    filter-trimmed region"
  mm/damon/core: apply damos core filter in __damos_valid_target()
  Docs/mm/damon/design: update node_eligible_mem_bp for changed behavior

 Documentation/mm/damon/design.rst |   4 +-
 mm/damon/core.c                   |  26 +--
 mm/damon/tests/core-kunit.h       | 316 ------------------------------
 3 files changed, 17 insertions(+), 329 deletions(-)


base-commit: 0bbbdf85abf48b019cb8dd7a6e87f0a8995fdcd2
-- 
2.47.3

