Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77C9D606A695
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 00:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXN3oaYK
Received: by kanga.kvack.org (Postfix)
	id DE5296B05D3; Sat, 28 Nov 2026 18:59:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D960A6B05D4; Sat, 28 Nov 2026 18:59:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C10FC6B05D5; Sat, 28 Nov 2026 18:59:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 84EB36B05D3
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:59:52 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0B802A07AB
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:59:52 +0000 (UTC)
X-FDA: 85486198224.15.C50C8B0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 7434780002
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:59:50 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PXN3oaYK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910390;
	b=zcND+qDueoWnowVv5aQOlzZf6O7pM87JvCXjEqnJxkO9LjVBamDVauxmuLbNbSqJDoo02G
	uLhhoPxauW/9vcsEUa3pb3w+IMfXXRy2keEi5AjNK7uG9l05p+qjZn8y2kd4PfCOivNETi
	3i+uL4J+fZTiKG0kmQfrNIJowx/6UTU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910390;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cgy8beB6sSd/m8AunHL+Exu9SqwXUH4jGUnQFpHNC2g=;
	b=KCzyfdow7Aq9mOY7c1NcxPjnhTRUwcLSAEKYDYlhhJMfnHCMF7B1i5jW8D7ONjmZs143+l
	h8X9xjbbgPiaL7VkWR+5KWbjoD6j2Lulxkv9zqpzdJ4L5t7T6ZuTnpVl+vtW2rdnkElQhi
	smJ4Jk4tqbfPd/1tmh9VgTJ0oO090g4=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PXN3oaYK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 1209E61330;
	Sat, 28 Nov 2026 23:59:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 029711F00933;
	Sat, 28 Nov 2026 23:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910389;
	bh=cgy8beB6sSd/m8AunHL+Exu9SqwXUH4jGUnQFpHNC2g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PXN3oaYKI07VcNlkMO6lKW+1OGPtw0N4zd93burg39b5pnDgsAYAkYVTGyNOzrjfs
	 FzlYDSp4eZfXoctUrI8/KihdVDTC1S98VbxPjUMe++S3XX0TpECzjg8lPOHfTQOihH
	 jNr6p2mzV+E2TATCzquddLPsfqTKONjU6duhZaffxMyVBxyub0cH3hg/rTTUJAvbpS
	 VXBDPOTnMJygcCh4f9XxN655oTmjHsWMCDzOpneizzC2rTrZGp3mm1gRhqNjdzWHpA
	 AHWwFdxm7Ine6lrhKaRK9gR7h+SitifXTl8/lRtGJ5CaJg5laoejXqY+ReYjInKf1c
	 bWyrQhv3THx/A==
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
Subject: [RFC PATCH v8 22/29] ipc/mqueue: Implement ->set_userland() fs_context operation
Date: Sun, 29 Nov 2026 01:58:01 +0200
Message-ID: <20261128235808.2369970-23-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hfb137szzot1rsf3b1crj75et6fptxbz
X-Rspamd-Queue-Id: 7434780002
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795910390-664094
X-HE-Meta: U2FsdGVkX19VPd4sDRUKQaaSGcOX2R7N+uHD1KThz40/ovbm2/71NR8NMjE4LPJJvGzz3l843aHD32LeZnCviZRke4aER3p47H04S6xVz4WFiXNl+OC3OxyBRUDbL5kPDVHEY4ND3sGSqR75yRV7AQIejsw2/sVXID5JItmMgHLSnd3yaFUQVYJbW+5ltQfuYfX9yhZIx0AuDZ6F119DxBxpU9S3l0N0UKG10O+QFE8EDsJ3yfkES0s/cwYzdxmgQQEZSJZgwDH5LQp0GqzDE5x0n6d4DtcjKxlqq5Fgts+HOXz+NVlzB6ahD3u68cbYs3Mmm5YDWHilGEBlaUrw3Ov4HLZ4Cj9bCMSgXts+GljCuYCxpINybXBovUc58sNfYztKXBFjkm3AW9+wtIQBwx1gVCSRZmRGv9ZgL3E3swDg0HW1WfSm5M4X5XGbQDlUfjaXRrDviFIyKYjnYsckevmbZ7yaXF66pkQodyqU8VEwtwr7PR7S5ZQejoV2VVZoJ3gvBzZrukeoijBCuXCbIHNWNm9kIry84/ZHWN+oDKe/i2YfZO9wS68I/FubNrj6SNcejWFtRxM8BYEm7ywKWGMb2eYmC9/DLBbV3Q7xFHuUVudpgHNtsmK+s2tdOQ21GnX6hzEhpdMU6OM5P6UAyUUYOQgJdGD/nUfEMHlYZDF8GnllJfPAkaYoY06z+EERKobLos4mX+o6WkP/Aa2E2vZwkcA70UFnh9G6Vf00ngZILGGWVBBpGdNm6le4yF0GqDoqW9V9tpKfM5MFQ66yPT+8WI4z/kNI3G4mpgAbyH2oCzBf7UNJuDm6k/oZhprzx6zuD4jABgzvdLQW7VJnuJYcz5jXinTBvegSQ8Keb5cGlR58oPinzUK3cMP8Qtq5k9plMPtI0QctESPNwXJ0c0ZLIsaVs//VXtd1/ls+wapTdmTKbAfB/NlZKc3ZLN3zKStwSPBD/mFk5KeGoYQ
 eAny/5M4
 cxrmlqFCpywZjIYEF7cf5UgRhDCbTyhvjxHzFinCIFpPvOdsLKwaKDlyHjAh/qMQWa+NFZ9WbSVk6BI9Wr2251O5j3JGIqizlM+XSP/0cVlHTN4ctpUoEb4pKjm9Q2IUExW+FjD49RkffJcDLt4ZVstJ/RAaWfdQwGlFue+cm+IpmYlxVb/iWaA169dlnj3jwIdhvII2GSsmi+3+4/I1rSudyrSt8WQO9Gj4CSjUNcRM4EdZM/XMQK7MKsRwb4BDc7HjO68WOwDyu9V0qRPrVAQ4YdT27YP5tdWEsmOgwT/YbW5MhQK3KVPd5R55+AIjyFIh43Tex/6NzJ1igXJAgQEvJn8nBQu3vNisnStLcLw9tPpzRye9NbSI9jrNWS8/zlevDyYvhu9avP+DU63jqkntMwwDR+M+ee3VZSe4gapQ1Y7ypcxcZCXqkj935bvyj8s8vpiiILLbtFYDGKnpVl27/eE4Kd7hgFFm1srl3/M3KqL7FA9+TvF0avp7ipJUkrgEyjQWdN9RIQcp1MNVkUGWG5sEh3lHCTmq7+LRjthBC6zbfiMRhfIxQ/rlcTVRkyF26
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mqueue_init_fs_context() captures current->nsproxy->ipc_ns and resets
fc->user_ns to ctx->ipc_ns->user_ns, overriding the user namespace
delegated by FSCONFIG_SET_USERLAND and leaving the context bound to the
caller's IPC namespace.

