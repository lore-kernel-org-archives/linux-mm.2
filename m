Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E28DA606A335
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWVHP0f8
Received: by kanga.kvack.org (Postfix)
	id 037536B05D8; Fri,  4 Dec 2026 22:28:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00EF76B05D9; Fri,  4 Dec 2026 22:28:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E18E26B05DA; Fri,  4 Dec 2026 22:28:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9714D6B05D8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:28:14 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0F5D11C3B86
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:28:14 +0000 (UTC)
X-FDA: 85508496108.19.F1CDEE0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 7AB031C0003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:28:12 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BWVHP0f8;
	spf=pass (imf21.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441292;
	b=OKGWnSb/1IZxii32gk3hoF/7+bDxZSmBjWJXPGgSLH0+YMZ5kJclRnQFoPHfH9z5XoqHCt
	xzZKJuWQRwRGVLSbgK37t0QvJ3aaYQbe9uA/V2oYgh3MOCsLi/y4cPwPJn9oBRveHe9Ifb
	faa/9osWYGdTwy3mN8PrUaxwxP/GgQ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441292;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JLHEUOZKskSL43OPPYeORQ0s4oQmjO5EJV2qDJF/wag=;
	b=v/hpv6hkgafT4OTHhaQ/WK+YSn2SfPVpS9Lpf5u8edPNOGYsaY7RJ+Gkr8Cx2vXpQZvxpU
	ih5q55B1BLxSykYyUujtZa7xmM4aFNV+JE8YNZ+sX681MeZ8bEFECdlGMeArYO6VFTSdPK
	OrKOYavYGBYsh0lOZ0aUDbAe1yncZow=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BWVHP0f8;
	spf=pass (imf21.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id DCC0A618F9;
	Sat,  5 Dec 2026 03:28:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E371E1F00A17;
	Sat,  5 Dec 2026 03:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441291;
	bh=JLHEUOZKskSL43OPPYeORQ0s4oQmjO5EJV2qDJF/wag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BWVHP0f83DMYWTgrZxc5hm1dJIWXsC++J/QJNsJHZ8WOn70ef9Qpv2iCgfjSHRiHF
	 RRgKrt181Kb2JfFUca+xJd6g8rsiZHoXjH3/EkxaCF2eOefQVEGr7Ow7xe/5G2aMeu
	 2ACHQSMeT/5CYQi4wiVI21zyXoIZ+HYiYzAooBvbyK3muDGtWnjOnnuheNMHzlxcvx
	 Cu6muLlShwjJP4IpEo8rTxYYvmN+35xT8TCiqq1pkJxcPmlP7grIoo5AuBEdyeP0R8
	 KRDQMoBYKqvYGITHfGMNcnVR++gttOzKKmJoxHcWz8bdfapw+XagivMzhFo2d74Yux
	 NpuDYIOl3QS6g==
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
Subject: [RFC PATCH v10 21/28] ipc/mqueue: Implement ->set_run() fs_context operation
Date: Sat,  5 Dec 2026 05:26:26 +0200
Message-ID: <20261205032633.1702772-22-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7AB031C0003
X-Rspam-User:
X-Stat-Signature: 5zma1h8dhp4uxp9kyg8xi97kj3iq8ned
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796441292-350985
X-HE-Meta: U2FsdGVkX1/tF1cEEVxTu/knl7NNYn2Dnb2ptrN653QoiPmp7l5ijK+pIFoH6u+U1ZwPGt+m3Zpj2AbY0eqC8ntrhOAtrYRefk/LgO7SmxSvfsh39fmYjY7p1HOT9nhvgSZZf745CQq0BRfYd7LHdR44lfp4JYmdOPzACuDsv5hNXO+wReLLCpJAUwtpiFigdZ2lF+R4Ya2D7odtDVmM1EsM0a1TAzecKT/pNgCxEt/SYxem6nR0iJE55zweX+lq9os6bAk9PsIBYdsR54V1ta0SPFi3Axj8ycOjcRmPNcuATOpgw+S1cmqUBI/l0Fqnmtjs5pzdYEUNv/9JY18OhgwyyY4gNdiwqZoPBvjy64k71JzcMl88s+9JZjhU4qoC/H5BaQyY2YCWVks61vwaEHZxAufRIl0oEWBOOv+lPDrG62dQKyQTI9N44g9xIgl09KW2ywBUwgGhPGhV4R5XMRoDX5QMREqsS/I4iKIqZD/TcfMFoiSA7Ltr9QbSDuKZpe78t4fJBefH+zL0qrlABr4W128KzQDtAwjf2pwdoxHGQGMB+0O+zZA4kvDE7wXy9mkb9gfkQXLQU9GWykeBbThlwgPKZjHVUTPZEGhCwjfa0MGoE7x+cBLT5wOvq+QYalJDDDVVtEb+sJoe3SqI2fS1GJqEwhk0AQgX180vW8kUzwui/X54WdERma+uxMNuDifhBzAhKQAQTC+L57eshOQFQaT1S1hfg9ISTXIn18feHk+r+F9ySzCKbRnUch6Vp8H+Z7tVpw463y0HUEELXc+woQFaiT7OI86qu44dLpkJ3YWrrQKJ3hrhOCqLwEYHRtL09Fl8wepkZJ2Iw3fG+h+WS+S2bRgjLIdQLTs0MF/0mQb5fVjCKY0tLCisYFikyFthUoZFCFSiUNS9xBg0yHg+XGMy5+0jDzItrRM4wgqBcC8GFJyZtaUQ1PPlII0duN6fuJ5K0tX1MOnPDYl
 aG6WwJ9p
 H3MyqV0U0FNU++3v0ztUIV2ikuSh0WmilRKhqK19gwtd5H55dfEKxG88Y0kVzfgxYUofW7rchaYnlI3C93tzf+Dxetd33ZWccWGJP+7tTs/DbWG5Y4vf9306CtyUGhByt3X7csSbpzd1w64ktPor7Z6eg39+TLzQ9uedVrA5z8udw3UBS2leE1ft8zmK2aV5LxiFgrwbSYwAzUNjm+hbIE8kswxgnqiesUEwMUkeN5gfDycCm6P6GHwJQQCOCGTpeFyjEjaAVjvk6rZ3RVdIlrWYppHrw3Rl9/G8oBSpct6RYr8PlSFgxWE7BDXwHC+J/i2YAGHlgwrnjSCjE6BUKd2FUW8Hye4gx04KSpeuSykkdie0UUEWGynVMhhM5n+HKGLDmLzxI5Iyx19bqJY/pLyxRdAfEMWbC46Yo7oStE0KC0jSfEFGoVNQPuF/zHmXXONPXc8fBLuifEDz1lCpkJU4YvTc1lshiBCoKE0SuoZj5dvYbYAHazLjfYnQgiSVGyxpGkWUrXC+fEy5CGPDci4eGA1Vu7Kp8UNHDEkl9VKEUEzJ3Cqv68vaLfw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mqueue_init_fs_context() captures current->nsproxy->ipc_ns and resets
fc->user_ns to ctx->ipc_ns->user_ns, overriding the user namespace
delegated by FSCONFIG_SET_RUN and leaving the context bound to the
caller's IPC namespace.

Wire up mqueue_set_run() to switch ctx->ipc_ns to the target
run's IPC namespace, update fc->user_ns to match, and mark mqueue
with FS_RUN_MOUNT.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 ipc/mqueue.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/ipc/mqueue.c b/ipc/mqueue.c
index 322c3dd98c44..f31df31c5053 100644
--- a/ipc/mqueue.c
+++ b/ipc/mqueue.c
@@ -30,6 +30,7 @@
 #include <linux/audit.h>
 #include <linux/signal.h>
 #include <linux/mutex.h>
+#include <linux/runfd.h>
 #include <linux/nsproxy.h>
 #include <linux/pid.h>
 #include <linux/ipc_namespace.h>
@@ -400,6 +401,20 @@ static struct inode *mqueue_get_inode(struct super_block *sb,
 	return ERR_PTR(ret);
 }
 
+static int mqueue_set_run(struct fs_context *fc, struct run *run)
+{
+	struct mqueue_fs_context *ctx = fc->fs_private;
+	struct ipc_namespace *ipc_ns;
+
+	scoped_guard(spinlock, &run->lock)
+		ipc_ns = get_ipc_ns(run->ns->ipc_ns);
+	put_ipc_ns(ctx->ipc_ns);
+	ctx->ipc_ns = ipc_ns;
+	put_user_ns(fc->user_ns);
+	fc->user_ns = get_user_ns(ipc_ns->user_ns);
+	return 0;
+}
+
 static int mqueue_fill_super(struct super_block *sb, struct fs_context *fc)
 {
 	struct inode *inode;
@@ -453,9 +468,16 @@ static int mqueue_init_fs_context(struct fs_context *fc)
 	if (!ctx)
 		return -ENOMEM;
 
-	ctx->ipc_ns = get_ipc_ns(current->nsproxy->ipc_ns);
-	put_user_ns(fc->user_ns);
-	fc->user_ns = get_user_ns(ctx->ipc_ns->user_ns);
+	/*
+	 * Reconfiguration keeps the superblock's user namespace and does not
+	 * use ctx->ipc_ns, which put_ipc_ns() could be tearing down via
+	 * sb->s_fs_info.
+	 */
+	if (fc->purpose != FS_CONTEXT_FOR_RECONFIGURE) {
+		ctx->ipc_ns = get_ipc_ns(current->nsproxy->ipc_ns);
+		put_user_ns(fc->user_ns);
+		fc->user_ns = get_user_ns(ctx->ipc_ns->user_ns);
+	}
 	fc->fs_private = ctx;
 	fc->ops = &mqueue_fs_context_ops;
 	return 0;
@@ -1613,6 +1635,7 @@ static const struct super_operations mqueue_super_ops = {
 
 static const struct fs_context_operations mqueue_fs_context_ops = {
 	.free		= mqueue_fs_context_free,
+	.set_run	= mqueue_set_run,
 	.get_tree	= mqueue_get_tree,
 };
 
@@ -1620,7 +1643,7 @@ static struct file_system_type mqueue_fs_type = {
 	.name			= "mqueue",
 	.init_fs_context	= mqueue_init_fs_context,
 	.kill_sb		= kill_anon_super,
-	.fs_flags		= FS_USERNS_MOUNT,
+	.fs_flags		= FS_USERNS_MOUNT | FS_RUN_MOUNT,
 };
 
 int mq_init_ns(struct ipc_namespace *ns)
-- 
2.47.3


