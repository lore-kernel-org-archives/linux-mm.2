Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA5BD606A329
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5yGFSu6
Received: by kanga.kvack.org (Postfix)
	id B80036B05B6; Sun, 29 Nov 2026 14:14:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B310B6B05B7; Sun, 29 Nov 2026 14:14:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A6DB26B05B8; Sun, 29 Nov 2026 14:14:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 878576B05B6
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:14:27 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1E7D71C2B4C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:27 +0000 (UTC)
X-FDA: 85489107774.11.63C622B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 7E83F40009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U5yGFSu6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795979665;
	b=jyxFtBiUvmiQ4kqCwNxsbmC6Fnynz9s4WmehQ+9FgYZsO9ANlWEPZruu0GoW4GlJ8p+Ljz
	LFvcmCbYwxl4hMuznklydD0WynitJ5wJdmKSJ7vAwbed5EVo7GEnRebEiEnBUGPk5AthtF
	FAovcUum6/vVWWJuqJFgnR+TCKZtYtI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795979665;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=/jK/MBJjFdisyZOhf4bPRzIk34klvPXQJvyG4hnn87E=;
	b=GsUJ6D4QAYXKUOajT99kOwyXQYIHETnVhwZ/k9AAneEtsUG/oqEryx90iwBetmBswSXBsO
	aeTPw1RTicK3xtTruf9YMV+GGtqtKZQ/VlUDLga/HNrw2Wv+VuR+zqBXhKTTFwYuCL0mwn
	/0fTkQoZBq+SdIMBCKaJ/iuiksZcMlE=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U5yGFSu6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A2282401BF;
	Sun, 29 Nov 2026 19:14:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24721F000C1;
	Sun, 29 Nov 2026 19:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979664;
	bh=/jK/MBJjFdisyZOhf4bPRzIk34klvPXQJvyG4hnn87E=;
	h=From:To:Cc:Subject:Date;
	b=U5yGFSu6uReD3S0dg0qAYf+8uhDPmDRhZtwyiOhZToYgH1hH58d3Zi0r19HkL7JOz
	 urlC7LqrEZgD/CLsoKCoXZAfFLodht3Sjkh5D58+jJwY6RCTy7XAtufdRnfEnmppY3
	 VaIF5VjJykoWE2Tzl/EMeO088bmZlc70gMHy5NIyK40OGzIqSFAqkGVImOqL3W6L0a
	 7NDig1NdQ/43d95X+6T3KYK6uU1bdvzfl6gk/uCAHupP6O9ByoiujCIEu46kUVJxiP
	 z92GThxSUPbOX/mBKdMhG8/cZxyNA9Q2dMEPxdLqBQzLm6zCUUPrOopWazzMPlPTfK
	 KZiWeyIvToR6w==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 0/7] mm/damon: various improvements/cleanups for code, tests and comments
Date: Sun, 29 Nov 2026 11:14:08 -0800
Message-ID: <20261129191416.92575-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 7E83F40009
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: p7orph5rckkcijquhtxkpyjbcx5add7g
X-HE-Tag: 1795979665-596853
X-HE-Meta: U2FsdGVkX1/r2tmU1tABQZt2kR4OAhnJXRFcPNnzVmZzWR6gZnnGFFAF0EhSSZ7Jm7+W82az3zDglUk/gMvfsYc/0n362pTIhF2HAtHco0WjWkXJJbaI6wGgKnQ1i4y7NKAVCREEYKoejwXbw8ktJD9w56yqoOQwbhAm4zncI2EQFIN4taJ3vwbTlIxYYfjHN/gi6wsJCKq+Dn2U6aVPsUzh9xkze/W5GJwni8Yy8KJQAfVz2Av7kwRXWxZJW4tewcZARh1GNWmEw/jJZd3z7SZUhft3KgmrrQzzxDEDFrsy0CaLHdfvvM/7AnJCrNvHmqOFkt9FKNzUgekDXLPrpCkKnJwXMR7B9OeoEs2bpqaOpHBw4+CKQRv1Sh7CeEk/3KufY3DuhuEjK2tMPqij0w2+nL2fXOt9dkLP11xOezN7TfHMOUhZHOW0GLwsDs7mcN+K7APjbwNWZFEPgrWvi5bZODf+PKfIBQR6Mbp54tHzQ+2CesTsRXblBuOF9TF1gdJ4QpxYCuDMp+4e298UZNtgAYMnjnEVAufFdN1W4lOamzOIL3LpCb2ULe/YcvN80aeEqyJdCjmiDb58ct+M6o4dIObWRc3hgfy/4kwl+0ycttJg9STcdp3e0XQKQ/06/QfntzY7Io2/1+BAynNkhS9Yht9mv4LxahG9f6tfEf5iovohTL1NKwNwbIrsnaDbh4BmQN85bbKsgf6l2TXPPA8g7AY+1fGexW2QtQESh0ZFphTUbBAD3lTf4kOYPjjSC+duwYxskeyjz69w9VHb/Vs6h2nEfgyp4QrKdpAaVkHa37FKumqc9Cp+E3LczKRMNEJm49ufkaNYSrBJCZlyQANHVInzeBCNMhONtfb1YkqMrTl+7sCLRDQMvL76xnPeqNDblMEYkIC0AVMZgIgb1yzqv/881wwm8BbanfmK97RGuK0lXawu5MNuViDfxIH8LbY7d4Qj5yb7yVmV5Xn
 20WspHpl
 nxLJN0MxllWs4Foc0x257DATKwFW8GxiUB1SYHPVBVkgD5uiQQbkIZjBOH+JSVxn5WrogFRT2AdTf3/KdnS8l4wwk6JOT76119Je7C8NjBix2fGNZbzxuggEqnSp4JLCZ0tRc5g8BRJ1g45eYVILlGxASjJ8RGd82T8/VN2U1w1BarthM+tRwTV7KqFgyUa/YZOb+kd2rFeczxJw13X7UhmrBkyU9l4CCFPcwBZ59cifbQtyOs93RH0Ll3KgUbbZPBEoIhIOZr9rlb5zuXE2JJQIM3/zyvJoTps0HCOhpl6SfwPxs1UqmNhEJDoxfApNGjCTDREwiXXN9ldIIr//YMFoOlbGzhqDO3ScG0zi4egsaG+grswxaEtkbye9GzMzgzZekywhtkspi/eC9YM/mpy+2svukL0wBNR/BviGRwOTYznnTVHw9h/FR0ixIxxCJ8cBtBsTS4oazoTc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Refactor code, optimize code speed, add missing feature supports, and
