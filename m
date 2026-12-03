Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81B20606A33B
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:31:23 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 7AF786B05B5; Thu,  3 Dec 2026 08:31:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C4266B05B6; Thu,  3 Dec 2026 08:31:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B2316B05B7; Thu,  3 Dec 2026 08:31:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 384946B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:31:21 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BB34FA06AE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:31:20 +0000 (UTC)
X-FDA: 85502758320.27.CCC1E6F
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	by imf01.hostedemail.com (Postfix) with ESMTP id DFC7C4000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:31:18 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf01.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.151 as permitted sender) smtp.mailfrom=listout@listout.xyz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796304679;
	b=Oy4AMY6jFXzKgm28NWLw4FGa4ciqH/AG93ElLELVLjD8F1XlvwVZW3c6gH73bkXghkWw2I
	gnGaYnQzqiEbRYgc1dV/oJpdCitYixvc4gI3X/XnKvGUwKrEeZLFkSVO1Rc76/I4zizOub
	tGKqqthHSxDPKSshC+qsEg3IZvQp1vw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796304679;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Dfmp2Lq0qLb2D5KoKWeKphWtNKIazHknCJNzejTkUAg=;
	b=EPrvQObU8cLb6YGen6TQE7o3CtdSDMkYr+RsDK3X9zNrfVVhBUiFVlzQWexMP7xJ44O+K0
	N0vaMnksAI/0toLneUFj6UBwMf8iiQKn708ihmWnxooXqyt1VdopypXugWDmRynDJXeGhH
	cOJuE+xoIr7FYaWkuDIjNkGAI0LzdyY=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf01.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.151 as permitted sender) smtp.mailfrom=listout@listout.xyz
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jgFrh0dprz8vZR;
	Thu, 03 Dec 2026 14:31:16 +0100 (CET)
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
Subject: [PATCH v3 1/3] btrfs: don't dereference a missing folio private on writeback error
Date: Thu,  3 Dec 2026 19:00:57 +0530
Message-ID: <20261203133059.2193197-2-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203133059.2193197-1-listout@listout.xyz>
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
 <20261203133059.2193197-1-listout@listout.xyz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: DFC7C4000E
X-Rspam-User:
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: wwudzqmk5u1orqa1yunnjtz1pq6pxoqn
X-HE-Tag: 1796304678-851410
X-HE-Meta: U2FsdGVkX180D7rA7MFadRfcZ0nNLD/FRKlZ3aGt/Dly4Oh4rloD+EM5e5MqBcZvyzPbX85qhLhBLxr2GK2pbyNC/cFDdFDYrnhntWO2eyriP98OTwTPN/T41Q3QpQQxVYPG2Aywk3VqwEmWgFKJMOV9XojF5kR79yWGP2i9ua9tm6IskM8vZd7grtf9jAJE5exu/Y6Lnp9hjkfoNwRHNhUEj8ZSfgwUevhP8C0HubsBSXD+t0Kk9e0JsNcZNZrvkGyxV+dTWaelLB2/ZTtWPQuGgS8Y4MRUgCytrZGr2DovKb9iqT82yzxviN8kF8KK9GNC0SWpUcjYsLaYsbxq5BX6wZPW6YtlkDxCGJQA/Oplu42q8EaYjzw8v8Pf3LdjM8PpjmoEpvI7Kk8eonUtDicckvL+mwLeEadcBcvfmS7M10f20BD4s6whRvLKRwLdAfINfe+w1Ug1Lo3n8k9JPan9mcA5FE/NOjjTjct9QFTEzVFMuFPd5liIxZrethTz90ghD1qWk/VBxI0ggHDmAYXfWttdVAB7f3UvXbbdBFIiiry3KOpWTgZ1jvJa+8+oCMeTTFXtPWS2MtXqgfwo3a+jAWdQcNDkkKviExfgM+s/fcJJQgba1+2Hx928qRYzETFN5/xrH28IkHR81pI0pX4EoLUtL/I9IRNffORfQxbes8XWHP6VVvYjpbfYVTRgSCPyhzk0JMOGJNDDlbgNDBOiK4efQ7g6+JSKcaTWT1XLVoBtHnZtwO2Vk6uffNX9dCub5XLOFHGul72f2AtyPnnrFdiO68K6Fz+SIcD0xCYwPYCeHh0eSNcgdAUO/vuiQXPoRerUTaw1MnjqrofqnWOF1GGvdFP3DSin7CjvWje0xVNPaFsCywlK+fuzH4kEYzjVR4C5HTb4RA4T61/7054G+hstQtrFFETxjcwJYEF3RtfA62gwEzRupeMDob1spEt45YgofLLYwveuFl7
 G1jOqoOn
 YrTvg1ote01EFSQvoaVlFSEoe6uc+UPeDjxMiKU/d6Nn9W7o4dd2IDnQZpCyEd0mw9s/YVQ1oLDotFvr2KhtxzFCRcRHN6uJajgCNQNmw8+AybLgnwfwLD79UorFdWDp49+C1iWCkQc4+vasXTiJn4hBmNBfxEWLc2CNnkvNWM46c/Vpq5D7gcIGTxYmphCjdvaxSdIzVFE2Rk6s5Ee4CbRWlzsVQBt7CLqnnM2y8vB4ZzoK1n6I5ZPzptSutzf7aB+6hHmMEZAllSA/6oRotgLkt35jlosnHWKZRsVBC+p1S3Y3/WDaHlC0x7krHjwV1UWosoym/COTIWbg7FBz784+70vNoM6oHhhR6fYvXsajR42spU3s+Mqth7BFkO7DgRfvKyr6kntbAJS9uE1FKauJ5XzyaHQuZtFHEdbha6Q3aMNe6CHJWoI3oU3Knzgg5PJnKxdkMpz2Y4XA=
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


