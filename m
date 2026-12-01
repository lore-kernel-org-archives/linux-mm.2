Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4F22606A32E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNB6h9a5
Received: by kanga.kvack.org (Postfix)
	id 458A36B05DC; Mon, 30 Nov 2026 22:12:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4081A6B05DE; Mon, 30 Nov 2026 22:12:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 287DD6B05DC; Mon, 30 Nov 2026 22:12:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EC0A06B05DC
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:12:04 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7DF261C3987
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:12:04 +0000 (UTC)
X-FDA: 85493940168.12.878CADE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id F22A840006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:12:02 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cNB6h9a5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094723;
	b=4Z/5dqDK7n9yJf/34Hj3h2MOvkP+u7QvcXdZaH8IisGmuyU1jGVuhu5PYPpvchmAjsYpYd
	doPVpgAqoPrHxhIiTYsjARdOpp57D36MDAlb6J1Pjzb7uPUdR6lPj8pTvIukROA6/M0tkc
	uO4G5uUO7iZrcdOYSYu4EVyti0M7DDo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094723;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6XRJ1vugxTogoOCEaPxpMco0K73jF/RSrYIybxZ4700=;
	b=M3PWV0WzKzr0D9UMgmKJtnUA2GJKVup18kwA/fgx9b7SbNvE4c4NcesfqCkhi1ZCraGc2g
	dEbrhju6Bcr9C4mO5ebyNfWcWqAgm8EqKmvSQOfv/wl/+5Bxt+h3xfjK2/BmjE758LZrQg
	2/qkKPnmS8ZCnWcfLAD0wxS27Lef5gg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cNB6h9a5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 8D441618DC;
	Tue,  1 Dec 2026 03:12:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6F58C1F00899;
	Tue,  1 Dec 2026 03:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094722;
	bh=6XRJ1vugxTogoOCEaPxpMco0K73jF/RSrYIybxZ4700=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cNB6h9a5c8Ehym7XOts5cXYJXR6C3KR0AgS1bBt6sMcLV1E1Z5oypKJDNO0apIOM5
	 pvBVmWHwOEb1DuhKQtjTpL+kbWksYxW3wSbyVtfUClPXZn18xE2RVsubHAxiF2dr+7
	 3HSGGepjU0tSwtUAD3wi4dGpLp4Ckz6vmSCJvqfKgm5gxn3WcXEkJHQ8PO68/UFsBJ
	 19lsMe9ggvvvwvtdbLlZ6cbbw0LNaElI2m1MPwI5MqrjcZ6fLYgn0TK2S6OSqkZVNY
	 9FM8vbCz/3s/LrI42TKgI0I6ZlNfrj41q7T+3sCK181FzSqejlSjtotrqLgFGVfxbj
	 eklUzpEoc5yZg==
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
Subject: [RFC PATCH v9 22/29] ipc/mqueue: Implement ->set_nsexec() fs_context operation
Date: Tue,  1 Dec 2026 05:09:54 +0200
Message-ID: <20261201031002.593830-23-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wffsrjrogehif14zijr44pj18s51ouu3
X-Rspamd-Queue-Id: F22A840006
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796094722-445598
X-HE-Meta: U2FsdGVkX1/uO4E9sAn9BhsHI8AfA6+KaTyd9xX+QJeH4jEIs3t1ggste5/Y6iQHQ+m4sJTPc6Jt5WZ4Ku4bS4yokV4XU6uMmv/T0FXAS6gaQ1uxvyHJg8px0mU2G52GGsTIcvUGRDOfODt7vKgRZNOYkq6iSxPughN25OH2flHgHOefzKP01LUJUwRJTm3nz1wmx8Xip3rDIy6PpnuCygXuTyDJcl8BsglXeqsThBB+GIcfJNl84F1pf4JNR2qsVpGVN+4Quyz7m4J+nYFHhP3TWa5Qp0+FxuV17GBjy9kB74ZGgsYYZBLy6USfNMrmZPaJEi+o/ohypoE0D0szZjQamx4h5oWlWfgF2Uqyo8f/JHKyLr5UvrM5YlPNE4SNg5ob7nCOEiWjNeK3WGqyXUUN41+JyYjle3smbCek2ZAdFFK4HPABT0ToLkE9NXumDUtarnpjwO6oi/LLAP7DdFc0xQoGyiFmOBWyuixd+eO0E1Jm/pielJhwigl896zm3fJHkDkVJkm+HPV0aMFLh2HhAoM+D6Nbi+XVnWQzl3OYEw0jBxJ35t/vezembGWmEV0cSjI9vPv4pix2FSEAzPrS52JBxELSvPQuW3RdwgcPZGXpqc5UF/KOrovocfTtiameraqrHUF5vDnecmkDuZByHhg73z8SFBzVd4A+HvofSVyQwPLoBJ+hFWT2bg0bs6V0gABj4tu4/5jMNYqnRpNcTWyQ76yjJv9EOcGcQoVuvhpWjw23qSz6QEnvNFYEYXLWuspsoFCtQknhOAgNaX+HfrFuUISaBzaEEd+52RKEUKFuaYq59Cu8asQ3vkqVcbsvhNFP3ZDGyMCA465Enj+PoLrJyYwVIRT1jtU5KxnJgOg4KduUbR1uAsmBm3lGfwFFaEC/eLOr/HZQYsiC/eKtPeuNCHxUWm5tq19qEa1aA0zVm2s/HDPI/guXLShzIVDhOVQyamuL9CeiXxa
 IEM/jYne
 39OW28X69MGeLFvZYwvWVpzaS6LpBPRpZJOd2N7+FwqiWYgBggXrwNSWO74OlBSlgGxvacIJCE5XsUaOZxQj52aQY2bynZ4SF5aHis67JGbY7eZqasDkuif0n8pFefEwpb93LyA8pQzDP6aqMkdAxT+/iA04jcd+nqeFteZtR2NN4NqCsNX7tQD0cGVRVeKM2rkw4VRwr7WsaCw4+Sf6FEEbEj80JIrlaKBdBKxsYr9ABcshFd0u+6db/+Dks0dquC8U9OOXdr2x9wey03HzKBUlMNWckkhqvAcSQYfFTw/pk78Eo1hvQTXGGC54sGqHEE43vpfx6H1uoQsWoCSM7DWnDJMAr+lHozk/d7g6qhzO+ES62j7RWYvh2gZfEnDOtThEVO+ig9GRgYGMdh+jHWeX/p05f/OnDcgW3ILGoi8KAXazDMcVARnj6SVJGNBZ+ABDFzm5P01c+tOVazZ+0BCoZ7btUlmSLDCvV/UvYnLcQKphxTkKetV4mYd9YLghemwwYpc7/PgLGA2MVvKMgvXW2NxOvRHjB9/5RQZ1l52oVjiy0wrPURE1QAMtH8CdBGJ7EqFf46c/TJLeqCfR0d5LFGg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mqueue_init_fs_context() captures current->nsproxy->ipc_ns and resets
