Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 152B3606A69E
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 17:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGoLRPlg
Received: by kanga.kvack.org (Postfix)
	id CB2526B05B1; Wed, 30 Dec 2026 12:38:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C84A26B05B5; Wed, 30 Dec 2026 12:38:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B9B666B05B1; Wed, 30 Dec 2026 12:38:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7FAC76B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:38:04 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 667E0A0C10
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:38:02 +0000 (UTC)
X-FDA: 85601357604.19.DE25686
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id C5CAC40003
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:38:00 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mGoLRPlg;
	spf=pass (imf17.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798652280;
	b=Zwr4VFiX2GF8On2EnI4sZDYyDD993vn7aAnkIl1nNGllce6PkLMtcpEUBtNT2e25uTcG1J
	cp/bWa9hg85cwv10q93E/Gg4jKN+BjQc3wz0oTnA/QNN9h6LUMvhbDuI8B2hKaOLjk9gq4
	DSoG7MfO1wXben40b0LWJxr0LPfryv4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798652280;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lbTD7rZLimzy8qHEYnmtWXvieKA0jpY66x0KvlsFiPk=;
	b=UkPXS4lBOIitivMq+ny+HNQe9Qf+3xnGZKYjzNhdHchiNMBc2LINX2p9yfI5GqUM2d93yS
	VcceBhjl0BQarnrlgCuo8Wqe/vycURyfY9Ximp7u0Z4vMK6dBQpRbDEfb+IR3QKGNyKO8R
	L9+chqkil8G2K/JRLyvsYhsETFPP8cU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mGoLRPlg;
	spf=pass (imf17.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6509E61179;
	Wed, 30 Dec 2026 17:38:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8621F00934;
	Wed, 30 Dec 2026 17:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652280;
	bh=lbTD7rZLimzy8qHEYnmtWXvieKA0jpY66x0KvlsFiPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mGoLRPlg+U9nn+hcBIR4dAcJWrX81Mc6Z4k4vAxx9+kYVq3q6Fmd/aes+2sq9kHlx
	 osu5cFG/DgBR9NgP5mLr6dQuvzYk07X43clfr5XEcaqXwlVxvHEtCnYMQHap7g4STk
	 Gp9/fNdzl0gzuWvqFUwJxmbPXIA7noQf4+qxj2TJM+ExBVwr8JUkXJdik6gE/s0wzm
	 vCzYPiFo435Bscc8aVgx2eHkS5AyRKA/+mmNGRSofMEDy8RLpEPSqLLT65aSFkaM8Y
	 Xry7/UzYtEYRNW4+4LaRHaiYdsSJQkmhSXdoK158NJD391Hy1q9/U3SrypArsvLbQQ
	 AyXiU5mF6E/3g==
From: Pasha Tatashin <tatashin@kernel.org>
To: arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: akpm@linux-foundation.org,
	graf@amazon.com,
	hpa@zytor.com,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v2 1/4] kho: free restored vmalloc pages on failure
Date: Wed, 30 Dec 2026 12:37:53 -0500
Message-ID: <20261230173756.3150552-2-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230173756.3150552-1-tatashin@kernel.org>
References: <20261230173756.3150552-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4e5x4xein5rcujfjqnqqcrhtpsqt8jis
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C5CAC40003
X-Rspamd-Server: rspam01
X-HE-Tag: 1798652280-809332
X-HE-Meta: U2FsdGVkX19qnOmdvLFDaQWzscx89Dd2Co1Xm/hWzUUY7sFveUv0sH9A68izfY041QpOmPD8FmVUgHV0B3L32+Ef+ScCJczHwqWtyO+4JWeZm/Q9A+x1w59Q5GTJxxor0cyXrPI9y/Rdh3bz87dmiTlRkukugQT90OV9RZ0DdrQXBqu9rbJR8/mHL/f9xA5iDg8WLPsd6TBn2bP0b1afWpYxi5cTGCK4iR2Q3+AjDUCJviJDLIWIfZOcv7Z9NK2Cv4ulbFh1cqk2g5NAiMY+iltuO9BT4gp4Dmc9ZvNkywcgbYzdqr8YlUekR/zUn4sDvO5i7qiPcvtzX4ENqg8An19MkZrsEyGOiQ1X5zuDcNjFrPppIhvuFepvnuJ9EYVc3HvG4HWjo0DJGAYHdaaBW4eIqOf3SD+syIwSYRXAccQcSiYMn2/mo19OuMIGvDtLuLRdGHD5HbH1bUN/61yEen6LetiNYecVKtTPma+qb2IFmd/nDOQKc0RANBaPytadTipujDVvaAnUOvbjPTFojMhRAH8QFotfaEfjgSkC2nmUAmenOYt2ftKV5rvyxP9gGq/N78g+mo6ztzA60WuqgVqj9EbxW45SUftrDeOGG50JsLOvoxwv+x4xt+HazFMIT+UoKqlf04wlJd1nzal2zvBX6MmPuf9mHft41nxD6sO5IL31wASJrGqeqF0NxC8DvEQKos1Cm+5f93cRQOF4Xp0IZZJHbWhiYEZi46KMBNxHLgJVzuJZDjVYIG4DllxCT+RDHxinmZ8T49FG7OKQw4dEPgwnQLa7K5E4j+ZDgBfIuRXxiW6qt5FCbH1QZT70ALVb9GkGr4JHna+vpBEt0s8xcMUQjIQbr6enRh5xf50NffK4yybkoj2+Am0CgnicmObMMJYyvQ9USkXlHJzm+a1LcQRMCyzegOey9KqXFiGF93sDymmF6fZ3Kl6MpyM7/IHyp+PJw1DMI16Dqq4
 V21iggG+
 ENrD961q37GTrGnow92O3b1FH5UATTNtkJnmjQEJKXpwZyL1CWEjZ6J8fKUAOD/9+7EdZs+D2fZdyNPrya13lIjhaWDBXwHqIRU3XZJYljj9exzM1KUgbny6J7hsLSVbQ9BhWLzIJVWwmcjeUNsmfNBW8Mfl66qo3ydxxe9h+5yTJelpUrszImEOP0u2nKZ3+Gj/7MF+xGMWcxHDDUXLws8/YrAq/RDVguy+XFxJrdmLrmHJvCgPJ0L32l7tRQNLemHTT2mWM2yZhxwhRNZOA3uCKntSFpoqjX4GZto4+FaRoQXPmT+iIt+K1Q0ysQ47li9Miuu619lPWxjB/5AAvCd9HKG1ju045tjbmZqn215amIWln5IVEpg0//nxFQQW7YO1BIQUOsUcjAqg3Rj/FovWIBdEXEeKbCk4Yj8dbQvipb2NDbk9JGsrXaSmutPpfZt7U3gY3rzhJxrkH02uDHEkZVdDiZlnp83NzTLWLdpNjVt+uAlCvKcV9lw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kho_restore_vmalloc() can permanently leak the physical pages backing
an entire vmalloc allocation when a later step fails. It restores all
the pages before reserving the virtual address range with
__get_vm_area_node() and populating the page tables with
vmap_pages_range(). Either step can fail under memory pressure.

Each kho_restore_pages() call clears the kho marker and sets each
page's reference count to one. The error path frees the array of page
pointers but never drops those references. The caller gets NULL and has
no mapping to pass to vfree(). Retrying the restore cannot recover the
pages because the kho marker is gone.

Call free_pages_bulk() before freeing the array. Release only the idx
pages recorded so far, since a later chunk can fail before the array
is full.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..f185cf24f7d9 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -15,6 +15,7 @@
 #include <linux/crash_dump.h>
 #include <linux/kmemleak.h>
 #include <linux/count_zeros.h>
+#include <linux/gfp.h>
 #include <linux/kasan.h>
 #include <linux/kexec.h>
 #include <linux/kexec_handover.h>
@@ -1575,6 +1576,7 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
 err_free_vm_area:
 	free_vm_area(area);
 err_free_pages_array:
+	free_pages_bulk(pages, idx);
 	kvfree(pages);
 	return NULL;
 }

