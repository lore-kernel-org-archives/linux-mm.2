Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA1BA606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 14:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDepllNz
Received: by kanga.kvack.org (Postfix)
	id A24A56B00EF; Sun, 13 Dec 2026 09:16:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D5416B05B1; Sun, 13 Dec 2026 09:16:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C4046B05B2; Sun, 13 Dec 2026 09:16:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 646096B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:16:05 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D96FD160844
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 14:16:04 +0000 (UTC)
X-FDA: 85539159048.19.37CBB31
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	by imf23.hostedemail.com (Postfix) with ESMTP id 0FED9140009
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 14:16:02 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XDepllNz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797171363;
	b=Wc0v0ALQquYkeVO5Ds83oEJTDMoqnCjGpywX/8x064YrtmmvWt/5x/UUYXglaQSWUYVRsH
	KPpilS+cJt+NUCH/7ou6gB7l5iU/tmxAMpB5Fs9y8cGeaaJwiUG+4W9DZe6nlW44XqQtsw
	wr1uuF7s9TiEmKgdxUFHsGLdn926wLA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797171363;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=O3RjvmXfW2SQBCcuEqin80qDsLnrGbqzZ1R//pjmrRE=;
	b=onUxgTt3wVXrIWQVHhtsOvXpJNnZWO0B9BKdb8DGQ9J2sFZRL4MA88BkUj/Kw+5nLmugob
	wOoLBs8lhjQZlrKLXz+lEdcjxUr50ES+VegMsoW21kTuN9igIfxn/JEZwPU124jCVHQWK/
	tCuzBPWyPLZ8+cLQX6TalUUBm9loC5I=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XDepllNz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1122587a12.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797171362; x=1797776162; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O3RjvmXfW2SQBCcuEqin80qDsLnrGbqzZ1R//pjmrRE=;
        b=XDepllNzoWJl7wxn/AGMPxBVlmeSjH51jkPKnZ5C7xD8k9IRHlquMZPy7ToXtC1OCJ
         4TNc01UxEiBN8o9gKbExa2JpM3aqowcOdmjCQYePRE8l0qznRadiHwdwqh/7PfzZloas
         0FSuc1oGfameMWOlbcJkppa8QNMLJVKs7qbg3irwpPXh4F+mGNaWEzR4HKwhE+DG4JXP
         KmGczyYOGRCwc3tP71QPyqRTxgWW9p3MRg5y6xiwFix0JcR97O9aT6HyCMEXz3gnJWam
         EChCVKqfFE5nf2tqG9TL2Km2K15mT8AY3nwBaOiTGgzLfUIE+09YNy6deCe+feZBE5X8
         v/bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171362; x=1797776162;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O3RjvmXfW2SQBCcuEqin80qDsLnrGbqzZ1R//pjmrRE=;
        b=X/QSQNwsjvAoVj9uJixc0uyhwaIxhAszeBpvW+kb0nMpm+ZpnfIV4F5mvP3UimGVo6
         ZemgXodCec5jARC1NkK4bmwPxe6ax08l7J/rBT5C/KKwIFWQP8cGWBsmXnozcjN4lN/4
         KOu5i+VxPYUx0XfNMcMRPKP5iSpS0vedrToh3NPGdcQKBH6buH80wErHWgbHjQLbGa3N
         0XqS8Zm8MHJeB+/8zMM6GGvfN18ktLARM31EqWEkyWuy7DtMb1ez/FOsuTEd5ZdoYsbS
         s+gLJBOkrqeZeiNDZewHs9L64d8vXjG/B1QMRE3a0wNBkgZ56ueda8N0dSW9t7aJC8DW
         Ja/A==
X-Forwarded-Encrypted: i=1; AL+hErHb+yZwrKRQ5ADtZIHug6ebKax+7iDzlgWTT2JEvfXbajW0uGPvUEHda7ijzFcNqAXULZ7vlcTMWw==@kvack.org
X-Gm-Message-State: APuU4Z/dcKhBgszbZ7JPu++qy1irZzSx8QEgexL7fx2wZQ8lwdy+YTD0
	G6HcWGPejz1X2Xanj91hl03Rp3QVh6MhA/tGxonazC9tc+YZjFjBoY/S
