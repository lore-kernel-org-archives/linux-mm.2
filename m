Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6729606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AukUlH9K
Received: by kanga.kvack.org (Postfix)
	id C847E6B05B0; Mon,  7 Dec 2026 15:58:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C34046B05B1; Mon,  7 Dec 2026 15:58:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFC926B05B2; Mon,  7 Dec 2026 15:58:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7E0C26B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:20 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F1C8EA0A90
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:19 +0000 (UTC)
X-FDA: 85518399918.28.592521D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 2EF3914000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:18 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AukUlH9K;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677098;
	b=qSlUUjHrShKvEykcwaLhEqHs0k8eJSMaN7lhwcy9Lk6zoa2R4fpElQpEHp/7L68UA3WU8Q
	Exu1FGNzF9foN3II8f+3lpt/pOoDyx8l51EULjrqIc4Z8vyBGwS/7P4AZhDUOtP64KM8d0
	a+D6rB501tLxQ3xXvZTtlXkX8Sz6Ox0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677098;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QawX6rt6bhyIbAMdXOb0h/vKdTCwlO6RLZs00fN4G8Q=;
	b=7mflRIg8pXcPLW+jdkm7nkQYkSpIdEZ5PRHOT7nioLwBKJu2cYLj60JYGKzLEwlhZI+NVu
	kyGgHWCcoAPmE539dcTYYUT901ivwEJiSaMue2HuVENuGegckIQHt7wUypgZBJmo80Ijso
	4aBz2nRcZzv3k4glu2WofGlVO5CRdDI=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AukUlH9K;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 59AB961F3B;
	Mon,  7 Dec 2026 20:58:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE0B1F00A11;
	Mon,  7 Dec 2026 20:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677097;
	bh=QawX6rt6bhyIbAMdXOb0h/vKdTCwlO6RLZs00fN4G8Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AukUlH9KS/CJzAunVoh7P1BwM8KpNKHGsvkHAA7btyR77lgkjL643mmjNeb+aRj+4
	 gpLcBYTpG/nfo1ZePUdZe3VjeDhHzTN8EJfacsIOYIbH/Gx8N6dteUiU9AZwDJGgk3
	 B2zmVqYgt8dIg7aqYI9BCJCVB5ZAQvuWb78AeAnQfR9UcRy6ozsQw8VE0paRZ33j0z
	 rFMJDUKuOP35hMp7pA8GgxXxVOGoZ131rDUn94ANhV2kglKfcn7Vp1cKgnTfLRy+9s
	 91jyu9Dp9704AaRAON+FJW0FaXLVvdlBRyYhLhingzVjGAPGJx+bUw5KV6qC/gL3AO
	 mNTc91tQgoWjw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:06 +0100
Subject: [PATCH RFC v2 01/21] proc: copy namespace link after dropping
 exec_update_lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-1-74de97910ece@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org, 
 "Serge Hallyn (AMD)" <sergeh@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2853; i=brauner@kernel.org;
 h=from:subject:message-id; bh=VDNo3f9XJU73zIOfCXI8YAazvaGDX6TlaG2kI4oixLc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx286MgRfUAhOxCV3zYKynyIG8ccaEkghS2qx
 zPPmscayxSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdvAAKCRCOsFbVPuyx
 LT2yD/42/F1G9CNlAoIcAUO/7+nZeb0Az9/B2uNs7twSZzS0JqeEJ/OHb+1IlpmcDOyV4RHxBV7
 UzZvnTROAQt5YLteQ5UJrACLzKOVzavktPp+30eFCcaYmvWHYMEF/Pp1RiqvFyT/1ZfoPNadOis
 D0pSIX5UORDp2WFYqFdheGLdzJtclccWebs602xSYMBImebYGb1UZL5JE5fMeq8qsJ5++swhQaL
 VBW7J5I0L38ronVGL2i9xLPQYwL1Vh1/uruAX1HVvpKV9I3TjelrAOg+zPnFsC0MjElZ089aiwt
 OV74PrRr3wM1jtPjugUo4SFmXRHhfK1IZcXaMxr8812dte1HDlqGzOV8h2zTHanFX3OoYXWg9jL
 bUZcz2m4MsynsWpT3jVOBY7soAi/M0Rjty9eJ8/kvmbORScRYG3Nea+yUrNToXeqJBxiHEEsDu0
 maMYInj5yovCQFAjT1tK0c4GITH/LkN97hxBeyKKDRaBC6jRQcpGGv9fyCRf8T1E7oiAKZcrg0u
 hq5h0hDIEy+bjPkF8cVm8yJIpoLOLbezP9zV94TvYx5ZXj+quOxBEmQvnISxLWPuowL8O0BDAuq
 zovaEH459Tyf0wEhiigS0El9EGmW+b4j5HAjVB3DwP8iZuuLazeurPnC0SJ+L4GvM7qlwD4eYUa
 oiabHfePVmuLsww==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 53zuh1zsfdsezeqkp3fzg7htkw9fuzd3
