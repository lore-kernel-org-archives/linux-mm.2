Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A37F606A693
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 01:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UwLcAVrO
Received: by kanga.kvack.org (Postfix)
	id E27206B05B0; Sun, 29 Nov 2026 20:24:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD7416B05B1; Sun, 29 Nov 2026 20:24:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC6336B05B2; Sun, 29 Nov 2026 20:24:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9D3556B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:24:00 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0D97D120944
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:24:00 +0000 (UTC)
X-FDA: 85490039040.17.DC7449F
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by imf20.hostedemail.com (Postfix) with ESMTP id 3C7511C0007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:23:58 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=UwLcAVrO;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 3LNAMawsKCF8PLRO7SM7KA7DLLDIB.9LJIFKRU-JJHS79H.LOD@flex--souravpanda.bounces.google.com designates 209.85.216.71 as permitted sender) smtp.mailfrom=3LNAMawsKCF8PLRO7SM7KA7DLLDIB.9LJIFKRU-JJHS79H.LOD@flex--souravpanda.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796001838;
	b=kf/D7Z7wkMjuDdnXS7eSkXcWoY/TyLh2dRp6h2IxYT+Gr8AuN/lMaspubV6IvbBVwmVdv+
	NTOOWaI3Tb2Tsp2YfHh3kRw9dphATNNt3tYNMtsepZ5bD+Gwhc2qDBZMn4m/U+UnJgF4c7
	7HHA12h1++qf0Xq5B5vO+mYHOvIYHIU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796001838;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=AI7OA3R/b+0ihzuydEAYO/16ywaFcZfLh4xvpwCrpVY=;
	b=n7LWWVGAua52Pc/DmqvVoE65OG1oNbUwYKSltaJwS463tjSOnCl+ZA5RmcGJwGP/VrbG43
	Biq/GOjPdeIwTee9n6sujxZbzqMP2i710YZ2SSf/lnZ0L8ymX7DKZtc1PBFS/z2fXe4lto
	DgKGupEPkCrcIR4JUjSf9WoG6tgFCJc=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=UwLcAVrO;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 3LNAMawsKCF8PLRO7SM7KA7DLLDIB.9LJIFKRU-JJHS79H.LOD@flex--souravpanda.bounces.google.com designates 209.85.216.71 as permitted sender) smtp.mailfrom=3LNAMawsKCF8PLRO7SM7KA7DLLDIB.9LJIFKRU-JJHS79H.LOD@flex--souravpanda.bounces.google.com
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b45655b428so9202326a91.0
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796001837; x=1796606637; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AI7OA3R/b+0ihzuydEAYO/16ywaFcZfLh4xvpwCrpVY=;
        b=UwLcAVrOS3aX48Oe3BNz81uz/JKi7Pn4Fu9zoeyn7ZLGcg8+kCiHAwJBIoGZQnhL+p
         2aqUUMbTLbDCihkgPHGkqt4Q6ywNPF2qC30qVIcxEMGAUSq+VLjEkhssoBDt8uSJDcsy
         uWmJGdX7n3zLBWssDO7Q/7DWENq7Imw/l/mAWL1jUWzCajuB8cZova9w31ErBJyFoZ2a
         V3mr0tSJXtUpLnOWCa3JSIF6OXpOpVSjU6EL0Xktr4TFxv+g+mujbCRIbqTA4oYOvQRJ
         ggo7RzyibwrNNeie/YVC5BP2T1Vxzdgry6uxjpGjlPBEq5BoJMyafyHa3v13n+20FFfP
         7Q/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001837; x=1796606637;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AI7OA3R/b+0ihzuydEAYO/16ywaFcZfLh4xvpwCrpVY=;
        b=AFzCLYykyAbEaRu+FkV9Ui2glEttUB/NDMFIDXfeEN0nnIQZN+GXECL55PF/cVM2gD
         aA19o+HoDDg3QKyuNb0WKeOpMuo4o9WV0HHhuON5+vsUCA7RkrGMPSFedG4YZmx0Q7UZ
         9sdtvsonx7Rlp+9lqgPiMl8mF4l0LTG2PChD7zt3YQ48qzlmzKM+rSA5PICwhDXLc1UU
         QUNLVuUGBUEZMuZhmGJaXu/ZsZUk2z/9Pbj8sqxPZi97elWvufnznKrh4DezPln/4aX0
         X9Q7/a4eBJ7tjFKXhUfYXs0vN/7L28gDEmeCb7m+LHWWI6Lzlax/OiKwLadcYNlSliKH
         oZlA==
