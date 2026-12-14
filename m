Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 220C1606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3z/ThcI
Received: by kanga.kvack.org (Postfix)
	id 03C706B05CE; Mon, 14 Dec 2026 13:39:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0135C6B05CF; Mon, 14 Dec 2026 13:39:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E1F146B05D0; Mon, 14 Dec 2026 13:39:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C688C6B05CE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:39:35 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5ECCE1C3C65
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:35 +0000 (UTC)
X-FDA: 85543451910.21.8A59F62
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8D3C218000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:33 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="k3z/ThcI";
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797273573;
	b=dBhSPPxf2uZ8pTSm7lm493F7JsxbfFukrbdmdACjK3Be26SQQVU2rekxi6ckhUN2tjxMV3
	iifFZVOZfG4wbtBOILoyBKQPDBTiJP6ZkybuqRBjgxLh9faUYSLX/YJ5a/pI4xqY1N7/iw
	wHdf7F9wEQEgoodzBQk7z6c8PDUhoT0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273573;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xQjxCMceSRQB0JNxkEqN916qTMK7NOQZmUaObf2xaMA=;
	b=QAQ/Sp/rQ5e9+w3ir75WaOq5v8zzo1hgl4K1S3ZvAOWxZx2dOje4DCVGEQo3H+k9liBz2S
	JLhjmRWeHy+tq9HFzF1gu/JI4pHPAPzJ3+bQNy9qiJ2LdoSy05ypwYuaib6IDMkJ+hN6yk
	jW/kEDRJyowC2i8IHR4jCQIqyGmuKZc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="k3z/ThcI";
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CFAE141290;
	Mon, 14 Dec 2026 18:39:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3011B1F00936;
	Mon, 14 Dec 2026 18:39:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273572;
	bh=xQjxCMceSRQB0JNxkEqN916qTMK7NOQZmUaObf2xaMA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=k3z/ThcItSbKQtVmYCPhzcfXk+uyhvBB++WhKUazRqbG33p5FeaP030JGIWX5wE0K
	 aZAMwlzIJyCvIgeG4fea+VZW8pHaPDoz5oICC+XF+EdjceoykFv8uCCXmJ7Mm2TvHT
	 zGpzG9Tb7D5LF+zMjjDBeXPYPgSDtrgUQx0KJwHp77CSDbIbbKIH6FD4yPFD88kDP/
	 vMVlH66ju1WbY07qIO6EJx09C2sblNeJWw2FJ9Nuhkju4uUccnXgSb5CPxppmO5tWW
	 Fq8QnY65h+n+KW2MxAl+zo62BW00sy6p39FGHjzLZwmXNqqUyKegv0bX+x8bqCD2EF
	 KMCepJyLlEHnQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:21 +0100
Subject: [PATCH RFC 08/10] mm: give mmap_lock the page fault wait type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 bpf@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1023; i=brauner@kernel.org;
 h=from:subject:message-id; bh=nkZtUlzQ7tVh4uMAJ7AnlOOhomRKTAeuInDhI9hnRcY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDe1nEo8IBHx9+Hon962YPiNMP77bHlQoG+yv
 v643GGBUniJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3tQAKCRCOsFbVPuyx
 LV2tD/93t2ORdKSBvaUs1Q4AtmQEZJ0QyIAmEWOzAgbEhEyOyo1zz1ARlyT71b3uChm1NxYxnLY
 E7jEYfmXdUXtXnsoQAq1XcMeY2gY2/rRWTVC1XKFz2H0Wlfh3Z9FrcpAfDYOPhvbOhlvIErFJs6
 A0HP7BBdc+Tcf59i00SbxaaTNgzE3FBieOA6dZevaoWqUoZO7f9s9Xw32ZEhKPcOoAWI3aAg1bG
 YSqw2LXt2VAXhoJOHuAAbWPCiQ5HDeH3tF7a+bcDxQaHujuKp02zBGLOX4+M7AHfxzQr2m3+NmI
 xzyzixz6tTOc04usZq1aVmc6carGioX1hh4YuaZ2VYV1SXiadXCejNelujPqz9xuyzb+BWWDM04
 RjuyZsxaZyORKdMenWE8NARLzuENYg8pIGoPvLWkARTIeQoaj2n/C6Jk2QUX2RXgg0haq5QLb6Z
 cjooy70i6bwkpQjFkEikvibpklCxQ+xyUhWEeBhD3L6Jiq0Wh2LR84CSX60iA71kBzbQt4jwnwK
 GjJ81e++OZEUHkTVGl8WwVCHLe9oSspMoZoFVcoJ2lj1lt1Hf4rdB3ZVFoNHhkA4JssA1X7d+ZH
 h/C1y2IVjHhlNSb52OkzA4gRQCsVQZqcKoxJnVUr+XabPX5Fz9pt3b+1VTWJoSq+JV5u3uY6/Tn
 YhKSdtUEMvkjLkQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: dmnw48xesp7cmf8msdibgqzkosgyk33s
