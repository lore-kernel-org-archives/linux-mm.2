Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E3DD606A687
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 11:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=vUGR4byu
Received: by kanga.kvack.org (Postfix)
	id E9BE16B05B2; Tue, 22 Dec 2026 06:53:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E72C06B05B3; Tue, 22 Dec 2026 06:53:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D615E6B05B4; Tue, 22 Dec 2026 06:53:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AE6806B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:53:44 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 34B55401B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:53:44 +0000 (UTC)
X-FDA: 85571459568.12.E5BBA89
Received: from out203-205-221-149.mail.qq.com (out203-205-221-149.mail.qq.com [203.205.221.149])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3563C1C0003
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:53:40 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=vUGR4byu;
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf18.hostedemail.com: domain of 1850029304@qq.com designates 203.205.221.149 as permitted sender) smtp.mailfrom=1850029304@qq.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797940422;
	b=D/F/P8mkhI//JoRF7XktoKtgJ5VTdtAaazNfAkDzcfB6DufTl1sB04vJBxbsc94M0nys58
	SD/5a/mPwhCvbzBqdh8UakrR0DkOtbVBowHT2Xwbs/RUetO3S01eFi30X4ohtF2TpbpozA
	HJ0jQohk78vQ06UlqD2JsGhm9vABr0Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797940422;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=8fFGG3C9fcDdvmvb9ipbVHoxceyz69+Dscn6abKbSzc=;
	b=z6tbzDDKxpDPcllycwj+XE3eTnVN7ar338/VqrgUVZ2BmwCou0ReNo9pP4SeuO8OYjv6bz
	ibT9xskEWxAcJsdccKQtleEOdhMN9wcJG5YV2RlJlFCeZvXN7gNFwN4iX/PFluKdqkvuyh
	lDWqXSTRQwULdBSjvOsH0pin4DFqnBw=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=vUGR4byu;
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf18.hostedemail.com: domain of 1850029304@qq.com designates 203.205.221.149 as permitted sender) smtp.mailfrom=1850029304@qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797940415; bh=8fFGG3C9fcDdvmvb9ipbVHoxceyz69+Dscn6abKbSzc=;
	h=From:To:Cc:Subject:Date;
	b=vUGR4byuGQq3CMTfzigGGGlmUraS+4yy93EqLqFE1RvFpyMOqt9/Ze+6jjM5OXai7
	 E8Q5aYv+AhGPDLtm3y0Er9SRd4/ZfkisSOdl+P1sKlJp7shI9xzgyigJxOObiCU76e
	 03BLNeJqvIWeLvTFKdQwquUic+FYlg1Ojsnr2kiw=
Received: from server36.. ([2001:da8:b000:6213:a00f:43e9:a344:9fa6])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id D602F4AD; Tue, 22 Dec 2026 19:53:32 +0800
X-QQ-mid: xmsmtpt1797940412togl0s696
Message-ID: <tencent_B481B41FF2D3D7EDA8645F0E6E5CD5D56E05@qq.com>
X-QQ-XMAILINFO: Nb8ansPE07sje4o9Z6r2ygEyjaqyEDd1XinAsYCPhlolfWMQohV3mjRDWeY88x
	 osxGt6zatghaJhil5CoA9KNrKk+GVDFqiQmpnoszBWwZw8fsS6ye3DgmptTLBJdYAJCUParb72OM
	 UYcLgUoj7p82PSkslPSy1FBA4KlXsboPrXiSeT3KR7FlaAsNzrsZkdwOnOOFVMqiQuBGfsyGFbQs
	 F7jLgoLHK/RYgIbofWKfKCBScTew7yyR36bqDPZPZGJDFLnlGzeDBC2zn/DZB1wiig6E0NIoT7yQ
	 x29D2JXO5d83Z8R1Zh6ioI/LKS35Bpps9RhGYdkaqzwxqEAwI7F23LOruCdxTeC1JwRIC5LuSRYX
	 DexZsk1GYENxl6EvgGER4iWpK1VOWPbz9ujp8Jx5DPjuEsee9jotvMTrKTGeNitknlCETML7PGft
	 yPFrT7e12n8pLrI5IKy7RXhpW8VS/ClgXmNtnuAb6RS1sIxzQGEc5taYQa7RT2BND+kNXrX8li4m
	 2uzJLf9kr2Wc0+I+og5Hvd55vC7vOeWPFPrXGnE3kLITW4irKySCB8iNYOnzdtbp9/xV71xF5BB7
	 WqE4QTu7voVgWXRtz0rLLskX4Uh2/864DsGMMyTdIGjjbJbybxsfvaS/eOHNLFVehyZHCrPTbyX4
	 twrvrwO+RmRShnm/7c/ozoLYMu3eirMsDXVu6sPorTqB+yklS1wv+/XnBQdLD3Nr8aGcntvW7Aec
	 N+dj2KDAIH8jA5Ml3U9DTBn6YqhpqeyyL9nUzwnMqZE95ec3jJvkhY6zxmFViw9kafN0xbJxlS0P
	 ElYydocAUtfD2lPy9pw5uZ4AKkxiL8upvxy8l+FzpL+l6yjIWxlN8ZyumtCjmOJl58dG9zGHO1mX
	 BqNuTiHrPPMvsz3wkFzN3SBl6lQKZpLHBG9iuDjJS1n3KCO77k7GE2oxx2hxXH8wmzHFaJHmM8lB
	 BhGmJnjA/36IrqiY+33XFfBHrQPbzNdaWFeknFUU0kH6Z18YvGlRS3iTgZRqIuaMS4BCD5aRnvzB
	 4zPC9v7w4kjjrTSGJ2cqBCPbMlTECFCy5u0MEgRh70WMuIjQVyrbktC/wjCdMP6MR0txEXX84xis
	 8iARrIMydUAg4Kfk8bGuNBJdhRXsXTBUUfWO5l
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Syh-Xiong <1850029304@qq.com>
To: david@kernel.org,
	gourry@gourry.net,
	ziy@nvidia.com,
	akpm@linux-foundation.org
