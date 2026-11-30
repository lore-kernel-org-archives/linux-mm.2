Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D958606A684
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 02:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=FoP+S/Zu
Received: by kanga.kvack.org (Postfix)
	id 552546B05B0; Sun, 29 Nov 2026 21:35:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5049F6B05B2; Sun, 29 Nov 2026 21:35:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 418DA6B05B4; Sun, 29 Nov 2026 21:35:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A98636B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:35:37 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A6BB01C404E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:35:35 +0000 (UTC)
X-FDA: 85490219430.01.01BA135
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	by imf09.hostedemail.com (Postfix) with ESMTP id A11A2140005
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:35:32 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="FoP+S/Zu";
	spf=pass (imf09.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.227 as permitted sender) smtp.mailfrom=longwei27@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796006133;
	b=Lb4kTYa77sLyPUvuekupqXu5XaN4W+08v5tiPePHNPk7ncoAX+eDUDt88P9leKEgJVrUbw
	Nb07wwM6KQURytVYuSojdRp7QjTE1M6ddVOv0odKwP5LBYGm4Vj3nIO98vREUnosWvGtpo
	eoRJcwk+ruBk4xqkLtgkmFQBfyaxJ6A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796006133;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S2+GAWJu093KmsSX+p7Xa5DYqGY04zbqmyhRiBRhNQA=;
	b=xgfG+OOtI/VVBwY2kjMeKUFHLcq09v3hOgLGiovDElqXe7igffEZF6q3uPthfgaRtyJsfY
	Lqee6RXNUjo8ejv7fv5CGjXscZY7bV7I0DWJ2RTATUqbFlVsFivG5UAgF+9IaeLqYWQ6yH
	yf9KMQ9EBrN2GvOcXaX7pMHipDIhBEg=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="FoP+S/Zu";
	spf=pass (imf09.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.227 as permitted sender) smtp.mailfrom=longwei27@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=S2+GAWJu093KmsSX+p7Xa5DYqGY04zbqmyhRiBRhNQA=;
	b=FoP+S/ZuUgZhkugJDKfGpPKJdLiOb7/sLhugz8VzW0r5yZvf1zD2eUrmRcL1Ggxbu1nf5oSNo
	oN+tNaSB5x1PKoeODmysqEG3iDjqciVhzCGBPrGyusX/zt47k4k4N53kn/6G6ymsH00DcYKpOxs
	EIUqKWzwMUGNTecHH4ZlqLc=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jd7QV6DRrznTZn;
	Mon, 30 Nov 2026 10:34:42 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 2ADFD40586;
	Mon, 30 Nov 2026 10:35:29 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Mon, 30 Nov 2026 10:35:28 +0800
From: Long Wei <longwei27@huawei.com>
To: <rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>
CC: <shuah@kernel.org>, <akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>, Long Wei
	<longwei27@huawei.com>
Subject: [PATCH v2 1/2] mm: memfd_luo: pick up seals added after preserve at freeze
Date: Mon, 30 Nov 2026 10:32:46 +0800
Message-ID: <20261130023247.2728481-2-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130023247.2728481-1-longwei27@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: A11A2140005
X-Rspam-User:
X-Stat-Signature: 4ofd1y3t5y31gp8wbdfzenwrf96f8pid
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796006132-397216
X-HE-Meta: U2FsdGVkX1+k6jRzptQX402CvJ/ekiJnn6bOw7clJGTtAh8In0iF6dIiUhSU2X3EdVZKLfXZVHylYZXZhpbTCkPlSSziBQnIfVjdHwbQq3HTa9GlX24Mmj8p3X2PmppxvxsRGk1RjvNf9k/B2egaIilueMw1xyj8BF+SldcbqB72T5Om/n2v8Om5m+08GBap9gS/+bviLoeJsr+ZzFAHeiRgJJG6yF5R5Jaq0TJxgjB8Avkr5/CxL3Dii82+qIs7Ns6+GBMhsohfBDUB10M5JNrOAYejYxHkvr/AHfi93+FbyaBnCxpXS5aZJD9842/emGj+bvfyLUffNRMHiUtrLQI2uSIqS76AoJbgnXQ4H3ur0toRcnp9mfmSpx6mINYtdpc0XCkV9NciT2xFFRIC7GG1ghRZ2DDiShx3Yv5V6jR4xgZOAybIJ71E5lGlCSwbRLsdzPTA2RX+7WpNqutJjii0lJ5fMmInRkD7cQvcVVdX873foTYeYHWQr7UQKIF2kM6g+Vq74AgtU8NRjbfIEZYA85eJ40A9pwJJxd1zUJyMUjPBwpAvMxpVsEKz/85ECFAxSAu9/Q++36L6heknWz2AeGnwytEXDboYPrCGsfTlSIVi6XINwiR6SfjIJsxcSiaf3OfjFNYxeATVENbagoLtA+Ic+M8Yd7bJIAss+ANLIL8rpg204/tilJQLm3v90KZiWYMb0M9S5eCdSNT59gbR4S9TnKMmBvHceQbR2fXzQG+CsALW/YXO+DS3zf7FrGX+BnaToH+X/s/6HfAQqS5uKVBGgekdjLNHEmNI09ewt8HKRFO8mUM1Dz/9+d7CulCQskgwu+Vfr3m0bOJ2TbdVUw6zc0eeG1B2heFwTSlqPN1rZV3G6wSgFLidQjBU09JJkmKwikiwwT1mPprp7zr3S8PV2bv104onqma8HPHr17G2HF/BuNKIx4FUkrCE/ANocajl0zyrl8t5WbP
 OWwXZSyB
 6tvx3BjQbnkfLupN4hLY2QWSiaoWZ/PcqhUtgcJoiXDqb1xWVW/yEF78EG9zPX9+EYQI/fjniw9HvvQc516pPld5gVY7sDxv/cw1V1kzkZrjNVXWup5PEpMwQ1VbSyeO0ZlUwxMxQZmLMaTvo9IRY/pHQaD6S9s259RgiDAQ93b0123u6RHcorZq8weMv2xB+FkfMofLkm46yiIPu+hwnQr8LS8LjmB/Jmsb1mS/KQ9VdZdLe7UJyJXJ1+x4Oa7BqnRcXoBjNQMNbUiXK8TC75OOCGE68dnviioNCAprhQfT2xCsILwG73+2yVQ+7xyNfKYsLcdpesRBldDdvgH/B1neMz8vBibbiWMcxeO8G+sLE0EYoVNG6b5X1fjGTUbBiXL3nY5s8GgfeOF1PeNYaSuSWNcLqWTO4CnAvgeRIBTyrMgSJqdC7NShV6nkcji1M7RmetEuDWjMOJMZAUXq1MCVcwWGCLuXa9anhpsWQNZIo8/M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A seal added to a memfd after the memfd was preserved with a
