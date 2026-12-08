Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99354606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhYOggba
Received: by kanga.kvack.org (Postfix)
	id 4EE1A6B05E3; Tue,  8 Dec 2026 09:46:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C59F6B05E4; Tue,  8 Dec 2026 09:46:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38D816B05E5; Tue,  8 Dec 2026 09:46:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 04FD46B05E3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:46:46 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6EAEC40CC8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:46 +0000 (UTC)
X-FDA: 85521092412.07.A4DB1DC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id C0160C0002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:44 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mhYOggba;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741204;
	b=duU02EqJWCXNSTpW8SiFlQOc+udS4YoPgPl2+UpEUcfnW0DbmIXaeHd7swuCiKejw8jj1V
	3oEjVcB+Wo9x4WI0/Hvlycqt1ay6sMiE4NiIreLRt33NlqRla79gkO4wIG7Cx+H88jtACq
	j9rxC5vkc6PWHduDm+gvGm8B4740vp0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741204;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GhwB83BHbycFae3HiRuscdfNpZ6l9RV19o2ax5fEZXQ=;
	b=5K4xz5O3DRqxxQamaBngRFHlFh0iec9jfmd0ssWglCuN8tC72Z1eE77X5W4rfWvuXg2gvK
	E33oWqVHAL1i58UNoPD8rXT9CSJO+Y3ZmQn5U1JtChecjfBNuLcmU9skcyTR2tWHLkShup
	1Vd4OeOdB3ipvpfKmZMcTH6HR8ortyg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mhYOggba;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 6BF436260F;
	Tue,  8 Dec 2026 14:46:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6BB0A1F00A12;
	Tue,  8 Dec 2026 14:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741204;
	bh=GhwB83BHbycFae3HiRuscdfNpZ6l9RV19o2ax5fEZXQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mhYOggbac2ylkvcnVkVzO+/tbjSuBFNlIjayMTxaXAbwe8ms3hpmVp3UGRk4VT7vD
	 8bAO9SS0IAgabl5T1+KR00KDWxVmbXEdDY3gwHAnPEagCu98rvz2KxEx3/bFhZglDP
	 8fHRUQ6xRRmD0EhpheaSwDOWzElP9qMR5RCjZuoInIUoOH3zTFm1wcQ/pRe0FsUPWf
	 4PqyCjOcV8Fr1ylQ4nh4qmvczFwDYTG21yFxtJAuPxE/y1Ro5SNRXimsm+P4DWOIg2
	 pxDQET3k+NhjzUTq1Ht6i5g7vWyMeDSm1idqAfrC2ziVA+jB4bGJZ79DGwrkldRSv4
	 Bvcs5C1K+AhAg==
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
Subject: [RFC PATCH v12 24/30] ipc/mqueue: Implement ->set_ns() fs_context operation
Date: Tue,  8 Dec 2026 16:44:54 +0200
Message-ID: <20261208144501.1176622-25-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C0160C0002
X-Rspam-User:
X-Stat-Signature: c1nqfshshwzjczpp8yroc6pojsgpzzoe
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741204-635605
X-HE-Meta: U2FsdGVkX1/uZS/HviaG6VleVszs4Q7znasqBg+Njpc8BRV9EvjHt/fylMXoFvZAlLsMtyWDhA7zfyu+dTycYMJ6fkgGOnlL9zVXKEcAN+3s1FzFVtavTtppUmR/zj5Wz8cV1W5WYWSjhtl/70ynn99OlFIGkLmDm8BPj5XU0UY2LdAxI2eDv0D6tJOzxbrosGy47oL+a42JTrflKhhOFUf97IwKrGFRtYuV2LcJPbBVSi+xeXPP6fMIJlvrMiHxQZMHF33/4dtj58dw6MfYew7NSgxvD2NGoLFvSlDS1s5F4Zw3gXLbpWE1y74y7twR0Eqyv7CV0IeafZhAZer5jSMfnTC0lA/2Uk5BECPWHPXtEZDGxOCx33oKBJHfJMMeKzoNfouGWrGBm1BlEEbsnn76eE9mY1NxOetbDPdVruoxBGJWBw8HECnHZWyy21HmUIKoEDlG72y2zhc7dU8gQnkvkY1ABebRHhft96k3J1Q8w3kvPXiiGQFsp7IYXz6c9YE+ZKY9eP48qGh+AmSjAVQPFmzRVwY1kCYbyUuD3lAoprp1JlZu7b0y18LjS9R+izplLG5LVbwgOoZ4lxloa9hkrmG2fNBiQQ17zNUM5iEFQzWznRV6wAa27lRnfDaIe678JU4hoXDozkafWd//PeFyvCJoSDL5gH7Re6ijU0TVxVOr5lpRbK43vd/n9AcmV13EV0vnKP7TO9ts0RbuKYNvBqkiHhouNWgnh8jtTeVjfPJthyXEO9T1M4jz7speEKxAFS0KQo1G1vDdRVd1pji3YxQ3mZKSTd52MpUXH7j8YJFtM4NIAt90382QZMCgSV0fnqxAGRQpSrU4ZO/8zW5Z90gNeDnMqlNSKEB1j1dQtLcCdPP6vre0dR9I6SJ2jmThjCsfmEBgQFhphKB1af/k27EK8BCr6xHLtIQ/X5Y7dZwJXdSpe7hIffqCg+SXeNsLRyPGdH0RliSansU
 WmgrrOBN
 0BULHBSnOy+pnORIWwAjmUY+l6a4czQ2gUqXOq/gJ6myzeEVJHOlFJrJJYfAZcG0qNmyrrKfWBGMkwqnllUKjCC8T43x1kub6llOL7N61ApEUrK8Q20yV1x7uf27b/8X4DH7rfR9Op0CSLcMs75puUuxzSso0tb6AMOLHB0lFyC34RUWHukrDpAIfjeMOhWbfZbKDelRti454/wraCfoqCwXlcSX+GjQi/go5X2cxMVweRG9qn34Lcm1kENWFskkIuVqGftnrC1iPYqA7krR8afbzlENV5fcYjpN3zrtyrwu/8DRoWtsHnheM1ozcFtr+IEhG/GgPEQ0Lv9lR/CWXdCH5AuFsn2/Dydajke9wPEpKx07Pn5aLXvuzfNCL1YBHvCCC5r/EaruIbRCZv4EXycqLwWZSFWiVV4xwODQeMajfFggdCX4E5Gn9t4ZAEqT1qQJtGLMFysEm6gOPpoNWEFMUEUWguSxkeVXARHIw3LTWqyXOgM98ZD0hmPZQyaUlIh6kT+udTL4UUQ+E85BEN1I9/GnobFX6jznjuPEXeHwlyzfrL0EQ6XkQew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mqueue_init_fs_context() captures current->nsproxy->ipc_ns and resets
