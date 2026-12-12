Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48523606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 13:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPTFoPO9
Received: by kanga.kvack.org (Postfix)
	id 05FE16B05B2; Sat, 12 Dec 2026 08:58:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 036356B05B3; Sat, 12 Dec 2026 08:58:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8DFC6B05B5; Sat, 12 Dec 2026 08:58:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 63A7F6B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:58:18 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 607BBC0C02
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:58:17 +0000 (UTC)
X-FDA: 85535485434.02.1475084
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 376E940009
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:58:15 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VPTFoPO9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797083895;
	b=6OR5qqPdLnicqmUSQqfxJkBY3hZohusg+0R+jfFwo6CBkYv5kSCIf6C5egKVMsPsE7EyuK
	yUHpX+uri3Tc0IoZdmH5WMezF08CNlSKE3N+QsiqYH1oUnHrYCTrZd19KJOM3neyw7EWxw
	QJTx1TlQidyHYPiQWEN53Pg6rm+286E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797083895;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=vuQ2LBwTmoh7vkt5/gdnbt0KiFcAMDqKZ/eueaMt06Q=;
	b=TEbgJu7amp6+/ZIVQ3P6I/rY6fWaOnLPdMdbOLkp3lF+52NCYSxIIyjxZ51bKDpmyCVaeF
	H4JXkvQbPmeRRKhpOUuYSYuvI2gkW212CubsECmD1bXp3m0Tlv1KSmHrh5UTNcHQANgocA
	YtMomjYltI/gbdZ0+CRfgnfbiY34tgU=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VPTFoPO9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 218184405B;
	Sat, 12 Dec 2026 13:58:14 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797083894;
	b=wIOmEJCO1sTc9MlZ/P+uStGcAvKBPtG1gbM2MVTT+AZ7m1CE6VQWB7LETJsjIZARVcwC
	 PgMHIknyqfya4iEBNu/Rv915rG2xQu1RbjbVVG5EM8C0n42pq++15nQuId3QtVDVUUGIq
	 KmsMNx4BgVwpwTe3+8m2lAoEgnJjNSB6dHejJu+NHtk7NkptwmwzWjUkKL/YFNbEIsVpe
	 6IciO9GxXOMMwkpCgUkmQrJOGyLUSbTYLcETBgJ24og1LBV65s8rEDwy3lin7aPuiVntS
	 8tNnQ4QmUbPRWGtGi2vkhcwI/0y9zeH+L/bAz3rlGSJSRzeSeyKjxkRdU9HrQ4o0pcQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797083894;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vuQ2LBwTmoh7vkt5/gdnbt0KiFcAMDqKZ/eueaMt06Q=;
	b=n57gPAyeslcYqB6PNa51YuMBN8oLoUQXJDIy30CRvk4vaeMLshsJzYUk0eErBRVWpqKB
	 kG8RTakOVu14H77OTeZ+3TxQAjAPW8LU8T32LDDNuEmdrsOjwDPfuHK7XWr192aGXv3lh
	 YkYBcQwfiL1HBBsOiTT2lWI9pjs1RZhNlGHI5ZWq11gF4dWbFmUzvhldUyGNsOnpVws7e
	 OiHfnIUctJlhVHLxoYJKvgBWC4khl1b+x6ZGNwayl2kT/K4NnOB3XIqXReGMUNGVjuGQk
	 zDwdQ633qxK2jxOTCr37ynCt/95JT6+wl6f0IvgaMUc8VBjyQU4AuycbSjB0DeYZiww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 293141F00936;
	Sat, 12 Dec 2026 13:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083894;
	bh=vuQ2LBwTmoh7vkt5/gdnbt0KiFcAMDqKZ/eueaMt06Q=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VPTFoPO9/CVeONCdTG4tULmtAdJK5y4oWan2fCDDDVNdLpGnf8dd8g+Ba3acH8QUI
	 e2PpnewSK3RspGWfdWicueqU5QX9Goc/6p2KSD3xHlyNypDTfif4FV3hxt2nKwnMIR
	 0Mzb+dPiPDyakh7RXyAGM4p7Xxjxhpzje303gRyhmaT70JrhdxLB1BzuKMOfG3HE+O
	 YTbPkfxsdcffoJ+4FY1Hp4gjsg1ZLiZ2tssuEhHIy8yXleElSUgDqwxkeSKpDR/CgY
	 tlqpAgJUKpsXsNH9g7ktJTOLCAJQVMwUWbowhKpfnN5vQQPtu09f5tlJ9UlpD18VwH
	 bA5v4yTeiaavw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D01652EC7;
	Sat, 12 Dec 2026 13:58:12 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Subject: [PATCH RFC v4 0/3] iomap: don't stop zeroing for a fatal signal
