Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6502360A2612
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O3jFBy26
Received: by kanga.kvack.org (Postfix)
	id 614D76B05C1; Sun, 13 Dec 2026 22:04:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C3656B05E2; Sun, 13 Dec 2026 22:04:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 48A306B05C1; Sun, 13 Dec 2026 22:04:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 22B046B05E0
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:04:55 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E58C314021E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:53 +0000 (UTC)
X-FDA: 85541096466.13.DB8C0D1
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by imf28.hostedemail.com (Postfix) with ESMTP id 396C4C000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:52 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=O3jFBy26;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of 30lwfawsKCGkZVbYHcWHUKHNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--souravpanda.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=30lwfawsKCGkZVbYHcWHUKHNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--souravpanda.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797217492;
	b=rlMKoUoLu2/WLyXMYsu4Qurig5mwsYFYqxknx3twzzQPz+L5me6ADrwArgIPCHz5Mttvs/
	KsVvlbyCT78XXcJWcOa50vhrRFQXu46X02ZLGEbvDcbMdLHoY22r4IY/bAuFerRP5Trc4o
	pVuRQu+Zk58nvKUa2ybIm1nfoNPZLnE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797217492;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=XR87ZLjiiG4F93InmqoMWbdd2K8jDlV7Hz9riHTCHWA=;
	b=EX8mwrdP5JUJvybMNtv/RqZKOc4YswtF4KZgo2hDoQNasRQBGEnxleDta3FELD8bFF/85O
	qbv8kC7HcjNXbHp0ZqzBm6QEmXJ0ko4Yf1NJdaQt0HCGCR7SC++T7u9JRlre+glLDcqTqR
	atexDOKIRtxSvZz/fj48XF/OWgan0kM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=O3jFBy26;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of 30lwfawsKCGkZVbYHcWHUKHNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--souravpanda.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=30lwfawsKCGkZVbYHcWHUKHNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--souravpanda.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86444ed2eb4so1347474a34.3
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217491; x=1797822291; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XR87ZLjiiG4F93InmqoMWbdd2K8jDlV7Hz9riHTCHWA=;
        b=O3jFBy26/f98NgsgcA3ZTikfuiyP1MR1vt4MeqvTmidvcCFuxF2GRtSoL4+Ey5m10O
         lmVk0RfKpH2PRf99me0fJW/yV/zlMDjXEB3x7jjCQveUgneaieQp4qr8JpeNEbF6YZbt
         rjjPoSYa/f0z/qZTfk4H8eV5CD4G1p00R5rCDAvVocYyvPl0VUCNeMbM496P54rZqou6
         RRIvi81UEjVuBB8Wk6yWZgM0YeUSj3yJOg6sIhQikd+n3nLAXTcx2AZVhu3klhEVxNcZ
         pnuUKkqQndYm/VlQ5EivKBMa93w95Dn8SX8GN2SbpVTwrEqFDwEJi9+CnzyPOO1MBlyP
         gKdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217491; x=1797822291;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XR87ZLjiiG4F93InmqoMWbdd2K8jDlV7Hz9riHTCHWA=;
        b=ycCnuvXo7p6LCCFQMNiufFyNNulFWLYExEn15qCjVfHv2kUMJ6FVu/QwiENW3IArty
         Rvowa4rYsvMspmwVDKHBCjt8XRmlBkIk98uosqDF0gEof0e7D4HpNzvMx1T3yVr4Xn2r
         mq4uc+xXT2kH+qv/AgH9QpRaN6jJVOMqaVaRknpEEEZX4Lh9yDj9Z5zaIygMNKbIOxG2
         wncZXV3V8QEss9VLLwdzlwpcn+Cdo3ubTERj7LpgUHl9/aQ7LxlULNRooX5ZywFA7KIa
         aRi5IEWftf5V0PKB2N49LT7A/j4hrXt7RmD6feGLpDGT2BZwZaaooRUCnR7/3mhVwjzz
         mv6w==
X-Forwarded-Encrypted: i=1; AL+hErEhB8hHgY31wH1oBMhGxwfyC/S+hrJe8qZRiRohyU3NitV40JjzW6SdbIVDWKiOrJUinzWtxZJoRw==@kvack.org
X-Gm-Message-State: APuU4Z+vAW+elE9mG7o7YKGeMmVPvlyRlFY1C0W2QeWRDfwZvYndJRBj
	Ur/2Ne/3CyebCLN7Z2zm6Up0vzxqD+JZhElVmuCNvHaVnLAJwoAk3MH/SQeTKeNSUTi3/9+v79m
	ljdVRsiBTqlAVl/CEGmCMxC+SFA==
