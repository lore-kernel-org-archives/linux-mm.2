Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C84D2606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qf+Gc4P0
Received: by kanga.kvack.org (Postfix)
	id 84E7B6B05B6; Mon, 21 Dec 2026 21:51:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FDC06B05B7; Mon, 21 Dec 2026 21:51:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6EBE16B05B8; Mon, 21 Dec 2026 21:51:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3BF006B05B6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:51:11 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0F02EC01BC
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:09 +0000 (UTC)
X-FDA: 85570092258.09.74F0B0F
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	by imf23.hostedemail.com (Postfix) with ESMTP id 428EF14000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:07 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qf+Gc4P0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907867;
	b=sR4swT9QT/GXbJ1HAboNWFP+CZp37iZRgqwezNbxQpkFW6dPbNLlncu4U4K2KQhbyDHME8
	43zZIaCmp/p7fkgigLZrowxBSB6p01hiYns4jXWgmiCzqmonbhGpDRpzixdSrFrjqIx+8j
	NF2WqS4Nk2omv1DmPF5BtDzZ7suGmH8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907867;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ApLuKsbplrjDnp0X5vxpmAPohRpQ5Iw1vsV9ImfQ6ls=;
	b=wJNS4Yz8rYx+sNhJKxOtqftgEs3lCWGYHZhmzLFvoLmZwsP5g2U2DFkSkdbaep7wnAfoBB
	X9jX2dbM/HKeyoFiSDjF7zoXRzeiyCuVeo4APushFrERWowaJ9wnbcuPVLEXE+uAOpzWKC
	j3DE+RRWxBmxhZ9bWdMuL1W2jYL7Bss=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qf+Gc4P0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so144055b3a.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907866; x=1798512666; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ApLuKsbplrjDnp0X5vxpmAPohRpQ5Iw1vsV9ImfQ6ls=;
        b=qf+Gc4P0WmLKHpTmO+AEuLsbnlCj5O4UQMjrE5/228gT2NI20aQdmiEdVWJoIh4eQV
         sjdEvmP25uRajXyNf+AjAAaDUndHYuYZajcm/sISvcyGbpwzzKh15dw6hciKIrqvmm6P
         GfcPdOaFbEt5lKrNKmCL0YEQ3UJAbr3JID6gs/oAwdiwTeeJxGPE/Y/cFoRUPpaQefyQ
         PFJzMl0bIjvpivVNGlYlk/EIKGc57+pSTYLRJ2NR9N2N9ghgkcSh3DTqfiZlgT3BKs8v
         UdWb9fsFccbPG0lzl1YosP/jumfSqPKPJEwfAxAY5sIIKHi6Vo82HwK56TWwJQ/W12xd
         lnNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907866; x=1798512666;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ApLuKsbplrjDnp0X5vxpmAPohRpQ5Iw1vsV9ImfQ6ls=;
        b=GOApHwDM7EnFQQ9SGeTeewAlnuQZfTds4B1RZaeASHU5L0LvH+rjJT7CE5dnd2ejGi
         buO2vivu+E10m/p8Lq6UWK9CnLkcg5dctHWhMlY2946XMGtMzGq3/968XjfPx3a9irO8
         ljHF2F7iGiikhcFc9flIt+ROwKMlfvfi00AhebnxgEOPuDS7uBsFrB8lBQXnORQEwP10
         MwPHAyqgqDnCiRypai9BLuHEos9sKlXd1cuApJuWsO8rL0Bctzh74z4GygsLFU6PS8mJ
         aWRL6J5rtgdYRY3wqKVkUWaUiv6LdIQ3j9otG0X4nw2zuNacBfxpdvMw6InawDM+xHtt
         n04Q==
X-Gm-Message-State: AB4q+uEMKQ2v0c7Gb7u/Vc1GAm5+J6zqepwfJb5+bMBVN7aJIZFR2gGQ
	tw0cT6tUpiWTPf8t+RB0IVZzSAgfQV6FYZszWXDnFJ1gHE8xRgqjLOga1/siNYLdb/k=
