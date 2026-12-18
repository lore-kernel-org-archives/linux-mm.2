Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DF74606B9CB
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdQlnXQk
Received: by kanga.kvack.org (Postfix)
	id 397ED6B05ED; Fri, 18 Dec 2026 14:20:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3215D6B05EE; Fri, 18 Dec 2026 14:20:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C2636B05EF; Fri, 18 Dec 2026 14:20:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D97326B05ED
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:20:27 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 49E93A86E1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:27 +0000 (UTC)
X-FDA: 85558070094.20.6128328
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 75C692000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:25 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UdQlnXQk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621625;
	b=JEoPmsDvvpIUZsBHGR7GMHZE8zKhHoUtoGrk4GRqpCxA23DE+VEdIT/4w9vccByWcsjnU4
	q8lO5r//kjMKD98QEdaZ09vMl4yCUwGoWZafj6v7H8XeRJdLapZlOqbgY+GXwvQ0j7WO9b
	R26VEFiW8t4uA44aYyFYbbbNDoRob6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621625;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CfWyknUkhXpiiP+ghQ/LYEulZwYI75st95NsWok44uc=;
	b=mR2EJkEaPLMqbia778npqVd5N05VA2i0sMYsUzSeFPjkCYWL0aKQ07TLAgv3Tpr9y+DLai
	ymht38kK1fYcRxzP0qAIUiAVkyyXtlzWMcq72LDuVorvLaDI0M1q2m9+MNL4y5nVzsCa0S
	jWjEUxZ9K44vrEWni6gUnczo0y9yjJc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UdQlnXQk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CC9A240607;
	Fri, 18 Dec 2026 19:20:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DCE51F000D9;
	Fri, 18 Dec 2026 19:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621624;
	bh=CfWyknUkhXpiiP+ghQ/LYEulZwYI75st95NsWok44uc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UdQlnXQkGQzDQkbGciiyQFmA5mB2V+3NZS4X7kiHHQo3Cwt7FJC08gtUr3ZQRIEgx
	 zIuVsszXFr2nt9julTv2XlBJBrapbyOqMwZl3r3R5SOxBDXAFrgYRNnLe1/fMPs6Fm
	 FOK6XcQ2BPwZljIzLpkaHvJoWJ8NFxTbD1ujsfGR3ClPB0hEhcfxbueNNnFP1bAdfx
	 PlDJsF+lILrsIC3d3+VG51CnXKwkONzkaSKxSvFrvYonDUTy/77CWepNIwVPykg2jb
	 7dqbm+gsi1sfUDZaZHYnziM2Hcx4M760Ba/bYgSIMIeXxWVk5QZR6gA46PW6TrfClG
	 qZBcRV0oZKhqg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:13 +0100
Subject: [PATCH RFC 15/83] pipe: add fs/pipe.h header
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-15-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, David Hildenbrand <david@kernel.org>, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Jan Kara <jack@suse.cz>, fuse-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-unionfs@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, linux-mm@kvack.org, 
 Jens Axboe <axboe@kernel.dk>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2032; i=brauner@kernel.org;
 h=from:subject:message-id; bh=p/C30fOuiT/yLzt2Dkj26yvhNtoMyY6NdxniK4wamb4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa2CO6Wr3v+bf1XlxqDcDvXedQ425UEZlE5o
 EvtL2m+hQqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGtgAKCRCOsFbVPuyx
 LefTD/oCAs4dhLTs7c8B2VdsiXYxbWo4GUhnM93Xt2b7nIpsk2k3yJF8sBaeLGHYCEnFl4hGcA1
 l6FCCJGrlHGWF9cPqSRb7/AGH3W5zvCOpgJM2ptctUW6MUFXFYQAnKwq5etpKLytn13RndJTgrR
 UQmxTl/26LICUePLQGiLhWd6j/lxztEkqdF3Hyy/iCfmlCesxp6uh54qpoUCH3EgYvhULMbxx1Q
 4QJNZOpwKZYHVW8CuM/Rik1lvf+GZVYdD4zbzf9XWcszMcUGzUcVbHMZ2uffFJnTK0dxCBBNDFl
 hBBfvj8571qUS7wHQT60wR70cDslQdWVjLTwZrBbTJfUf/xDf5dABtWSA3yxZVfjXQuM5vMMHXI
 k9GCs8HeR3w8t5csrfN9/5/jvESGZTb0hJ36PRctqZrIbVIH4FuEW2EFqnDbgwgyKd2e6kvwem1
 32E8wnIG6kkLeS6HvMQ3AQWWHKdBVTzgyiQFtRmHqy1vaMJtDr0p4loP0hgKsM4uG4c8ksxqG8w
 7B7eUtiOAjTBZVO26C8Iu5fQTC+WVqZ7cEH8G7u3FZUWbTSYc2jBrNBv82LEsZuee/pEwkhOaXs
 gSVEbXDvOOers/yCfLJj2f7LV9DD0qY98f28Di4lbJcBkDjkLeXX7MVUAQ3mQQ4P/HMuiJXLE9f
 +sxsXEoe/2TEX1Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 68wujhqx86ybrpzqn5ogxhmcpfzjjwsa
