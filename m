Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2EED60A2600
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 00:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmKlIVDj
Received: by kanga.kvack.org (Postfix)
	id C85D66B05D1; Sat, 28 Nov 2026 18:59:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C36426B05D2; Sat, 28 Nov 2026 18:59:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFE526B05D3; Sat, 28 Nov 2026 18:59:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 764076B05D1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:59:48 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EE45A16079C
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:59:47 +0000 (UTC)
X-FDA: 85486198014.06.A902396
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 58E8F20004
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:59:46 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UmKlIVDj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910386;
	b=ZNAqMWlB7EoUp7ZJ46bXkZGvm0O7fJIFOCxvhKN3yIhYm2BugTIGhUBhvRc0lIm7Nqp3vd
	VPSq0T8/82ZRS95KQVTQpHn9TCF7+/BdwBSnXhmVnA5EVvJBDP9EdblfqJvDTpxF3rBmCz
	K0I5gEU6+MHwifM/GIxi4mm1vgql0Z4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910386;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Jfv3MMg/O7UN8A+W1NHYimNXqqAkPIDpKwh6yDT3Yps=;
	b=GHlFl5oxKciz51LMzCNQ4JNToMH7gyZELfiVWZ5pr8qwU7kDxBgO6/JsGNRI5l977NvlLD
	erWS9x5fN82cY+rE5nLLGH6jfzTyfMWdVhPQHmLEBsvSAmJfJKKv6IzT3mELVakf1HgT+5
	XZW+jzm3WsGiqEcl/eOaP2oy3CvZVMk=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UmKlIVDj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id B066A43E81;
	Sat, 28 Nov 2026 23:59:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5D9F41F00A17;
	Sat, 28 Nov 2026 23:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910385;
	bh=Jfv3MMg/O7UN8A+W1NHYimNXqqAkPIDpKwh6yDT3Yps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UmKlIVDjf5e3TnRuLyOjEkbtY07KXJAuvSGy3cdmxifiLbqUfI0SElxmg7R42ZwuM
	 vfZhzfyRHWQQeZhqqnJskYFo+rbhkyOfjods1+yk5N9PSfgtOPSy61xO2Oc/0UY0cn
	 96RIifKUptrVGNgmlJKr72D9UwIltT2DTudEPkV1frSK+y3ABWogn8GF/WwnlJrz03
	 Jk0bnn0b0kbg7wBtIqZ9xUAUk9C7d8SGE2JW8CUEnwfIK4SPNlxfTa4Jju6mPIb9Za
	 oUS1OSithn/uf2a6FRBHOdQTRhwXDAcpcSng76FfTZl+82C4OwKlYwzEqVcJ36R5GN
	 B6L6h3dFuWZhA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jeff Layton <jlayton@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Matt Bobrowski <matt@bobrowski.net>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v8 21/29] proc: Implement ->set_userland() fs_context operation
Date: Sun, 29 Nov 2026 01:58:00 +0200
Message-ID: <20261128235808.2369970-22-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 58E8F20004
X-Stat-Signature: 6f6389ew1p6awakrudqcor9okqe7uwpa
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795910386-261830
X-HE-Meta: U2FsdGVkX1+E5Hq0T0Jy8Gns+GKwscJKl3Jy73gBTt3gZ2oDZStrIxOrmTXPGAvPSqphQUpRs93hIAFNFF2ij1eGwHFqeVGyhgMhiMJjav46jRO+0k+9BYj/pDgRVbv2Tfvr1JfImpo3ryVKh7W4iC/ckO8igZEBojNwbkhM9GKas0eSbhELS/ZG3AcZthZP+qD6pUeNJh3jPNqWoK2TFcyE5PNXt2TG99uwhUp8eyZ9gz7OYq13DspV9vhizqm4SS5I2VsOcDQtb2l0dH8GDrvGquiVdhzeFfmq8Jr6wQrWJczN3nwQkqCU3cPTVnh83wRNFYPzudZWJIIW1Ig5dS58ou3RnazaYBDu5VRZFnbOak/EnY6a4aZSRKYm+ERce8DihCEH/7pyvdYvptQ0pxLc+Pu4wrn0Rh+ZZvmVAzugTxPz+nNCiTvB/noxHfkAW5bVGSmTHMfoDEMcj12R7lEz+HmecagxxaErxVlKN3AAk5j+Css1AEDdbIFnbui5f0o/RaHRgEPY9ugRpCMfvTkCCIYDn4NmC6CEvHHXlpRGcMMSkRacKrg1jZ09DJwIqvFSsLn954KdiopMRfaxuHU9CV9L8U+QofxWX7M3EJMovfFYrpGd5UjEeE3PJ8Z+45Z9f+5kMxusjThtpuQ7ux7bz4Eqqd7ubyDkH3Kp6PH48j3UGEju5uMAW0zUzExtwOh+SlAcBc0Gpv6OABVKtAXzd6cHPu+eCwjjMsbnlcON54YCrVIm9S9CXMm1FH/83Jhkdb/jnr8ASdo34Llt7Skxs7VxdLmf0oyM53PN6njMhr1U2JHKgbKDLLmDGhp6YFaOlcyozAnLJnccOPGsFK8L5wRmY6SVw4zCrV8YsUuw3Qv5+W6YHc7nPKJa3eVpZ7tCeM+COUxGFova4DEMLJ+jC33/3SWES1Z0qcatqOVgHchiR9POnCJXWeuklOUQ9oNxXVakODtxhwk6QQr
 IAhEN15c
 GX8L/IRlkiCujkH1pJeAe37vIh5XN+/8eBfuEIqtu+IxuOPZEFDcfD7/NsevYgr4ka48ocb4JYH3RZD+06CzVnRcJnhpd3P6D3EE4XrF60WIQpxA3Dzdkk7SES8bpXbXu6pO4AArWppPPFftGQCOvPQAQ91+N35zv/z7ivIvz3AbniSyXupab/xg4tSkcIVhTESC622PdoeJPl1eVWz78Cz53oS6OE6ipFyIneoKuXkTCsOKEMDgN1lVjqrEXuYalWcr3XugaN5JwS2ebQ07507edTV7Y2o2eo89iyPsPrby8N46kAWIDRqWAYcaF/OTyl7MQjY2k2/WX9gTgRxcdB6m05ui6fVnNZWAzhmBNTPXQX/Qc7SCbOs+bo2qPaJbcqpMHzs+Ux4PDShSC3QQin9wOKIqlriw2sd2Lut6olJWZh8hL7D24Bs2PmQGTwIvMMMe2aJ0EfMOTiKBKwinRWlSfjRrhENLq4+Vvdgzro5KiA4PuJlvLGg0/diduXZCukp93DaPNGEiKSIOPXVLQjqPIo2THKF9BNBFCz6SbKUutgSJr/flJ//1d/YJkLbd7TpdC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

