Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02B85606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:32:57 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 0A5596B05B5; Fri,  4 Dec 2026 01:32:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 055AE6B05B6; Fri,  4 Dec 2026 01:32:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E860A6B05B7; Fri,  4 Dec 2026 01:32:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BEC406B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:32:55 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 32BDF14025A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:32:55 +0000 (UTC)
X-FDA: 85505332710.14.7F30AAE
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	by imf15.hostedemail.com (Postfix) with ESMTP id 3F5B7A0013
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:32:53 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=none;
	spf=pass (imf15.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.171 as permitted sender) smtp.mailfrom=listout@listout.xyz;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796365973;
	b=cFCOLMA8CS1oxkJD7hhK6m9zhg/4YoVlZE5TpQRRH+jrWKMBT8LKXNCa7tX+8/ZIUpoODs
	JO2BKhqGigzvWgRpXE7ZhXc/VN/Bm7fUgPRxaZPsNyYWEdX7HDBxmOmrxst+EOrItiN38J
	NHaW3xxd96xhp5lZWfpTOvxVu15N0Qo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796365973;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w/KA9kSLwEtXfkerAjv9TGd/5bIbEUKJKpDSDIaAPsA=;
	b=RHjqdA9+cDPDK+NCvophq+7Em3B0jwfJ6J/7UWK/n9dPF2neMvcd+dMbZ4IP5784F8fk7g
	QJHIeoZzWNYm2z+bxKcJtJeMAL/6RHlfVRH4kZVX/DeWTIv4W9C8cO5mDtmLHi+ZDKUv3Y
	r/hCGlgDkGecCxOTkbZBccx1gGFrVSw=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=none;
	spf=pass (imf15.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.171 as permitted sender) smtp.mailfrom=listout@listout.xyz;
	dmarc=none
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jghWP5b4CzMlGb;
	Fri, 04 Dec 2026 07:32:49 +0100 (CET)
From: listout@listout.xyz
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <quwenruo.btrfs@gmx.com>,
	Chris Mason <mason@kernel.org>,
	clm@fb.com,
	david@kernel.org,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	peterx@redhat.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH v4 0/2] btrfs: fix dirtying of folios that lost their private
