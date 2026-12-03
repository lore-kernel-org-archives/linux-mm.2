Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CB28606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KasltqWt
Received: by kanga.kvack.org (Postfix)
	id 9EF8B6B05B3; Thu,  3 Dec 2026 10:08:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 978726B05B7; Thu,  3 Dec 2026 10:08:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8406A6B05B8; Thu,  3 Dec 2026 10:08:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 610BD6B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:08:32 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 042821A0712
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:08:31 +0000 (UTC)
X-FDA: 85503003264.15.8CFE14E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 1CE91160011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:08:29 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KasltqWt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310510;
	b=wgt6+S2mcrrzDmO/pBJkXPMxT/ulzOw4sWwLYvtp1SXQUBKnn6Hzou8LlqZrpTGT7y6Tdc
	MStJHFy7TsBHGtuNR9fFB7L8/wy36ZV/IyAq//BXB4cFqXU+q8jHDRbhRN7mgaOEKaVu/q
	6BRmosmlT/GQuyX9KHcyZtvBpq9yw3I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310510;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=YmsaTAiDowvmq6KF2ImkzFLUsmm37otxa9ZI4Oz7F0I=;
	b=BUG9XV7MZkhJ2/fGEj47CtPUwvzNUq/jK8SE7ijM4SyC5zdwYRhVGAGQOTiepjVlpmWoQZ
	B/y1lixwN46faze73tuzb1JxuR968gHx1fuDUGiPs2JBxdOOSvdntcbAYOwBy74Ya9VnvI
	aE7w5yZLw9eWaOiaFXJ42pz1bCAVDYk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KasltqWt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 891CA629D6;
	Thu,  3 Dec 2026 15:08:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 024961F00893;
	Thu,  3 Dec 2026 15:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310509;
	bh=YmsaTAiDowvmq6KF2ImkzFLUsmm37otxa9ZI4Oz7F0I=;
	h=From:To:Cc:Subject:Date;
	b=KasltqWtyzjZnqiMK13+GvTMQluql0zp33ZECJ2hceoPBVmMoxEC8XZBPYHsv+NL4
	 i7Zitl66ByJRP7gMOVvDOGcUPmfc3Wztbz5fLUs6CJ3OYX7BdTkW82u5qNPe+mAviW
	 pzNeIvIaBSURhlrbtHgy+MbAWAHAoLvg2oXMO4nym4T6yR43G+w1sk8o1imsME0c5S
	 3n1L4NN6+3aRCM6p5JVvkfsjoACiMzBjtVeaGAqmyafUc8FxBSFDx80Fo58IBK0q5J
	 QDuwU/ioz4VVIJv58SMhGb9DwM1/82lVxSh34pLRVQUgeE/oJhmouc5vkRL3Y8W+Ge
	 XIcsVAZLyy7ww==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v2 0/3] mm/damon: treat DAMOS core filters as a primary target selection method