X-Gm-Gg: AZFdTZdF/u8ahX8csa7xgGaLLUU6pMpOlUGCjsYJc0P1QRGjE0icANUwumUDxgL6lpW
	Y6SLxvkWcZUKUiJp5Z/ANVvv5Opd9P5jbS2NXcPTzBTIrVgyB/Gf7IfjYRXY24QG3BGfDmzwFPx
	+dFSveKZZOIQRphNlL+BRkcTRl2bsy40OoEv92da/UEgDEeH10dDWQum0JilMO9dV4AqoZQv1Px
	idmH+Tgh2xc4kbLwoUYZKlhjcnTxbqHa0yX055xQX3zUIXzEIBNBCNf7M7/Wp3g4E0q9m55I0Dr
	qELGeFAA0TQ2eTFpK0D97YPHephcauMc+ze6z4w7xoIWZWM3BICmRRhzDnA6QCM/rnK1B9v3wV2
	i28k1pjLFEiuIpXZatrGpTBQzaMPoryiVnOZBEpU/zXToE+Qr8ywIUxyH8jqMJntcGJ1deAhKtl
	uFMfN7CkgKCB75pGnJlfNMuXWQf31QS5zMLMC6V1Eci0VORD4kApiqqHu0MZB9X9AsIsTC/yiNn
	Uq54dRSLZjOD3/+O7Vd92gS90rccfw9hJRkgPdZP14xQojZ1u4EHWICyAevrTgu+f3xwoJwck23
	xI2CsgMrd2cgopD6lvnwicVaYtwjY/xsVgFMjj2ZNikEYmLxfdK0YodffNgpHoXK0jwsSVvcuof
	VFNBWof4=
X-Received: by 2002:a05:6a00:2e13:b0:8f2:40d8:aff8 with SMTP id d2e1a72fcca58-8f274dafdf9mr563136b3a.12.1797907865967;
        Mon, 21 Dec 2026 18:51:05 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:05 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 00/15] mm/swap: introduce a priority queue for swap device allocation
Date: Tue, 22 Dec 2026 10:50:40 +0800
Message-ID: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wgorumabjqefkwxw58bn3egpnyttnw39
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 428EF14000A
X-HE-Tag: 1797907867-842398
X-HE-Meta: U2FsdGVkX1/dVUPZ6Sr8kolM3ZYdgQjJqZr6P6Y6TPOhMYP0pjQJNIjhMEMbYwULuXlJHh4s4JfbNA7S/SMe6bhuRzQbylez5BvwKUDsVdNAGlpDEjj68QwVkVSlwPTsaHsMzXmq/UUEo4o5h+YzQN8Ukn4HcMKWjTiZGS7kIp5QLK9APZLZSgYQwsF2/si8/KjCNTR0ss97Rzqy2YhGBljUqIZh48YV6vCp9OCY3NffxxLWffvUPZ6D6H65mbAKbO9lW5xb1KD5BC5QGY9iXqaKBFbF2mMzOlu6VJ+rnKQMFNRBOTxD1yueMl4FYJYDOsu9ZhmJNcsCfav26SMYaQ9zYkxdeaowewslBF+RV3PMldQe+GLdo9W3cpGeBbInQAXujb1KgBQAawbaJj670ad4269RQd40PHRJ9Ka9YthIDcavMCNoT04ERghht05RXOLKtpK6oefnXcFUFHIcG5UIbfSwDXSnC5XcZhge8T+oLEDbU3NWxSCAoh5kVqKhi5N3do9f8YllGr/pEeZvrpQ/cA18zfpFXR/JqSLDMATNsYnx0ILyhgWM5lqwllO5fKyjCzEd4+6lLh/Al9/XlLQNIAfWKLLdqeeqllJDrPM26SxpoDdoiLyyxLkN0I3FaNtCjV0Prqhl50a+vr07SVPK0wEr8YtKnSfU7VE03q5XJgO4KRBqtpImWfJxYVDuP04wU5+mRdS+nVO2bUlS+AupJ8pD6pcPPwDhGgzBKOa8+RA8rtydx9ILiCmWY2YKSQOMfpK1B2xLy0zGzBEmJIml8JujwnY1+HqZqsJ2lz9O3+z01jZBkqPhhPpHMwDqyW3P5/3SVcsIjeLrdQvOQwGv5ypzAd5rR7KXT3T0kFRmGcVaaMJHzB77Xi64a7ITW7GF2z4Dbr8cqcpp2d19iR0hjN4+yM7qj9M9greBkocGnPfitjIdTuQKfzGzwxYg+0fdkL4Ec1YUZBGu0RM
 CpetIe9t
 uBpX/CtOCMzZp5rHR8HjGlwIiIZEP88mTevwMtKOY8r5H0U5pADiDLV/tIMmG9XTBwNgdFeGfaiubyCxoPHeeFHlAkSaQl385tOHMLEO2RNojRc0rKGJcS7uuFh0PPEGvipqtoCBFI7yqh7fOJvm3WAKLC7yOD9G6nuJplw+CfVDwhh1JI6RzEOgBKUdw95DyAkTuH68U9d+1F9WmYYkUTkapw+F/FhgsKmMtFKkpmajroiiEGkhWy7XOafWLuIWl6jBjy8TIZdxav80TVT1EUlrGr8F9nOk6rP4mJiozlUPT6vFiKKbRs0oZB67tpI6ASJ7cTK+DrMSJTP1pdWBAUB+kze002mQtg5n4hYdtutEZbOruW+Tl6ZEK7+pxMoMSKAoJvV6/79CwbeBWZ6YzAs0xZ7xnTYD0XcnRHmD87TmV5ZDzqLWb7jbsgJjE2X03qhvATOURgHh87g0s05zbfDlHRBJQdPBP7AZFFLB/xlJ4+eYjsIPymiFn0aMe2qhlXnqxudvIHxJLypgF02Lg/5biDrH9EEMA1MzxDJzlVobV9Y0FI/qeigPnmWWwES0Dmceh0q8Zbf5CUdklzrjOnCj3Nzu1yn8jomU74KPQIFzKsWrVg+QuYmtVZI5PG+WyIdvmOAzEHebT6dnkKvWXu+BvwRus9pIra2ZrEyKUiAm3I5iq29iAfrAbQzzY9jORqKyQUPw2NEXeZEFhCtH9Z8nJrMkSlTp6EutQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Happy holidays! I don't want to interrupt anyone's break, so please