X-Gm-Gg: AZFdTZf64Lb9VzwI2rF9XZziUDlBHIw8EubZ/QPXYWHf8M+OqKNn1zSAaCJJ5cc7r7V
	paY0u3Rq5QIyc4a2SjVs1zOw1NyRJLHGB2JtSDDHPSSGCY/grQhJqKqMoAdbpB2JvOau7xhZXVP
	r569FmtyRyaRMAi+pMnpJB4LDnXpY13ah8hWrH7iGIMNx3oBpLQe5rQsAdXV8EivXn5JmA1caAW
	eDn1AgMwXmwglbA8o/cLqwB6ydrDtXo7ImuZF17WePyt7uAWUeIRx6BjvzWGksJUz1ZxHo4H4T4
	jPjL9Msrch5h1lAkS/75J1dBE9UiFuP4xC1VbDujDGCjKyWZcWWRkZFchP7/btAtu36duNKJDCp
	fHTdxU6t8yZxYbKeH2Y3Npf+myfTOv08Y5xC2cWZxKoUt57uq/6cQOVRSGIjJog0HrtKwhSbAMG
	dwJm8dnVGbWOEWgSWUHcG2SHbIIN/KNPMGq7RigmElWHzBevHQij/2+JaInDMkSC5XwZTdi9Kxz
	aKsLeXGZUe8yWya5vvWK3WTtolbD02+K7VHnoXeoC3KZx/1UvXbCkxUfmuJgunY2Dovpq6ioTmf
	V4JN/57iDTiJWugXrX8sRaTryGlNFfFNAVlOZocXC+zSB5WH
X-Received: by 2002:a05:6a20:c894:b0:3eb:818f:619a with SMTP id adf61e73a8af0-42341610f84mr2729481637.33.1797171361608;
        Sun, 13 Dec 2026 06:16:01 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm1064696a12.28.2026.12.13.06.15.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 06:16:01 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: "Eric W . Biederman" <ebiederm@xmission.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Kees Cook <kees@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Matt Bobrowski <matt@bobrowski.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH] ucount: tell a failed allocation from a reached limit
Date: Sun, 13 Dec 2026 22:15:40 +0800
Message-ID: <20261213141540.86693-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rk4ssg1b5xmm4njaon7mch33h3wgkt1c
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0FED9140009
X-HE-Tag: 1797171362-2916
X-HE-Meta: U2FsdGVkX18VgsPYAj2qrLAGIH/rxsviKURkst2sKGAHyVpLr1s5wWTqQ5qEibFk2SDdDnQEizbItFsugRr7b7ciFj+Xio7hsrisa0QGaS2kYB8eJI62QYV/vfbq8oWwgGvkkcT+VnSYktyNsHgr0BRDEizGGOeLA7XmH/qhH9wcAmva/DCcMxPXos0sYzVJxYwheorhUarkY4wMNKquEaYA05UE96z0bq82KnXScLEBhbjiHU7cGb+aS5QOtoiVzWTJnN2H37IzEKNdA9Mw82fy7CFXHgfBM8RCNZ0sErPr82JnbKpb+Skdmon27xhiDD3aUPvil2U1t3r2UwUZFxkBwlQWMB5CUf20Pd32HoW6rijB4MsFN8YMKWhNj8Gf2KNC98oNqHSfqMHG4IrFH3E2cMFlHsNi1Bu+/wUEBxJeb6bhdhuxkL80g/8js2X06bygEbC1YyamPiFfrxAzxxMHGiVk8qT+m/Gmifc4tI1/OyM9Q2FjcJgHBvlFbW8R6JQcESea7L1pMx6n6Smwn9XbAl2kUbwke1zGZVBfI7nfu/4Rh0CxY/UN11TQV49/1odlHfg+BpoadYizBSEIqLHJDsjmsMawjGgF/z39e1BZnH04LpBBjstDAFVX9CwjqX1luJ8/fiPbfrI3t1rIhKLxP3Dp+RImpEIkYngsH+H4Q5/1q7/070UbcoHPiCI2owFBQ5mtPVZQq+5k+jlkxs/LbI2oZAKzBxkY/1k6aKbKBtB/ex2CRYKMTQVBIAR9AY/XxrQzgZNDWZaR4HDRqOGBkNf5RP1sWKRZwxtVKT9L8kbWMn8OxqxDyIT/+0afD1Hb5bFMWfb5dqe/d8HmCAOyqIFUox7E1HVmSHU4ECwVnfVWC/tkkCzLf5XymQXuHJYaJXiOGIY7ZALCwcufaAYYQG5xNS04GYfGNnSivaln0UGpPIRZktaWaTaBzQM8vp64yBoMFkVbAZ9o700
 CPIp60U3
 iPKnPGzeVar9O2iQIiYQLA31PoX0jP35UQ2OjsZHu8NEgMc8D7hlEfv75llOn3dLONnVp/lX9iXR6Rl1xam0t1fcUVDtZ2dfO6Y1kPNz/M9gJjFzbxIHvdI4u/unHD5/thKOlVowjlB55K6QhYycjLIUBC8yLyiVbflaVFyhhfE00DNAVjsh/IjvqEFLCIKQ4nTUWb/kPnjRpTWn6mwe9RlqUCYJpwqNcqYQlKaHCxBAiAtCOEjKfVSEawqTkHeW8bBzt17Ha42N4m8LCILRl4lxRLXer8zY8ZfC0XyGzCmx6Lb7FdvGbd2ZlVBZoR3siHYNvN8vs9QwkiHuWW+IR8CHlQyRn7ljdbzW6LiIbuKxSzl5qzkgtlG8iz75ecew9XU9Z1Zc2wOFSIW+ZpugTl7WBczmEbEWFdWABQXjp3rDXft8CVVi9C2/2MgnWkcnpqBeQv1Se2OVknyDOme4x6mdwUgut8Sl8svconeUPROqcQPh0g4kTq8+GVpzl63yfqT1SuXojMExBTFhw6qhH07pvD51XPCMb6yDPQRK5KZ+r2uV5oqQGm5/7Zu9U09K6wuoBUE3R8Fe0ghDNT4Z8KM6iR0fRwYSzi09Uq/AW+TrHjICwMvwBwF8LlvZvgRqZthappWblhZ3Yq+OtyCN0a+X7fw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