liveupdate session is accepted without any error, but once the kexec
handover is over the retrieved memfd no longer has it: the change
silently disappears instead of being rejected.

memfd_luo_preserve() snapshots the file seals into the serialized
state, but userspace may keep operating on the memfd until the
handover, by design, so the preserve-time snapshot is naturally
incomplete: a seal can be added at any point in the window between
preserve() and kexec.  memfd_luo_freeze() only re-read the file
position and retrieve() replays the frozen snapshot, so those window
changes were never picked up.  Freeze is the last point before kexec
where they can still be sampled; there is no second chance after it.

Re-read the seals at freeze time, mirroring the file position
handling: freeze is the final snapshot point and changes made after
it are not preserved.  The new seal set is only revalidated when it
actually diverged from the preserve-time snapshot, and the validation
must fail here rather than at retrieve(): while the old kernel is
still in control the live update can still be aborted, but after the
handover a seal that memfd_luo_retrieve() cannot replay would already
be past the point of no return.

Fixes: 8a552d68a86e ("mm: memfd_luo: preserve file seals")
Signed-off-by: Long Wei <longwei27@huawei.com>
---
 mm/memfd_luo.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index 6b68220275eb..08524125475e 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -54,6 +54,9 @@
  *   File seals set on the memfd are preserved and re-applied on restore.
  *   Only seals known to this LUO version (see ``MEMFD_LUO_ALL_SEALS``) may
  *   be present; preservation fails with ``-EOPNOTSUPP`` otherwise.
+ *   Seals added after preserve are picked up when the file is frozen for
+ *   kexec. Freeze is the final snapshot point: like the file position,
+ *   changes made after it are not preserved.
  *
  * Restrictions
  * ============
@@ -322,7 +325,9 @@ static int memfd_luo_preserve(struct liveupdate_file_op_args *args)
 
 static int memfd_luo_freeze(struct liveupdate_file_op_args *args)
 {
+	struct inode *inode = file_inode(args->file);
 	struct memfd_luo_ser *ser;
+	int seals;
 
 	if (WARN_ON_ONCE(!args->serialized_data))
 		return -EINVAL;
@@ -330,10 +335,28 @@ static int memfd_luo_freeze(struct liveupdate_file_op_args *args)
 	ser = phys_to_virt(args->serialized_data);
 
 	/*
-	 * The pos might have changed since prepare. Everything else stays the
-	 * same.
+	 * F_ADD_SEALS takes inode_lock, so sample the seals under the same
+	 * lock to get a consistent final value.  f_pos is sampled here under
+	 * the same inode_lock as preserve did; freeze is the last snapshot
+	 * point for both.
 	 */
+	inode_lock(inode);
+	seals = memfd_get_seals(args->file);
+	if (seals < 0) {
+		inode_unlock(inode);
+		return seals;
+	}
+
+	if (seals != ser->seals) {
+		if (seals & ~MEMFD_LUO_ALL_SEALS) {
+			inode_unlock(inode);
+			return -EOPNOTSUPP;
+		}
+		ser->seals = seals;
+	}
+
 	ser->pos = args->file->f_pos;
+	inode_unlock(inode);
 
 	return 0;
 }
-- 
2.43.0


