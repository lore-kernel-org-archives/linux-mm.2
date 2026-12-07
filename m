Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 970D1606A687
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3wt/FTr
Received: by kanga.kvack.org (Postfix)
	id 2BEAE6B05C4; Mon,  7 Dec 2026 10:14:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26F716B05C9; Mon,  7 Dec 2026 10:14:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15F1D6B05E0; Mon,  7 Dec 2026 10:14:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E32746B05C4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:14:13 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7F4811C23C7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:14:13 +0000 (UTC)
X-FDA: 85517532786.28.0845E56
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	by imf09.hostedemail.com (Postfix) with ESMTP id 8C338140008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:14:11 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="F3wt/FTr";
	spf=pass (imf09.hostedemail.com: domain of jiangshanlai@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=jiangshanlai@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796656451;
	b=iQ+dsyamm7xxtdiUE/2dLQwwpdpS7c46FANNLgPu0KYZZIYdcC2VonMlGQJzzw3aDZTRWC
	+9cykoQKgWFAcUaG/17djiByKyeMZjUhO5U1TreO1GmmMDCfhWG2055Txmf2K5PbmLa9sI
	veN6OW/NC3JX2K1BeNgA/YwP1CPeMrc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796656451;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x1/KE0rWyxyLs9LPZOvLBEiKI8kzOKc0G1N0cOOpu70=;
	b=w/6rhBcTnk2NRoNWGwGE1VHW5puxhuGuG18FBK307CcU5IF5u+aWN4BHnPz/vXfDIQANKm
	4M0mTEIqcbpfO88ho7Cv7UQeBZuHHER59cizJURV4PItbaFGbPgMTRMO82qwkjrmG6rmKP
	nuaoHtn3/+HJCwp4VrKzzUp/dRIJ5p4=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="F3wt/FTr";
	spf=pass (imf09.hostedemail.com: domain of jiangshanlai@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=jiangshanlai@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c71feeeaso4396398eec.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 07:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656450; x=1797261250; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1/KE0rWyxyLs9LPZOvLBEiKI8kzOKc0G1N0cOOpu70=;
        b=F3wt/FTr5pD8YWZgAkCDuELixTn/VTUWIa3rQnuc/rOH3bN+D/WLKjyQeJajyB6ke/
         teNI654BIYMP872gqDTCd0NU67cVt6IkADiRUzgyWpEfl3QefatwcZJWdO34oh4mv8gg
         F8DIbiyllyqbItaMAcYmeghtxjMNFmarxQ4y0JXLDIFF8Tz8zLepGj8ZK+cPMWsUZr2J
         kg7wtrzdJVGYRzJ5i1XQfJDKahA2zEhuXP8CCYV1HiZXUgySMx00Q2Jjf3iWOjqx4sPf
         LF4NsfMmeG8j07aAvAF6k6tnoDfoU3auXfwTnMYMjgxu34y0xKN8GhOaJ3wBkfpvHJ0w
         asHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656450; x=1797261250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x1/KE0rWyxyLs9LPZOvLBEiKI8kzOKc0G1N0cOOpu70=;
        b=En5iAtH4stpcMA8I22AzeN4YYWApIYB5hwk970Zf/n6Mk7rjiTxL2z5CbVkBZMDeXt
         2MqY9XsbgIEtQmRb+DSYj6bxZYBCtNQO2t/tYBp715PIBVDYM+yCjDqj8OdDEOEk2CHb
         4iJ/AmvJ0YJ5VWbDSCDpabxWP15kih+aIAT9qemTzA5YXGLCVbnkPhZ7KilmMl3jxrfA
         9+Rq5VScCgp9Jm4lr0YniBWtCkZVz/XY64MtAjGdedtLhRI0KgT2JYeNBIoecBfRu501
         FdpNw7V2bzdGnLEETYG7W3wQRxaxRBzYQ20cG794Em6pGyLens2qc3981F39JBqp0YQB
         LwCg==
X-Forwarded-Encrypted: i=1; AL+hErH/Lf4w35b4gHdsv+avjvN1B7qQ87kA7drT9hrdMpJLn7cHjUEQ4fHo7kASkSHTyYJ93RfwkHk3Qw==@kvack.org
X-Gm-Message-State: AB4q+uE0rZcmNlIwKrHVbbok2Y2xzK5mHnf9tZqXKigzUafNAUW3TCGj
	B+0zpyXXjHuZyFaj06MhgRTIxnYo2PClI0IRWspOqSTvl8HNOzCkwbJC
X-Gm-Gg: AZFdTZf/RLsRQQ56AbfjXIiNCxrr64fnnKCIENYtluJHw+DA+hRss2kpLni53G7pTzU
	i3WeOBY6hRw6wMEQLvvyfSu4O5TMjK/ucKSNLbOta4C5ITN5cWiI1idpCknfG+5HpcC+kdIAlh+
	L6q/VsjjM9f3FHnIDJl1AXZHhtR6j7CUyJEUEvtje3IWBRWxadUBSVM18FH7y2hQ96Y2Z0ngMMM
	dvc+r7SJPNw6SpP6UKGYP4mg9BRbgskc71VfHbfpb0sacJoue+7R/CPqb9fHjM9lhdbfKGOOGnC
	jBgE0WrWbZfby4StVAW24Ba/FOQeXf09mYEbhS+8hZP4slqWzvdlT01Vv5o/OTvJOuEF8KpOZ9+
	EH6hYGQ3H/flMsidt4Y+43JeW4/2KkjyWT9PxRmD6h2rYWQC0BRKKge8bYrX+ajptymEmBUFNLM
	198lzeBmY2gJ8rEUV1yS6JlTY7eCFJMqxI/hm3YfwMuiO3GlrqhT5uPSVJvNz0gqiGGua/p1GAQ
	/v3kUFox5bH6Qec2HT+g6Y1XVb26nbC2Vedik9tUVZ7vF0ZoWX89K2RI2FT/Glz5lrGlucYDu2W
	Az0WIEGnOwxd/H+VwsuC9PK8ffBIsAkCW21NzhopjLazZvPmSNpKjNn2P80fxnAm+47Ps+czlMf
	fAtQR+jpACfOY
X-Received: by 2002:a05:693c:60d4:b0:387:43db:4d9 with SMTP id 5a478bee46e88-38752174126mr12519927eec.16.1796656449823;
        Mon, 07 Dec 2026 07:14:09 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm42847567eec.20.2026.12.07.07.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:14:09 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Lai Jiangshan <jiangshan.ljs@antgroup.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org
Subject: [PATCH 1/2] userfaultfd: remove the unused waken flag
Date: Mon,  7 Dec 2026 23:13:59 +0800
Message-Id: <20261207151400.91251-2-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207151400.91251-1-jiangshanlai@gmail.com>
References: <20261207151400.91251-1-jiangshanlai@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8C338140008
X-Rspam-User:
X-Stat-Signature: btwchb1jyhbui5nfrkxt9pd43fb5wf8j
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796656451-319529
X-HE-Meta: U2FsdGVkX1+amhA1OTNcJ8kh+xiF0F4O+7EWt2ZE/uG4tzG7mpdD49Rdv3pIfAPseP3O6wDqsHfjqQUxt1Ob5HU7GqXEBfg3a/D/4aLYu0Gb+y/NQ56c46vuMQpLS/AHn7u96Tdf5GFs2BGOWSwhOkHpxKpfyz+MBikmhx3WytfR6tIr1ZYMM/XMheaTDhm9rzLgiXl25FaUg1+PwPZUQLHEauqjufN9N069dGmYT3KFJ704EQgByDR+JyaXJDLRxt4mj6PJvtdT/Npkiv8c9io3XTywpV5gcGDUoaNTm1UKI+mgoPkRHPiERGAAenmMP7zgVHWcxBIyS330pZAHKGNAsqzUfa2lLqCAP+awt9R6TrYUXIySuaK/d8+ZZ8f9UrRVe7Yrg3+UvZpEpx0St/mnnR1UYWjxlKT61tRXn6PCuZf7HlObAfjIuLHsqsIw8nu3kfJKsvkqQL3M2mDEj5rhO7sI1wDx8Y5Mul4Vi5SW34/5EFSuZY+M9aMtR4CkRkeWFNovRHjBlG7KCOd4pXbTHE7HEm8Iys4NQ1pAWK8iLuqDPJZaugJhhSR6GrrsxIycICd5v5wevjlComQUYtqTHNHyNVW0SGrQ8tp4vyjHM2bNhhJ6SxXnWv7s5MjRN5FvcX7+qjiH3XgrfZE6qUBgmqkD2XNGhPDyVqh9n3zXqliZLs7Vthbcpok1p/PBsOLjR2MeCnctuvbx7DoWRJ16rP6FbSRWkasmKbZbtZwQMaF2KXt2bxvmFPQI2bB8/qq0WN42mBpJ9vs2GoqZERkMTtboyqSbf5oeibE6S8qz/gJUl5upDqJwbxwZUkDifEKMgFbkvUlPiV3KQd4aKBzqpDBjAfA8CBV5b/iPLuOt4+LRU694r7nMWiwN/f9iVcziP0R0VV4ydTuSQKWXkygYEcx7EGZL7cLtWc6zrwVxhFiU4xwXPhWIMP/TfkeMb2ktEnAOStxgFwiLd/X
 Gt/3P0Re
 0ku9YE2jQ21wMpyl2rPcS3JOMRCULkLq1GSReNzAkLkiDP9oBcRxO85NbdADON6KXXi3yhzLUEC/gu//YkUYZXfqjS4cM1tFjj7mN6BT4oJp+exqsnJvMBU/O1dibhbBu6eyUUeLO/M/MP8whSUJOMSh4KVfisEBo/7QV1VsP/PXYbClUbj/B81DxXLokJukkiZrVnAG0B9lWuHjHHDTieIkGGMD+LlAnhcGbAN0Bte+DkPyw4YxEEiVaWUt/iNZXSQ/9okV+CMDAgXoa85hoZnPve5NFxUYnr6XWxW7JRnObESidPQjpc7m9W3zUDNnI+YaZxFCLscRECqcuCIBrITrngC4q+f0mOLMLt2cBGr7kLgUWcqw9mL/5JvoIQe9Tcw0KWrKErPrjbQcZIVfwHrW8RNmq3RqoKX6oZsxLGPOuQZQBPkDJYXa08o0KrJwarJNj+uQ/LAHDaP5vN3MqLNydyt6oX6HcZRrpdrV/x/ubELBYP+NkIC59ASrLJVvM/gzN4NZrX1khr4VT8koXj76UvGe3mjNmI902zqHwQWq8+Q14J4diTdXLOoGD9NVhhLu4bAi3vP5WrQfmLhalS3leCkcyX1E4dK1N4V5VIBV0EpgOoOVJI/SwewfNxUJLruT1STztJvZJ2EyJYZa6zlubdvpDUPKzMnCO29QxsUwqzuOGRVFyz+W66/gUpXxx7QFH8jbt6cdEsroOwqBd+oChzfLqE1KFi2piGcl6mLwc5FVGYKTEfzQG9HAFkILmAQVCg2LCMQjtnkCFZpC33FFVgFNJWR9xES0rYMgCQGCeBjs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

Commit f9bf352224d7 ("userfaultfd: simplify fault handling") removed
the loop that checked waken to decide whether to sleep again.
handle_userfault() now schedules at most once and returns VM_FAULT_RETRY
so the caller can recheck the fault.

That left only the initialization and the store in the wake function.
Remove the flag, both stores and the comment about ordering the store
before the wakeup.

Cc: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 mm/userfaultfd.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 65f7399e79b6..086eb9f75481 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -2435,7 +2435,6 @@ struct userfaultfd_wait_queue {
 	struct uffd_msg msg;
 	wait_queue_entry_t wq;
 	struct userfaultfd_ctx *ctx;
-	bool waken;
 };
 
 struct userfaultfd_wake_range {
@@ -2502,11 +2501,6 @@ static int userfaultfd_wake_function(wait_queue_entry_t *wq, unsigned mode,
 	if (len && (start > uwq->msg.arg.pagefault.address ||
 		    start + len <= uwq->msg.arg.pagefault.address))
 		goto out;
-	WRITE_ONCE(uwq->waken, true);
-	/*
-	 * The Program-Order guarantees provided by the scheduler
-	 * ensure uwq->waken is visible before the task is woken.
-	 */
 	ret = wake_up_state(wq->private, mode);
 	if (ret) {
 		/*
@@ -2904,7 +2898,6 @@ vm_fault_t handle_userfault(struct vm_fault *vmf, unsigned long reason)
 	uwq.msg = userfault_msg(vmf->address, vmf->real_address, vmf->flags,
 				reason, ctx->features);
 	uwq.ctx = ctx;
-	uwq.waken = false;
 
 	blocking_state = userfaultfd_get_blocking_state(vmf->flags);
 
-- 
2.39.5 (Apple Git-154)