update comments on various areas of DAMON.

Optimize the efficiency of vaddr damos_migrate action under filter
failures with patch 1.  Use damos->last_applied on damos_migrate action
in vaddr and support sz_filter_passed for damos_migrate action in vaddr,
respectively with patch 2 and 3.  Drop a redundant and racy quota goal
target value validation in sysfs, in favor of that in the core layer,
with patch 4.  Drop unused variables and imports from selftests with
patch 5 and 6.  Update source file intro comments to call DAMON just
DAMON, via patch 7.

Issues for patches 1 and 3 were found by Sashiko.  Those are
mild inefficiency and unsupported features, though.  Hence not Cc-ing
stable.

Changes from RFC v4
- RFC v4: https://lore.kernel.org/20261128190033.164440-1-sj@kernel.org
- Rebase to the latest mm-new.
- Drop RFC tag.
Changes from RFC v3
- RFC v3: https://lore.kernel.org/20261127222719.105510-1-sj@kernel.org
- Avoid NULL dereference when vm_normal_folio() returns NULL, in patch 2.
- Rebase to the latest mm-new.
Changes from RFC v2
- RFC v2: https://lore.kernel.org/20261101171630.81477-1-sj@kernel.org
- Set last_applied regardless of damos-filtering.
- Advance entire folio for invalid folio.
- update subject for unused imports removal.
- Add source file intro comments update patch.
- Rebase to the latest mm-new.
Changes from RFC
- RFC: https://lore.kernel.org/20261031202614.96036-1-sj@kernel.org
- Drop charge_target_from fixup consolidation.
- Add a patch for using last_applied on vaddr migrate action.
- Add missed damos_va_migrate_private->sz_filter_passed setup.
- Fix wrong commit message for unused imports removal.

SJ Park (7):
  mm/damon/vaddr: advance migration attempt in folio level for filter
    out
  mm/damon/vaddr: use damos->last_applied for migrate action
  mm/damon/vaddr: implement sz_filter_passed for migrate_{hot,cold}
    action
  mm/damon/sysfs-schemes: drop redundant and racy zero target_value
    check
  selftests/damon/damos_apply_interval: remove unused variables
  selftests/damon: remove unused imports of sys and time modules
  mm/damon: update file intro comments to call DAMON just DAMON

 mm/damon/core.c                               |  2 +-
 mm/damon/ops-common.c                         |  2 +-
 mm/damon/ops-common.h                         |  2 +-
 mm/damon/sysfs-schemes.c                      |  3 ---
 mm/damon/tests/core-kunit.h                   |  2 +-
 mm/damon/tests/paddr-kunit.h                  |  2 +-
 mm/damon/tests/sysfs-kunit.h                  |  2 +-
 mm/damon/tests/vaddr-kunit.h                  |  2 +-
 mm/damon/vaddr.c                              | 27 ++++++++++++-------
 .../selftests/damon/damos_apply_interval.py   |  2 --
 .../damon/sysfs_no_op_commit_break.py         |  1 -
 ...sysfs_update_schemes_tried_regions_hang.py |  1 -
 12 files changed, 25 insertions(+), 23 deletions(-)


base-commit: b7ee96f81dbca196a4aed69e280a444e8369dac2
-- 
2.47.3