X-Rspamd-Queue-Id: 75C692000F
X-HE-Tag: 1797621625-737685
X-HE-Meta: U2FsdGVkX191f0Qtg8TnUGEjWbl/7hvJNIJv0WykpXceHL68+CF54+YftTQhA4/SGDt7E5yhJf0LH6Zc/pFr0CfHRBGyodR6fYBfGwDhlWMThuTo1oeV0si/cmLvCJe0Vxij1Z5KX4l13P1ArkrCLoi0+L9yixRd54mbSsx4rZ4Qy4JVzWdohFd95PRtUKLPuHp+Splz/RCnwro9VGMn2Jm59yK6Rfot93aF/VFfw2ueWKR5LRdtlM96vBe85dS5fhmauhHHd0iyUCtMN6kC71nTD/6RKus+vF4hx4jKFWud4d5zENtGXsCpfe+wLhPurc/WliLrn1VOsOfv9mWpgpo9RsffqppfUgIXLCZbYux8awoQflYiK7C+KHCyQc6dADlzSbVs+uv5/ayPZWRP9kAahQ6Fk45jwgWhN2osNCqlVOKIqpkWxK/1F7fbYtpof1q4I0FuNXLEKlc3hUplptFBZ9H/7b1112Hf200Lv7SDzaDAAJ887O/Dpbvkl32Xv6dy5o8m3wLJxng2tH6FSQdfmRdo1pQpbiX57u/kb2qinhHm57JMMvC7kvdTEuPdlypE68iio4SBaqe+elV0UE5OrZGgseHQ1PU2PT5C2FF+/MMwd8sIarr7ZzUW3XMDQCIXZMysmT5B3MKnK0Wst3+To9NnIb44D3cniVtA4vf+nCZMt2XX6j4dhsc07VcdBbXlGdpaXL5v+RLBebnZb0NJK0t0SnDmkjTasWh/WHIxu0J9Eh+tRnG7TmRWnnit5H2LFyc7iTXgbfMOb4Z8uR4ZN1n6e8uIyx2b256gGjFjH0oc5So7z7eTe33D0geHS4K+Hz+Nk8BOk4ObN9nvZvYVCEHp+qqV1Svm54Bt/02NlD81A/b6q0yh8yHX5Wn4iPcMk7WiWJMDd24lw84byQKtnYckFcXkgCsb7VKliiP6NtSAxwzMWGyIPbhVAWRm2VMMfHl692h3vniby3o
 lr42mO5q
 6QTZBUQPzYLZc4D85jrirHgbjlkt8W1SpnuadcKNwoVPHWTZdrWrZ59EfPVnhm/SbGYMBZyOuZwsQQ2YP9eDjBwm0Y7OvRSRBs1h/+ddgZgxQi/Yoiaf+wZeV7DTtD/3z4pKxC2A0RPYGmW0PeOMSaujVX9bW5TKVsXJu48lLwSNdMpL7V8qvP2bGo7P4HrhG76JN+rneOnbDWgaWmMoBhCifgTrhghF9TwIKzxVstk3/zkjLRyivv6P+z08L+f1yS3ZqUFKW4squvZCJw7vUJIZJQXqeJGte5QEli2sKtlutKAnGF2mcUrrVe5IrPRtc4FW609qW1cuIR0zOW6HyhkKnNds4evRtKUUeKC76uclXNruffcVBYdcjtlMMV1pDwV7bcaHCeB9J7O0nxm2VvoIz9B0BV3iMW8bOJj1QrigYy37x4aG9C8tvbf7mMZQqTuZogUX4NqYthU2YgMR7gw9eoYxrAsaPeX5AyRFQVo3fhWUGY8Rl2WkRDJfOFhZCd0vj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a private header for the things that only fs/pipe.c and fs/splice.c
share and move pipe_double_lock() there. It has no callers outside of
fs/splice.c.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 1 +
 fs/pipe.h                 | 9 +++++++++
 fs/splice.c               | 1 +
 include/linux/pipe_fs_i.h | 1 -
 4 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index ab00d4d822c7..87eb1bc4dd19 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -32,6 +32,7 @@
 #include <asm/ioctls.h>
 
 #include "internal.h"
+#include "pipe.h"
 
 /*
  * New pipe buffers will be restricted to this size while the user is exceeding
diff --git a/fs/pipe.h b/fs/pipe.h
new file mode 100644
index 000000000000..3035206c703f
--- /dev/null
+++ b/fs/pipe.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _FS_PIPE_H
+#define _FS_PIPE_H
+
+#include <linux/pipe_fs_i.h>
+
+void pipe_double_lock(struct pipe_inode_info *, struct pipe_inode_info *);
+
+#endif /* _FS_PIPE_H */
diff --git a/fs/splice.c b/fs/splice.c
index fd21231193f1..455c4e33ae82 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -38,6 +38,7 @@
 #include <linux/sched/signal.h>
 
 #include "internal.h"
+#include "pipe.h"
 
 /*
  * Splice doesn't support FMODE_NOWAIT. Since pipes may set this flag to
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index e56d8f264c15..3619f650d1b9 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -315,7 +315,6 @@ static inline int pipe_buf_confirm(struct pipe_inode_info *pipe,
 /* Pipe lock and unlock operations */
 void pipe_lock(struct pipe_inode_info *);
 void pipe_unlock(struct pipe_inode_info *);
-void pipe_double_lock(struct pipe_inode_info *, struct pipe_inode_info *);
 
 /* Wait for a pipe to be readable/writable while dropping the pipe lock */
 void pipe_wait_readable(struct pipe_inode_info *);

-- 
2.53.0


