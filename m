Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9C01606A6A9
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:48:39 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 7C89F6B05DB; Wed,  2 Dec 2026 03:48:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 752086B05DC; Wed,  2 Dec 2026 03:48:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 68EA76B0628; Wed,  2 Dec 2026 03:48:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3433B6B05DC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:48:36 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0124D160206
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:48:34 +0000 (UTC)
X-FDA: 85498416990.04.77777C9
Received: from lgeamrelo07.lge.com (lgeamrelo07.lge.com [156.147.51.103])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5737B4000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:48:32 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lge.com;
	spf=pass (imf01.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.103 as permitted sender) smtp.mailfrom=youngjun.park@lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796201313;
	b=TRa0tuqLSB9HG4FmMinLtV3kE1Z424WyGpS/0N8GHBXdGcEEvlQKM9k5BgRHCTi04QdmjT
	LGdWc9OiBa4RpkxTTjHgAZ4pam5FFFFmuT16OC6JcIocegYAp/jTtMGm2eqWwii+tBhICR
	BP6c5D1TIRzariA+DeCtLJtDdyC80dE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796201313;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=DH4eBl0a/dNSFap2DdsiamlpNS7uh7p1dQLYFvZwwAc=;
	b=Zo28dJZCIHA9V46oTKBMG8b3N8vRb1/hAQKNjXTPw8Z3LADzcbmL8iub0x81TWtNAQkDvH
	oErrpEJJkF74UM8cADrRx1UmkurfZnoQX5JYY0SnwkHKwca2xqzzNfc709UMLHClhDYTTd
	Z1LA30XRndOde8ypHTueArqmsICfgkc=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lge.com;
	spf=pass (imf01.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.103 as permitted sender) smtp.mailfrom=youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330.lge.net) (10.177.112.156)
	by 156.147.51.103 with ESMTP; 2 Dec 2026 17:48:28 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
From: Youngjun Park <youngjun.park@lge.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	Lian <lianux.mm@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12 0/3] mm/swap: swap tier phase 1: priority as tier, per-cgroup via debugfs
Date: Wed,  2 Dec 2026 17:48:23 +0900
Message-Id: <20261202084826.2131931-1-youngjun.park@lge.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: csdsrspw8j3ae9gtuybhu6rgqje85s13
X-Rspamd-Queue-Id: 5737B4000A
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796201312-510968
X-HE-Meta: U2FsdGVkX19y5n0bsQpfzbPmK6gdtt+ABsEKnfO27I4TLH9c048nW/MccMM/LKrzbtoyZoef6oa0sFipqLWGEw1To4UWzY6NcDeB2JRqF+/KIZ06TSVOpjLenyL6DR/30K/ORRNrlhMtGw0kto52XuhOP1FbPbVVt5gro1Ai2RnjLXmqzunhxldgI6KnaBI+QLH1U727egVL+MOiMj5gKoiPpMPJK2n4f1kH/3IozemrhyVj5vM5Z3uUJC4RXfzofQ8nAIe2x+e15H1jtfLG2PAbTRQXsRGM9DJWtBnTrqlN81TIMgsRAgPX99bmXeoOSSZ73ovqjdDj+7Jtp/GGZoopQRw6knQ46Xw0g6iDJnc5lOdny89W5tdVSQ/KpdmyNfxHc7yGgFyqaCRIUy6KO81EdK1aEeWwVP289PkntNDNFFiz+GOgpHHLP1uvEUtWc23FX5FKtGwFkwp5DdPxv27LRO0wZxQvVEf8Y1LBvS5v6tT+w+9DVeAgS9CnUHDpcISY1UeVXo5jvSduJM/EtfMnbPXYcduVYGV08NoYVR74+aue0ZdRF3jyEmHZxoxJhNL6yZS/vhwcgVoKiIY7ohqJSfSD6JOUqSWODIlMPfYPJrFhHDIk2eXlfMJpnbtHKIKh5sGPRcbK5/W6pyHbDb8569uhqbfpVLT3iGn9Lp8BjGG/otIZLe6DeXsaeFtCNU1aeSczCCZzI1yq3DQe+iAjxhkcSfws+xmSI32tGeYB2GF2phHbT9zSGv+wWMk4E4hiYFE8wQFG67T8ak9rLlhJyaiw7s8VpI4jqNIabeOaHQ7Ib2MlYoSm2TYJhsYVraI6J9TpotTKepv2vwDaDplzKoDMta2PfZm1sQyaieMsgbk8zqN+TLAQ6Qziae5VnW+8LIIw0mWh5oP1piwHhXns6Xck1A7dd52SJOc56Z14I4fc+IMu4DBW3xw2fNKuzuuzlNy2E0vz2Vw0Wsc
 5FXgAIO6
 z/8S0h9zFK3+jWqhUcwI+L3QwBZ+uBM7hspDcStmhI8ymGZnnsCzuaJFMtdgGNXQuGQp9Llr6TRbM1e8T5EnjUsnY61YTgvQRptfe8gUHcbkWQsrkbvEj0SNB3phdpTDNNMkD+nC/9PEMbL9q1EZskyTDp91tK5y0ZJKp3Xm4iHWuYIzixRrJcniRrGbFu99WqPavIUIGC13kq+SzurWrkqhS3IpOC7rdz5/CLKi3rc2/iLgmqWKRmk2GZ87eWgCzI3KREmmvzJtsJ7egG+eX8rbDtFoEzzbQnj2LNnaPwLRjUks9nkjSIp3P1YX+TmnsCUpyVJCLJpW7YtYnRazWdQ5/NF/oCD46QeqMiCbxQUl7DF1eiebollQxMzoXv6XPCPjODvNPvIhPGPqGPGpuygJg4riWoqPG3lyr6AWktehYb/1djvEjg6+FCw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v12 of the swap tier series [1], reworked after the v11
