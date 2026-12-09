Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63614606A687
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khLSquFJ
Received: by kanga.kvack.org (Postfix)
	id 857BA6B05C1; Wed,  9 Dec 2026 09:53:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BA2B6B05C2; Wed,  9 Dec 2026 09:53:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 634356B05C3; Wed,  9 Dec 2026 09:53:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3725A6B05C1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:21 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BA5C9A7D9B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:20 +0000 (UTC)
X-FDA: 85524737760.01.AF54BF7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 00FE51A000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:18 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=khLSquFJ;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827999;
	b=xAhFmR5hi6iPO1I6tTCapvxgWsWvjPy4DH1r7olkcw3zLbvEZYpL/86GEyMTZ9fulDdvxE
	jOxDY8GFGJ1zTahyG/UwJH649WNxD2QWzTaZ7pMPaK/eO9Yj3S1e39DYqhLcymCvjFcxvP
	0FY1W30RqFA1uqNRPurzUVA/RmkoGSE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827999;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DMm8TAfXhgn+li/L8rikTWiI0lZOOOggXlEgb0n24T0=;
	b=vpm6PPfdLlzCQNgDcy0cLgFLjUMBN8hvBKUeGjYYmRRcD2cGXo4peY7votRwMngSUlkoHK
	hK25FjSBCQx2lCFSBPDr1xwiDZDylGy6jPJFWUzN23NPNmgdbhOJaqbWdGl1B/yNGuxNYa
	YLsalNwQ/31JqOHoH8spyoHnskc8KJQ=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=khLSquFJ;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5A93D419F9;
	Wed,  9 Dec 2026 14:53:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB311F00A07;
	Wed,  9 Dec 2026 14:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827998;
	bh=DMm8TAfXhgn+li/L8rikTWiI0lZOOOggXlEgb0n24T0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=khLSquFJiVWr3w5jW9wEGJCg4zm3NPk2GrChI4vC9+PIwEXhgaJu/ukhPpSZrBXMt
	 CR6/wJi9qscb6TrorGunnuOmlReW3GiWUU6lHcCNJlHVpdw25xqsS6Pgd2HEeY6apR
	 B4t4rdx92FUaTbpZC1MJAru/9FWL1tLHWZ9bpFe1iQ085rI6nj/70EkuXgrXVFqdjL
	 5eU1WytJGZDL26DO2iBd+o+c8NXxGQDoKqxebPJoaXQbWqbALR99VC2T3JypQpYG6d
	 /iaeF0KhOy0riOluKvE7rjUwlgkBm+0+407rdpn5YaIlWKpvv49Dt8y138lWm7e03g
	 eTlhWLAVwNb4g==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:50 +0100
Subject: [PATCH RFC v3 07/26] exec: move unshare_sighand() before
 exec_mmap()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-7-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2204; i=brauner@kernel.org;
 h=from:subject:message-id; bh=pWVPxAwAMw0YvkeIRqynkrF5yt3eHd+5CejAQJ+duu8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWseajr/ypMmUTFfubYuIrngKkdgQ9VxXk8ll
 naP5mWB+5qJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrHgAKCRCOsFbVPuyx
 LSaiEACTxZQdJ5u6TyK0l+efIVTeOZUQYxA7VvU6ukXodMzwJb/qXMul37XGaSmgWOJgKNX2Kwn
 7HEFuA6/GgZS/qWf1WKypR/I7E2rzY7g3z7LUR+ynMIeEmM5fKEy1ZWba9LpDA8B28dTipxN4ga
 r/5S9UCe5R4hryzpetY1Fzkn1bIYg14Zr1BQGeUMexQRXyxA3nNFsKcYMhHhfA0HBsvn2WOJ7yV
 hk04MzX4Fdrq6lOFvrXCyubOyWaSB3DFD6Itb4CmNessChbtyGF6uv8BulEb0tH3M0WhimkF6yM
 g8xyaZbIWHCb/RzsriF8EUKmKaAw7Co6MDxbH4V6vH3H+Q+Ml9XBBJuFtWjJptU8lTO3dzZqTZR
 1rW8OmY0mtT5PZ9DDoaXfPlZs7CpScCaQTSAtLkGTU8xdg/FJXNo9ehXV0UN/+M3NKb3SCLgUR8
 XV2epRoghBiAZbmaSrTdOfJty2niw+CiDmOb43PSjM3D1qsSvAVYL0Jp5IrbjvcGWzYiujYK0EF
 IcQ6uXuPtHF9SzVuY+pYzSDI2MtJoEsuRlVwIUbb8vyPUK4wuMwiWaTaGJkl4NJzuAKEtVXvP7o
 YpsCgQZgICP7sMStKEAtITKJFIxhlRzUM3sgFkGF2OncuX3D67f50GzKU7LapMIYkxqCgB7YB02
 Wc/fDD2VqB75wxg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: djm6apgtyuyj4i9xkt7jnbok9biwmgiy
