Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1CF1F606A339
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:31:20 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 0AA166B05B4; Thu,  3 Dec 2026 08:31:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 081C36B05B5; Thu,  3 Dec 2026 08:31:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F00B36B05B6; Thu,  3 Dec 2026 08:31:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CE3FF6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:31:18 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 91A211406B0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:31:17 +0000 (UTC)
X-FDA: 85502758194.25.CC7E859
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	by imf03.hostedemail.com (Postfix) with ESMTP id 79DAF20013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:31:15 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.151 as permitted sender) smtp.mailfrom=listout@listout.xyz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796304676;
	b=2MC43+qw9PsLNvVNGQwsCwS3Go6zQoa6iJWXqW9AUMzJzE94MB428Teu7INGbaDXW23Qht
	D3ydpnAIb5I1MuJLRIxxe5AvvyKA46sCSZju03zUGfp7gt+kM5WobcffYOeocgtj7gFmGQ
	i8C5uNTVGqQrpLFlkXeQ6y/yiaZUdX8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796304676;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cSplIuQNWgvw/Bh6UOt6Gd2MhGpsepIfcdPRUdZ5y0A=;
	b=hXCbuAWQc4xXwLslf2ESwJA4TUgv7m25hEmNCjUBxYy21DZ7qtxnD/FLPkq+vDbRwpyyFU
	fXjzgBDyNJ506E5iMqNAGdnbOzwmGnbheQ2UTg2QkYhEuJTZIRXWcwkzgdYTW4xLpUAi3X
	0LTYs/5JnY/WP9orNuAjmNIbKwRou6k=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.151 as permitted sender) smtp.mailfrom=listout@listout.xyz
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jgFrc3C2Lz8vZQ;
	Thu, 03 Dec 2026 14:31:12 +0100 (CET)
From: Brahmajit Das <listout@listout.xyz>
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <quwenruo.btrfs@gmx.com>,
	Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH v3 0/3] btrfs: fix dirtying of folios that lost their private
Date: Thu,  3 Dec 2026 19:00:56 +0530
Message-ID: <20261203133059.2193197-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 79DAF20013
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: pman4myj9ifp8uobbrcjarwrb93uti6m
X-Rspam-User:
X-HE-Tag: 1796304675-154763
X-HE-Meta: U2FsdGVkX1/J73TJn+17OuQ040fNZHB+ciSymX/7goSa2qeGu3OQavdFeZGG8RR4+cBuC9A81CNlmBDwdEKKVk4u3cpQK3hT2gcsoKy/bRorxORxCHWh2I6ZJaWdSqyv71oOGG1iI3fCuvV/H0HRmxRw3OqANKeKK9/sktZHjGC18P+hOLW5NONuziJy+3/bCggKPd7qnsnBK/rqSojgzUbrQADggS8sB1/sqCc9/P9U8A8xJVD+eEleFu78g6XcRcvTL9HtrRBlfYgP/MVew5GpY1TDOdm+D98LzSZvpvXEOooYOv0FJ8luCu+ZjWQNBOJVwQvqWZM0u1KN4W7CaCrCOXBCwMSJMlSX09Jr3lh1iOm425s3ZTRkTv47MS1QwWbuZbZwBhgcguWkvLW9+kmt23qugAoNgBNitp3+ms7maXRKIYTBuKV8eHWh/f8RYKtBWbCfLXc2pkxcVpyr0uKSt8Ac064twTtCaJgCRjEHIdmH+oskpfPmP2HCM/hVGx/L4wYXuXWbwviUcmCfBAtnozKB7wB0gO3iLA180LAkQ3UWaECkHsMYjL6SrJuMqsI3ziA4dr/2B8h0213TwegDTpojO283QJccJ9Dw99+RYNu9bVKsMZ7bKEl308j0REe9z7ez+Df6F5MVGEpNW8neRKgYeA+T1klhbFi0Docc3Q82MdOuiQsWBgnCGp73ll1REoPc+at7VxGJzLyPQpbp4T05E0Wrzx220enTsS+LKNlNfNy1KgKfYQTqlxJ7I7O/q1PrdtDz3Q+yYYKvrLja8IEq8In6zNjNllFvKw3AA4g/s3vy6hD89+IQfi0t+HurfThImYAfElj2ov2rleWUO+bfOjFZlukDLXdqgLT0EgWuUgVyaiINITpoPzOiajz4OwTQRxjdwgVrc9RhLXv0CrikQbrs1mbdHwangaSjmV+rVQ9x+R17q2RuC0zfs/tV1JQla57zpwgG5dn
 5ufV+y65
 ppMri/9Br+bodEiXWoTZe3kgwudBNfOY6b+VH26Z/ILHvwAnTc9YxpoVL20xOEknQb/AWt/6fU7+HPScipZVv8LkS2FuoSwUl4QAef3fbnERKZhzueCIwo1j2flC8aVtgVwhOtz30bz57dw/KIACH1iC/YQnAsW3lRltuLpaafINMxXShamQLBmRB6R6VBIsLUmDwULLic/YjxQSpaU1LLgnJQsvvxxeWtAuqxWqNUjKcqoM/NVOVxUP5EYGnakEbnbYKK1NQyXiD5u+/1egQofdrH3YLe23BWBJaeU7NfAHrU91mbWlpDVq+0buG8JOYl5rdT1lgjJAz0BMcj8h0KIyje1PdqVZgGYxDDW17snYRNNP0yC9d3XY5L3MiFE9FgGgmAf8+XUmq8OVns6MiA70U+ZG5UKqkXgkqSCcZ131ALO2NYCu1n0A/FXpzEVzn6Bt+IygFBrcJGnioOI6iR8nrwFtxyU6yANiGeYFamuNJDZz2DrDOyL0nWgRmnEuUK4Gl+NdFdzWd36cukGYL7tzZ2rzXywpPwFvhfWiysP3CD+Vnyj5v1Cbota++OlTGjYN6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brahmajit Das <bdas@suse.de>

