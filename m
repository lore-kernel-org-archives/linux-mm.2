Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CEE9606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:00:21 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 284F26B05DC; Sun, 13 Dec 2026 22:00:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 25B816B05DE; Sun, 13 Dec 2026 22:00:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 16E636B05DC; Sun, 13 Dec 2026 22:00:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id ABDA56B05DC
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:00:10 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0942D401F2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:00:08 +0000 (UTC)
X-FDA: 85541084496.07.B52C0E0
Received: from lgeamrelo03.lge.com (lgeamrelo03.lge.com [156.147.51.102])
	by imf24.hostedemail.com (Postfix) with ESMTP id C7CF0180011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:00:05 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lge.com;
	spf=pass (imf24.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.102 as permitted sender) smtp.mailfrom=youngjun.park@lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797217206;
	b=E/HmhkX1ZvZXYQRcG634DrTVcuSgRWny2MCqPDWY6k2wLk4GJxYdd6i9KGpHnwUFIqZwqi
	cKPmcm/47fa9+8GueddsWzL5v0MLqPann6uh+J8ll55hxjqL0qHS3/vU0+oWbbbTZsDwu3
	e5wSGKCWLc7MYaKNP3VOaum9+I2+DNM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797217206;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=ONadrH24MekFR7De+3ttETVWw5DmakvQX3l25CYU1/o=;
	b=E1BorSK34fP6pkL0cSbb6T4XYv2vYdLcvOTzfG5l4xe6EroCjFoiOOuFLsgW9yc+og979T
	DoguHLhgl30POBLF4hwNtfcdGO44fkx9ftKmu9DoxQsXR9mIPX+PzyGbGYu8WVWFguYXg/
	YTlezjviePTKt/IAHVm1wsDQWRZEIUA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lge.com;
	spf=pass (imf24.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.102 as permitted sender) smtp.mailfrom=youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330.lge.net) (10.177.112.156)
	by 156.147.51.102 with ESMTP; 14 Dec 2026 12:00:01 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