inc_ucount() returns NULL both when the ucounts cannot be allocated and
when a limit is reached. Its callers take NULL for the limit. So when
memory is short, unshare(), clone() and open_tree(OPEN_TREE_CLONE) can
fail with ENOSPC, and inotify_init() and fanotify_init() with EMFILE,
although no limit is reached. The man pages give ENOMEM for a lack of
memory.

Return ERR_PTR(-ENOMEM) or ERR_PTR(-ENOSPC) instead, and pass the error
on. inotify_init() and fanotify_init() still turn a reached limit into
EMFILE. They also store the ucounts in the group only once it is valid,
because freeing the group drops whatever is stored there.

Found with the help of our verification tool and the AI coding assistant
Claude. Claude was also used to write the patch, the tests and this text.

Fixes: f6b2db1a3e8d ("userns: Make the count of user namespaces per user")
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
Tested on v7.4-rc6 in QEMU, by failing each allocation of a call in turn:
open_tree(OPEN_TREE_CLONE), unshare() of the eight namespace types,
inotify_init1() and fanotify_init(). For unshare(CLONE_NEWNET) these were
the first 399 allocations. Without the patch, one allocation of every call
gives ENOSPC, or EMFILE for inotify_init1(). With it, that allocation
gives ENOMEM. A limit of 0 still gives ENOSPC or EMFILE.

fanotify_init() was tested for this only with the patch.

With a limit of 1, inotify_init1(), fanotify_init(), inotify_add_watch(),
fanotify_mark() and a binfmt_misc registration with the F flag behave the
same with and without the patch: the first call passes, the second hits
the limit, and once the first is undone the next one passes again.

The calls fail either way, only with a misleading error, so I did not add
a stable tag. I can send the tests.

 fs/binfmt_misc.c                   |  4 ++--
 fs/namespace.c                     |  4 ++--
 fs/notify/fanotify/fanotify_user.c | 18 +++++++++++-------
 fs/notify/inotify/inotify_user.c   | 19 +++++++++++--------
 ipc/namespace.c                    |  4 ++--
 kernel/cgroup/namespace.c          |  4 ++--
 kernel/pid_namespace.c             |  4 +++-
 kernel/time/namespace.c            |  5 +++--
 kernel/ucount.c                    | 10 +++++++++-
 kernel/user_namespace.c            |  4 +++-
 kernel/utsname.c                   |  5 +++--
 net/core/net_namespace.c           |  4 ++--
 12 files changed, 53 insertions(+), 32 deletions(-)