feel free to set this aside until you're back. It looks like a few
people could use these patches now, so I spent part of my own break
preparing, testing and posting this revision.

This is v6 of Kairui Song's swap priority queue series.

Special thanks to Chris Li for helping bring the series down from
19 patches in v5 [1] to 15. After reviewing v5 [2], Chris replaced
the per-priority rings with a flat array and a one-word availability
mask. This lets patch 11 handle traversal and rotation directly,
eliminating the need for four separate follow-ups (v5 16-19).

Today the swap allocator can reuse a cached per-CPU cluster before
checking device priorities. When selecting a device, CPUs rotate a
shared priority list under swap_avail_lock.

This series selects the device first, then looks for slots on it.
Each CPU tracks its own position and page budget within each group
of equal-priority devices. This takes the shared list rotation out
of the allocation path. Swap priorities, memcg accounting and limits
are unchanged. There is no new userspace interface.

The array holds devices in priority order. Under the swapon_rwsem
read lock, the allocator takes a local copy of the availability mask.
The first set bit identifies the highest priority with a candidate.
Each attempt clears one bit in the local copy. For a large folio,
retries stay at that priority so the caller can split the folio
before trying a lower priority.

This series applies on top of mm-new at 14b95caa9960 with the
off-list fix [3] applied first. I sent that fix separately because
the existing plist allocator also needs it.

Changes since v5
----------------

- Kept the swap header and hibernation cleanups (01-02). Split the
  enable and disable helper extraction from the change that narrows
  the scope of si->lock (03-04). Kept the common swapoff cleanup path.

- Simplified the iterator and distinguished all descriptors from
  writable devices (05). Clarified when readers take swapon_rwsem
  (06) and how swapon publishes swap_file, restores the reference
  and enables writes under one write lock (07).

- Preserved the original order when a device fills up (08). Mark it
  unavailable before checking whether to schedule reclaim. Retained
  per-device cluster selection (09) and the restriction on direct
  reclaim when allocating cluster metadata (10).

- In the flat queue (11), dev_group[] maps an index in devs[] to its
  priority group and group_start[] gives the group boundaries. The
  availability mask replaces the tagged pointers.
  Rotation uses fixed per-CPU storage and skips groups with only one
  remaining candidate. A rebuild assigns starting offsets in the order
  CPUs appear in for_each_possible_cpu().

- Dropped v5 patch 14 to keep swap_active_head for queue rebuilds
  and swap throttling.
  A failed swapoff rebuilds the indices before restoring SWP_WRITEOK.
  Throttling uses a read trylock. Removed the available list and
  plist_requeue(), but kept swap_avail_lock to serialize updates to
  device state and the corresponding queue bit. Renamed the off-list
  bit to SWAP_USAGE_UNAVAIL_BIT to cover full and disabled devices
  (11-13).

- Split the single-cluster discard helper from the policy change
  (14-15) as Chris suggested [4]. After an order-0 allocation fails,
  the allocator scans the array for pending discards, takes a device
  reference and drops the read lock before I/O. It retries allocation
  after each cluster returned, with a limit of one such cluster per
  swap type for that folio.

Testing:

I ran Kairui's benchmarks [5] on one x86-64 host, one 64-vCPU KVM
guest at a time. The table compares the 7.4-rc6 base (14b95caa9960)
with the same kernel plus the off-list fix [3] and all 15 patches
in v6.