syzbot hit an ASSERT() in wait_subpage_spinlock() when writeback
invalidates a beyond-EOF folio that has no folio::private.  The folio
lost its private while it stayed in the page cache, pinned by an
O_DIRECT read, from btrfs_release_folio() during a partial invalidation
or a failed large folio split.  When the read completed, the folio was
dirtied again through btrfs_data_dirty_folio(), still without private.

Patch 3 is the fix: it re-attaches the private in
btrfs_data_dirty_folio() with GFP_NOWAIT, and as a fallback in the
beyond-EOF branch of extent_writepage().

Patches 1 and 2 fix problems that already exist and that patch 3 relies
on.  Both were found by Sashiko AI review of v2:

- Patch 1: the -EUCLEAN path of extent_writepage() for a dirty folio
  without private dereferences the NULL private for the bs < folio
  size case.  After patch 3, this path is reached if the GFP_NOWAIT
  allocation fails for a folio inside EOF.

- Patch 2: attaching a new folio state to a released folio that is still
  uptodate leaves its uptodate bitmap empty.  This is now synced in
  btrfs_attach_folio_state() for all callers instead of only in
  btrfs_data_dirty_folio().

Open question: if the GFP_NOWAIT allocation fails for a folio inside
EOF, and some other path such as btrfs_page_mkwrite() attaches the
private before writeback, the folio passes the -EUCLEAN check but only
the caller's range is marked dirty.  The rest of the data written by
the O_DIRECT read is then silently not written back.  This was already
the case before this series for any folio dirtied without private.  I
can mark the in-EOF range for fixup in btrfs_attach_folio_state() if
the folio is already dirty, if that is wanted.

The series is build tested only.  syzbot has no reproducer.

It was written with the help of an AI coding assistant (Claude).

v3:
- Split into a series, adding patches 1 and 2 (Sashiko AI review)
- Drop the explicit uptodate bitmap sync from btrfs_data_dirty_folio(),
  now done by patch 2

v2: https://lore.kernel.org/linux-btrfs/20261202041853.4184717-1-listout@listout.xyz/
v1: https://lore.kernel.org/linux-btrfs/20261130182637.468143-1-listout@listout.xyz/

Brahmajit Das (3):
  btrfs: don't dereference a missing folio private on writeback error
  btrfs: sync the uptodate bitmap when attaching a data folio state
  btrfs: re-attach folio private when a released folio gets dirtied

 fs/btrfs/extent_io.c | 35 ++++++++++++++++++++++++++++++-----
 fs/btrfs/extent_io.h |  1 +
 fs/btrfs/inode.c     | 16 +++++++++++++++-
 fs/btrfs/subpage.c   | 18 ++++++++++++++++--
 fs/btrfs/subpage.h   |  3 ++-
 5 files changed, 64 insertions(+), 9 deletions(-)


base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1


