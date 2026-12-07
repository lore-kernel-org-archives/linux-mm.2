Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 555BA606A330
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMcj1yM6
Received: by kanga.kvack.org (Postfix)
	id 6A8B76B05D0; Sun,  6 Dec 2026 23:42:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 656856B05D1; Sun,  6 Dec 2026 23:42:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4FA2E6B05D2; Sun,  6 Dec 2026 23:42:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0B4746B05D0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:42:35 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 33C451407F1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:34 +0000 (UTC)
X-FDA: 85515941028.27.EBE83FB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 8FCD7C0002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:32 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hMcj1yM6;
	spf=pass (imf22.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618552;
	b=4qenPC8m/o218D9T8VmWDCorSP42wlXsdAjCD5HBGVlIXiKu/6V6zqmEDPYLRK4J5S3d7g
	lEXVFqSxND+G1SspEjSDXHqP18PQFy96eAQWaDVPwGyPDSbuHbRpo893f6ONVG6ewdySaO
	xTjH8MjnbYq0wUvdSijFc8Qt1kNIzA4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618552;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4Ro6mu2urcshAvvA+LKVVn4qIGA6lehbK74Fft5KkF4=;
	b=5RXqIMF1yjCmxbXW1dVCPwf4nTDiiBQX9kYvYbilMMt+Dxo53hDojic1RvWr2h3R04ljKf
	oz86mN5BuAudYiCAz/s7ZRLhAwDkASbkqovxmWs6KoXbRuv4vjhaQIzWnn1/j6fLdw3+1x
	YO3+LL3iu7wbO1lcTrLYRk99RNc66C0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hMcj1yM6;
	spf=pass (imf22.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id C417C44161;
	Mon,  7 Dec 2026 04:42:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EFB151F00A07;
	Mon,  7 Dec 2026 04:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618551;
	bh=4Ro6mu2urcshAvvA+LKVVn4qIGA6lehbK74Fft5KkF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hMcj1yM65hvETKzD4aMAxX1W9dMK9Ihgf3NIKyRDO0zn8uLJKickG9EKu27luMXuo
	 lRnUcYl84sTbYEy0GxXC7WMh1/Jdo/co2/fLcWIhFOc/1X8SgzksPVFFwMiro7O0IL
	 wZNILCH/lMJyHDhfgc8j0Gaopm7szYlor884jTO8KjvBMHemk4PE4C0nqgCwFdvMwT
	 wuGVlN6ZEeNp6EwWqdXXnehImG/9nRpxQ6OAn/ELfAOXWn3APMedazmKqwuZV3+Ez5
	 pQVBDAy7fjJvX8Dt1FyYCsVMEVGEzPz9OPKRR6WWk2Dr/qttI7US3RqpsKfSSnm2pM
	 mHfshoUSMmjKA==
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
Subject: [RFC PATCH v11 24/29] ipc/mqueue: Implement ->set_ns() fs_context operation
Date: Mon,  7 Dec 2026 06:40:37 +0200
Message-ID: <20261207044042.3902629-25-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8FCD7C0002
X-Rspam-User:
X-Stat-Signature: h1fd85rtyd5ka3kn311ipmeobphj1g1i
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618552-931385
X-HE-Meta: U2FsdGVkX19Jrf7o+BmCkCBb0sz3UYv+clqRBYfTQBuR5LBhbfPLk/XWN0MFnEsx9NZESd2AlrkJiRgXfv1j2U9duA6if5n9Jt9HgxxHteAF5MVS8auIb+u47LWNxP+JkHOoi8QKquWQpmBDPIJsGD3bd0c116ol63Edl12/HW7rM5OvpPGUMrMLPCBAqV4peI8R69UfK4YWjqmi0ZPpT2+fQAKZ2aC85Wg73Ve71ZxNDv1OPjcKM9PwhWCCCpCNrWZxqS/ALrWFSkMJtBsgx9xHR28kZA46QCLgBPXxkYW/yLZPOlREU9CSYtxxsa1H5j2P96qkWcvuDHBLqiOP/kawU274SaMjiPcOSSkYHX4OdKzMsINQvGW65xXWqp6/ki/eRw8H2bDOMXyLC5lx1QVgms9yF6Do1dib7wn+K1Zen18zZXTZNm/Y3QYb1xUMSqLHInCfuZ4rQThvS8yEXAEnHXoUiCea58tqtbK1FdCUpnEy+ppX5TjyDYsiZZnZM5p6TfUex6cVT81TcnUYRBfqK7CtswMIfLfd+VdjNE4k5pT5tmHQbo/B88bnCwy/mCQ0COLpA+bfl6oQfXNtpyT0W2QoEy69P69LIL2W3qLwMey8827/Aima4ZK944BWcyImZlH0kzxhM8qrhBsuM6+/sqFOXmm4LMAQHeKcq3Ta8mX5nR1kWOzqjDoagYZLjBKOEDMWPVfTfnuDzeymGQJx09q1q1ynGwy+/Og0YDjdDbotBkrGXORnnfisuehojQqioN/ZF7tIu/eqnHFjcwA8M07oATvfOzsBKNC9G5+I1X+/Tk81V+gQ7KPJqAzThB+uMfZahYb1Ezov2USXfhswDk5osOoV3EGuu+UI60iJ2Ag8lIfONO5Fwtd6zjjdoCRoGJtQ9I58GdsloLf9LYqb03IUOGoXhVOwZFERGjP56su41gw/Bvodq0wfzDgsK0varWwhv/FJdysVQyC
 AP5Mz9pd
 5tJV8NGepjEOk6ml4yiXKmfPkMt4uM4CU3Wzet1e+tW4WYAjyBeMqrK0ReNdkXe1fKRdWgiPS4SCyJCJ2FZNGSNnzCY1L7LlHvgKfprGvWvoHD5Z+6rEIxXAjM1Ojeo2MYQwpOicfgqnMFDlOwA64IbqB1rnCjzff6fIC0e1SRnKmCUtkY2zfQ+Wm+rP4Po+1bPT7kpCIVqDkJ2Hqm42RoAfsMZrnTk2PogPUoFPU/yXfWvnquRR80lSnVkQotJcScYFse1hc+imaHnIpsc49cevXxBfzKxcfQrPIncRFKIITnTDQWeaLY7Blg5Ipm6OcFDrJQeUVo1d76YoGYjK9ILgffjpOLRsR/rTyIQaUMLHzREu3JPfSSGkMxVzfOuJWcbYaLpZ47r6XuW0wckzixSHPZAcgFowWiqtDfoiTk+rkrlpGLKfTrqmsAisVtpEL1ZBANCpkCs0bSz0abf6BWfr71Iyy6KH/RBZCGMeB95hkkRRnYZawuIMXZvOJcJdsHsbNweuVMS+FXkpLMnAJPMDpu/olYiyd26vbFU+g539VzX97JLgLNhlCDg==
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
 ipc/mqueue.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/ipc/mqueue.c b/ipc/mqueue.c
index 322c3dd98c44..b9856d7c80f6 100644
--- a/ipc/mqueue.c
+++ b/ipc/mqueue.c
@@ -400,6 +400,17 @@ static struct inode *mqueue_get_inode(struct super_block *sb,
 	return ERR_PTR(ret);
 }
 
+static int mqueue_set_ns(struct fs_context *fc, struct nsproxy *ns)
+{
+	struct mqueue_fs_context *ctx = fc->fs_private;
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
@@ -453,9 +464,15 @@ static int mqueue_init_fs_context(struct fs_context *fc)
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
@@ -1613,6 +1630,7 @@ static const struct super_operations mqueue_super_ops = {
 
 static const struct fs_context_operations mqueue_fs_context_ops = {
 	.free		= mqueue_fs_context_free,
+	.set_ns		= mqueue_set_ns,
 	.get_tree	= mqueue_get_tree,
 };
 
@@ -1620,7 +1638,7 @@ static struct file_system_type mqueue_fs_type = {
 	.name			= "mqueue",
 	.init_fs_context	= mqueue_init_fs_context,
 	.kill_sb		= kill_anon_super,
-	.fs_flags		= FS_USERNS_MOUNT,
+	.fs_flags		= FS_USERNS_MOUNT | FS_RUNFD_MOUNT,
 };
 
 int mq_init_ns(struct ipc_namespace *ns)
-- 
2.47.3


