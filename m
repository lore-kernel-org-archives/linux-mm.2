Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D413606A688
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJNLhZVA
Received: by kanga.kvack.org (Postfix)
	id 904766B05C9; Mon,  7 Dec 2026 15:59:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B4906B05CB; Mon,  7 Dec 2026 15:59:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75AF86B05C9; Mon,  7 Dec 2026 15:59:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3AE886B05C9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:59:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9D4C2A0A92
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:24 +0000 (UTC)
X-FDA: 85518402648.14.F1CD3CC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id E2A02C0013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:22 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dJNLhZVA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677163;
	b=HwRLCuiWnPEK8VTQKUHTBfeW9VaohpXDNExxPpyGVylBz6jLlmRzBdO+zjbRQdvI+zdAzP
	WHKC/Mt4ZJKz21pLls9QlKbSMXPB7p8d7cQlSFb0kwEUfFOSo6kWO8wrK3WUzvyskFlNKv
	p+WSh39rlUktffgeSijX+m1RH7pKUcY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677163;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wTUS7rVvDplhIQyAWaKB66fgq1B+BkRTnRYONhUhsgI=;
	b=ZNqqoeIkRL5hZ050MBARxqx4Fbb4TI9hiM96dfjIvSwGvSq/sOIqZSbHkd1dXLqVlWd328
	0HZhZ0vSrKYe3VpenuHaKeZ7aiDwOzKwrfuT3Nfl+pk6udpseCtnlhZFq7fd7HVtjWJDGX
	JXeDOUwkRAOTtsLyg8lOPrEO0zXh9cw=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dJNLhZVA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7E3D762471;
	Mon,  7 Dec 2026 20:59:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DC6F1F0093B;
	Mon,  7 Dec 2026 20:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677162;
	bh=wTUS7rVvDplhIQyAWaKB66fgq1B+BkRTnRYONhUhsgI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dJNLhZVAw0QQDZ18Bf+sSVMs9tXthzV83/hi9MQhzXHJ0LBArZ1ZBLDUNbBjLDpns
	 f6BRMAcFmydNgx1C75g77LE208YKi86Y1GokJr5QcH1A9xXGPpFbgbBG8LJnxdKHKq
	 EZ1aRMa5eUHkKeAU52ZOfTGLMc63lzm/jl0lTJyUW004EvjLWqIGy1xCTIDVA+vSuL
	 l0UXNBJIPuGyNF9CQ+ZHI5f8kOOWTZrHO6hP/6CQO9xrjsC0K7pEZduxT6iOJyqqfD
	 k3op9RgYm9/m0und3NbKAwiQzPwifvEVouk+UmIl4WLetnOq3MrU35fX92+Ggx63AG
	 pmPQ5Q8P9nEYQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:21 +0100