Date: Sat, 12 Dec 2026 08:58:02 -0500
Message-Id: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XNwQqCQBCA4VdZ5uyEM+vq6ikIeoCu0UHdMfeis
 cpihO8eeCmkzj98/wsmCV4mqNQLgkQ/+XGASmWJgravh7ugd1Ap4JRzIrbYZCjLnKH4YQ7obJG
 7ssssmxwSBY8gnV827wqX8wluiYLeT/MYntsj0pb+cJGQ0LXa1o0uHUlxHMYw99L248FJ3LTIH
 4HTYi8wpmhIU90YU+uUfwn6Wyj3gkbCkk0hudOtlW4vrOv6Bg3rk+I3AQAA
X-Change-ID: 20261128-b4-ext4-eintr-d876d9f48256
To: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>, 
 Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>, 
 Andreas Gruenbacher <agruenba@redhat.com>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-mm@kvack.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797083892; l=3493;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=ybxwfSfHhCf4+gjjPl6ORwXqpIGwcOQfWhYyYJ3CL98=;
 b=0gcyg0yQ0kQgGgaCzmFKAFNX1GPfIaPT/hGyrsTdF4+s2kqIn78QUJVBZYPauTExmmdziDUyT
 JchDSPcS2HPCjXJfifnQ2UrKVsmsWnnzxnwPipo3BXKHwvb7fSjLNsb
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: mdyzwhwqg9ztsg9neh5mzsfg7sjp31oa
X-Rspamd-Queue-Id: 376E940009
X-HE-Tag: 1797083895-507956
X-HE-Meta: U2FsdGVkX1/68UoUhbrUTpi74HWhrlhpzkvDEtT5RYKfHd18LAtj0o0oF23HR+kwPmqiW5F46Tvy/4XTe+v+HQ/S/vapI8OI3VR9CkGYMRAmTzkK4uwuyu+7RmF4vRdFBxLpvfVsRI0USWNN4MzQ2Lirpq6iWVaV5LHUuVNWB4IK1Doz9ZL02qg7kuQvkDAPFU/jSna+Ch4nToXnHdF2OUQ63Ah1+YAOSW0jRnQt2HxZSPVD7lb68Dm7UO7bnnZe65ilc6U7HGokdhxWBqbrCFuHaf0f0Pf52Ic24LtwkyihWW1+SImNnl2WaPApVVdeXYew0rNwic1Fz6YRGcSuvup2AUs7oeOEzDkwi2NfTeP2nPD9bUdC2dBfdV8gjcMQQ1XAik7TSXTW2RA2MNuKpS6wPGSBPTp2eubuBrte59DGMZoWLuqGP5jUliCqd/s67qXCdFiyQZ7m4gmCXSFowPCUO3y3dYgzwwAn3uAz68bag2k5+x8TWOPFxf1Cp9/3KHeh1BpIoI+40wvbJkW/DX2x3Pg7squJH6zfan/5XBfSca64lpaIy3urmptTmTZXzfGxJvhxeGEzoHgl8hKaWFT5CL7QXJeZO+OdPCmbf2BO8CSjyT1dVWpt8U6LEajxca3zL/sOQQZTE0+psZ2/GZeQA3qVRsj256oGYpnNZApyHKHvVJcbFlnbpx3aLm+YHQel9IFxYPAA1iX5FEUq2usFwrAkcZLWo06A7ltmhUVyZJHM2MdyybDigZ2jAst0KYU4aD4MmhPcDey90CZeLOM1YKfqiRF27Rq+OfJyveXHzeX+ruqCz+TIb6b99wpSNcTVJk3bgD2UUBqZ+EtYyHI+oHGHqpMy/nt/DfMA6KUyJ+EBmPQxv65kuXcYIwDJwwSK9qXZQQQE4C7wnUWH4Ehd7P/9IENR5x6sFv/jnOW4XlefUfR/WkGOy9SknKP7KXN2SB7U6aJIop3GADt
 SUS0v6/I
 TOhK0MRH4wgsqj6rYeC1SQoREV9I735akOh9jCA9bzYd0SiXAp82J7pGiCiStW1OZcFMBS0w7Ojh0AHNJRwja7y2d1tAaAIzlqrn9jchuOjAAWV8E5xJuRA3NybrqvuAWy8v4M0aXsg/4y+vPu3RFQlkV/ipY5fDUih6Pp3MPB8K65PiU17Pi77TSzzZ13Ksh+ARE7PzzoyDfjIDIq1N6EWNZSBhpIeN0/cKiArSqO73iuVJxBCgH4RKPod3EwDsGMTtBmlk4SQ5PJzC3LhicDOIrVnxhqzXzJ21p7TB7+grJzLWcfg87lixboBL4GUFYDwzOG/ucgC3mZROim8T4uUaMWaqGOcGaXJtGF2rPMMBjVEQmI+Som5suMulxERiH50MRwvEMF2tKEM+Af8wpSQKknINUIEtsVtXppHPtDa99x4KhruFmvjH24xH+u7Vp5V0ibZcmUzBYzIjYFPhb7eRWXIZdgHdoQqNTPwicmESX+uvGJpH0wEjuykpvMqmJI3qqQGbm5lAVZtNH3lsh7/leTgqRG3PtMjwKXDPM5N+SwnnIREifg3DdLaLJ+061QHF5kOTaYxZZczKdFtwsB36EtEx3Q2R+WC1cDxdR28teOMIyljgVEACLiDZwUylf9mC+isor01cVdZodV1sXpZmtBQReEKejdu1/T0VhpmCdQsnXwQG2W148h//v/0nYKTHNeWbJ3LNdHDLSYohUcebvSxDBt21AePNGFWlH8yrtij4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With buffered_iomap, a SIGKILLed ext4 truncate can get -EINTR from
