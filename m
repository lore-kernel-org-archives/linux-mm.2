Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C92C3606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fv62W+yq
Received: by kanga.kvack.org (Postfix)
	id BE7546B05B3; Mon, 14 Dec 2026 21:05:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B96FE6B05B4; Mon, 14 Dec 2026 21:05:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A89706B05B5; Mon, 14 Dec 2026 21:05:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7BBDE6B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:05:48 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 177B51605DA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:05:48 +0000 (UTC)
X-FDA: 85544576376.30.EDEDD0B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0B7A380010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:05:45 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fv62W+yq;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf30.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797300346;
	b=8UqtPWH8tuxvps4XwFsI7X4gXjnve4+ST/tkkbmIlC3vU56MGbHNU/RpABhy3ZOgtgklw5
	aSj/0OcUa7faKoMbz5tVos6d0bmaThR+CdP95TIxHrMNa9SANnmiZWYvawE1DDUdHJcKXv
	Xh4nzl9w5JhLxzrlkWsAqsvE/UROKRg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797300346;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=51wQT+LfRtQrwNmYyLzP/LT14QjkW8RnYEbDcVlgIg8=;
	b=QLq9+mpWaui3WDqdiLfmdgt03gd5N9qP2w4OPXzbcrAFF6x4MhqBeWGUq5uV8P05WjQKV7
	fI/keMR5vKeEJIraT0TgSyyYpHPVx6PXmLZ8Em+YbdRBTgZEMFr6piE9UZQZX6qa+glmcQ
	CDeD6QkDSQy62huy3D4ISkrVmD9jcAU=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fv62W+yq;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf30.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3560760A7C;
	Tue, 15 Dec 2026 02:05:45 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797300344;
	b=FvVNmS+7OOCOTnGGRAXJNORAJDprzO9zxqAC2KO3FdXbrpqI7aIRcEkwflUoLNt7IrGA
	 cUYEwOyNQIUyH8m9sjuJ7c6JE3u0kgfk+0CAYuzjxVPWlzlCmqeozDtnZtX6Fa3/CjBOz
	 1mafe2CQSTJxJDWNM6qNVvnM6CZFmvCJawOurkDsx8tcWNdPPTWStWj+952Y0lUg2+6Qw
	 7176yoi701s/gFgjDV+Mwg8iF7f27jFMfDzoA1spl+xi3LCJAjHjn8VSkLin7Sl0wk3JH
	 b0xP282qmb26xZyMo8FglXdPTNwTMziuG34yMRt/fMkhs1Domxf41rTjv5jZ45ntVlA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797300344;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=51wQT+LfRtQrwNmYyLzP/LT14QjkW8RnYEbDcVlgIg8=;
	b=Hyhi5J0k90GPSENOOlN0256FmdT8VOA2H9hS8XVZuxLiN9IatRlaVMT/9fmqdeiJ5bnM
	 JD2UBDrhFqmGPNyjUsdZM18TfoubqbMrvNOvEi4K/qSXov+wFDTZv1EfSJa5Mr33skMqH
	 Qp+h4d1LPuADNTVBxpMIyw8ZI2zvcVoKkecyQ3JrmIvWlu2FgteDMDe8Bbg+wXJjSJ+ds
	 KkduH8e/foxQPFxvMw+/8GS/Bq/NKC+UauF8QVcMcdNtHiYlKxMN8YoZZR+e04/OygnTi
	 Jj8y0FSDWzr1VkF5sG8hKNIJIyTwhYiFMbgBq9hMKQdEjRfb4QjP0jYLofUGEM9X/pA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3E6DE1F00936;
	Tue, 15 Dec 2026 02:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300344;
	bh=51wQT+LfRtQrwNmYyLzP/LT14QjkW8RnYEbDcVlgIg8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Fv62W+yqDPgcP7bkejbjPKjhWIbCRM4nXKfUa9u6DHmBLbzDazmpbzjWiHG4bkCfE
	 rMZdBfl+2Kjyi9RJW7TMxnkTbM0dA6BAJYVYr9mSRO21dKu9sG/ZOYoj/8Hs1InBU9
	 ufUhCOChig5JBxDUiinXmZYDKN/6nLHXC1sFMUdaknf3SgeIQd/JxxKNauqrs70NoR
	 7PYF1dONNT44nNBj7WBrIcUSFw8Dygm9gGOeXR+0w3acwkjk9SCPJJLBtT3X1QpaEH
	 AePMDEc5H5wTauV7UADRXYJnfb7DFakWaewcQmNHAlTJv5zFPHT63ZSwj2q4t9BsDr
	 1bC2NTxj/AomQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AEEA253F00;
	Tue, 15 Dec 2026 02:05:43 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Subject: [PATCH RFC v5 0/4] iomap: don't stop zeroing for a fatal signal