X-Forwarded-Encrypted: i=1; AL+hErF2iqyFSxNDjTkIv+S1KCNwPuE97H+9LtK9KSH6FCpTT48yucxxzBFykbHR5fO6ZP1PZmkS0OoIsg==@kvack.org
X-Gm-Message-State: APuU4Z9pAVeimxzXSpL5BCA76HvzoqlRfM/epYmDipuvk9ffqNqoXVlm
	iwPSw45xY/ksmObyVb2R84jH8JaMIc7ATfoNpH7uDETJ8be/RA9uXYpbDS2D7ynYc6mOZIZPchk
	wbTiAJH3lgW2eouNY9h9SUO+LnQ==
X-Received: from pjbkb13.prod.google.com ([2002:a17:90a:e7cd:b0:3b4:1351:6103])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3d90:b0:3ab:b39f:41b9 with SMTP id 98e67ed59e1d1-3b41cb42c13mr27929606a91.61.1796001836478;
 Sun, 29 Nov 2026 17:23:56 -0800 (PST)
Date: Mon, 30 Nov 2026 01:23:49 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130012354.1894611-1-souravpanda@google.com>
Subject: [RFC PATCH 0/5] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Stat-Signature: jerozp48456xqa7j5tg1af4xtce67g1w
X-Rspamd-Queue-Id: 3C7511C0007
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796001838-8635
X-HE-Meta: U2FsdGVkX180n2qEduZg6vTFnX3eCPlpCw1J20fC3395GRAUCTqJiHxBtRBBKZq1crQgopkjTvO0muCzU6fXq0OZNc1d6D7XjEKM+vQS5Y0MzD+z2a4JtSl/gVz/ogRbFqvJIqxgB5H75YT0MrkNuDxac1i5kv9Y2JUduNMMxl+Ml9g7iey0UXc4To04zNIwSgznT0nWP0/irLp7OPFPyNiw9oveWBH1fFQopKM2VByx2UD+TFlkfO12+oXHBpUzwIjKQZuB86nrYrhZnMK0097Jqnl/WpbJOVC4+iOCiuWtrSj8uIawvJ99b6iSX65iU7lRmclvwSfQBGUAr/fhwjnwdYNKgj6pCs4bi2whddAE21thkuLObWg8QHBomeJOzzhF6JejuYEgEomXIAgB0+VWsxovl/qwV7ZasrZ9qn/Gdu6Ze+yCMBUjYwAk99+cYNm5DS9O5orNy0kY6+uu+pvTEDQXX9c7pcarAcFxWnzAD7b0GFcMMIJ5fZWeUvsqeSWINW5KssaV3aJuvnfKdzVv1Gd/Te8ZmZdZZrKZXEZO9MX6SYk4lPykLZvnpSfqHqQ/PWyYQnfSezxB18VLn0ikNGQFQz6FdahhbIKCLvZnSmROvHKii+KFoevp7NbDy9L25al6Et2PJnBJJM+KGVsJzQJ4e5rT480FB7IBeRWTlYlwu+juX+EFuE8giORuRnvPhfYUnWVeA47NzvwepgRsHedEh7s41yuEIAj/mSznA2lKBrQoaOIPErmZibpz2qPkmm17zK7NDgFl2HhVAuf0vCZCLZuKWBmgq51zsfnbN13//35LgoIi8e9A5UpIRSxfoztq0hbjoMWoKWMzoA9mlSO9buGJkqCrgXActqnyHxIYKRn6jsLthPw1AygECYIjptZpBWHavlg4a4itaH/pvnWiMs5ekW26WKepeq9TWpvPLwao3ikX3I8rK7++BWWbtL1PNiqOY+6ZCWj
 XfSEZw0p
 T7I4j1eZZR7AzDqF9/TMVJvucp57TUrYp5oI4aa4XtLmUsQFS5wUQrmPzMPFN+U8YSJAr2TA1DGm4mpzZMnmpI7Iuo3tRi0uxZgOhyl/nzMkzGhOkF60RKe3cZ0w4Wkc4KxzJ69anyqea47ZTrolJGKkhn/Q5JQvDwywlnJ25ruCHEklHddgXvDAP1FEb1HUMHeZtpQK1EnmQr2EqqBrsEoqKSWwEDJB0NmbxQAJEyXaDDLrrhSAi945FGTwkDKUZnV66XdlJuX06Fh44JNLIjQ5HId6FPbydivauk0+y+I0IC7dYMWLQ4mVpVAfVm2l0KkKGpr8xZvUFPOW4hVnpNzobi0msjcaNPqCex+dm9jS8I8+IZCEOv5t5GttFjn1RRKuBIXV4FbChFPwVQNkjT5KoLFJJn+e7BOO8EUKq1uqWdyT4AgJkb5ZJNVhUCsAcNuregEcZvchLa2dS+qVASLoWTbE6vfTFbZzv++1fFW0iGEGV843K/Dkf5YAgTY1oHOXGIOvw1/4Y9XaO4ptJsMZzwYOA8gGFJJ4UB2fwOWIeWPD5CgTeK53VmIVV5qjmkagCgCfeJFbAEwJ0Guu63ood0aZfX6uwNLH0T0x+7yIlwK1mPbWHit1+PKyNwNbE4NfwsHqDe0/f7nFc9LAbkYOUWAuIFwLS0z64ND87Q5Rm2m11L2tWgu8Tjycj8lqlpNQQiZKwA+qx0P8zYxazZSxt1bYLK/ciIdb+f8ZeGpynk5TR0k8pL6Hwt5qVvDSWKyPipDXGTe4KgbV91u2T2nhwJzE9fHGHSFADkn0ygCM741b9ODwHM1QiAZJ7+2Ut0AHfB2J5p/Ws7s1EEmp5IsxXT6dgn0SEd8l9emUeBUWR2NP5t4JvvbPlcjqKSu3/vQzb8UA+hGavQpKhUhK6szbxh5gWv8EHTmw9LDWuRKxLkOMIfDdrzSnZTQ==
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
  vfs           vfs_fallocate()                              [patch 3]
       |
       v
  device-dax    dax_fallocate()                              [patch 4]
       |          1. block page faults on the device
       |          2. zap the align-sized mappings covering the range
       |          3. -EBUSY if any page is still referenced
       v
  libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
       |
       v
  virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 2]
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