From: Youngjun Park <youngjun.park@lge.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	Lian Wang <lianux.mm@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v13 0/2] mm/swap: per-cgroup max swap priority via debugfs
Date: Mon, 14 Dec 2026 11:59:54 +0900
Message-Id: <20261214025956.3098618-1-youngjun.park@lge.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rrid61is98dq6844uo7d16s3om97otyk
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: C7CF0180011
X-HE-Tag: 1797217205-441900
X-HE-Meta: U2FsdGVkX1+ktezr9gbuQgkYIdnNPl9rJmEDtDddEPuZ7kVkayCIqS/ZIq4PwV7WtMSPqJlAZyx6/X3uIMdS3ZxvM6z60feogjmQUJTOr2fYkH0slYnT7aNhbQRl0ISDVd10xlLQw6LO0dAJoJSN4Fom7ElgLAqfg+H3fgNXx8+pbD0CVjRbBPj0YsrvMFdeDhmHTF1XOaoNinaYmoIViKPcqxyPE+1L4AcVSd2m4B8hiTveIEav5Cf13DNd4nR0+2mO5tB9wvXynL0DzXosa2VJEjExB+MuBi2RPtsG+7XRTCX63SZueOXcmQspzDbkdFLvpIb5hMOgPWCm/cCovJWHO0jX0ux/yt2S8xdtvHXdXAMTzqBWqlH+llTg68QXXRC/35JMG82A+VokE8Pe2TRKP6oedFmaU9Qug4I3Ed+d22S67MmnblLP0tMpfapbW3I1OAwWrztLsPXl2SeIKzWs7vjcaqJgnXik8ZdEpHOqU0A/WyB/hkWjtS1k6apH8B1l8qPD+WZ6ioLbtuDgU77UBW5a44SfhUsrwEIcUDzApwrZuMhPW5/BSzhzClT5ErZHv7RL6HJzmhA92sqb+dUgG5wShQx0n6pqxjz6m7DOY3ZW5gW7qfnYM2G+zmvfxb8lesetyNGlmqNozCr56Gb8av7EoHYrhmdsREIC3sGmpUtQIuROSE7ZEeRAT85+/59r6CptRsXLbacGnObVf8RRpZkYjJexOky9t0LGTPdlAEl9Tcvn1RB6pu/tdXYn306ZHFhcEEo5ev7eFpQrhED5MYUKqnniVLN7tiSKqg7s5M+1U4CrI5EemFN76R4SN1r+oMV9bCpgTFMP5f57dERIID7WyEWcodbCSeBxXuNhbGnA0YIi/ALu5qqpgkBglehZ7kyINUP7uPX89+c7lT984ew935GkXnBqSb/96VGWK7pGSCkn/jx8duE0WvZ1V8SeZ1NWFCBq0VU2P4N
 2f0UW71Q
 cS7eMEwa2p7Wx5GUul4wd4BkMwS+3RCoTRWky07QHj7Bi4cdYeAIsLR5zg+lU6q557i4wsh7eC1WVDSjtJpg1TF8w1FFe3p8G7QU/bD6V+OzTBm5bG0YiJWl0gc+6556AHlPHWaS76e2Xb65sFb3D9P5MamZ0bWO3ugcPShKtOWsgjnB/iZoO9/7xonre17OqKZZEsQFUKC/s8z5bMN4p8AOEDCe1Y+oEmenKt8fKy745gnvFlRRuBkYW2AQrycsVV8xlo6dzunPhzPIGZ2B1ajSxdFlMx6zUBhskXTdI0RopcJyvIhrnZ1HKJTrgRgfEuSIOaAtEURJslgrmXyjXnfibrgkpo7uqvH8A6tkAeQZdZM7my0y0JHMefmvibo9LiRnDDfDWYSZJTnvxiL4q2BJ+Z3mELl27A0nBzz0WiUe6ju8rnHtGa5KO6Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v13 of the series [1] that introduces swap tiers together with
per-cgroup swap device selection. Following Barry's review [2], the tier
part is dropped for now, and only the per-cgroup part, the actual use
case, remains: a max swap priority per memory cgroup, set through
debugfs.

Motivation
==========

After the v10 discussion [3][4], I would like to first land the parts
that do not affect users, before anything touches memcg, with two goals
in mind.

- Make per-cgroup swap device selection possible.
- Serve as a bridge that causes no trouble when the tier interface and
  memcg support are introduced later.

Swap priority already gives us a tier-like structure.

- Devices with different priorities are used in priority order.
- Devices with the same priority are used round-robin.

So each distinct priority is one tier. v12 added this as a swap tier in
the code, but v13 drops it following Barry's review [2]; it is
introduced later, with the interface that needs it. This series only
adds the per-cgroup max swap priority.

Use case
========

Interactive groups should get the fast devices, and batch groups should
be kept off them. A top-down priority limit is all this needs.

Per-cgroup max swap priority in debugfs
=======================================

Johannes suggested [5] a per-cgroup swap priority limit. Based on that:

- Patch 1 skips devices above a memcg limit in the allocation path.
- Patch 2 sets the limit per cgroup through debugfs, by memcg ID as in
  /sys/kernel/debug/lru_gen [6].

The effective limit is the lowest one among the cgroup and its
ancestors (parent 50, child 100 gives 50).

  # swapon -p 100 /dev/nvme0n1p2
  # swapon -p 50 /dev/sdb2
  # id=$(stat -c %i /sys/fs/cgroup/batch)
  # echo "$id 50" > /sys/kernel/debug/swap/memcg_prio_max

/batch now uses only sdb2. "max" (or 32767) removes the limit. A removed
cgroup is shown as [removed] until deleted by ID.

Known limitations
=================

- Per-CPU cluster is shared by all memcgs, so an unlimited memcg on the
  same CPU can use a lower priority cluster left by a limited one.
  Lian's series [7] fixes this.