Date: Mon, 14 Dec 2026 21:05:40 -0500
Message-Id: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XNwWqEMBCA4VcJc3ZKZpKY6KlQ2AfotfSgZqy56
 BIl7LL47gUvXWR7/uH7H7BKTrJCqx6QpaQ1LTO0ylUKhqmbfwRThFYBa66JOGBvUW6bRUnzljE
 GX8dmtIFdDZWCa5Yx3Q7vCz4vH/BdKZjSui35fjwKHekfrhASxsGErjdNJPHv85K3SYZpeYtSD
 q3wn8DanwVGjY4Mdb1zndH8SjDPQnMWDBI27LzU0QxBxleCfRKIz4JFjTr0o2P2Xtv6LOz7/gv
 QA0BxeQEAAA==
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
 Zhan Xusheng <zhanxusheng1024@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797300343; l=4664;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=w6D3sOsIrKwHMTW6Uod7POpxBSP++NG8RU1Ch+v5CXM=;
 b=TXiiqTepT4h/9AMhW3Mx+vUKldmO5kLixSjnflWVyTseplMljnts0lGkHk9ZN7jXs+Xc/YpXX
 FcEp31G/a7MDjsa843Uz6djxpviRSLv7EnhYPsggxhQ/viTxdNMgB7y
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0B7A380010
X-Rspam-User:
X-Stat-Signature: q8mf7rtc9u51g3rozfagcepkbgynsns6
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797300345-702166
X-HE-Meta: U2FsdGVkX1+JG6cVHHb25crBFLgzMyvCmcVwcBVM4QUIV80k399coaGwPpWyrMC7HzsyyERiqwG7odx6EcuWmiXLhIL0NEb8NI82SoYekwyoQxsHkJTqYF/ZtGTS13Hm6sQtrRbGvv6m8+0SnTyvJ+5s0FuWX/yOH/Y2k5Z0KNk4NoXmthnz81q3D/lCjmE1FtRDDb8nZdQ0kY/7tdOM3CGhj0qNm0qyN7uEtsPJNCfjchgagcwSCzDS4Qr5/8jEbcJnlIRrsNzX/FBh8i6sJfY/fCq+2aUbDkGpHQzXy27T1D7ZR/Ea7bvJXt/7NDW1x4hRm9Zl2lolckXLqHfZSs51Pl5YDH8oNY5uIdqcxfK1eV+gmF6I+GSitQmYMYIXtBRKYk+xSUo2Hc9q/rzuPHGYscxvW3vkZ2rCUPFVTqvb5YAaEQZDzn9DeGAHpRV1MwdhijlAY7zPJiX2KcJvqI1OHYEskzQ9j9ctiwxTIcpKAkSErLN5HzI/r3zoKjMN+7c9nNMOek1wyRKpGTM6wIRJ9VrQX9Wpi95/LDBk0hIceRZWUNahn3bENu+l58Ol76jOKzK070LieTubpj3X6T+CZ5FN7t3E7NFt/8hmlZ2VlSyO25QT2nkorNtfQcVJV82vuX5h9xtwAGArhsIe0baegBr0dm1yQN2KvO111LgFbQNWida4qWbHGv5JxrYb9UNfZjuOycliQvg3uMUVCPeZrIm/1sbXTTKQfN4wURrpnVFZuA8Loir3oXKcoD49W/Eh8lcUTHMNZdYuYd4kuZY3qCVGqxhy6uS+LiHtMJ+IPOzUtLWk38urt7lOzPHcgGOWH+rjtNGeaufzCe2fIJrkBMleybUSAzlXWAxZTBqBeIK0jqpHwuZatymn6WlO4oUhtpfXV82lBSJGzpUsY7/hmOdiAs+ViyuB+7GqGypXpHdIdt2K731jjNWnr34VxlOAC2P8Fc1oaR2+d3u
 pW8F1JlJ
 e1xdY0+mEAdeCUKnqSqJ2umlUMI2IcCxDuucTv5QrpqFhf1wEYUXJkEBZheM6RynwR195z8HbhZsVVeYqH3RwK1VGJGFQjSdRzfQ5eL3kaYr/RlOryE9eTJGG1wRPRI9y+ywD+Fj+boUBFpUtrIIx0EQZ5uYPiOY+r/UP3b+23flh8V+BxR7iofIbwMLa605wm0nAtXYlHNpAcpHTux5Fn0i78HCyctsr4FvQvnQEpUAv/am66OgZzHmaau2BU+GeEteAItH/OzRn1NGSE192w20uM26Rhzzy8LK5FtfoSsiBHJygM6R6I5CYn5v9ipb1mMPncmAo8jOz9cZHauHAll4DXO7BM+yEdPEfO7EmOVwUL0UCgffWgXEytyuRsk/FcTbVbubKJ1DEj8vohPp5yj4DPfw1ctLV7sodWl6pvmuCEO+7zypY9JvH2VQTFFY3BoZWXWMLYVyH/LiITZ2Q6maBc4kKMwly5FwqIyIf5FCjbZvTDHxo8ZGMu+wM+xmA3+xBcb06uxaebVdIejKNVmjh4AR30V3UoFOqP4l7xURRpk4Pzv/JvgmDLBOMnBAaMXGQdp1sxq5lSnjuFuB1gK4fBn0gzmxnJiIb5qvh4t+mNtIrB7m8Z0/7FCkVB7eXWuxufNti8rlaMApnqw3RZC1S1drH9JZcxb2rmUpUsTn3P/4qDarOSmJ4+WXrzuumVjjULDmhlWnyn8CB83IgkOK/QzVQdOHY9woPAMLEoce8InM=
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

