Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A97AF606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRIM5d3v
Received: by kanga.kvack.org (Postfix)
	id 626C56B0650; Wed,  2 Dec 2026 10:15:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FDC06B0651; Wed,  2 Dec 2026 10:15:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 514226B0654; Wed,  2 Dec 2026 10:15:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2F5916B0650
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:15:29 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9CCB44034C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:15:28 +0000 (UTC)
X-FDA: 85499391936.18.5620DF5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 2769140016
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:15:26 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YRIM5d3v;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224527;
	b=wYqJFo+GMnZlf1o6RS3DIHUok0r+3ucwW33zxJGf9zwmSCht05R8kj5iCCCtOq3m6p4Zb0
	EcJU3sDDiS+LSJbhQe8MP1dN0oMuZK4z3wtQFTR4boyZwicwx6Dff+iu04JiJDt8vP/Lj8
	vXs5dh3ZzJBOt0xv4op6pjrMuDgXVQ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224527;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=rpjSOudJZefSg+APepBn8eruaaHmV8Pfj5JXYfl0ovU=;
	b=5j+9KPty7c8eSF5J45QlPfWkM9LzEn3I/h+HFJYMtU8RNAKYu5s/Vvw4K1/8D3v9YMf9wN
	v0C5Ol/9RPsTbLiAw26Pin06kmKrmNlf41jPgyXeujlB6Hos+Do4RD+6ztV4tHcTNAStFq
	4Es/G5HSikByG6Vv5lcuYt5SFuKHroM=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YRIM5d3v;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BB6A060D9B;
	Wed,  2 Dec 2026 15:15:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 188341F00893;
	Wed,  2 Dec 2026 15:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224526;
	bh=rpjSOudJZefSg+APepBn8eruaaHmV8Pfj5JXYfl0ovU=;
	h=From:To:Cc:Subject:Date;
	b=YRIM5d3vQU3p1tVjeOZ+/UXsBLkXNIvbhjKL85J5IjR1dvNmrTy5uXk/qU2vVBoL9
	 4gSsE17zU1NdXPTCqZbRhol/haKGQVTYsc7yWYt8Zp4/G8OvBPMVTQOLtPyct9b4DV
	 0ebjpPa/CQ0/f2rQqp9ify5NRXCOSgzF9JoK1RsZDLi8/rSmzLEsPufTFtsqsW7tPY
	 0royn4vxrnSgWht+Z+qe3g7gXRcbJgYYR4iJLVWk2AlbAOJBTFcJfnPtCoWgMb0JFi
	 dMkSufeay7CnmNKl+umNQDiN0hkHWFhDfUMRG+7WYyn/+L0gqCp0PRwAKZlNTfr6fJ
	 4/DJC06D2C2ng==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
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
Subject: [PATCH 0/3] mm/damon: treat DAMOS core filters as a primary target selection method
Date: Wed,  2 Dec 2026 07:15:14 -0800
Message-ID: <20261202151518.618069-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mhhtxbucx47pfrunjp6faaonmp4d45i8
X-Rspamd-Queue-Id: 2769140016
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796224526-891190
X-HE-Meta: U2FsdGVkX18hhd+QUx3SyCRopqKLbuMed1qU0nw6+Uw/1vkU1HG04cPi/lstYjjcOa2DkbS+Oux3h1hPbGWcbVKlxWdOl51hAxKUOE4Lj+o4LkMYbsPbe0/qRrnaFM+VeyLhVO3eSquTp63VZ2b2or3tqIGBqPkWC8TWc3GwlAPJA/38E6taTtMfM8E2XsKVSXhl0IvobLLevaeQXMCWNDaZ6xEBbIHI0318GyFBO7WaNaKMC6tO72PKTDv9BClAvmow9Xhs9LM44k5YBUflyZM06ZFmQoMyUHh9edHpsiZfzKrzq47rH5/grdyLNLbpcmKWkKfzLYLQr6pMQiHa8Po16CHjuAT1IgX7nILi2S4mcBb6cRnVTpeBy0qzfWeVKSobnyz9KfO3qej4cIyyH96bsdjhiq9wgbSH34Df1LLalnB1tq4hyrv45beNp6IT1tAPICngmpap+rEHvNIuAm3JkCN/EuM7Or4BjuGfl6rBA2I/Q0D4caGX3PIGRUKuYLbZysPt71PNRJ1c+fsV7FZ1uw/hMAj0VRGJ2inBFhPiTrR6onQBOLbdn43S7X5qNqKRbj02AcVRad+KjUBTWwRSLflBTuhhzrqBE1RW1bxJdARMEe35kfMwSYqeHCc8/+NhtZXdNIzlHguwZPf3SA6EoTc5fUTcLW8lYf28ojwh5k2C7I7fsuSXzVZW36u/1AqJBwCJrzTVJ6VppU2a3HjbDvfoh/uqYz01ARaDRpGfnayzs1ItbkKQnM6T3mK4Ry8Ls1QFwuPJ7ExarTnmM744CLuPax2cC00Fj0LyTZoZMF9WI5ze0cMcygfg1AkFTkRroXiFd4AiC+lD/jmzHYbF+b+BNIPxTANALixkiCazQvIYJs3FI5E6gX4RcYApGOrtsEkO1sA9KWwvlqvhj12qmhxqYsCk41VbwoGcSB/ICAvnlw7iT92wY8sqVoeoj6Ls897jIcxKgAnWmZg
 PnF+g2cc
 K+Do1cm9j48u69o1S2KFJzMLYx9xz5TYWISyTjGOX7B+4VnM4MKLwP2bHBQHJVdwXxnvzMFmOuRmQmXMlEuNXe22NJBLOp8YvwE5GmKDQkd28jMMQVTTXZ2Om9zKfKL6f4Y5z2aPnsPXe7fGVrfu84Hx1mMPV6rDCaBkkWRH/1Ch9CgCQVbVPa8T4tgTi9fGtCCmcPTMPQs4zq9/qqs/A7iiMOvw9QXRmLO18azUsfcfWnL0iOiKmQirkp4J9CKJXPUlEanFVeeGye5X8mYv1QLlZQd6YieesNZkmwQ/keoIQS4/9PRzj79rmqgeJhK+Mt/qCI2jJRS6PDIA3CAkZS+goctVuQnvCutJ5J/GDGzhRIIiYftpuJlBOfc2vutFgRvIcUwY/8QJGVgiLIEodtAUewQsQh8sNHR75vDT1JxbtZKlMO+wj5ubjkcTN/+TKiT6DIAsHEOtYngw=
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

Changes from RFC v2
- RFC v2: https://lore.kernel.org/20261201145302.91868-1-sj@kernel.org
- Rebase to the latest mm-new.
- Drop RFC.
Changes from RFC
- RFC: https://lore.kernel.org/20261130152242.90137-1-sj@kernel.org
- Restore dasmos_test_apply_scheme_quota_sz().
- Rebase to the latest mm-new.

SJ Park (3):
  mm/damon/tests/core-kunit: drop apply_scheme()-internal filter tests
  mm/damon/core: apply damos core filter in __damos_valid_target()
  Docs/mm/damon/design: update node_eligible_mem_bp for changed behavior

 Documentation/mm/damon/design.rst |   4 +-
 mm/damon/core.c                   |  26 ++--
 mm/damon/tests/core-kunit.h       | 210 ------------------------------
 3 files changed, 17 insertions(+), 223 deletions(-)


base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
-- 
2.47.3