iomap zeroing after the new size is recorded, and ext4 reports it as a
filesystem error.

v3 made zeroing ignore fatal signals. But ntfs3 and ntfs zero from
the initialized size up to a write or mmap past it, a range the user
controls, and for mmap under mmap_write_lock (Sashiko). v4 adds
iomap_zero_range_killable() for those two callers, as Christoph
suggested.

Three patches so each bisects; tell me if you'd rather have one.

Michal, ntfs/ntfs3 maintainers: is opting in those two callers enough?

A killed ntfs3 write still leaves i_size grown; Hengyu Liang's
"fs/ntfs3: do not leave the file extended after a short write" fixes
that.

Patch 2 conflicts with Zhan Xusheng's "ntfs: zero up to a page that a
shared mapping makes writable" (v7) at the same iomap_zero_range()
call; keep both changes.

Testing (KVM, aceadbccd428):
- ext4 buffered_iomap: killed truncates and punch complete, e2fsck
  clean, also under KASAN. The fstests reproducer (will be posted)
  fails 10/10 without the series and passes 10/10 with it.
- ntfs3, 640 MiB gap: a /proc/PID/cmdline read (takes mmap_lock)
  returns 4-8 ms after the kill (v3: 180-211 ms); a killed write
  under memory.high=128M peaks at 128 MiB (v3: up to 636 MiB).
- xfs: killed truncate, punch and zero range complete, xfs_repair
  clean. ntfs keeps v3's stale-data fix.
- xfstests truncate lists and quick group (ext4 buffered_iomap, xfs):
  same results as without the series.

The patches and tests were drafted with LLM assistance; I reviewed,
tested and edited them.

---
Changes in v4:
- Add iomap_zero_range_killable() for ntfs3 and ntfs (Sashiko,
  Christoph Hellwig).
- Split into three patches; shorter commit messages.
- Link to v3: https://lore.kernel.org/r/20261209-b4-ext4-eintr-v3-1-9257e6d3c8ef@northecho.dev

Changes in v3:
- Drop iomap_zero_range_nosigcheck() and the ext4 patch: zeroing no
  longer stops at iomap_write_begin()'s fatal signal check, and writes
  and unshares keep it (Christoph Hellwig, Zhang Yi). Now a single
  iomap patch.
- An fstests reproducer, posted separately.
- Link to v2: https://lore.kernel.org/r/20261207-b4-ext4-eintr-v2-0-5131ab55a302@northecho.dev

Changes in v2:
- Add iomap_zero_range_nosigcheck() and use it for ext4's EOF zeroing
  after a truncate-down has committed, instead of hiding the error in
  __ext4_std_error() (Sashiko review); a truncate-up or same-size
  truncate that gets the -EINTR now returns it without reporting it. Now
  a two-patch series with new recipients.
- v1 described the interrupted path as truncate-up; a truncate in any
  direction whose EOF isn't block-aligned is affected.
- Link to v1: https://lore.kernel.org/r/20261128-b4-ext4-eintr-v1-1-dc38ab39d1e7@northecho.dev

---
Christopher Lusk (3):
      iomap: add iomap_zero_range_killable()
      ntfs3, ntfs: extend the initialized size with iomap_zero_range_killable()
      iomap: don't stop zeroing for a fatal signal

 fs/iomap/buffered-io.c | 41 +++++++++++++++++++++++++++++++++++------
 fs/iomap/trace.h       |  3 ++-
 fs/ntfs/inode.c        |  8 ++++----
 fs/ntfs3/file.c        |  5 +++--
 include/linux/iomap.h  |  4 ++++
 5 files changed, 48 insertions(+), 13 deletions(-)
---
base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
change-id: 20261128-b4-ext4-eintr-d876d9f48256

Best regards,
-- 
Christopher Lusk <clusk@northecho.dev>