X-Received: from japo26.prod.google.com ([2002:a02:cc3a:0:b0:624:4683:b9])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:821:b0:71b:7f8a:be6a with SMTP id 006d021491bc7-71c5fbc1f13mr6104488eaf.19.1797217490373;
 Sun, 13 Dec 2026 19:04:50 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:41 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-1-souravpanda@google.com>
Subject: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard via
 fallocate() / MADV_REMOVE
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 396C4C000B
X-Stat-Signature: pagppz8xsg76kkae9aifqxif3mdncimm
X-Rspam-User:
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797217492-51915
X-HE-Meta: U2FsdGVkX18XuJBvoz6+73vGH4D5AUs/DT/zNTmmBswD04AR9RVvKDw+XkccqEKIU4cYWmgih8kSrItoIEwdaiF53ZDh11R4EuSBylwJvYE/hxqw7eLpBFo0TDaNXUOaA7gTFLNcCC25Hhl9N+dV95rC8CO8GXyEkimQ5da/rUZiSGtg65uqs6xmtPPjf56PIUbDwIgYwTBRay/8XEIu5TYOfq8VIs3c03plqrVxexw311BmuocDSxQBUaYUhMu4E7RPiX4xYVHY0zlvKpatatGseX51zqH8bjocf2bxv086UucGp2XAzODguJ863zaXyFWq+/HPY55tBipLaMiHniG86ZjbFiC9lcmm6ADPFyrB1HRQdHt8Vj5lh08r/hRiliwPmI6BYXfnMEz8AmaMKYYNtlQjF9ASuPePfuaYSS/kTnME8oyhZ/OOOkDeT58tj9YaVrOYJVO8MsdNOwbXOX0dy8jyOXSPGCOYPBLCQMFvqE80fVTg4EUHETXba+xLj7pLmQBeGI1z7Me2AWzsE1A+KVQ71Gggrf49JcFyLRhTB8stLwEu1nQOESc07vcTP0mUFPTjOtsUep31W/Oy5Tz5lIicc6ErnMEO1Q/Vj3etN+T0Gejlk4f4BjGfUNJALg4cqneTUhyg4sU/sUi8NpdpSQY2Vv7JbLuDdq3PUpDvsNYeXAiYzYC2PtWBXbVZHRDssxpOU8vzRH/hmx1UKkYvSLQpo8f4meVRFFskjwY1hz17oyX2t3eKWitb+wkThf9pqFcQAexUbBJPoomS21rl4TCza862iczcMI8ZVDL22TDxm6U21g/7uiaBZ2nZs7F4Xt2qf+p8eprGdIYYBWDx0Ni81ijS+aNYWonqyob/XYLOAX+qQ2HpRGGV5vk8NepOAbAYfp1GZXaoPbRVTEtvP39LDJgEyf/Arm5krhxbJYB4wpcid8nJFfbzWGaKB+2qX4K5jWsngskldzy
 N28lEQGd
 1aAnWrcSB2VbdVn/P0LjDpLwL7RrMrRX+jOd45kzaSBIKfz/TVF4Q/x/ltqj9kF/jK03VhgWx3UbLb7QDJFau7K55GOjjhDCMj9/sf0iZuL60YLEyvubbb642SbvyKdYchvSkLQi1i29/WmP//CqsdwVyh2K6O0huFZnralpta9gvIBVQv1Fwm+/DUhG9pJEjzkwMvx4LyV5tlhsqJcy6eJIe1KOI/gAce7ftu0OGuBp1HsLFqdkZ4cE0IKQJaXtV2PNxNz57Cm6h620o+ddcYqFjunZpHZdQ6lmr2bH3H3KUsSMKq2Cs8pSK42sz5vmL0FvAQG/UCViqjyZQ/tlFztSl7o1pu4E+yyezHCLTgj3Nuktc57NXS+LkVmVHNdGOYoJ1PgwDZC7EwxWDkzuVOTMfdPg59D6Gf1plHvxFAJ3yGJIqPHnHACjA05A/PrNvLPme6+CpT1innLJKxchjYH/rnWhGZCEwx0A73lf82EyhhI49B5U/1Fwkbpb1fIytkQacFpmwJPeMYQKsBH4sHolua1B/H6mMrn8h2rtjsENB23+OegP37ZmLsy6nWmq+LUGOnxz9M/uY6P78MDHAdhfEmNbOwTpLlfnNWTrjs3+jqZ/+wTqREYGeySCIwbZUR/GEFEI1xxCzXwgDAxOG7el5ssq0cPNK3ObnLWuXzSAnm2Db5t4pyueD9dYN6dIyXDQ7hMPUY+578wMTmB6BM9IcdbsWuJn4LM/u0YwU3xi1ycZVSNkTfieUog88pyclv+OCE2Cm8svL5sqI/ciQQFfG4mXj7Bizr/PfDiN6b8wCtsE+sOUoFHMmpyFWZMHhiBqRIP0LEjqgiJNYXcpOp5Db8BSni1ScGGNqTG2g8zzQZnKItttXYMR8Qum3otP6sYVQ1Co4+1XsXTaq+Yts1gn7BazGaCiJj3tJxGcIsgzmsOacHjhhkOYy1ymG5zIvJHVBGUNBVDYvBTM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Device-dax on top of virtio-pmem is a cheap way to give an application