Cc: joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	linux-mm@kvack.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] mm/mempolicy: fix TOCTOU between access checks and suid exec
Date: Tue, 22 Dec 2026 19:53:29 +0800
X-OQ-MSGID: <20261222115329.1172275-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 3563C1C0003
X-Stat-Signature: rdkkk443qayu3jpsktiqzp567msizhrh
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797940420-611294
X-HE-Meta: U2FsdGVkX19d5JeExvaO3xSx8IJcV2pOzH65qOOyv6LQCqb8UJfcLRAK70dTr9qaKkgE75rBxmiJX4kWAkZGK4ndopTQyIi/GMKHFG7iv8/RVBbFniqsVIvsP5ipScc82s0VDMWRLSpeUQ68XTEKbiT4BIZ+g4DunYaDtjD96tL5nAJcpetrIObk9IguaRxWkC4bVGS9jiJI/Ylkr8XFL81o+y1mF6O8fT5qvQlidAd1RlA/kFqTYNfGRrpW1J5ZTsRnll2W23JwT8bcjMp5QG0zNmeP8zF46C9a/31GZrt4m/H7TU5maQuaOW188IlW0gJRIbEsPBbyiyFKVFjZajuMomejZhPDrSvUYi3HPW/QbsAKoL6krkL1rsN0mHeBRVH+/IRuWO2QyBsITxSg0szOXoP1SNRv3EsWiE2XVWgp689tJh3VJDXRhPHmJQz5u0u0GwMYsBzkkCGFmzWjjNGaM6yskNoj0fLOVYNGDKy3wVOuOajhqLFLCrUKH+0ScwFnVUQ3x4QSc55ViyllnV03A+OWhDlJWjTwhy1PEkIBIxwL8C+ItFB2TVtRdcMIbiz69K9Ityi6bQtQ27LbKXRhKJspY6jZLaxSnzKP6DVVvNFVNsPk8EQJy52QtTl+1ot/s/aNQfzn9jVQAGy/H44tufZbyLS0zi/r19z/P7bfeSq8FDzPC17/14LL84TW4IFBYiW/5vZQkDGDG0RCdQd//VDaXrhsUZ2dH4+tcmO95oWJBAfx+f945IwNTDJBp9aAJrCukPG2HcLQR/SESgEdbhazF7FhywWlA9tMNEt64hzBcZmcNaTGVgW1ERc8/IXxdAbQ2osisft4FLpoOs+e8Hf0Om3fXjAFoowUBodU6wRcmJf4i7LL1HkhFs7c/TOu3eALNlByjQoOBnE/N4WdUVKcxPZP/e0khOqG0AAqtWQYrseJgUCrElkP+KVoI22oXDbHJ3h7NhKcv+1
 /ZKonTSP
 7HXbGVIEQFMNS6f6qRVpXOBaiasp2ZCOM2LeenCXxzrLyyq6iTRKqQHlJlgFZmdsosxGGupo3nQKC8UKhqbtdLGwMKiZTwFpehnuNZDhYCfbXDwXDWH9AdViAoqRA4LyfiQbPZWYp4HCNRGeWZptYZu5JhEqSfBqR23lguBTdXAWcLY+CGf2Ugnb0N7uKZvEHWAzhzx0NiC/L7V34naWcNTeU8oXUC90viZ1LOLe81DCFf/hW6TLVvrkSEXjyMmC8uOYodkYWN4tt3Y28BIDs/wNCo786A2HqNEOOGr9I1eHFHwS3wMw8Rg52/YNRQdCm/w0Hbvn3xpO3GmLZ5oPUuQK++ZUluCf7NZlBi6HNSvWSA3ESJsDXtDSrHz0rNIOC1gnXb5RQxVI6pXmUIIGrCnu/YubXrrYs9/l1GFK/q8MFflT7/tWQrBsCh7mfJVU1BvQNieWeALBfj6p60ickMHQHiGQTK8xIwPtb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kernel_migrate_pages() has a time-of-check-to-time-of-use (TOCTOU)