- Limits are in a list walked on each allocation; slow only with many
  entries. The memcg interface makes it a field check.
- Reclaim and folio split ignore the limit (mem_cgroup_get_nr_swap_pages()
  and mem_cgroup_get_folio_swap_margin()). folio_alloc_swap() checks the
  devices itself for the split; both go to the memcg interface.
- Only a max priority can be set, no min. So a cgroup cannot use the
  middle tier while skipping others. will add it if a concrete use case appears.

Future direction
================

- Introduce the swap tier concept, when a concrete need appears.
- Move the debugfs limit to the memcg interface, as
  memory.swap.prio.max.

Testing
=======

QEMU (KASAN, lockdep, PROVE_RCU) with zram swap devices at priorities
30, 20 and 10, and memcgs running anonymous memory hogs:

- No limit: swap goes to priority 30 as before; 64K mTHP swap out whole.
- With a limit: swap goes only to devices within it, falling to lower
  ones when full. A limit below all devices stops swap-out without
  hanging. A 64K mTHP with no space within the limit is not split.
- Parent and child limits: the lowest one applies.
- debugfs: set, update and remove a limit; bad input is rejected; a
  removed cgroup is shown as [removed].
- Stress: swapon/swapoff, swap-out, mkdir/rmdir and limit updates at the
  same time.

No WARNING/BUG/KASAN/lockdep/RCU reports.

Tool-generated content
======================

Following Documentation/process/generated-content.rst: I used Claude
Code (Claude Opus 5.5) and GitHub Copilot CLI (Claude Sonnet 5.5) to
help write the code, the commit logs and this cover letter, and to run
the QEMU tests. The design is mine, and I reviewed and tested the
result.

Change log
==========

v13
- Dropped the swap tier abstraction; priorities are used directly [2].
- debugfs takes a memcg ID like lru_gen, and is renamed to
  memcg_prio_max, as Barry suggested [6]. Added his Suggested-by to
  patch 2.
- Fast path uses the per-CPU cluster if its device is within the limit
  [8].
- Sync discard stays within the limit, and a large folio fails with
  -ENOMEM instead of -E2BIG when no device within the limit has space
  [8].
- A cgroup without its own memcg is rejected [9].
- Writing "max" or 32767 (the highest priority, so no restriction)
  removes the limit; removing a limit that is not set no longer returns
  an error [9].
- Rebased on mm-new 2a1bf643e45a.

Changes up to v12 are in the v12 cover letter [1].

[1] https://lore.kernel.org/linux-mm/20261202084826.2131931-1-youngjun.park@lge.com/
[2] https://lore.kernel.org/linux-mm/CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com/
[3] https://lore.kernel.org/linux-mm/amDCIl51NoNPL7Op@cmpxchg.org/
[4] https://lore.kernel.org/linux-mm/amIlqHQ40baRoz3O@cmpxchg.org/
[5] https://lore.kernel.org/linux-mm/20260916200434.GA5784@cmpxchg.org/
[6] https://lore.kernel.org/linux-mm/CAGsJ_4wp5Eiz57WOx1kLKTV7ba=mn8Xp0KVpbaH20NooUH1Dxw@mail.gmail.com/
[7] https://lore.kernel.org/linux-mm/cover.1795439990.git.lianux.mm@gmail.com/
[8] https://lore.kernel.org/linux-mm/sashiko-outbox-247384@kernel.org/
[9] https://lore.kernel.org/linux-mm/sashiko-outbox-247385@kernel.org/

Youngjun Park (2):
  mm: swap: skip swap devices above the memcg max swap priority
  mm: swap: add debugfs to set memcg max swap priority

 mm/swapfile.c | 219 ++++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 211 insertions(+), 8 deletions(-)


base-commit: 2a1bf643e45aca29e09262f0dcf2bad226ecc664
-- 
2.48.1