For kbuild, I built the same source (4dbe24720eb3) with
x86_64_defconfig, make -j96 and eight 8-GiB ZRAM devices. Each build
used a fresh output directory. The BRD test used twelve 8-GiB RAM
disks, a 24-GiB memcg limit and one invocation per kernel.

  usemem --init-time -O -y -x -n 32 1536M

Times are in seconds (means for kbuild).

  Workload        Runs/kernel   SYS: Before -> After      Wall: Before -> After
  kbuild, 2 GiB        12       8131.20 -> 8000.58        242.19 -> 240.39
  kbuild, 3 GiB        12       3972.04 -> 3946.02        167.22 -> 166.93
  12-BRD                1         67.53 ->   59.39          4.54 ->   4.41

With the full series, kbuild used 1.61% and 0.65% less system CPU
time at 2 GiB and 3 GiB, respectively. Elapsed time fell by 0.75%
and 0.17%. BRD throughput (48 GiB mapped divided by elapsed time)
rose from 10815 to 11139 MiB/s (+2.99%).

Effect of the swap queue (patch 11)
-----------------------------------

I also tested two intermediate kernels against the same base.
Both include the off-list fix [3] and patches 01-10. Patch 09 moves
the per-CPU cluster cache back to each device, so the allocator
must select a device before it can reuse a cached cluster. The
second kernel adds only patch 11, which replaces shared plist
rotation with per-CPU rotation.

  kbuild, 2 GiB (mean system CPU time, 12 builds)
    Before:          8131.20 s  (global per-CPU cluster cache)
    After patch 10:  8713.76 s  (shared plist)
    After patch 11:  8083.86 s  (swap queue)

  kbuild, 3 GiB (mean system CPU time, 12 builds)
    Before:          3972.04 s
    After patch 10:  4362.86 s
    After patch 11:  3969.00 s

  12-BRD (one run per kernel)
    Before:         10815.42 MiB/s
    After patch 10: 11452.47 MiB/s
    After patch 11: 12206.19 MiB/s

I used one boot per kernel for each benchmark. BRD throughput was
6.58% higher after patch 11 than after patch 10.

With per-device cluster caches, patch 11 reduced kbuild system CPU
time by 7.23% at 2 GiB and 9.03% at 3 GiB compared with patches
01-10. This brought system CPU time back to within 1% of the original
baseline at both limits, while still letting the allocator select
a device before looking up a cluster.

Thanks to Kairui Song and Kunwu Chan for their feedback, and to
Youngjun Park and Baoquan He for their work on per-device cluster caches.

Best regards,
Lian Wang

[1] https://lore.kernel.org/all/cover.1795439990.git.lianux.mm@gmail.com/
[2] https://lore.kernel.org/all/CACePvbUV+EDwwmjeER3AHrr=CgdFiGd-hRyqNqKr-MUp4VR5Uw@mail.gmail.com/
[3] https://lore.kernel.org/all/20261220142710.2727-1-lianux.mm@gmail.com/
[4] https://lore.kernel.org/all/CACePvbWxj51BCy2-JVDQwqsZtBxNzUVkRHOu1NdzR+VXntWUUw@mail.gmail.com/
[5] https://lore.kernel.org/all/20260714-swap-pcp-priq-v1-0-de9b164ed419@tencent.com/

---

Kairui Song (11):
  mm/swap: remove unused parameter for reading swap header
  mm/swap: clean up hibernation error handling
  mm/swap: extract swap_device_enable() and swap_device_disable()
  mm/swap: clean up and document swap device availability flag locking
  mm/swap: introduce swap device iteration helper
  mm/swap: change the swapon lock into a percpu rwsem
  mm/swap: serialize swap publication before removing swapon mutex
  mm/swap: consolidate swap inuse accounting helpers
  mm/swap: remove available list
  lib/plist.c: remove requeue function
  mm/swap: extract the discard of one pending cluster

Lian Wang (3):
  mm/swap: avoid direct reclaim when populating swap cluster metadata
  mm/swap: add flat priority-ordered swap device queue
  mm/swap: bound synchronous discard to one cluster per swap type

Youngjun Park (1):
  mm/swap: change back to use each swap device's percpu cluster

 include/linux/plist.h |    2 -
 include/linux/swap.h  |   40 +-
 lib/plist.c           |   71 ---
 mm/swap.h             |   12 +-
 mm/swapfile.c         | 1077 +++++++++++++++++---------------
 5 files changed, 606 insertions(+), 596 deletions(-)

base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
prerequisite-patch-id: 0203d8528449a6cd565eb0ddf0cccd6106ea9aab

