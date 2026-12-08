Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76B34606A339
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTR1gGTz
Received: by kanga.kvack.org (Postfix)
	id D52BC6B05E2; Tue,  8 Dec 2026 09:46:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D29CB6B05E3; Tue,  8 Dec 2026 09:46:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA29D6B05E4; Tue,  8 Dec 2026 09:46:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 872B46B05E2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:46:43 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F0BC6C0C82
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:42 +0000 (UTC)
X-FDA: 85521092244.14.0D3BCF1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 34D1714000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:41 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mTR1gGTz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741201;
	b=06NpbP9lMuZEdzkGxPmQxiRqQ2t7uwmsJXi4FZTzGbIm8En760it4vOv7OY5Rzkp4TAysj
	hcIuLaQzXliWPED1hWyw1ubFECEknArkh5pFzTSN9mCBWdBnoe4DLC9zfpOGmBVRJo9b4W
	zjbF2zM58suyYinKQzdGV9IAEQA2X/g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741201;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z4gv3FNJSimBeRWJ7ThOHV/0Hph7JI8WPRNU3tVPlrg=;
	b=xVGQ1J/CPI2YfscF/bXkDnCIwYptzcn4UQ3zri3RDq8rnYlzbbDvHvlhk5BH+LcsyapT3S
	sWqdPYrAamDEz1rW4bZ4Ks3Q7ARuVSV7Q+QAR4EgZsTJE3XwIHYyhD6bvhdur26uh6wWQd
	1WsVrxKSds9kzwGDts6RmvXtbRxco8Y=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mTR1gGTz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 6D22741487;
	Tue,  8 Dec 2026 14:46:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9E2571F00A14;
	Tue,  8 Dec 2026 14:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741200;
	bh=Z4gv3FNJSimBeRWJ7ThOHV/0Hph7JI8WPRNU3tVPlrg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mTR1gGTzR+dddCh6hZ7pjaBPWepYTFhZVuGHUf3uAHgNzMiEgVLvhjbcZZPAMI6yY
	 /qhUUkkMoGdgY6R7gEbnLhwM9+SXJSzP/vlbt8gTkcmNBuXJP13nIP+KWb8sdZ6IaJ
	 WgIdLnMDLOs7cof+itAldd+uFz4srIyNt59CDP4Y7DBVNA9h7Hq03dpHSibPM26YYg
	 WKkTdgnlTurk66BsAJ75fWRmcAEuMVB0Zu+x7/hOyNbV0Ftyx/1JIp0Igwm9Vrknd/
	 ys9wJOVIBYpiMkJA4UQeat1JMcF5CBxu4rw9HcjrS0Brw+aMSoEhuejGrsj3vqGgob
	 Lp08xQOOGE3uQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v12 23/30] proc: Implement ->set_ns() fs_context operation
