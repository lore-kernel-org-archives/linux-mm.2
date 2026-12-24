Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B522606A33A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 13:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m11gnbRf
Received: by kanga.kvack.org (Postfix)
	id 97E856B05B6; Thu, 24 Dec 2026 08:20:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 907226B05B7; Thu, 24 Dec 2026 08:20:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F8D96B05B8; Thu, 24 Dec 2026 08:20:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5E23E6B05B6
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:20:50 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id ECD1BA0C58
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:20:49 +0000 (UTC)
X-FDA: 85578936618.16.18778A3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 5EF7AA0004
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:20:48 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m11gnbRf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798118448;
	b=Heq6plDm1oiojj2mqSNOXJL+4Ee2pJDwQCz941U6NucMP/EbVmD9+KB/ghrwvJ4VsionWd
	geXuCIDcrR2KqMeguOb853eb5oe/51rzyGgUX5gaVwCn2ntjmTpdGq/HsXY4cZo/UDQASI
	GpNNEycFWDN6YPJJwaE+INBpsFQX+7U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798118448;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=km6R2Dakjz8SF93w8Bkx4PVQdGVg8on73hcYK27PGY8=;
	b=7vvRM5dLiWXec8hkKu9r4oZ2TNg2SbatWJ4KPwOHLf1lrrSJmjmMqw6FUISsjfHrBQ1w2A
	vYk19NUgGaz2FAvbTb5JNnN2a8udCJeTEDSU6ZYIUstsYd1VQ25CQd9L1gFfJqdJk4WJOD
	CntVkiP7zIqXPoZOJTbdbfZ2++wyUgw=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m11gnbRf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A0EAD40736;
	Thu, 24 Dec 2026 13:20:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB9A21F000D9;
	Thu, 24 Dec 2026 13:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118447;
	bh=km6R2Dakjz8SF93w8Bkx4PVQdGVg8on73hcYK27PGY8=;
	h=From:To:Cc:Subject:Date;
	b=m11gnbRfTbqhMd5rQthITEQQsG3abDRpfsSUAreL6+iigBpEsoOb9F/c+EBH8ugvU
	 YStZDiVKxY6yT5h40c4wJ/daXiTtEDjVej5RuO6CQtJ2z3y/MjQxHgJFEuCcpZmONO
	 S+/rmO/VwAJ+2kAFPCeJzLyQftMoDQZO3qpzQSv4F7cbIUNiEy7JFs8/7Lh1VIXGgw
	 bnsmdFcE2l9veaq7WPTtU5yfVnmeWoKLR94h/jKwpT13xZgHCDO1GcwuHeJTd5OPrx
	 hlL0glAMSwzYl2aMCxFS25HSSAu0GwYjcWkxW7t3QoYKXosINVWKgthqiZOYMIcO68
	 kSQQ9ses0DT4w==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org