Date: Thu,  3 Dec 2026 07:08:16 -0800
Message-ID: <20261203150821.730276-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4ap8fqnbius668pj1mpxjc44hdursd18
X-Rspamd-Queue-Id: 1CE91160011
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796310509-58092
X-HE-Meta: U2FsdGVkX1/mxvSq93EAJvvBslKhiNRT42S6iLlVlzAC2N20bJeE09JMjhVjoRcWrigauXBzLGGbOBmBRy6Mwsn+AS0xSY29LwfBdEVRM3vZ/zoqGZyenUHsq4vjLIiZszzyKgms5oo7sQM2nMFai5gu8W7hLLs74VgqzA6btLw9U2gjBJBj4GLptTMzQgeIUY/3OXzmlqBBV0K3dMrXdaxofTdJI9vOaahtFlSkdKeM/70wtK9f/WosF0JjdaZUOHrhh5VALfZ6k8uj/aiNa/9zf9/yVFLFVlcpslrV2qoAUMIc1IDnfrklQbFeofmYoG7xXjjsXntnj4sIzvBO1nhsm6Whajk/Llq5e3M/GX4ah0zoQAWhRUxfbGD0FJgQnN6w9xAoNEoPVCt8p+KU1IW+vbqbl1xUX0S1t36XtLbYg+ermgoi/cAYgkHJfUEAOGQi4k5BAzyTChliTSalHFwu07p0NFIY+qxhhidA07OTZOjpXRXI7TNkzA4lBoogEwIPPlyJnzamejr47aYCD9bsiNWXuWq+tmSakfF9vAYHCMfZg6C38OBPfuoq6TTk5m8oyg/slDAMMfWIIQ/vl8x7x7BA38Ql0wLGl63kK8jyAml0tzSmoUnF3VRXwJ93XKtVBlBBOdrocyuV/oqZulbBbGwHB+PUTelvL5UifuMtJ2I/xUNz6pZw6zLEsa9oF0PSd4czwxZA+zFU1jllgkvKbKoY7ttmJx2GlQuaK5jnuNO8xVTC0e0ypsspUlD4xY51mdrcHtUrLnHsEeUzkSeTZ2NbwvODpRaMjMNKobk7Jl8aEcoeQ8EwmRZA8DxCD1sxnhiaJPhxZ1v9ZEyHkzEEF708g/nQOrsWpNMrhwtwiAWnzYSiH1beKerBGSLoi1kWwUGFTj6JQo459o8npxLfvRbv3fND9zGR+oLsoIa5F5jrroim37Pht3thPKboJYfXPJii9RzNLUhAYjQ
 eBujz64A
 VCbyk/d4kPv9xfQG0D6dh6g3lvfjmND/Iyjc46EU9PXY+Srsj2AorFhafWGXPV+hLT5uCDORF0klpN9pxPQJkvJNn+fGgYoCULqNqwjDDDoBC1oGlNlV61bRlpjDZMK2hNOqOr4MocqraqUedwOl8p8vXpZ6492YVuV5E0GagK1UxLl9Jvg/b/ctOi9zBGrSwqnIcKQeNveb9AplwsAKU9STHU4ODFDTPGqhg0xOxBrF1DBSRx6yNVdaudEwI2AfluQXpo87bcDULyA7F8e0C6O8Td3D2mOeYBoC+lDiVjGpcQzZYpbSFVYPmZ6iGgjJNvXdAPHwtUXCnE8syyXF52tQt0mJmMKmtSrl7xYoFWW7rZRglSZFbUx2BSFXvXZ/4JrP1KRWG3MpY+B5To4XWpykJkrEd5jTQHd3MCo6How/85XJXcdCB+pH2xmrj+suwE0qPeYO//o1RZDE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS access pattern and core filters are treated as a primary and a
secondary target region selection method, respectively.  DAMOS target
regions are initially selected with the access pattern.  Later core
filters are applied additionally when needed, in the middle of lower
level operations.  DAMOS quota goal type eligible_mem_bp is ignoring the
core filters.

Core filters are effectively applied on all places that
damos_access_pattern is applied, except the eligible_mem_bp DAMOS quota
goal type handling.

Promote DAMOS core filters to a primary target selection method.  Use it
in the central high level place that the damos_access_pattern is
handled. Split out damos_access_pattern to a function and call it
directly from the eligible_mem_bp handling, to keep the old behavior.

Remove unit tests that were too duplicated and will fail after the
change, via patch 1.  Make the promotion via patch 2.  Clarify the
changed eligible_mem_bp behavior on the kernel-doc comment, via patch 3.

Changes from v1
- v1: https://lore.kernel.org/20261202151518.618069-1-sj@kernel.org
- Restore eligible_mem_bp behavior.
- Wordsmith commit message.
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
  mm/damon/api: clarify node_eligible_mem_bp is access pattern-eligible

 include/linux/damon.h       |   5 +-
 mm/damon/core.c             |  31 ++++--
 mm/damon/tests/core-kunit.h | 210 ------------------------------------
 3 files changed, 23 insertions(+), 223 deletions(-)


base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
-- 
2.47.3