X-Rspamd-Queue-Id: 2EF3914000E
X-HE-Tag: 1796677098-260240
X-HE-Meta: U2FsdGVkX19uEzc7cjSkKrTXw1FAorljUe8cTejxIl3p1a/ak5YPbu3V7MW/UHKSOEUVM9R7751my+beY9NAm//aL+6JByZCiQ3BOdrjF0tXeuybQ0+sJW8y0ZJolih4Gw0+nwbMEz21a6xSyTn8OogV2GZH2P3N7gEtRBAuArfrBAN3y24h1P5DhNqXpaMULE4ur8Q80wlQ65QgHzw5/sZqTglX9QguVu1hlk56k0FrcQh4tWBt1FUsnHRVhsXN0LDT+tTVSARArg0AN4gLrWyRNSGGpgm2SSG4n5SwV0lM86oMeEavxWECkoEcyFT2cGW23CVsgQTS6kL2T5r9kJtSM8R0lWWsCGgnUjL418ZkDIa67adhpeo/vXfnlF0Dw3uYO9XLn09BBgyNY18jh/1QThQKEBu7rhGNNltBZF9BCNvBdsgxyCQQXdt4qoeu2PX3JAkMPT2Nu3AG3ynW3mQw2VHW49HzAWZlow1gV4lFHrEmBZyg12BNgbxj5ifHt6fsEAlJpKH8rff0EKuVR9sf7i+zVcZbLc3zQjd2xIl94Hovzu63CMvJmmrDa8Oku3KF8CqIRNbUq3FTevaDZhLc0ZPNOJy75qAEwOIFhLJZ+Eadc9dwm8H8+rRRiYGEfoldalE15vAWGyhN9eYg8umJTq6bR6dFAGl1d9/TkOHV1rRpII3aPIF8Oh5dr4eO2/V0epo1Xpx8UKw32J/1MX4FzXdNEaAybXayeVR5zBJXwyT4whgu+tjbGTS915IyHcF34Knr0ldAXeAaixE3KtSg9MuW0/RqKBCn/2Of5UdmjWPEPL+l6POFLkAUcHXD8PQzQobJze4NyiWYdv3yxquYY8bsYdMd9/TtPe7P2NnEy7hOlwXEWs7wxnyhiTqR/gzewoq5Vn2+ydUh9wWN4GDyvzX5n5sPsixooO08h4NRQ+27xhhOvDkWy0r0V0CkeSwlcCVoGYQ9XONDllI
 31H5ZrRb
 6zi2sNleoxOAFmHW85MJlYwO0TasxKtfSz8M87sHDwg1g1O/uan2fJ28/gimqNGvUxbKeU6n2801kWSo5B0ZD0uRBlApayIocSX4Qx1GsR0UZcGzVT97ZHelYfLQ6GRCM1FVJlqpWGIhQAL9w29pW064qis+4FIVZH8NlPAKvXU1FZDOYyVqADU3TG5IwqjuqEvkkl/G0t4QBf4kdcdjUjFtFOJXIs5ZTSjSYXlvL5G0euhNogHyU2NGkOT63vZ/TLtddl293is7vaz9aOExs/rOGxZbpzs1kz4cq0NPP0UfHD+LIb8oCs7VZ0yzxZIPlDUQiXT6RgMcjYi7uu1ZveXShv9cUYXXSibz3AP8YNxMAeY34ImNzo4gSutMUeboCvJ7la660Ldy/3SuEbTFaJRm7zqq4lGF7cbCivAa2jxzENEn8rWYL8uDbmESVhflvqXUhqrP906YMOXoMBSBR3eciiYwQw4qb5dfOQd2sZwLaztgftcie2QN4O9bh7WQkhgCDKoUj5cPE9+8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