Cc: chris@chrisdown.name,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v2] mm/memfd_luo: snapshot the file position only at freeze time
Date: Thu, 24 Dec 2026 08:20:44 -0500
Message-ID: <20261224132044.879188-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 69eggy3o5yu9bu7fp75t96nznnqxeon5
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5EF7AA0004
X-HE-Tag: 1798118448-361235
X-HE-Meta: U2FsdGVkX1+YNcoab/1zB3i0jy2CvJW65gMARcIybBlppeEtPkjl17TCAQ+zFjTvV6RL+WzHN8DdAwhf384N4YjMg2CadYJe/WGrIDqfwO/CiSb0SZ2nnJpn0J5n4O3WmgtE9OemzyVUgO/7t0x3MUW5PzobMEzKrW7ufZCA+w4jgexOHheJyM1uxckulpHvBrOGEXnVq7+jMtjoUl78jLkI6J/g3n7jYFZIC5Db4dmpFcvAAcVsJq9shMShoHmsM1foNwNFrOIWG+p42uhsfNTZEIe3hFo6WyAJsqphQaPUMhHaQzxNkPKVcBOY1wPrDhkGvCBx8L6HuS3leaXqon5hU+H3gMF78AjX487/7ZcvlSuX6g5fQOU0n2ec7QJNGoiGQ62VrMPoMEwXvqmz+af8rvWboS9/SyxLJ25uAjc66WE6XiHFchLMaWkpPr4JQ22hFKxu1pjOoFBySiyYst2J41LDjqxeit/kRhkCrCn7qdVutMrdvAhFY7QaLQ+ahYoz9arXk5gYg8QA+EyzrXseKI2OEX7S+LbRcFq9qf7h6ik2rc8PIvi7pLJDhZBsXfgMISmAS6BThZ6E83G30aG3cdxu5oagYoufYKHorjiKcIYn8YhyzaGuBh5Dy8jC9ckHEsjzyww+zerSn2Ifx6A0OOSctsnKDDHK9TZbP0fbPg4hOBF0RWfNhqtZNkOi8gDozfWexa8G7fYrqqJ5bMEWwuYCe+3V5bgSQNwFJMowCPBqL5vTfsoTllcufUChNV+yPlqfvw8RD89wVpHs/mbR00fD5JpDtgQbn7QEOM0N7x8kSYwY788R3oKvP8oYvlZRnMQPGT3yhECQoTHEG13bxIo2xzfM3PtMQMLCAuVrSAYCxfbtEpDiVzhJluEtphn2KHYpfpeW1sTD/qR6wHcj6vv56jTIGPnluXNph4eGFWSDa7tcUEmcXuItphlhA+V6E8d2qWOQC0pREvj
 hjP4qhTh
 H2MPdLHGbNsnPM+pKtqH+Me1UpLgV381qCOZDCvmR97YM0nPRr+TlGE4QhbqoLubXGkgsr8EybnvBgvldlLFKxlHgs6JYuBOmKz5vOUpRqKp6MGxfFZDn+7mpiB2w5l8ca/OfbTsTE+3fJ0LqBA+ghYkZl18COfmExVb9W7r1xXnMPD+mKdmGKi6IEhA8GyH5oB35KVSZjVa/IZBYqK5iXFgNgJfK3SdLIDUye2h7MKIcT97bGoK+X4l/RndJ3dmndYmmxBGOthQ0wxKd0E/Z3POiNl3/bD70GESmdP7p/dG6Ja4gCFwW+D3OpmN/vG4YZsMWVtR3OQ3Z9fLD9dM92ihJbJ3JqUEmWMITfKoXotunB88eTyPUKwlFoaxclC2SEDak7bvnzxbWVXTVvWio1RwS1lxvw5FFbtvAGCcvUgWHy950xDBkOzZlRTggIjazJkHtr2BdsTRSOtS1LaX8kdoOXAK06Al/WRVzt3y6R8g13a/pUku6SypJEajOm6Y0E5dJvEI+9GSg6nkSD2jPYUL07s8RnDkJLJpp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
KCSAN confirmed races with concurrent lseek() in both
memfd_luo_preserve() and memfd_luo_freeze().

Drop the redundant snapshot in memfd_luo_preserve(), since
memfd_luo_freeze() always saves the position before handover.

Userspace can still access the memfd during freeze. Taking f_pos_lock
would not exclude all position updates, as sendfile(), splice() and
copy_file_range() can update f_pos without taking that lock. Waiting
for the lock could also stall kexec behind an ongoing I/O operation.

Use data_race(READ_ONCE()) to take a best-effort snapshot without
blocking or failing the update. Userspace must quiesce operations
that change the file position before freeze if it needs an exact
offset.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
v2:
- Document that userspace must quiesce file position updates before
  freeze for an exact offset (Mike Rapoport).
- Add Reviewed-by and Tested-by tags from Chris Down.

 mm/memfd_luo.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..1ff63bfb7334 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -43,8 +43,10 @@
  *   allocating pages for them during preservation.
  *
  * File Position
- *   The current file position is preserved, allowing applications to continue
- *   reading/writing from their last position.
+ *   The file position is snapshotted at freeze time, allowing applications to
+ *   continue reading/writing from their last position. Userspace must quiesce
+ *   operations that change the file position before freeze if it needs an
+ *   exact offset.
  *
  * File Status Flags
  *   memfds are always opened with ``O_RDWR`` and ``O_LARGEFILE``. This property
@@ -84,6 +86,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/bits.h>
+#include <linux/compiler.h>
 #include <linux/err.h>
 #include <linux/file.h>
 #include <linux/io.h>
@@ -387,7 +390,6 @@ static int memfd_luo_preserve(struct liveupdate_file_op_args *args)
 		goto err_free_ser;
 	}
 
-	ser->pos = args->file->f_pos;
 	inode_size = i_size_read(inode);
 
 	ser->size = inode_size;
@@ -423,11 +425,8 @@ static int memfd_luo_freeze(struct liveupdate_file_op_args *args)
 
 	ser = phys_to_virt(args->serialized_data);
 
-	/*
-	 * The pos might have changed since prepare. Everything else stays the
-	 * same.
-	 */
-	ser->pos = args->file->f_pos;
+	/* Userspace must quiesce f_pos updates for an exact snapshot. */
+	ser->pos = data_race(READ_ONCE(args->file->f_pos));
 
 	return 0;
 }

base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.98.0.rc2.307.g244b56dba8-goog