iomap_zero_range() now takes a flags argument, and iomap_write_begin()
stops for a fatal signal only when IOMAP_KILLABLE is set. Buffered
writes and unshares always set it. Three zeroing callers pass it,
because the user controls how much they zero: ntfs3's
ntfs_extend_initialized_size() and punch head, and ntfs's
__ntfs_extend_initialized_size(). All other zeroing, including XFS,
becomes unkillable.

Michal Hocko, ntfs/ntfs3 maintainers: is opting in those three callers
enough?

linux-next (next-20261208) has three more iomap_zero_range() callers
that need the new argument: two behind ntfs_zero_range_unkillable(),
which can then drop its worker, and one in exfat_finish_dio_gap(). I'd
pass 0 in all three. exfat maintainers: that zeroing runs after the
direct write has completed, over a range the user controls. Should it
stay unkillable?

Patches 1 and 3 conflict with Zhan Xusheng's "ntfs: zero up to a page
that a shared mapping makes writable" (v8) at one iomap_zero_range()
call; keep both changes.

Testing (KVM, ext4 dev aceadbccd428):
- ext4 buffered_iomap: generic/816 fails 10/10 without the series and
  passes 10/10 with it; killed truncates and punch leave e2fsck clean,
  also under KASAN.
- ntfs3: a killed punch that zeroes 640 MiB exits 3-7 ms after the
  kill (v4: 152-160 ms). The killed write and mmap results match v4.
- xfs: killed truncate, punch and zero range complete, xfs_repair
  clean.
- xfstests truncate lists and quick group (ext4 buffered_iomap, xfs):
  same results as without the series.

The patches and tests were drafted with LLM assistance; I reviewed,
tested and edited them.

---
Changes in v5:
- iomap_zero_range() takes a flags argument, with a WARN_ON_ONCE() for
  flags it doesn't allow; iomap_zero_range_killable() is gone
  (Christoph Hellwig).
- Writes and unshares set IOMAP_KILLABLE, so the check tests only that
  flag (Christoph Hellwig).
- ntfs3: the punch head passes IOMAP_KILLABLE (Sashiko).
- Link to v4: https://lore.kernel.org/r/20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev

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
Christopher Lusk (4):
      iomap: add a flags argument to iomap_zero_range()
      iomap: add IOMAP_KILLABLE
      ntfs3, ntfs: pass IOMAP_KILLABLE when zeroing from the initialized size
      iomap: don't stop zeroing for a fatal signal

 Documentation/filesystems/iomap/design.rst     |  6 ++++++
 Documentation/filesystems/iomap/operations.rst | 10 +++++-----
 fs/ext4/inode.c                                |  2 +-
 fs/gfs2/bmap.c                                 |  2 +-
 fs/iomap/buffered-io.c                         | 16 ++++++++++------
 fs/iomap/trace.h                               |  3 ++-
 fs/ntfs/file.c                                 |  4 ++--
 fs/ntfs/inode.c                                |  3 ++-
 fs/ntfs/iomap.c                                |  2 +-
 fs/ntfs3/file.c                                |  8 +++++---
 fs/xfs/xfs_iomap.c                             |  2 +-
 include/linux/iomap.h                          |  4 +++-
 12 files changed, 39 insertions(+), 23 deletions(-)
---
base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
change-id: 20261128-b4-ext4-eintr-d876d9f48256

Best regards,
-- 
Christopher Lusk <clusk@northecho.dev>