X-Rspam-User:
X-Rspamd-Queue-Id: 8D3C218000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797273573-873543
X-HE-Meta: U2FsdGVkX18W90cO0YC1KpzV7c2foGdCZK2xwzaw+JxOs+2o9JgHhGCwXrcG6cInIqpmOwc1QT/24+pfuZNzl7lVV3s0XFahYMWL5yf7swjn3pKi4yZnr4jY97EzudSDYvHFpHJmkD5mJ14QHfeWlF71prtPeXwCETii3Gox4ltGCWykiF7pLaROH6SW99frqWdPdNKDVuQ6fjxBra3bmlw8cyPAs0tPtnGXeQZyFvOfI5gNw75Yw0tGqZgEHwQxDI7jJZG+/LryF3OMAy0JTJC0WKszts5FdzKz5JOxRLMIIBGx5E7Gv+qvN2tXoe+gjFkWK+4ct+RBSH6LmdD4xlBgoHBKfA3M+YGhYuiCpOATtGbeGHqkb/X1AiPBXv8xgDza78/8mvikYJjY+GxOCmwRoq3UhMGrkgm4LF/hUpbzMXyu6QgPQ9Uce0bHoRuXhHemNjQ0pM1EAsOVOBj8HLjFEzlbk1f3fpqJYjFxwIoZCa7BepYFh1PvvkHHxOa5tMe308NTsLPNuRg6eeOnFxCwkFGaSBoz4CX69E5rIbJLSqibBF3pFR7hdY6yBFrdI4ulGMbTtMylGyVdrQIffqgdTnuRViSAcel4cYn/uuoGt8zjFqmpCptlZRJRqcUdQBiCj3uEQ2qOgGjkzqCcISVqCpdjAQx0fYoo0JtUQGvGaCO5z8mgeY1FKLaJmOykw6oFOIQ3ZOpMz/Y2SmnCK4OaNdbUXedowyIirWVX1TxqXd1WKNQLN5pLHL8xILGgyGxjJuLqLv/rKrCtPhPSXU7R1DhmTHVBS3kmnNWZHBHY5rSTzn1QPCh9oWmcSigwKNggIExJBAXFS/ikj3NefLHHQZas2CWXZtGBPC2Mx9Qdch0S1mlkIQksqoP2bDvgs1uTXHBLWxWG7dgLa57t9VxyS3M+TfdD120Xfz85YB4Ph9s/OrvgE21aTjWH0KQQopxNalXByWSC4TinMcD
 J8eB3pG3
 GMb0XJj2j6mynnG9llpJiKeG2xo9ELfqqzvMnuIgmQVG3wziqT3OFYBizaRIYZoMBYm5k0liiaubc7oTBUk4Z5tn2v3Rk2udT2YTgMHRbjwABuC0R/rPSToXRD/z/6Fjc1mOiqu9hjBYhmHb35nWByJi0ijekJAQ/rHx/+hH9B4+n+C7yFN1YLzSVHF0ysQcoAYh+BQzXteQsXILLC1CThjCM00DaZK3475ulj6HFCplW16YuhiqNNNSX4pW4mXCCBIyfCH8vLsrmKvIF3I/uCiljCwjaqTKcfRZNg1dmQ6skZ7/B+09asuR72dOWqJFWMQmCLlct9OMpK+M3wSfifFFeRwoVF4VtOFDqtY+Zs3msUTZW85sexPLr9kcKLtsI/BEnPhLNiQucygblrC3Q5i/iA2jg5Fv0sj9s8SshCjvSYUYyuvoJ7lkZeq2N8YtEHRbCAEvAHxobm9eJgoVMgGB5lJnzlPz07AtzH6nuQufecZ0LwEeK8khjRb8wdZZaOiVjEp9nxnyUcbg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

might_fault() takes mmap_lock for lockdep and so does everything else
that may fault in user memory, e.g., gup. And whoever waits for
mmap_lock may wait for as long as a page fault of another task takes.

Give mmap_lock LD_WAIT_FAULT as its wait type. Lockdep now complains
when mmap_lock is taken or might_fault() is called under a lock that
was marked with lockdep_set_nofault().

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/fork.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index 8b108ed37152..4ddea7118c6e 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -1083,6 +1083,8 @@ static void mm_init_uprobes_state(struct mm_struct *mm)
 static void mmap_init_lock(struct mm_struct *mm)
 {
 	init_rwsem(&mm->mmap_lock);
+	/* Waiting for mmap_lock can take as long as a page fault. */
+	lockdep_set_wait_type(&mm->mmap_lock, LD_WAIT_FAULT);
 	mm_lock_seqcount_init(mm);
 	rcuwait_init(&mm->vma_writer_wait);
 }

-- 
2.53.0


