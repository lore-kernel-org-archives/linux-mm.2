Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06833606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 19:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdnGfLMj
Received: by kanga.kvack.org (Postfix)
	id F2EF26B05B8; Sat, 28 Nov 2026 14:00:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F06B06B05B9; Sat, 28 Nov 2026 14:00:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E432E6B05BA; Sat, 28 Nov 2026 14:00:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A20F66B05B9
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:00:45 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 80A06A073D
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:43 +0000 (UTC)
X-FDA: 85485444366.21.BB9726D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id D1A6218001A
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:41 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GdnGfLMj;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795892442;
	b=ak4FNek/on+np/WkwEQEU/k0n9q6wuRfV9i23NQWrFSdbB4tKQ8p8VySYZtmXVlLm1HjRq
	x2WNiNywkuJzr0zZRBWMaXZBVGGvQjm6ky5u1H+8yXZnYdWKsHA+bYW/lN2h6H2aEpMApT
	8b8cW8u/RYOG00OJuTGVaTn99/+ppik=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795892442;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=q3Ayp3mf5LZNEnREMb+uXcykhhHuaIN8Xp18yqPUd3A=;
	b=Nijx+RGZ4qCRKRVM7RnyDnNjeQYhM1uKjwLYkQv8H+nPkob/54gXTJKwEd2F8flOzgfFz7
	z8RH42qb+1jThgePS7S2i/SRo9gXrCpK2SulTTy9+8I9TX7PPF3POoF6XShbyeCBnEdfBF
	tooYMa81l7MTFfCmLmaGEb6yFR2I4zU=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GdnGfLMj;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EF65041E8E;
	Sat, 28 Nov 2026 19:00:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A48EE1F000C1;
	Sat, 28 Nov 2026 19:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892440;
	bh=q3Ayp3mf5LZNEnREMb+uXcykhhHuaIN8Xp18yqPUd3A=;
	h=From:To:Cc:Subject:Date;
	b=GdnGfLMjul9fQRT6906rDXCgC2/D0Y5dW/e2PWhjxZ8N8fAF7RPdXyO2vx3WMwtAt
	 5BJQWHu4eQTYZ+2rPP653yS19LweSjGhtbe/xwNh64gf22/fqJrHu1UvkJY05U2UYN
	 V30gWCTN6RNjHzagJwFD+NposNA/DlipgFY385d0GL9zwyrQIQCmdZDl2JqyLVCAZJ
	 FZAlKEmtXpnCrn+DoDwLn4dfUk+Fp+gyBdcrxDy9YwT4W2A7rmUw6/tCX2PjzPeaMK
	 1D/JX047UmTX121RrdncGnhxApjgrVvRoaZygIhCcLwyuLJS+AznhnEM1wxulPMj/N
	 MJRlI8Q6dTZpA==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH v4 0/7] mm/damon: various improvements/cleanups for code, tests and comments
Date: Sat, 28 Nov 2026 11:00:25 -0800
Message-ID: <20261128190033.164440-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: D1A6218001A
X-Rspam-User:
X-Stat-Signature: fo94xnjutt5rhi4mp36mabx637ntn1hr
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795892441-947377
X-HE-Meta: U2FsdGVkX1/y1DxMqyvhZ6FFE89b01k60YltUoVJ6W3XWvQ4ylcXR+tw6wRQJB0uBDqa+tojfWpoOpEJYIFgBdZeY9jz4yZIYNsMIE3FzCIj+Eubr+CRntQYJrV3PwekAxWmaR5eAOp+hN4OnX7bBU9N/tK1nIjj8wN9/WmqvhCeDi5ZBZ+IOulZZM9eDXnhfuc6y+RDvXfyfW74XcHCvnvJhTU8WgNbwxrZxwgzQszN0vZRLu6oTFC+MKeTR8YyOFYbnnDb6l/Mu8nvTI4gYA99519PLBC2KGH8Qv7N3OWeajZp31LKv+O5jnnwUDuA/jIuQzP+StDVK34lsY7rog2uvgRVfZI1/UWHlyeuX0OFZI3XFlzvPjPvcJI/hTPsfKFxvAG9asBUtTr+a5rlFpKzmm6X1e010gTmK+YA60eKNfa5U3U81ctuWlZaD3wdoFuzXNaCx1+Mmiuh6H7Cv0Lxoj0wr+5UTAvIgXMHdOFj+jFYoVmx4OhEV8dIJbdS9YlGIVP0FiFUQTWQZStroI9vf8EcIT7+97BtcBQI1lr62dThuJTGgOE07aw3P+Bx4Ubzigx22QqIY3uylUmwIZvtZwWHVk6cYIBPu7Xt9rWfPsMUschn6Xq2tPO8Dgi3ydNfm8aiDv8ajWYXgyp0l+QjOzC27RjiegX04TneDGCkg86RpYu6mUXdrOuuhYyK0FcLS2Jd6jIoCWtpxP4eWMzcoAbBd779nL9qV0ufENKY9jimukh2oPDONBJ7eHdsz0cF/djp/rmThAFLtJIT+c2jwe+y+daPq/oFVWaynEoZ2UJl6NVcFxNPb11GlLX7SzYzcuANzGF9FVGwbDzDw8dlTMIyGRzXW2A7cFS1LoaIjW2Ubmn6ljlN7i6oCzcLOnonX2EhrIdFuepY5xAIdTVd2wjYJev81fYh783wPcryw51uRUyqsx8OaHCWweUDAvAPvgv0Js7pn6SQa8g
 EMtzkcnD
 MdZ+vesqLaFUmvjxtTuIKEKKAdrKsZxYC9K0zZvYc/jSUWdHkUv4eSgeD6KDWY8jU7Agr51rVRriD6NDv2npZbEEsALlbm+ohq5bE2V249QiTJrAGa0fQc0ubDCh8qPUW06SF4pJP5lXQ7dpezxh+Oq/ViwaSL8lR8vlaE4/U4ditwClpYPZk3HZMioPKLuVOzEB0+kYbAU8pvFmd8TaL/8sTFwv+cRhM/b1/2Ng2r1g6fYSUNWyK0T+o/T2AkGyVN84mJwb0HWocwVSEEBoP7g9iaAulEM/62n/ISrggo7Yvui81JSLk3vvNw0/dym9rdcQrCkqxHDzDyWzgW1CClWNL0IFawoVgVcjJ1yta2X8o4mfSBsBpPI2pDwPOE2XIgnegHs5ralKRuKHScW6FIqh2UAAtv+ar7OlXiwH7N7VS+dx5b6ZyYkPAhuPmv7xWNnWcULGis1A9E2Y=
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


base-commit: 23cd682622886800b912219e307cf46a99f69c10
-- 
2.47.3