Wire up mqueue_set_userland() to switch ctx->ipc_ns to the target
userland's IPC namespace, update fc->user_ns to match, and mark mqueue
with FS_USERLAND_MOUNT.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 ipc/mqueue.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/ipc/mqueue.c b/ipc/mqueue.c
index 322c3dd98c44..f3079f7d888b 100644
--- a/ipc/mqueue.c
+++ b/ipc/mqueue.c
@@ -32,6 +32,7 @@
 #include <linux/mutex.h>
 #include <linux/nsproxy.h>
 #include <linux/pid.h>
+#include <linux/userland.h>
 #include <linux/ipc_namespace.h>
 #include <linux/user_namespace.h>
 #include <linux/slab.h>
@@ -400,6 +401,20 @@ static struct inode *mqueue_get_inode(struct super_block *sb,
 	return ERR_PTR(ret);
 }
 
+static int mqueue_set_userland(struct fs_context *fc, struct userland *userland)
+{
+	struct mqueue_fs_context *ctx = fc->fs_private;
+	struct ipc_namespace *ipc_ns;
+
+	scoped_guard(spinlock, &userland->lock)
+		ipc_ns = get_ipc_ns(userland->ns->ipc_ns);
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
@@ -1613,6 +1628,7 @@ static const struct super_operations mqueue_super_ops = {
 
 static const struct fs_context_operations mqueue_fs_context_ops = {
 	.free		= mqueue_fs_context_free,
+	.set_userland	= mqueue_set_userland,
 	.get_tree	= mqueue_get_tree,
 };
 
@@ -1620,7 +1636,7 @@ static struct file_system_type mqueue_fs_type = {
 	.name			= "mqueue",
 	.init_fs_context	= mqueue_init_fs_context,
 	.kill_sb		= kill_anon_super,
-	.fs_flags		= FS_USERNS_MOUNT,
+	.fs_flags		= FS_USERNS_MOUNT | FS_USERLAND_MOUNT,
 };
 
 int mq_init_ns(struct ipc_namespace *ns)
-- 
2.47.3


