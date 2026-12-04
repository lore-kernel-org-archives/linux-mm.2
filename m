Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FD7A606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:33:04 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 537DF6B05B6; Fri,  4 Dec 2026 01:33:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C13A6B05B7; Fri,  4 Dec 2026 01:33:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3895F6B05B8; Fri,  4 Dec 2026 01:33:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0EA2D6B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:33:03 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 07F63140261
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:33:01 +0000 (UTC)
X-FDA: 85505332962.06.BAD0A12
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	by imf08.hostedemail.com (Postfix) with ESMTP id 0FC3516000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:32:58 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf08.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.151 as permitted sender) smtp.mailfrom=listout@listout.xyz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796365979;
	b=AcB0xOShY7x+GB8gQfgjgxUK7yxxpcSdw//bavwLL8b9PmQIkptzO5vMyS5HtIxHC4K0sg
	R612HBkRmZ4xN21EDsJq0xqH93HzOZbWij/7GdIMU5zrDT3ov2o2rc2xFgUBYVbdJIZi/o
	Hx9ELQXjr/LS0gHY8+E9V7tQynvcW8Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796365979;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Dfmp2Lq0qLb2D5KoKWeKphWtNKIazHknCJNzejTkUAg=;
	b=q4ELnYbsGXrtScxv7bvNddUqjzxT1yMyvFgmpUPCIYDzBdyX+9nS49KsPZr7CqxOYH7w2y
	IuT8ZfwB32QI3t4r96nODY++NBwL3DiG0tLXcNhc496lxhUkFuYY0dypbXR58bDNkQTVzU
	EnpzOyadGsApCfYMs2JIDSLZA+k9GE4=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf08.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.151 as permitted sender) smtp.mailfrom=listout@listout.xyz
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jghWX0mPTz8v8r;
	Fri, 04 Dec 2026 07:32:56 +0100 (CET)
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
Subject: [PATCH v4 1/2] btrfs: don't dereference a missing folio private on writeback error
Date: Fri,  4 Dec 2026 12:02:34 +0530
Message-ID: <20261204063235.1033893-2-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204063235.1033893-1-listout@listout.xyz>
References: <20261203133059.2193197-1-listout@listout.xyz>
 <20261204063235.1033893-1-listout@listout.xyz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: pzbb41uc7cjgypfzdnfja3bmpu6secuc
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0FC3516000E
X-HE-Tag: 1796365978-468203
X-HE-Meta: U2FsdGVkX19rySgQUOAYfSPuJX5SsnW9z7/54xXqkG9VwsPUvcGxlEjv/beNgkSTTC5bnaCNlJwrfYrHaEpd6xjZoK0WQjPUKhVusFrT2lv9mJTuCICmlSRjRiqdsuuT04b0v51NMLJO8GbDk8KDaDwuJSsJc82SCSisi5SbkjCHoqmVpUxb6d60yi/LZeA7sQ7aq5G0fsHiKXNfUACPkK4MpnrUssBxn54TnAqcyu/qnkpf8gqINJIXmYeMRizgDekpK/ErfyRqWrz/7S+Ev2+Hc6BkZHOdw3K866XQ+TcgRMbjYNufsfxZVT9lnJVzrtpctP8XsX6p04CqTsyzuPLdoblSs5K5A9BeCBdHgbdI+bobGd8LoTIxzqxjYSsnbztqCQ79cmBWRelwcl8Fa0QU8wGnFkley5YeCK3Mk2Cu4dJDLniABIu2ZrouLF7m4xiT6xZAt/eG7zlvR+6X/rCh48YFdmrwLFjYPDZ1vjITx1HVclbQxD57lgORez23F1IGFuDlhMpb1ZcW45cKeWrO2keBhXcIqlqxUYq484i2bX1VHXZk3NoMDVn/ap4IR+Z3YOsiQgeICDGR69fkeFVmI9p1CllCthj1k126j71F4troFBSFrwMEWPyZOMB1ihscMlzSJDeEk/mg3qQObDq3VUJkN7Cbc80GkAoeC2ijBvFuujxEH0A0mUd2NM/OVumqMb0IjGmPTpje5xeyIlu3l7Lqpj3BffNXZTb9JttYzngocIC+6YjEqAC5pkTJZYaXSnNyxm7Tqr9MHhOILzQxvtfpxvlELviHCo5JceAgiy6roO90KZl471VWKwfZnGXNS7zqkqQCu+DBbdHMDSlQv5WCQdvxcz+XZAb5itCOyKa7/g5/D3zuRGJ+Cclio3ne2P/xAV7DO5reH5qOPrWIpIET8Ko29jfmNr1CQ36Psq/RNWoaMmAWGWPIMHCyN8MPq5HrOOhBjn0qT56
 A5iRqy4j
 iszWOPJa45kAOEti+WrdO2cbBRN9NrMvBEUK4KQJRVND3FcVh31AeP6xhR2j4lhaYf2tPDzwP27dkm106she/FO3xUfJhkvSD386KHVUUklGjIFxLy+a/yFtWwEJyXbkjyXOpNgAusuzLRfzRPLpw5eODBJQJFDHLKTYoR0kQ9gpnUnjaNrRomgIS1kPW/dkLacNy8KHSGQ8exva15H0x62XC3zgGilyUZOkHQawDOLODCLhIuiLiyJVxyyHTgkgPpfI0hK4QF1MPthwt7Dmb9J/LL6mSvOcjWF18eLrLhQpmSLXFr6uZ95ODZ1lI3uFqChqDgQtCOBQDScf0vhSww1dDe098L6ilZVqfkWSpTVgEb+zj5df3R4+Mno1HReJYUW8OOccElPMgGTNhC7VGmivTlIYZXhdc3Hkvahiyjxg3RTz4GyG53N4cAroxyKCsSDCl2KhgdyZsr6U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brahmajit Das <bdas@suse.de>

extent_writepage() rejects a dirty folio without folio::private with
-EUCLEAN, then jumps to the common exit path, which calls
btrfs_folio_end_lock_bitmap().  For the bs < folio size case, that
function dereferences the folio private:

  btrfs_folio_end_lock_bitmap()
    bfs = folio_get_private(folio);	/* NULL */
    ...
    if (atomic_read(&bfs->nr_locked) == 0)	/* NULL dereference */

so the error path meant to catch such a folio crashes instead.

No subpage lock can be held on a folio without private, so just set the
mapping error and unlock the folio directly.

Note: this was only build tested.

This patch was written with the help of an AI coding assistant (Claude).

Fixes: 7ca3e84980ef ("btrfs: reject out-of-band dirty folios during writeback")
Signed-off-by: Brahmajit Das <bdas@suse.de>
---
 fs/btrfs/extent_io.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index b2739838c646..9dded5c670de 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -2070,8 +2070,15 @@ static int extent_writepage(struct folio *folio, struct btrfs_bio_ctrl *bio_ctrl
 	"root %lld ino %llu folio %llu is marked dirty without notifying the fs",
 			     btrfs_root_id(inode->root),
 			     btrfs_ino(inode), folio_pos(folio));
-		ret = -EUCLEAN;
-		goto done;
+		/*
+		 * Don't go through btrfs_folio_end_lock_bitmap(), which
+		 * dereferences the missing folio private for the
+		 * bs < folio size case.  No subpage lock can be held on a
+		 * folio without private, so a plain unlock is enough.
+		 */
+		mapping_set_error(folio->mapping, -EUCLEAN);
+		folio_unlock(folio);
+		return -EUCLEAN;
 	}
 
 	ret = set_folio_extent_mapped(folio);
-- 
2.56.1


