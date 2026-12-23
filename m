Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49EE1606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 15:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/0aNNzp
Received: by kanga.kvack.org (Postfix)
	id 38AC66B05B4; Wed, 23 Dec 2026 10:30:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33AE66B05B5; Wed, 23 Dec 2026 10:30:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2778A6B05B6; Wed, 23 Dec 2026 10:30:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F07CE6B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:30:36 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 61FFD407C1
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:30:36 +0000 (UTC)
X-FDA: 85575634872.24.1EADF64
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 710284000A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:30:34 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="c/0aNNzp";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798039834;
	b=i80ZNNS7DEFrClANAxyB+Kqh8Jsc56LAP607snrHfjQX+q+xi3Y++u6PVTVfT6AUh8UFPe
	0wNek1gZrs0rtyRizW7znSHRNiYnr9+ikGndCbaTTK1DtzwO8Oc6fmr/OwPugKmljFDsP0
	UBlDFI15PKtk4JSNvRwkdP6phEl+Uew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798039834;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=nXtKU0hUjwUUcs9+B8rlT4DUcEo1O0wgvMdS87pDjjg=;
	b=oqRL661vJtQIKHunQ5ds0v/+Iz972OQOXvEkEXQCmAq1QMXcTbLzhGFX2g+plm5UntMAf/
	UsZ+FhH6t7t+ZcEBvjU98JowUTcZ/GPV5s50AbS6oYfit/0MIb51Wuf7Ez8HOg7HVTCfc0
	twelZ47Ean2hfjrbTmHti51S71ll88E=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="c/0aNNzp";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5A5D3618B0;
	Wed, 23 Dec 2026 15:30:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859961F000D9;
	Wed, 23 Dec 2026 15:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039833;
	bh=nXtKU0hUjwUUcs9+B8rlT4DUcEo1O0wgvMdS87pDjjg=;
	h=From:To:Subject:Date;
	b=c/0aNNzpTS/c+qzHfNW2A76VpyDLaJEIfj0b1QEQOjYS8hnMFfXyfk01Gwd/6fcUt
	 0R7D3NoDvrWzEbeE2uPOi34ZBOdHtgu5AzXb9lBhp23tQSIXkm9D1FOawLuOcDSZ1M
	 6R/hkFt7V2JA/uEAiUVPTMBAUDvURVbanBUvZ4d1EaKD2qMHDXquxtvKW3mnhriWTr
	 S1+YwHSBPWM/wycjbNm2mx9rsOsX8E7oRS3FSR0gTSV7+PikcByimZRuEQ64xnYOV0
	 4lVYn+WeCAbJtEixvskZcCI8BwE4hNAau9/i62ckx/FgeZXtuG/V5w/otyUINnS5wk
	 voazFWCdoUzOA==
From: Pasha Tatashin <tatashin@kernel.org>
To: rppt@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	pratyush@kernel.org,
	tatashin@kernel.org,
	liveupdate@lists.linux.dev
Subject: [PATCH] mm/memfd_luo: snapshot the file position only at freeze time
Date: Wed, 23 Dec 2026 10:30:29 -0500
Message-ID: <20261223153030.2289743-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 3jxnee3fkkx9gfrs9yugdecfoeyk71hr
X-Rspamd-Queue-Id: 710284000A
X-HE-Tag: 1798039834-549071
X-HE-Meta: U2FsdGVkX1+C0U6ckjjnb5lSQDPvOBQ5iW23sD+aEGQIezXfQIBzqP9U3OcsJxwqQIfj/xfSYmEiNw7535uxVo8LOIJXUB5MIsJZYMBo3X1Fi6yKVx8H9HE7YzZWz1oKcxy1iwvcl4hOiz5IGxtLQljCOdz8FuFKLcfcGtPBIblJNfuvO0m8UzHm4VNrKVIdnSpYgkjnuf1DyY3F7atIWuZ98XBfkXS0Z/pEFH2ab2bEBhH5vS/GNUutiU2tTqWzEU+6Tf7p+dDCtQOJ1wwLP2yQduE2Hewy8CsQNbmfYimTrbANI4gD2caJazgq6pCnCvuKGZ6NdodqhAPY8N+HbFMpi67YQsPPYJtXmPjTLm8v8yRUMUWdcNTFtT7GIdQvn856Lvrs2bnNtiMh1YodJPh2GxrdRLqihLLhVyVUKxJ22WUA/GOm0h/KWeSUmlCQw4Z6B+C+MXr84fjPKfwTHTmjCuT6ib8f+QrMh1NGoIIpeYxi+V0l5gEuRoV1T/T830levwSTKshlYpxsZj5oo9kG1wDwy9rwrUhVcWTDkQNQvTswBDxIqscaBRwaBrIaK4cJFJCKFXGcmagbH1zKDJHXMP91SCn8+Crub/H6YUEr+YGtYTjyptOvGzaqBRljeVduPrcge+hrIRRU8zjTQA3UFRaY8mBVICoGrk6zIT8svkcWFk9ZSDHmhRIR1l5KBfW71CHPOQiLaokqOoLQZyxoRTxb61JFfJ6Y+AfLD99+2B/tSuBwtEJOsdcA4vecK+FhfAbez7mrccH60XMr9ga+XJifK6Iee8MWY1si3RS16HQeDmGvs7p8KEtCoT5gx1pqWPBW8+0LVtLkuh7WJ+tzudslJOS6Phsx2upK5dEmrXzAEZZK4Fx6+0mpl1WFiqyflE/YFD0z4lex/0OQ4y6a/dgHWy17sVu1PN4VLravY4T8q9gT2Pao2wfJ9OlTamoIY8zsjqF8d9Hq+9Z
 uARpeL1S
 xTerfhA7naG+04uyr8onoc4WC+19aH599SgApIw8DwaOvhU/5HDCPKNr4YgXYId10tBqf6UY5e8q4D/0gY6Zcv0Dmo42w8xLhWx5xf1IotAUkUfOQHnRwc4r72/4bFKcv0LaxEfHuxKNvk9L7J6fbJtim+hVnsNLVHOHeYBPpvZvD63/d05c7xlYSfP+mo2j+qBuclF43mVnwz/NG3UgBNJn3epRH25lCvWjhX90E6eYeG+Jr48n10MF3si//iwoe1OvL1VMktV9A9K1AiMfKzGJizV3LsCUKpVuk8J71oXHzywqm/oQcqZakjZUueKz5LUMmYQBzqsQ0fX+uJGMD02kq18iyiYZO3WYOv67svoRsWwvBqr3spfnS5g0Y8/OzCsEwrGwbKxx1E73RG+XIxAnFQytbvM0+25jB+/lELsTvlq1Mtmm6QcqYRPrlCEWK2e75s6sQx1CEhDbbN0Uu5b7NYFEv8bQahchwojNW1tFFntxmuqXxC2tx8PkpcY3uR0Ccb+xBbqYsKvskHYP0C0JXNTZGh6qJP3ST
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
---
 mm/memfd_luo.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..82932e610192 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -84,6 +84,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/bits.h>
+#include <linux/compiler.h>
 #include <linux/err.h>
 #include <linux/file.h>
 #include <linux/io.h>
@@ -387,7 +388,6 @@ static int memfd_luo_preserve(struct liveupdate_file_op_args *args)
 		goto err_free_ser;
 	}
 
-	ser->pos = args->file->f_pos;
 	inode_size = i_size_read(inode);
 
 	ser->size = inode_size;
@@ -423,11 +423,8 @@ static int memfd_luo_freeze(struct liveupdate_file_op_args *args)
 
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
-- 
2.98.0.rc2.307.g244b56dba8-goog