diff --git a/fs/binfmt_misc.c b/fs/binfmt_misc.c
index d945b4f..aa8afd2 100644
--- a/fs/binfmt_misc.c
+++ b/fs/binfmt_misc.c
@@ -334,8 +334,8 @@ static int entry_attach_interpreter(struct binfmt_misc_entry *e,
 	/* The binding keeps a file open, so charge it to whoever binds it. */
 	ucounts = inc_ucount(current_user_ns(), current_euid(),
 			     UCOUNT_BINFMT_MISC_INTERPRETERS);
-	if (!ucounts)
-		return -ENOSPC;
+	if (IS_ERR(ucounts))
+		return PTR_ERR(ucounts);
 
 	/* One allocation, both strings in it, like the entry's own buffer. */
 	interp = kmalloc_flex(*interp, name, nlen + plen + 2,
diff --git a/fs/namespace.c b/fs/namespace.c
index 229b9be..6c99ec0 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -4412,8 +4412,8 @@ static struct mnt_namespace *alloc_mnt_ns(struct user_namespace *user_ns,
 		ns_flags |= NS_COMMON_KERNEL;
 
 	ucounts = inc_mnt_namespaces(user_ns);
-	if (!ucounts)
-		return ERR_PTR(-ENOSPC);
+	if (IS_ERR(ucounts))
+		return ERR_CAST(ucounts);
 
 	new_ns = kzalloc_obj(struct mnt_namespace, GFP_KERNEL_ACCOUNT);
 	if (!new_ns) {
diff --git a/fs/notify/fanotify/fanotify_user.c b/fs/notify/fanotify/fanotify_user.c
index 63c9759..5a1a870 100644
--- a/fs/notify/fanotify/fanotify_user.c
+++ b/fs/notify/fanotify/fanotify_user.c
@@ -1414,9 +1414,12 @@ static struct fsnotify_mark *fanotify_add_new_mark(struct fsnotify_group *group,
 	 * in the limited groups account.
 	 */
 	BUILD_BUG_ON(!(FANOTIFY_ADMIN_INIT_FLAGS & FAN_UNLIMITED_MARKS));
-	if (!FAN_GROUP_FLAG(group, FAN_UNLIMITED_MARKS) &&
-	    !inc_ucount(ucounts->ns, ucounts->uid, UCOUNT_FANOTIFY_MARKS))
-		return ERR_PTR(-ENOSPC);
+	if (!FAN_GROUP_FLAG(group, FAN_UNLIMITED_MARKS)) {
+		ucounts = inc_ucount(ucounts->ns, ucounts->uid,
+				     UCOUNT_FANOTIFY_MARKS);
+		if (IS_ERR(ucounts))
+			return ERR_CAST(ucounts);
+	}
 
 	fan_mark = kmem_cache_alloc(fanotify_mark_cache, GFP_KERNEL);
 	if (!fan_mark) {
@@ -1589,6 +1592,7 @@ DEFINE_CLASS(fsnotify_group,
 SYSCALL_DEFINE2(fanotify_init, unsigned int, flags, unsigned int, event_f_flags)
 {
 	struct user_namespace *user_ns = current_user_ns();
+	struct ucounts *ucounts;
 	int f_flags, fd;
 	unsigned int fid_mode = flags & FANOTIFY_FID_BITS;
 	unsigned int class = flags & FANOTIFY_CLASS_BITS;
@@ -1676,11 +1680,11 @@ SYSCALL_DEFINE2(fanotify_init, unsigned int, flags, unsigned int, event_f_flags)
 		return PTR_ERR(group);
 
 	/* Enforce groups limits per user in all containing user ns */
-	group->fanotify_data.ucounts = inc_ucount(user_ns, current_euid(),
-						  UCOUNT_FANOTIFY_GROUPS);
-	if (!group->fanotify_data.ucounts)
-		return -EMFILE;
+	ucounts = inc_ucount(user_ns, current_euid(), UCOUNT_FANOTIFY_GROUPS);
+	if (IS_ERR(ucounts))
+		return PTR_ERR(ucounts) == -ENOSPC ? -EMFILE : PTR_ERR(ucounts);
 
+	group->fanotify_data.ucounts = ucounts;
 	group->fanotify_data.flags = flags | internal_flags;
 	group->memcg = get_mem_cgroup_from_mm(current->mm);
 	group->user_ns = get_user_ns(user_ns);
diff --git a/fs/notify/inotify/inotify_user.c b/fs/notify/inotify/inotify_user.c
index 5f19c24..3fed786 100644
--- a/fs/notify/inotify/inotify_user.c
+++ b/fs/notify/inotify/inotify_user.c
@@ -579,6 +579,7 @@ static int inotify_new_watch(struct fsnotify_group *group,
 			     u32 arg)
 {
 	struct inotify_inode_mark *tmp_i_mark;
+	struct ucounts *ucounts;
 	int ret;
 	struct idr *idr = &group->inotify_data.idr;
 	spinlock_t *idr_lock = &group->inotify_data.idr_lock;
@@ -597,9 +598,10 @@ static int inotify_new_watch(struct fsnotify_group *group,
 		goto out_err;
 
 	/* increment the number of watches the user has */
-	if (!inc_inotify_watches(group->inotify_data.ucounts)) {
+	ucounts = inc_inotify_watches(group->inotify_data.ucounts);
+	if (IS_ERR(ucounts)) {
 		inotify_remove_from_idr(group, tmp_i_mark);
-		ret = -ENOSPC;
+		ret = PTR_ERR(ucounts);
 		goto out_err;
 	}
 
@@ -642,6 +644,7 @@ static struct fsnotify_group *inotify_new_group(unsigned int max_events)
 {
 	struct fsnotify_group *group;
 	struct inotify_event_info *oevent;
+	struct ucounts *ucounts;
 
 	group = fsnotify_alloc_group(&inotify_fsnotify_ops,
 				     FSNOTIFY_GROUP_USER);
@@ -665,14 +668,14 @@ static struct fsnotify_group *inotify_new_group(unsigned int max_events)
 
 	spin_lock_init(&group->inotify_data.idr_lock);
 	idr_init(&group->inotify_data.idr);
-	group->inotify_data.ucounts = inc_ucount(current_user_ns(),
-						 current_euid(),
-						 UCOUNT_INOTIFY_INSTANCES);
-
-	if (!group->inotify_data.ucounts) {
+	ucounts = inc_ucount(current_user_ns(), current_euid(),
+			     UCOUNT_INOTIFY_INSTANCES);
+	if (IS_ERR(ucounts)) {
 		fsnotify_destroy_group(group);
-		return ERR_PTR(-EMFILE);
+		return PTR_ERR(ucounts) == -ENOSPC ? ERR_PTR(-EMFILE) :
+						     ERR_CAST(ucounts);
 	}
+	group->inotify_data.ucounts = ucounts;
 
 	return group;
 }
diff --git a/ipc/namespace.c b/ipc/namespace.c
index 69a7c94..90b8576 100644
--- a/ipc/namespace.c
+++ b/ipc/namespace.c
@@ -43,10 +43,9 @@ static struct ipc_namespace *create_ipc_ns(struct user_namespace *user_ns,
 	struct ucounts *ucounts;
 	int err;
 
-	err = -ENOSPC;
  again:
 	ucounts = inc_ipc_namespaces(user_ns);
-	if (!ucounts) {
+	if (IS_ERR(ucounts)) {
 		/*
 		 * IPC namespaces are freed asynchronously, by free_ipc_work.
 		 * If frees were pending, flush_work will wait, and
@@ -54,6 +53,7 @@ static struct ipc_namespace *create_ipc_ns(struct user_namespace *user_ns,
 		 */
 		if (flush_work(&free_ipc_work))
 			goto again;
+		err = PTR_ERR(ucounts);
 		goto fail;
 	}
 
diff --git a/kernel/cgroup/namespace.c b/kernel/cgroup/namespace.c
index 7666033..b78bf7b 100644
--- a/kernel/cgroup/namespace.c
+++ b/kernel/cgroup/namespace.c
@@ -63,8 +63,8 @@ struct cgroup_namespace *copy_cgroup_ns(u64 flags,
 		return ERR_PTR(-EPERM);
 
 	ucounts = inc_cgroup_namespaces(user_ns);
-	if (!ucounts)
-		return ERR_PTR(-ENOSPC);
+	if (IS_ERR(ucounts))
+		return ERR_CAST(ucounts);
 
 	/* It is not safe to take cgroup_mutex here */
 	spin_lock_irq(&css_set_lock);
diff --git a/kernel/pid_namespace.c b/kernel/pid_namespace.c
index 127a5fd..f2f16ab 100644
--- a/kernel/pid_namespace.c
+++ b/kernel/pid_namespace.c
@@ -89,8 +89,10 @@ static struct pid_namespace *create_pid_namespace(struct user_namespace *user_ns
 	if (level > MAX_PID_NS_LEVEL)
 		goto out;
 	ucounts = inc_pid_namespaces(user_ns);
-	if (!ucounts)
+	if (IS_ERR(ucounts)) {
+		err = PTR_ERR(ucounts);
 		goto out;
+	}
 
 	err = -ENOMEM;
 	ns = kmem_cache_zalloc(pid_ns_cachep, GFP_KERNEL);
diff --git a/kernel/time/namespace.c b/kernel/time/namespace.c
index 635f7e5..f452cc4 100644
--- a/kernel/time/namespace.c
+++ b/kernel/time/namespace.c
@@ -85,10 +85,11 @@ static struct time_namespace *clone_time_ns(struct user_namespace *user_ns,
 	struct ucounts *ucounts;
 	int err;
 
-	err = -ENOSPC;
 	ucounts = inc_time_namespaces(user_ns);
-	if (!ucounts)
+	if (IS_ERR(ucounts)) {
+		err = PTR_ERR(ucounts);
 		goto fail;
+	}
 
 	err = -ENOMEM;
 	ns = kzalloc_obj(*ns, GFP_KERNEL_ACCOUNT);
diff --git a/kernel/ucount.c b/kernel/ucount.c
index 94b7050..52e8fb4 100644
--- a/kernel/ucount.c
+++ b/kernel/ucount.c
@@ -215,12 +215,20 @@ static inline bool atomic_long_inc_below(atomic_long_t *v, long u)
 	return true;
 }
 
+/*
+ * Return: the charged ucounts, ERR_PTR(-ENOMEM) if it cannot be allocated, or
+ * ERR_PTR(-ENOSPC) if a limit of @ns or of one of its ancestors is reached.
+ */
 struct ucounts *inc_ucount(struct user_namespace *ns, kuid_t uid,
 			   enum ucount_type type)
 {
 	struct ucounts *ucounts, *iter, *bad;
 	struct user_namespace *tns;
+
 	ucounts = alloc_ucounts(ns, uid);
+	if (!ucounts)
+		return ERR_PTR(-ENOMEM);
+
 	for (iter = ucounts; iter; iter = tns->ucounts) {
 		long max;
 		tns = iter->ns;
@@ -235,7 +243,7 @@ fail:
 		atomic_long_dec(&iter->ucount[type]);
 
 	put_ucounts(ucounts);
-	return NULL;
+	return ERR_PTR(-ENOSPC);
 }
 EXPORT_SYMBOL_FOR_MODULES(inc_ucount, "binfmt_misc");
 
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index 5b04619..247e201 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -97,8 +97,10 @@ int create_user_ns(struct cred *new)
 		goto fail;
 
 	ucounts = inc_user_namespaces(parent_ns, owner);
-	if (!ucounts)
+	if (IS_ERR(ucounts)) {
+		ret = PTR_ERR(ucounts);
 		goto fail;
+	}
 
 	/*
 	 * Verify that we can not violate the policy of which files
diff --git a/kernel/utsname.c b/kernel/utsname.c
index 1ebf87e..486e124 100644
--- a/kernel/utsname.c
+++ b/kernel/utsname.c
@@ -40,10 +40,11 @@ static struct uts_namespace *clone_uts_ns(struct user_namespace *user_ns,
 	struct ucounts *ucounts;
 	int err;
 
-	err = -ENOSPC;
 	ucounts = inc_uts_namespaces(user_ns);
-	if (!ucounts)
+	if (IS_ERR(ucounts)) {
+		err = PTR_ERR(ucounts);
 		goto fail;
+	}
 
 	err = -ENOMEM;
 	ns = kmem_cache_zalloc(uts_ns_cache, GFP_KERNEL);
diff --git a/net/core/net_namespace.c b/net/core/net_namespace.c
index 217021e..1fe3980 100644
--- a/net/core/net_namespace.c
+++ b/net/core/net_namespace.c
@@ -565,8 +565,8 @@ struct net *copy_net_ns(u64 flags,
 		return get_net(old_net);
 
 	ucounts = inc_net_namespaces(user_ns);
-	if (!ucounts)
-		return ERR_PTR(-ENOSPC);
+	if (IS_ERR(ucounts))
+		return ERR_CAST(ucounts);
 
 	net = net_alloc();
 	if (!net) {
-- 
2.56.1