proc_init_fs_context() binds ctx->pid_ns to task_active_pid_ns(current)
and resets fc->user_ns to ctx->pid_ns->user_ns, overriding the user
namespace delegated by FSCONFIG_SET_USERLAND and leaving the context
attached to the caller's PID namespace.

Wire up proc_set_userland() to verify that the target userland's PID
namespace is a descendant of the caller's active PID namespace and
rebind ctx->pid_ns and fc->user_ns accordingly, and mark proc with
FS_USERLAND_MOUNT.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/proc/root.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/fs/proc/root.c b/fs/proc/root.c
index 7fbbe92bf73a..e61b1a559172 100644
--- a/fs/proc/root.c
+++ b/fs/proc/root.c
@@ -15,6 +15,8 @@
 #include <linux/sched/stat.h>
 #include <linux/module.h>
 #include <linux/bitops.h>
+#include <linux/nsproxy.h>
+#include <linux/userland.h>
 #include <linux/user_namespace.h>
 #include <linux/fs_context.h>
 #include <linux/mount.h>
@@ -206,6 +208,10 @@ static int proc_parse_param(struct fs_context *fc, struct fs_parameter *param)
 			errorfc(fc, "cannot reconfigure pidns for existing procfs");
 			return -EBUSY;
 		}
+		if (fc->userland_bound) {
+			errorfc(fc, "cannot override pidns on userland-bound procfs");
+			return -EBUSY;
+		}
 		err = proc_parse_pidns_param(fc, param, &result);
 		if (err)
 			return err;
@@ -323,6 +329,21 @@ static int proc_get_tree(struct fs_context *fc)
 	return get_tree_nodev(fc, proc_fill_super);
 }
 
+static int proc_set_userland(struct fs_context *fc, struct userland *userland)
+{
+	struct proc_fs_context *ctx = fc->fs_private;
+	struct pid_namespace *target = userland->ns->pid_ns_for_children;
+
+	if (!pidns_is_ancestor(target, task_active_pid_ns(current)))
+		return invalfc(fc, "cannot set pidns to non-descendant pidns");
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
@@ -334,6 +355,7 @@ static void proc_fs_context_free(struct fs_context *fc)
 static const struct fs_context_operations proc_fs_context_ops = {
 	.free		= proc_fs_context_free,
 	.parse_param	= proc_parse_param,
+	.set_userland	= proc_set_userland,
 	.get_tree	= proc_get_tree,
 	.reconfigure	= proc_reconfigure,
 };
@@ -371,7 +393,9 @@ static struct file_system_type proc_fs_type = {
 	.init_fs_context	= proc_init_fs_context,
 	.parameters		= proc_fs_parameters,
 	.kill_sb		= proc_kill_sb,
-	.fs_flags		= FS_USERNS_MOUNT | FS_USERNS_MOUNT_RESTRICTED | FS_DISALLOW_NOTIFY_PERM,
+	.fs_flags		= FS_USERNS_MOUNT | FS_USERLAND_MOUNT |
+				  FS_USERNS_MOUNT_RESTRICTED |
+				  FS_DISALLOW_NOTIFY_PERM,
 };
 
 void __init proc_root_init(void)
-- 
2.47.3