Date: Tue,  8 Dec 2026 16:44:53 +0200
Message-ID: <20261208144501.1176622-24-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mh8kc3h7d48r1bzqutoczdu6qo7y68cu
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 34D1714000F
X-HE-Tag: 1796741201-552403
X-HE-Meta: U2FsdGVkX1/7fYtBUyIGMdL6tthq3/KuG5/sB/IRJmXPsWqBaD4efkToQjSZlzIq8f3HYcxtapZxE7U2YL0lPpce6fzKD1jgMfRHMTlpyrikVrkhF9B9QpZCeNof4dLUzVZEpsI+F0DNrH0nuxZ2nHjqCSSTEPbZpiWz+XcHZ8Gy44FXkjSdn0eTQmkOd+YIzv6PaGP70phF6A7I4GvCjl/8SlU7zYpLzeFtAx8T7dRrVd2wt1O1ujU3XjIEAjFPGg7mRWBt+F35Bbq0n0GuFLYKhJBj32gPzGURFghJ2ZdWM4GQe+Qz6YTyEXubpiO1kDEJ3MPldQgFZKRlbuVHsQs2p7Ip64CHFJKiTapP8zMGkGn7HGuzSkdwkshbMVMfprATQxZn4scaxEYVCmL6lEbco9HL7WflsFAtjmXmkRlMPpGC9CNRU0j8xTNetX9mDNuKQ0xJGDnPTnokr/+rmFBWpKx7Er7WbYcBhWXnvQG8M9MErcYAaL22+0Ma+5aq9a9BHUfBZQhsQTaJMsvhVSI74HzDFc5zuo0gtIW0nCO6yqra6QpTzwVJmHyyjSFkm1FlLOpLvvMWAz2d3tYGH9V2spXpXO/2QsrVAd/jitWOYe5mLbwtcxQwcOIDjTnEScpR/cYu0pWv6LKrHclRi8bBTJgP4DsaLPim8R7P+C3LkVEoqtOdoe9ArIfQnmwBsOAQQIrA7hmJmHBNrko3ozxqhOrjz6rUgWnTFKBHNwx/gL+B9hHYSI20AfKQP5zj8OezyWaPL4OhgKokNZ9Yk6n2LIGDzEibOENRVZOVLIJ1PCSrJdajrTsa7Ny0uA2JzXMpq6d3V7s7SsPVF7RQ+ZnEir88axNO3EzOG+4r9+9gC7vuICJpvuLLc6rFlfuYXGjE0/GD+QLylLxzwK5VsUjeRwdxA9S9nmRIg+upuq4FFIU/syM1+4OZ8dU/I0sRUrJFIJg0kTBqFTDC0OX
 HU/rDPxG
 6Xzl5G0Tqn3/mvYHgtn1m1F3dQuxNMkT1PQ12+xkut4Sr9I3D5++29oy5X8CV4SYyicL32paBENRmKKhNhC3eLRMAQNidi4UENOvWr49wq+2oxx1huhtLGperr19zpM32JQ7zo5lsKOAFUpdeBU//1mrzDaJxICY8yLOldURfPos2MhcasXMvbuHsWfKwJni+aRoCC+BK3vK3pc+nwzqOJTuJbYqYFNtUW+jabjqv1JADc3yNgTUoikMLf3Yn/SQf52S0jbWeGwGRIuwsEaHYQKKGtW/gitrRx4xnc0FETpzwTMDmAyWzs/YVj8N9UDlTZ3ZyU6OFhJCnE9mLxZeTXugll46pS37RPkSlxGVmx63RvzbbE/Qd8TQNf//nGBmhIE4ZQh6XoymXQ08adI9p8NRh61lm+G9+1omvyy+Wr7tbmDQdbDGdi3A4TqFz9K7WNh7KAk9WYdCAd5rfFbx11ogPIeX7XYvK3ebO55W6u/J9gGAukvp1GL6l3t8bG9kA09n0p36lbMb9ZSCL1jEYVPHvmnuvv8vfThGaN6nJvppMbPXb9h4Q9+KUxQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

proc_init_fs_context() binds ctx->pid_ns to task_active_pid_ns(current)
and resets fc->user_ns to ctx->pid_ns->user_ns, overriding the user
namespace delegated by FSCONFIG_SET_RUNFD and leaving the context
attached to the caller's PID namespace.

Wire up proc_set_ns() to verify that the target run's PID namespace is a
descendant of the caller's active PID namespace and rebind ctx->pid_ns
and fc->user_ns accordingly, and mark proc with FS_RUNFD_MOUNT. Reject
pidns= on a run-bound context so it cannot override the delegated PID
namespace. Preserve the existing PID and user namespaces when
reconfiguring procfs. Leave gid= translation unchanged: resolve it in
the caller's user namespace when applying a mount or remount.
Set s_fs_info before applying options so the superblock teardown owns
the cleanup on failure.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/proc/root.c | 45 +++++++++++++++++++++++++++++++++++++++------
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/fs/proc/root.c b/fs/proc/root.c
index 7fbbe92bf73a..15f7bdbedfe7 100644
--- a/fs/proc/root.c
+++ b/fs/proc/root.c
@@ -15,6 +15,7 @@
 #include <linux/sched/stat.h>
 #include <linux/module.h>
 #include <linux/bitops.h>
+#include <linux/nsproxy.h>
 #include <linux/user_namespace.h>
 #include <linux/fs_context.h>
 #include <linux/mount.h>
@@ -23,6 +24,7 @@
 #include <linux/cred.h>
 #include <linux/magic.h>
 #include <linux/slab.h>
+#include <linux/security.h>
 
 #include "internal.h"
 
@@ -206,6 +208,10 @@ static int proc_parse_param(struct fs_context *fc, struct fs_parameter *param)
 			errorfc(fc, "cannot reconfigure pidns for existing procfs");
 			return -EBUSY;
 		}