fc->user_ns to ctx->ipc_ns->user_ns, overriding the user namespace
delegated by FSCONFIG_SET_NSEXEC and leaving the context bound to the
caller's IPC namespace.

Wire up mqueue_set_nsexec() to switch ctx->ipc_ns to the target
nsexec's IPC namespace, update fc->user_ns to match, and mark mqueue
with FS_NSEXEC_MOUNT.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 ipc/mqueue.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/ipc/mqueue.c b/ipc/mqueue.c
index 322c3dd98c44..026462d9b40f 100644
--- a/ipc/mqueue.c
+++ b/ipc/mqueue.c
@@ -30,6 +30,7 @@
 #include <linux/audit.h>
 #include <linux/signal.h>
 #include <linux/mutex.h>
+#include <linux/nsexec.h>
 #include <linux/nsproxy.h>
 #include <linux/pid.h>
 #include <linux/ipc_namespace.h>
@@ -400,6 +401,20 @@ static struct inode *mqueue_get_inode(struct super_block *sb,
 	return ERR_PTR(ret);
 }
 
+static int mqueue_set_nsexec(struct fs_context *fc, struct nsexec *nsexec)
+{
+	struct mqueue_fs_context *ctx = fc->fs_private;
+	struct ipc_namespace *ipc_ns;
+
+	scoped_guard(spinlock, &nsexec->lock)
+		ipc_ns = get_ipc_ns(nsexec->ns->ipc_ns);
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
@@ -453,9 +468,13 @@ static int mqueue_init_fs_context(struct fs_context *fc)
 	if (!ctx)
 		return -ENOMEM;
 
-	ctx->ipc_ns = get_ipc_ns(current->nsproxy->ipc_ns);
-	put_user_ns(fc->user_ns);
-	fc->user_ns = get_user_ns(ctx->ipc_ns->user_ns);
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE) {
+		ctx->ipc_ns = get_ipc_ns(fc->root->d_sb->s_fs_info);
+	} else {
+		ctx->ipc_ns = get_ipc_ns(current->nsproxy->ipc_ns);
+		put_user_ns(fc->user_ns);
+		fc->user_ns = get_user_ns(ctx->ipc_ns->user_ns);
+	}
 	fc->fs_private = ctx;
 	fc->ops = &mqueue_fs_context_ops;
 	return 0;
@@ -1613,6 +1632,7 @@ static const struct super_operations mqueue_super_ops = {
 
 static const struct fs_context_operations mqueue_fs_context_ops = {
 	.free		= mqueue_fs_context_free,
+	.set_nsexec	= mqueue_set_nsexec,
 	.get_tree	= mqueue_get_tree,
 };
 
@@ -1620,7 +1640,7 @@ static struct file_system_type mqueue_fs_type = {
 	.name			= "mqueue",
 	.init_fs_context	= mqueue_init_fs_context,
 	.kill_sb		= kill_anon_super,
-	.fs_flags		= FS_USERNS_MOUNT,
+	.fs_flags		= FS_USERNS_MOUNT | FS_NSEXEC_MOUNT,
 };
 
 int mq_init_ns(struct ipc_namespace *ns)
-- 
2.47.3