proc_ns_readlink() copies the name of the namespace to userspace under
exec_update_lock. If that faults the lock is held for as long as the
fault takes. With a buffer in a mapping of a file on a FUSE filesystem
or in a range registered with userfaultfd it's the caller who decides
how long that is:

  locks held by ns-reader/230:
   #0: (&sig->exec_update_lock){++++}-{4:4}, at: proc_ns_readlink+0x180/0x340

In the meantime an exec of the task waits for exec_update_lock past the
point of no return. And everyone else who needs the exec_update_lock of
the task queues up behind the exec. So a read of /proc/<pid>/stat hangs
as well:

  task:exec-task       state:D pid:229
  Call Trace:
   __schedule+0x1691/0x4b00
   schedule+0xe0/0x2e0
   schedule_preempt_disabled+0x11/0x20
   rwsem_down_write_slowpath+0x472/0x1820
   down_write_killable+0x1ba/0x240
   begin_new_exec+0xa4b/0x2df0
   load_elf_binary+0x340/0x4af0
   bprm_execve+0x772/0x1400
   do_execveat_common.isra.0+0x3d9/0x540
   __x64_sys_execve+0x8c/0xc0
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  task:stat-reader     state:D pid:231
  Call Trace:
   __schedule+0x1691/0x4b00
   schedule+0xe0/0x2e0
   schedule_preempt_disabled+0x11/0x20
   rwsem_down_read_slowpath+0x5cc/0x10c0
   down_read_killable+0xf1/0x5f0
   do_task_stat+0x13b/0x2870
   proc_single_show+0x110/0x1d0
   seq_read_iter+0x2e4/0x1280
   seq_read+0x29b/0x550
   vfs_read+0x171/0xb20
   ksys_read+0x111/0x250
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

All it takes is being allowed to read the namespace links of the task.

The name is formatted into a buffer on the stack anyway. So drop the
lock before it's copied out.

Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_lock (part 1)")
Cc: stable@vger.kernel.org
Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/proc/namespaces.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/fs/proc/namespaces.c b/fs/proc/namespaces.c
index ea6ec61a0430..4c91ccbed21e 100644
--- a/fs/proc/namespaces.c
+++ b/fs/proc/namespaces.c
@@ -92,12 +92,11 @@ static int proc_ns_readlink(struct dentry *dentry, char __user *buffer, int bufl
 		goto out_put_task;
 
 	res = -EACCES;
-	if (ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS)) {
+	if (ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS))
 		res = ns_get_name(name, sizeof(name), task, ns_ops);
-		if (res >= 0)
-			res = readlink_copy(buffer, buflen, name, strlen(name));
-	}
 	up_read(&task->signal->exec_update_lock);
+	if (res >= 0)
+		res = readlink_copy(buffer, buflen, name, strlen(name));
 out_put_task:
 	put_task_struct(task);
 	return res;

-- 
2.53.0