Patch 1 fixes an existing bug in the mmap() offset check.  Patch 2 adds
the virtio-pmem request and a ->discard() hook on the nd_region, patch 3
lets a character device implement ->fallocate(), patch 4 is the
device-dax side and patch 5 a selftest.

Things I would like opinions on:

 - The virtio side needs a spec change, which I will send separately.
   The request guarantees zeroes on the next read, which virtio-blk
   DISCARD does not, so "discard" may be the wrong name for it.

 - virtio-mem solves a related problem, but it resizes kernel-managed
   RAM at the host's request.  Here the application owns the region and
   decides which ranges to release, without hot(un)plug and without
   giving up the 1G mappings.

 - On devices that can discard, page faults take a per-device percpu
   rwsem for read.  Patch 4 has the numbers behind that choice.

 - Nothing wipes a device when its last user exits.  A supervisor that
   hands a device to a new user is expected to punch out the whole range
   first.

Sourav Panda (5):
  dax/device: validate mmap offset alignment against dev_dax->align
  virtio_pmem: add VIRTIO_PMEM_F_DISCARD and region discard hook
  vfs: allow fallocate() on character devices implementing ->fallocate()
  dax/device: add fallocate() discard support
  selftests/dax: add devdax_discard tests

 Documentation/ABI/testing/sysfs-bus-dax      |  11 +
 drivers/dax/bus.c                            |  40 +++
 drivers/dax/bus.h                            |   5 +
 drivers/dax/dax-private.h                    |  39 +++
 drivers/dax/device.c                         | 211 +++++++++++++++-
 drivers/dax/pmem.c                           |  16 ++
 drivers/nvdimm/nd.h                          |   3 +
 drivers/nvdimm/nd_virtio.c                   | 170 +++++++++++--
 drivers/nvdimm/region_devs.c                 |  61 +++++
 drivers/nvdimm/virtio_pmem.c                 |  44 ++++
 drivers/nvdimm/virtio_pmem.h                 |  10 +-
 fs/open.c                                    |   8 +-
 include/linux/libnvdimm.h                    |  20 ++
 include/uapi/linux/virtio_pmem.h             |  49 +++-
 tools/testing/selftests/dax/.gitignore       |   2 +
 tools/testing/selftests/dax/Makefile         |   3 +-
 tools/testing/selftests/dax/devdax_discard.c | 250 +++++++++++++++++++
 17 files changed, 905 insertions(+), 37 deletions(-)
 create mode 100644 tools/testing/selftests/dax/.gitignore
 create mode 100644 tools/testing/selftests/dax/devdax_discard.c


base-commit: ebb7a8dc1e74c705daffe11c2faf38ec2628f838
-- 
2.56.1.839.g22a8290db9-goog