discussion [2][3]. In this phase 1, a swap priority is the tier, and a
per-cgroup maximum swap priority is set through debugfs.

Motivation
==========

After the v10 discussion [4][5], I would like to first land the parts
that do not affect users, before anything touches memcg, with two goals
in mind.

- Make per-cgroup swap device selection possible.
- Serve as a bridge that causes no trouble when the tier interface and
  memcg support are introduced later.

Swap priority already gives us a tier-like structure.

- Devices with different priorities are used in priority order.
- Devices with the same priority are used round-robin.

So each distinct priority is one tier: a round-robin group, with
ordering only between tiers. The existing plists are already sorted this
way, so this series adds no tier list or new field. It only filters the
existing allocation walk by priority for a given memory cgroup.

This is phase 1. When tiers are extended later, the same view holds: a
tier is simply named by (or replaces) its priority, and the debugfs
limit becomes the memcg interface.

The swap queue of the per-priority allocation series [6] is such a
per-priority group. I think that concept could become the swap tier, if
the discussion goes that way. Kairui, Chris, Lian, what do you think?
Whichever lands first, I can rebase on the other.

Use case
========

Interactive groups should get the fast tiers, and batch groups should be
kept off them. A top-down priority limit is all this needs.

Per-cgroup swap in debugfs
==========================

Johannes suggested [2] trying swap priority as the tier. Based on that:

- Patch 1 introduces the swap tier as a swap priority.
- Patch 2 skips tiers above a memcg limit in the allocation path.
- Patch 3 sets the limit per cgroup through debugfs.

The effective limit is the lowest one among the cgroup and its
ancestors (parent 50, child 100 gives 50).

  # swapon -p 100 /dev/nvme0n1p2
  # swapon -p 50 /dev/sdb2
  # echo "/batch 50" > /sys/kernel/debug/swap/memcg_tiers

/batch now uses only sdb2. Writing "max" removes the limit. Limits are
keyed by cgroup ID; a removed cgroup is shown as [removed:<id>] until
deleted by ID.

Known limitations
=================

- Fast path: the per-CPU cluster cache is shared by all memcgs and can
  hand out a device above the limit, so limited cgroups skip it. Lian's
  series [6] makes the cluster per device, which removes the need.
- Lookup cost: limits are in a list outside struct mem_cgroup, walked on
  each slow path allocation. Slow only with many entries, and we set
  few. With the memcg interface it becomes a field check.
- Reclaim: mem_cgroup_get_nr_swap_pages() ignores the limit. To be
  handled with the memcg interface.

Future direction
================

- Add the memcg interface after virtual swap lands, as
  memory.swap.prio.max or memory.swap.tiers.max, whichever the
  discussion prefers.
- Explicit tiers (naming, e.g. /sys/kernel/mm/swap/tiers), only when a
  concrete need appears.
- Per-tier allocation policy, as a separate extension that needs its
  own discussion.

Testing
=======

QEMU (KASAN enabled) with two swap devices (priority 100 and 50) and a
memcg running a 150M anonymous memory hog.

- No limit / limit 100: swaps to the priority 100 device.
- Limit 50: swaps only to the priority 50 device.
- Limit below all devices: no swap is used and the cgroup OOMs.
- Parent and child limits: the lowest one applies.
- Invalid input is rejected; "max" removes the limit.
- Removed cgroup shown as [removed:<id>], recreated one starts without a
  limit, stale entry deleted by ID.

No WARNING/BUG/KASAN reports. checkpatch.pl --strict is clean.

Tool-generated content
======================

Following Documentation/process/generated-content.rst: I used GitHub
Copilot CLI (Claude Sonnet 5.5) to help write the code, the commit logs
and this cover letter, and to run the QEMU tests. The design is mine,
and I reviewed and tested the result.

Change log
==========

v12
- Use a swap priority as the tier; dropped the tier list and avail list
  walk.
- Replaced the debugfs tier mask with a per-cgroup max swap priority
  [2][3]; removed the tiers file.
- Split into three patches.

Changes up to v11 are in the v11 cover letter [1].

[1] https://lore.kernel.org/linux-mm/20260916183437.2946306-1-youngjun.park@lge.com/
[2] https://lore.kernel.org/linux-mm/20260916200434.GA5784@cmpxchg.org/
[3] https://lore.kernel.org/linux-mm/arfnkNBANl0fwrKb@gmail.com/
[4] https://lore.kernel.org/linux-mm/amDCIl51NoNPL7Op@cmpxchg.org/
[5] https://lore.kernel.org/linux-mm/amIlqHQ40baRoz3O@cmpxchg.org/
[6] https://lore.kernel.org/linux-mm/cover.1795439990.git.lianux.mm@gmail.com/

Youngjun Park (3):
  mm: swap: introduce the swap tier as a swap priority
  mm: swap: skip swap tiers above the memcg max tier
  mm: swap: add debugfs to set memcg max swap tier

 mm/swapfile.c | 239 +++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 238 insertions(+), 1 deletion(-)


base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
-- 
2.34.1