fc->user_ns to ctx->ipc_ns->user_ns, overriding the user namespace
delegated by FSCONFIG_SET_RUNFD and leaving the context bound to the
caller's IPC namespace.

Wire up mqueue_set_ns() to switch ctx->ipc_ns to the target
run's IPC namespace, update fc->user_ns to match, and mark mqueue
with FS_RUNFD_MOUNT.

During reconfiguration, keep the superblock's user namespace and
leave ctx->ipc_ns unset: no new mount is created.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 ipc/mqueue.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/ipc/mqueue.c b/ipc/mqueue.c
index 322c3dd98c44..c82079968701 100644
--- a/ipc/mqueue.c
+++ b/ipc/mqueue.c
@@ -35,6 +35,7 @@
 #include <linux/ipc_namespace.h>
 #include <linux/user_namespace.h>
 #include <linux/slab.h>
+#include <linux/security.h>
 #include <linux/sched/wake_q.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/user.h>
@@ -400,6 +401,24 @@ static struct inode *mqueue_get_inode(struct super_block *sb,
 	return ERR_PTR(ret);
 }
 
+static int mqueue_set_ns(struct fs_context *fc, struct nsproxy *ns)
+{
+	struct mqueue_fs_context *ctx = fc->fs_private;
+
+	if (ns->ipc_ns != current->nsproxy->ipc_ns) {
+		int ret = security_namespace_use(&ns->ipc_ns->ns);
+
+		if (ret)
+			return ret;
+	}
+
+	put_ipc_ns(ctx->ipc_ns);
+	ctx->ipc_ns = get_ipc_ns(ns->ipc_ns);
+	put_user_ns(fc->user_ns);
+	fc->user_ns = get_user_ns(ctx->ipc_ns->user_ns);
+	return 0;
+}
+
 static int mqueue_fill_super(struct super_block *sb, struct fs_context *fc)
 {
 	struct inode *inode;
@@ -453,9 +472,15 @@ static int mqueue_init_fs_context(struct fs_context *fc)
 	if (!ctx)
 		return -ENOMEM;
 
-	ctx->ipc_ns = get_ipc_ns(current->nsproxy->ipc_ns);
-	put_user_ns(fc->user_ns);
-	fc->user_ns = get_user_ns(ctx->ipc_ns->user_ns);
+	/*
+	 * Reconfiguration creates no superblock, so it needs no IPC namespace
+	 * and keeps the user namespace of the existing superblock.
+	 */
+	if (fc->purpose != FS_CONTEXT_FOR_RECONFIGURE) {
+		ctx->ipc_ns = get_ipc_ns(current->nsproxy->ipc_ns);
+		put_user_ns(fc->user_ns);
+		fc->user_ns = get_user_ns(ctx->ipc_ns->user_ns);
+	}
 	fc->fs_private = ctx;
 	fc->ops = &mqueue_fs_context_ops;
 	return 0;
@@ -1613,6 +1638,7 @@ static const struct super_operations mqueue_super_ops = {
 
 static const struct fs_context_operations mqueue_fs_context_ops = {
 	.free		= mqueue_fs_context_free,
+	.set_ns		= mqueue_set_ns,
 	.get_tree	= mqueue_get_tree,
 };
 
@@ -1620,7 +1646,7 @@ static struct file_system_type mqueue_fs_type = {
 	.name			= "mqueue",
 	.init_fs_context	= mqueue_init_fs_context,
 	.kill_sb		= kill_anon_super,
-	.fs_flags		= FS_USERNS_MOUNT,
+	.fs_flags		= FS_USERNS_MOUNT | FS_RUNFD_MOUNT,
 };
 
 int mq_init_ns(struct ipc_namespace *ns)
-- 
2.47.3