X-Rspam-User:
X-Rspamd-Queue-Id: 00FE51A000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796827998-676105
X-HE-Meta: U2FsdGVkX19kKYonT3UxZ5CWmh3U2t4y0WQZWx0qfSu4EO+3/YG5A38TgTkZPqjqdTU8Th6vf+lz575Y8DyoGOcvRle1Uq/T9KmmZLdAkeTtOlZCXJ302EMdT4wWfclscSUnO/sakVJjllKZtE4AhlOZjh/M04/CmoXv3ZGWx+YtQ0DMFlGQ5xib7cHzlYavX0kfkpvADEb+QR5pqCH8/qg2xXYiPYHli41QWAFJN5PoX4RIbgT6fvtTXZYTh86jpZ63QtPd00Hg2zg6ZVOY/C7hG03k2R+kh2ZkshInF3BMybItCIaEkYVD9rhxMJMiUH08gN1D8Dvm1hhCxBHihq9zFIoEKIcnIDVjuM8TtJlVL0C1F50LeqfrZaq/YfT6rstjeslhVZdxwDOaCAQFV96TflW6khMVMNlyo8u/veyedieeXZtwx3UirZ6ABzN754/kzBsQMf1nULmBVtvuFSepC7xfIFfg3VIe1rFullfSv48ooZKAjSRiOehQ0Wp6HUoy0YPWMeZZ6Vhs0PLvioskZ1s8Lc+nkec1keTlwSKj2K0sgiOT5G0Vw/qfcf15xWdnlB/TOPu/KvQOT74yzFT9bkOVTwb0iGD4WgDEyTVPfr3YhxyPhmH1idDnjqVUE5WNPbxxT8EAm1GXdHxGPOCqAE65m9gPmRPaQWPtjvBw+r6E6oLDg/RYKW74rRqLBjFN5JzSugkWiiD4bZOZXeMjJZw0LSq7ow2crbjKbmoCxSzVlkOcylRhpxxm20bpMIyNQNjjidR2QqXzlqVum4U01/t0EFf8Qf+kCeAzJiUyy5BE+TRWSAYvdmxX6w+LuM3RPpp0SQUh5f1lkHa1nLkiEgSlBL1tdOB9021OwLtZTXiWFzNX/hQj07jYv0QUa8ONFRrE2cH8SZHsxn1lFj05FIhstH7C5nHvUtJ0yCanNYR42///dJavvNfvkD9IaiU/3rnYfQHA7kFl0/t
 ZLs9yB0O
 nMqlK4hPj4edlnwobvvdQH3StdUNHK+9i5BAvGIsopNz5FCYtO1HwM3n1SIS9TkDBo3sb77xpVagxD5kcOaJSnsLTt3HhALImmysNBymiOoW2Zwy+Mp1tWH+ZQHSFt+hDce+zjtErzgalrsor9RxmhfPUc72GeErw8YrKvYt70r2n82WFsF4VAPehrtmFsH5Fydjl8tOnJ6cL05SyPg8bIN5yRrScrOJJJH3SEI2vn7Jhd3FO8M89pujpmi23vti08LObWigpVmvOqrdNYeJ81HNK9OonFUqLey3+gnGN2Krtdt59FWDTn+5eMN7M6e1YmliWbXyVNlBDbg0R6Tjw+n1fXLiXotvec8xCn8fsKiXHhhqu0PALRdwwmcVkk0OckE3NEnu/IQBcooM619bZPU64Gi85kahba9xzv2lbfVlcaC+FUZaUCJCdHRvHt+ZpK2ld2ks3e1FqgEMQWYGOuO204JmopMFtHQAtFXxOGvyK4NGMF8mb0eWkSz7W+lGHwjGQ1FjpT9oTVYSGzuzlsWm3ZH4DFBn/SJCw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A task that called vfork() sleeps until the child has released the mm.
During exec that happens in exec_mmap(). A child that was created with
CLONE_SIGHAND shares its signal table with the parent and
unshare_sighand() only gives it a private one after exec_mmap(). So the
parent runs again while the child is still on the table they share. If
the parent ignores a signal right after vfork() returned the new image
can end up ignoring it as well.

It used to be the other way around. Commit ccf0fa6be026 ("exec: Move
exec_mmap right after de_thread in flush_old_exec") moved exec_mmap() in
front of it for two reasons. bprm->mm was to tell whether exec is past
the point of no return and everything that can wait for userspace
indefinitely was to sit in front of the lock that became
exec_update_lock.

Move it back to where it used to be, right after de_thread() and the
posix timer cleanup. Nothing in between relies on the signal table still
being shared. With that the table is private before the parent is woken
up. And the new table isn't allocated with exec_update_lock held
anymore.

Fixes: ccf0fa6be026 ("exec: Move exec_mmap right after de_thread in flush_old_exec")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..87b78fce609d 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -1171,6 +1171,14 @@ int begin_new_exec(struct linux_binprm * bprm)
 	 */
 	posixtimer_exec();
 
+	/*
+	 * Make the signal table private before a vfork() parent that shares
+	 * it is woken up.
+	 */
+	retval = unshare_sighand(me);
+	if (retval)
+		goto out;
+
 	/* see the comment in check_unsafe_exec() */
 	current->fs->in_exec = 0;
 
@@ -1223,13 +1231,6 @@ int begin_new_exec(struct linux_binprm * bprm)
 	if (retval)
 		goto out_unlock;
 
-	/*
-	 * Make the signal table private.
-	 */
-	retval = unshare_sighand(me);
-	if (retval)
-		goto out_unlock;
-
 	me->flags &= ~(PF_RANDOMIZE | PF_FORKNOEXEC |
 					PF_NOFREEZE | PF_NO_SETAFFINITY);
 	flush_thread();

-- 
2.53.0