in a guest a large heap.  With 1G alignment the guest spends about 4K
of struct page per GiB instead of 16M, the mappings are PUD entries, and
the guest physical layout never changes.  What it cannot do is give
memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
application has touched a page the host backs it until the device goes
away.

This series lets userspace punch holes in a device-dax instance, with
fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
madvise(MADV_REMOVE), and passes them to the host through a new
virtio-pmem discard request.  The host frees the backing, for example by
punching a hole in the backing file, and the range reads back as zeroes.

  Guest
  userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
       |
       v
  vfs           vfs_fallocate()                              [patch 5]
       |
       v
  device-dax    dax_fallocate()                              [patch 6]
       |          1. block page faults on the device
       |          2. zap the align-sized mappings covering the range
       |          3. -EBUSY if any page is still referenced
       v
  libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
       |
       v
  virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
  =====|==============================================================
       v
  Host VMM      punch a hole in the backing file

The granularity of a discard is whatever the host can free, 2M for a
hugetlbfs-backed region say, and has nothing to do with the size of the
guest mappings.  Device-dax only has mappings of dev_dax->align, so a
discard zaps the entries that cover it and lets them fault back in at
full size.  Guest mappings are never split:

  guest mapping   |<------------------ 1 GiB ----------------->|
  host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
                                        ^^
                    released to the host; zero-filled on next touch

Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
to 4 add a ->discard() hook to the nd_region and the virtio-pmem request
behind it, patch 5 lets a character device implement ->fallocate(),
patch 6 is the device-dax side and patch 7 a selftest.

Changes since the RFC:

 - Patch 5: let every character device through instead of only those
   that implement ->fallocate().  One without it now gets -EOPNOTSUPP
   instead of -ENODEV.  (Jan Kara)

 - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
   overwrites device data, so it now skips unless DAXDEV names the
   device.  (Sashiko)

 - Patches 2 to 4 were one patch.  It is now split into the nd_region
   hook, a refactor of the request path and the new feature.  The
   ranges are checked in one place, nvdimm_discard(), which also
   refuses a read-only region.

 - Patch 6: reject misaligned requests before taking the per-device
   lock for write, clear the device_dax binding flag before waiting
   for readers on unbind, and fail a request that the ranges of the
   device do not cover contiguously.

 - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
   device that is too small.

 - Rebased on current mainline.

RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpanda@google.com/

Sourav Panda (7):
  dax/device: validate mmap offset alignment against dev_dax->align
  libnvdimm: add a discard operation to nd_region
  virtio_pmem: factor request submission out of virtio_pmem_flush()
  virtio_pmem: add VIRTIO_PMEM_F_DISCARD
  vfs: allow fallocate() on character devices
  dax/device: add fallocate() discard support
  selftests/dax: add devdax_discard tests

 Documentation/ABI/testing/sysfs-bus-dax      |  10 +
 drivers/dax/bus.c                            |  42 +++
 drivers/dax/bus.h                            |   5 +
 drivers/dax/dax-private.h                    |  17 ++
 drivers/dax/device.c                         | 195 +++++++++++++-
 drivers/dax/pmem.c                           |  15 ++
 drivers/nvdimm/nd.h                          |   3 +
 drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
 drivers/nvdimm/region_devs.c                 |  45 ++++
 drivers/nvdimm/virtio_pmem.c                 |  31 +++
 drivers/nvdimm/virtio_pmem.h                 |   7 +-
 fs/open.c                                    |   3 +-
 include/linux/libnvdimm.h                    |  19 ++
 include/uapi/linux/virtio_pmem.h             |  49 +++-
 tools/testing/selftests/dax/.gitignore       |   2 +
 tools/testing/selftests/dax/Makefile         |   3 +-
 tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
 17 files changed, 818 insertions(+), 40 deletions(-)
 create mode 100644 tools/testing/selftests/dax/.gitignore
 create mode 100644 tools/testing/selftests/dax/devdax_discard.c


base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