+		if (fc->run_bound) {
+			errorfc(fc, "cannot override pidns on run-bound procfs");
+			return -EBUSY;
+		}
 		err = proc_parse_pidns_param(fc, param, &result);
 		if (err)
 			return err;
@@ -261,6 +267,7 @@ static int proc_fill_super(struct super_block *s, struct fs_context *fc)
 
 	fs_info->pid_ns = get_pid_ns(ctx->pid_ns);
 	fs_info->mounter_cred = get_cred(fc->cred);
+	s->s_fs_info = fs_info;
 	ret = proc_apply_options(fs_info, fc, current_user_ns());
 	if (ret)
 		return ret;
@@ -273,8 +280,6 @@ static int proc_fill_super(struct super_block *s, struct fs_context *fc)
 	s->s_magic = PROC_SUPER_MAGIC;
 	s->s_op = &proc_sops;
 	s->s_time_gran = 1;
-	s->s_fs_info = fs_info;
-
 	if (fs_info->pidonly == PROC_PIDONLY_ON)
 		s->s_iflags |= SB_I_RESTRICTED_VARIANT;
 
@@ -323,6 +328,27 @@ static int proc_get_tree(struct fs_context *fc)
 	return get_tree_nodev(fc, proc_fill_super);
 }
 
+static int proc_set_ns(struct fs_context *fc, struct nsproxy *ns)
+{
+	struct proc_fs_context *ctx = fc->fs_private;
+	struct pid_namespace *target = ns->pid_ns_for_children;
+
+	if (!pidns_is_ancestor(target, task_active_pid_ns(current)))
+		return invalfc(fc, "cannot set pidns to non-descendant pidns");
+	if (target != task_active_pid_ns(current)) {
+		int ret = security_namespace_use(&target->ns);
+
+		if (ret)
+			return ret;
+	}
+
+	put_pid_ns(ctx->pid_ns);
+	ctx->pid_ns = get_pid_ns(target);
+	put_user_ns(fc->user_ns);
+	fc->user_ns = get_user_ns(ctx->pid_ns->user_ns);
+	return 0;
+}
+
 static void proc_fs_context_free(struct fs_context *fc)
 {
 	struct proc_fs_context *ctx = fc->fs_private;
@@ -334,6 +360,7 @@ static void proc_fs_context_free(struct fs_context *fc)
 static const struct fs_context_operations proc_fs_context_ops = {
 	.free		= proc_fs_context_free,
 	.parse_param	= proc_parse_param,
+	.set_ns		= proc_set_ns,
 	.get_tree	= proc_get_tree,
 	.reconfigure	= proc_reconfigure,
 };
@@ -346,9 +373,13 @@ static int proc_init_fs_context(struct fs_context *fc)
 	if (!ctx)
 		return -ENOMEM;
 
-	ctx->pid_ns = get_pid_ns(task_active_pid_ns(current));
-	put_user_ns(fc->user_ns);
-	fc->user_ns = get_user_ns(ctx->pid_ns->user_ns);
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE) {
+		ctx->pid_ns = get_pid_ns(proc_sb_info(fc->root->d_sb)->pid_ns);
+	} else {
+		ctx->pid_ns = get_pid_ns(task_active_pid_ns(current));
+		put_user_ns(fc->user_ns);
+		fc->user_ns = get_user_ns(ctx->pid_ns->user_ns);
+	}
 	fc->fs_private = ctx;
 	fc->ops = &proc_fs_context_ops;
 	return 0;
@@ -371,7 +402,9 @@ static struct file_system_type proc_fs_type = {
 	.init_fs_context	= proc_init_fs_context,
 	.parameters		= proc_fs_parameters,
 	.kill_sb		= proc_kill_sb,
-	.fs_flags		= FS_USERNS_MOUNT | FS_USERNS_MOUNT_RESTRICTED | FS_DISALLOW_NOTIFY_PERM,
+	.fs_flags		= FS_USERNS_MOUNT | FS_RUNFD_MOUNT |
+				  FS_USERNS_MOUNT_RESTRICTED |
+				  FS_DISALLOW_NOTIFY_PERM,
 };
 
 void __init proc_root_init(void)
-- 
2.47.3