Subject: [PATCH RFC v2 16/21] exec: don't take the mmap lock of the old mm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-16-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2063; i=brauner@kernel.org;
 h=from:subject:message-id; bh=U9ubLZgppULLo8B2BETz7RWofoe/aWcR7O9LezYh9Qo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3VI2rBuKaM3l2abSiddenBQHBZPOcKr7wUQ
 06RznrUuseJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd1QAKCRCOsFbVPuyx
 LV7fD/4jbDaNx99yrTlg3QnhxPEHCNIhZSEBZOodl6C0TNL/Eq9bYhGDxY8coNt4fr5uNLuAB0P
 fyPVPAba2HEEds6KywfF2yNa+u6XsEFcvIW7yTkZ70YYfkRPhEu23Z2wGl5bxFwwDMD9IgaERVl
 HJOslkEKypmf81DF7NZH3S7Ai5g68iRb69GcIbcFNdjDggarxc2/OE8im8te6zjqkvfcWAFMQIx
 UXo662ObYMtWbEGHhBNvs488PSYqPsytb3LHmz+zhdOYBbpH12Ej295N0YqQrP5thJ+bFCETwlv
 9yG43pQAjBX/hF68jl8eanK/AGGzOeeuzjAxsEUZoIwDJXEQdKqfKtvrb9LDpDx6LDiswbl2RCR
 g9zLHEVlBRW2Z6d9ges/5tOJV/KodX6zfJodXXd+QhMcS3tOG1vsZBsbZqOE7qmPb/NIiSNGW3+
 uxSCp3I/veUosoexppW+cMCdskrN78AbMamFhWzrHwCss95lTB7r50k4WT85QDYdJEWv0YKcMja
 mVnBeuvxItfFe/nbf20U/kN4PDRt8ReQJrDOfWzloQrjWy/kqZ/HTl0A4NgaqIiY6hOarmZb03Z
 NuLR/7Ei3SPSNXRTaMHYr0CTh6Ljdau+B7Cg/V+aWWfTYcOjb8+PTpeiqmBEw30YCx8l7DomST2
 S1HjAoHtqGIRyWQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 456y3rcwoa7nimygbbiq7aeyb4got4nm
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E2A02C0013
X-HE-Tag: 1796677162-546599
X-HE-Meta: U2FsdGVkX19M+WngRwCyN7n/fhmNFzFJYgcAPJG35GPq8Ikeuw0xquBJgpngczJYD75hFs+aYxsv2og+BnDmgdbXFMb95zpL0ulH5lE+Vns9Bf+6ZlcUUmDaJV73+ZiEWJbqhdok8CCtMIir0ORkjt4O6V3gAbMuu92yuRwj/1kUCnm7Vt9WGLOQ0bbwBv1NzJ9nxrz6JxvsASyarVSxHerSKa6XLBt/bQ6zAsVdTeP0rBi5gBP0JtPXHevgWIMPRQGllB6d51F/QGeeUNpxZ/keiQkR9NMZc1abj0vFMMF9pIu8t768x1LJ9oQgQVTOTUK+2V/sUqwcRVIrPs0Ct1z1wcsvMRXiqaVStn74rkMDzDFysv/ml9nowFliz09luWJy442bIDhKFRwu5yX1u5cmSMIUZEoDT/VXtHMtPX+TDwP3iPr3wNL5ZENBkDLTDztpzilu+q+1d7qreqHGbvvh9YKljESZwo01PpvS4UADKXpbe+YmFwx3MTFI6o8f7bAKPtBVEJvQPDgAG6y3gd+02dJQ4nJsO1B+NMh5jY0HF8uQXtvYsU3mdRqaQpOQBsBRbSROKwFaYcb+2xLK+vQ2kVlylEccUTNUraZtYTNHx5E+Dm7V3UbmUa6MDnrCRpWfj1ZTt5AD+EtkyYUj3dG5qgdKg+fEc+4jNPE2CWAGyG9pdc4J37wVdiZEVlfPAi6L7DsCb9qeGWcTIMV5oR3MhRK7OZz4VtYgUUFEbR1xJSjLnJh9yX1vbc3rb7xawjAsbxGumGOioGqNmtY+kpPeT5SNRHn8U9vmKAkkfVuByxOZMSSxoHE3bexFkXFumKrhi7QT2/wGfjWA9nqqbhgeOkabdiB4EXwflQC4f78CFoJb7XU6YUrdr0B6D8Dx2GXbNMzrstT8vXhg2/pzqjqfUjyRW/7HZuSO2Af9fPhFh7Sd5U89OX7EMxGBRBHwcqIeGJ2kubaA212xpCF
 +a1/t7UN
 ZFVx+6vzWqtyl3+AAy5Wwz7wOAIarHDMr04IqbZKLIAdbwJIdvnXL9RFMNYHSDIfpON4O5xuLQUbKBs0/d2V4/U+ttHeTNmh9BsnZPE7JUxhtGoE6S46e+VgIAAs9JBX0/vdhp2LNi9Kjvc6ztpx6tyzKTpd7GVsUBdq4hB+ek/H38jcl2IqHQXlXDIhfMuxwLdWQQ9CuwMQ7r4GdMwYSKuIC44HegKteDp1332VZOB9ZSv6WVWc2uDqPwZ2mtsNploEK5foj6JpK7rDp00JWdDkgB/KiZ8Pf3c0HUKXkBmONUar3bECfFBm8ml8cMPLYkryQxLtl0+joUTLSxyrwpqLdH8tmrz0GVBof4wfJr6SM/h8ofl9a2gi1Kao8ktaTGDJYubqWNoMeuLL2aEhhixaPJ2JvZQiDi6F9QGOFwQ0DfP00WlF/X290uN9jUp1W3H+6EbSYSxewC3gJVei9O7MneijjRSdt5RPNRjiVwTC/NYD0H6yIkr+MmA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

exec_mmap() takes the mmap lock of the old mm for reading while it
switches the task over to the new mm. And it does that with
exec_update_lock held for writing.

That lock was only ever needed for coredumps. The coredump code used to
take the mmap lock for writing and then killed every task using the mm.
So exec had to check for a coredump in progress under the mmap lock
before it left the mm. Commit 7e3c4fb7fc19 ("exec: Check for a pending
fatal signal instead of core_state") replaced that check with
mmap_read_lock_killable(). And since commit 0258b5fd7c71 ("coredump:
Limit coredumps to a single thread group") a coredump doesn't kill
anything outside of its own thread-group and doesn't take the mmap lock
to find tasks anymore. An exec in the same thread-group is serialized
against the coredump in de_thread().

Nothing else relies on the mmap lock to keep a task from leaving its mm.

exit_mm() takes the mmap lock for the same historical reason. The next
patch removes that one.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 0771d98434a4..1def3165fa51 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -861,19 +861,6 @@ static int exec_mmap(struct linux_binprm *bprm,
 	if (ret)
 		return ret;
 
-	if (old_mm) {
-		/*
-		 * If there is a pending fatal signal perhaps a signal
-		 * whose default action is to create a coredump get
-		 * out and die instead of going through with the exec.
-		 */
-		ret = mmap_read_lock_killable(old_mm);
-		if (ret) {
-			up_write(&tsk->signal->exec_update_lock);
-			return ret;
-		}
-	}
-
 	task_lock(tsk);
 	membarrier_exec_mmap(mm);
 
@@ -900,7 +887,6 @@ static int exec_mmap(struct linux_binprm *bprm,
 	task_unlock(tsk);
 	lru_gen_use_mm(mm);
 	if (old_mm) {
-		mmap_read_unlock(old_mm);
 		BUG_ON(active_mm != old_mm);
 		/* Defer teardown to setup_new_exec(), outside the exec locks. */
 		bprm->old_mm = old_mm;

-- 
2.53.0