race between its permission checks and the actual page migration.

At check time, the function validates ptrace_may_access() and
security_task_movememory() against the target task's current
credentials, dumpable state and mm.  At use time, it calls
get_task_mm() and passes the resulting mm to do_migrate_pages().
These operations are not serialized against exec, which holds
task->signal->exec_update_lock while replacing task->mm and committing
new credentials.

The target task can therefore execute a setuid (or file-capability)
binary in the window between the checks and get_task_mm().  The checks
observe the old unprivileged task, while do_migrate_pages() operates on
the new privileged address space.  This lets an unprivileged caller
migrate pages of a more privileged process, violating the access
control established by the checks.

Close the TOCTOU window by taking exec_update_lock for reading around
the permission checks and get_task_mm(), matching find_mm_struct()
after commit 13f77972b94c ("mm/migrate: find_mm_struct: fix race
between security checks and suid exec").  The mm reference returned by
get_task_mm() pins the checked address space, so the lock can be dropped
before do_migrate_pages().

Fixes: 39743889aaf7 ("[PATCH] Swap Migration V5: sys_migrate_pages interface")
Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 mm/mempolicy.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index ffe4e45cc97d..5c7be897bf9e 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1918,36 +1918,41 @@ static int kernel_migrate_pages(pid_t pid, unsigned long maxnode,
 		goto out;
 	}
 	get_task_struct(task);
+	rcu_read_unlock();
 
 	err = -EINVAL;
 
+	if (down_read_killable(&task->signal->exec_update_lock)) {
+		err = -EINTR;
+		goto out_put;
+	}
+
 	/*
 	 * Check if this process has the right to modify the specified process.
 	 * Use the regular "ptrace_may_access()" checks.
 	 */
 	if (!ptrace_may_access(task, PTRACE_MODE_READ_REALCREDS)) {
-		rcu_read_unlock();
 		err = -EPERM;
-		goto out_put;
+		goto out_unlock;
 	}
-	rcu_read_unlock();
 
 	task_nodes = cpuset_mems_allowed(task);
 	/* Is the user allowed to access the target nodes? */
 	if (!nodes_subset(*new, task_nodes) && !capable(CAP_SYS_NICE)) {
 		err = -EPERM;
-		goto out_put;
+		goto out_unlock;
 	}
 
 	task_nodes = cpuset_mems_allowed(current);
 	if (!nodes_and(*new, *new, task_nodes))
-		goto out_put;
+		goto out_unlock;
 
 	err = security_task_movememory(task);
 	if (err)
-		goto out_put;
+		goto out_unlock;
 
 	mm = get_task_mm(task);
+	up_read(&task->signal->exec_update_lock);
 	put_task_struct(task);
 
 	if (!mm) {
@@ -1964,6 +1969,9 @@ static int kernel_migrate_pages(pid_t pid, unsigned long maxnode,
 
 	return err;
 
+out_unlock:
+	up_read(&task->signal->exec_update_lock);
+
 out_put:
 	put_task_struct(task);
 	goto out;
-- 
2.34.1