Date: Fri,  4 Dec 2026 12:02:33 +0530
Message-ID: <20261204063235.1033893-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203133059.2193197-1-listout@listout.xyz>
References: <20261203133059.2193197-1-listout@listout.xyz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3F5B7A0013
X-Rspam-User:
X-Stat-Signature: d9e1g6bdec7z1skfakqt8wt8u59odzo3
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796365973-478654
X-HE-Meta: U2FsdGVkX19Mj+gjjdWLJQUmDAA8bD0iZg+VBBxivnAjn52n6yRfkoDzMK2bsKanPH46+YZUxyhSD6QDvqsI8iyz55rOgZSZa7n0UFzrdVilBJcBYnival7cUTQruyMzfube9DdhUd2Xos5mdt8p+8uqNVUF4MeQCR2AxCZ0LlpPDz7993+N3vjIfhCABMdnUhgSSzZEL136FA4SNguONIeY3i3XR6zc2TeuZqvK+nAG2CJ1fA3QFstH1WoY0D0sCkGzBHPKAc0wQ5zAKf1g2mGdfc1RZNl/yySI2XzW8e0ciIcmsuOvnEJnJk4DnT9bCyIiaTp+ZrLAPmU0nMma+1v+flmxcGQ8g3Ox50IDxL4ZaCccVoxbnm5TAhwBm/BnLNXEGKBi4qDeEeNkwkzect7JHpgCvih3LiUac4Mzk48Ytl+sDSnLPUUCW6PPiRYPW5QUgrvAXGYGEZnW/C+Qj9Dc6b31/qejY2xsKbhvpBsE31nOGvZpsCQc/MQ/T8oZeaL7ORYsBrC7N687XaG4FKSx+hL/vUPquFZDJDFTG4jWC05e4MraurniAjxZ95kbl7Kc9bZ+W7DUoLJVO+BitK5mo7k2OwgMRGx3yKKNJi7aug/NAqJ50/dK2vhr1/W4ruMLyeBzb72Z4BpXmY8W3wM1bAAktnigeCsJTbg16Siu4RbGlAguaQe7AQ9Uq95r2Byvmg3sB8Z+WFUOK7DeMIjoHYb08RyiYM2o6Q+Cz5OFUOcO4F55Q6w8SddZhecZm7TkGHFIuBsx47krJOdrpkC5Iwl45jtc9W9L1CCN8hBI5DPz+LlNOzg4alR59exKPejjZpkcWsMGo/Elp8CdVg0FT29rIH93GaImyOdVGJBU/VHPEPwiWImHEeGKNAvQI9BWx2Ez9lgZmSg/6/2Fk/LIbW9DEOIC1hbmYi4sC8lclUfKsSo2x/XbKjjfcZFTobcWx2nhQjDcEj1md7e
 SYu33jWZ
 VuWW6YTI07UfgftijK9EMTKoTfLgojUpQISAkoMCdMEs0qGHssG1wOv07sV80AHac0CIF7bOM3qHCrhtud0MWESXeTM2/0kJyGsCVWV7mP4Horr3dW1YuIwRPp1+3zkxEZ5oWuyume1UJ9aza1xxbX3ZU9DCOvJQj16lifgafcmWBH8F7pEGeyIlmkN2thGxgWDRMHJzbx2R4bCoPdEU9clPiEgVjcmWURNlXi+mCJ0asU2GPO80NRS0GyQLxb1E34RHV6/bc4bR+s0QFSk7ZPLl5+t2AMi25+19ybQ5gSXfrY3+OfvQw/pCioAAmijTzlFO0oYLHN7RKtuFBTG1hVxAn05N9jxAygQYVHQiw/tc5uyuDqJDJ0LlKg0ucLaQ5zRiF7+tW+b/eyi7FGFyC+t31Kw5xi1Tg03ke2k9tHNpu1sllDHwkvWjFcSPdJFhj37QihxiIiVQmo2DVj0fwSiNcB+w9VubvDOy+YDk7ALwrMgylrqhTf5/kP2PZ6H1GXabdV9I8F2MxQldOAugpqg3NkFb5mi7EE4w9aWdeO1OuuBVokIfi2gf/voORUBZBLdt2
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

Patch 2 is the fix.  btrfs_data_dirty_folio() now re-attaches the
private with GFP_NOFS | __GFP_NOFAIL, the same way iomap_dirty_folio()
allocates its per-folio state, and syncs the uptodate bitmap with the
folio flag.

Patch 1 fixes a NULL dereference in the -EUCLEAN path of
extent_writepage() for a dirty folio without private, which predates
this series.  It is unchanged from v3.

Both patches are build tested only.  syzbot has no reproducer.

The series was written with the help of an AI coding assistant (Claude).

v4:
- Use GFP_NOFS | __GFP_NOFAIL like iomap, and drop the GFP_NOWAIT
  failure handling and the extent_writepage() fallback (Qu).  This also
  resolves the v3 open question about losing fixup ranges when the
  allocation fails.
- Drop v3 patch 2 and sync the uptodate bitmap only in
  btrfs_data_dirty_folio() (Qu)

v3: https://lore.kernel.org/linux-btrfs/20261203133059.2193197-1-listout@listout.xyz/
v2: https://lore.kernel.org/linux-btrfs/20261202041853.4184717-1-listout@listout.xyz/
v1: https://lore.kernel.org/linux-btrfs/20261130182637.468143-1-listout@listout.xyz/

Brahmajit Das (2):
  btrfs: don't dereference a missing folio private on writeback error
  btrfs: re-attach folio private when a released folio gets dirtied

 fs/btrfs/extent_io.c | 24 +++++++++++++++++++-----
 fs/btrfs/extent_io.h |  1 +
 fs/btrfs/inode.c     | 23 +++++++++++++++++++++++
 fs/btrfs/subpage.c   |  5 +++--
 fs/btrfs/subpage.h   |  3 ++-
 5 files changed, 48 insertions(+), 8 deletions(-)


base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1


