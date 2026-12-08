Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5858606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8DZCWBi
Received: by kanga.kvack.org (Postfix)
	id 07DD86B05DC; Tue,  8 Dec 2026 09:46:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 009896B05DD; Tue,  8 Dec 2026 09:46:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E3AA46B05DE; Tue,  8 Dec 2026 09:46:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A84976B05DC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:46:27 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3AF0EA758E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:27 +0000 (UTC)
X-FDA: 85521091614.23.3E98C40
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 87BE61C0008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:25 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D8DZCWBi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741185;
	b=ffReqgnfxg+hYau9Eiwgwdl/jvmErdJrq23atpSAv8hm48QFGmQB3AvijtU6KZGH72gD97
	9zSwpyCtcgwPegjcBd8kAaW18y/6jQ5BMUndQzwM6eykkfXG9HUdd3zaNRQc/eKHdY8maT
	uq2V+3HYCGRtvuPY4iI/suOvXTdBU8s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741185;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cTKt/M/6N7QkoExkUwjP6COdVB8QmeHa+ubBMPRWris=;
	b=w1jpcLxislayXMNdRy6sJ1EG90NHij2bCyrUKC5Dt5znncCr4ZjFWlt6WXu/ggMrpetATA
	tO249TVERzVRryNXhBAP4nOfTl/sprl+jMphzYBqVRC4XTDj98zIu2aiWD01LmZj4Ks850
	XHkOBZK/SkWuB8ai3FK1D7OIAAfemA8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D8DZCWBi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id C8BAD44D73;
	Tue,  8 Dec 2026 14:46:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EF0BB1F00A1B;
	Tue,  8 Dec 2026 14:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741184;
	bh=cTKt/M/6N7QkoExkUwjP6COdVB8QmeHa+ubBMPRWris=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D8DZCWBickgMBOqMmgB4fJ3XAMwX4j+Aqa1W1ulMRrFiNZS560bFkKmMdRxXtPlln
	 clc1gtbJiK1VGXS9hcfkCOau4bnv0ZEgaSCelF6TcO4ojuWQrV/AphSG62wC7EGguf
	 PWOohP2HrJ0iEydYEfCKMfGEqQnPh7fwNUC53ifQ/CEPwCpq9o9UgeF+EgtvbfPa54
	 OdW77iwV8GKE3xawD5znbDyyHiXKjWeIB/z7DxVRmdXFnaTyNjlhqtGaUOrxM6ey9H
	 aiE8hmyvAayaR31UwVnz9ttVxTUc3J33nnoUcYBEBRokOBlDqTjsJ3bY5nPCbxloib
	 PAXLrXP8GwBTg==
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
Subject: [RFC PATCH v12 19/30] runfd: Add RUNFD_GET_EXIT_STATUS ioctl
Date: Tue,  8 Dec 2026 16:44:49 +0200
Message-ID: <20261208144501.1176622-20-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wu6s1mgoh8mbmaj8pmzbsqxg8drk6utr
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 87BE61C0008
X-HE-Tag: 1796741185-273255
X-HE-Meta: U2FsdGVkX1/ZWNF1zKex1fULANHftbNj3UpY4cr1yYxsHWDo505YoawM5sLQ9UShOxxaREv6bjkICFo9na2/2STUKp+8Nm8VIV8mzdFXjbnuN+5sPYi9RCKbDO77LoZ611fey1D8HCNXhYB3fa0tsoBjaaTUspVG0SGyl9bArJauQ7Ky0V2AIVkqz2T+HEfT/clOILLUFT+RalPSFrz3y5tLNYoDeQzpvJOj+09vpMgl/YP4Jhzc8P59O3Mv7PBK1a81c9LhTMEC5xzHTXJR3A/33WCJ2wTIKBvA/uemmuj8kETshv9Kb+t6/Qugn/W1L/9cla12pZAWqhqv4wv+0EetG+Rir/wsZe4df9d9JghTYsoqyU3nSkxSFXiBtf42kjtKKAhn87u8M3doI72/hj28CXjTS/WjY8RloKKbmULXEChmgbpjc8zlsj4oLjb2EH9D6154UfKu6OmHGjITFuQUPgHViIzsvvC3aJbLPhHek/1zjk3STs8YSRm9OO3P4OaD7EcP3muEC07ANXEvWWlfFOYkbRjyv3VfL63aUH+FNkI62wTvNBoPctA3cUbb9FMRVwNsic13RSVva2rADmqlnDHJqnK8/5MYkUQ1/T00aBzz4FukZPWs4YjTfZGNTOvE7xfWQbYPges5HbCLRTMWIdH49EmonHF8UrakV+SfSuQ2698mYJ/+jTMgv4bBmc4MM4H+kZ3tTeX6HYYF8i2wMHxjoCySLvfmPkWRnwPcQEQ8/MyAgYO3ezKnTVrFzGKfZMUj7SGrKwxn+Kx6CZ/0wxNxwuapSEFkp9LZhKEM6YQnnQ2LJ3KfFVY+/YClxNAl55Fat1XO4n45Qx4wn0CsCho0vCWniG1Ye9yGLJvXOifeZPZwv/Z1fePqQZdmqWbT1No87wAcV8zPI4fcXwxz1mOSUcLPktv7i1XgyEYDfx0chhS/MOjeQtdGd7oBuPZtvndFstrC3qd7WRB
 4BjTCaCK
 jjD+B08ca55Cx/0cl3m3LffnnZ1r5j/CXr4CZcvFa724TsPeXjnDS3tVFYR+hAytuu54HU2dc8ZN/23lajXImigkbclG9R1+TYHsPBELeicZ0N3z3FQEuDRPK4/1kkF8gxG74ylbAlfOk2lyZ2hhEE5PzUy1HGxepyQYauZbMtEjrN3HZJWcmAV+BBRux8ZY20h9YUYllzSCJn0J05uAk2VIwC9mtdqB8eoW84rEWMgz3CrcKBusDgnC42rIwASTnrdEl+Q9oAvmLWmz/lkgCpXFWG1g/6ctYSCmQE8XF21f9Trfd9d7vxdVJw+/+ReeeMP5iDjqVV82dxT7Lp60gCuQ3x1pN3AOmaZRt+YGEQCV+1EWB2XebILXilup+LwBj2KDOMHOqIhzKCaqVeU1F/gayKOrQfaQGxnJ2Yq6hIJw8mLblhG4UtICzySVHj43pR9Knr1aZF/xQV4cV2cWq3f+3n4l9P2g1tKRtErtUQNWsKFRZ0JqRObLJo9tETgVJuhkRGOTAyfpNwHVNsU/YqdwyRYxrR8EpSK3oucOiI8m9c9DnEkUvh6CQXA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wait syscalls reap a child or report its status to an eligible parent.
A manager holding a run file descriptor may not be init's parent, and
multiple managers may need to observe the same exit status.

Add a nonblocking ioctl returning init's waitpid()-encoded status after
PID namespace teardown completes. Use poll() for notification and leave
reaping to init's parent.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/uapi/linux/runfd.h | 14 ++++++++++++++
 kernel/runfd.c             | 37 +++++++++++++++++++++++++++++++++++--
 2 files changed, 49 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/runfd.h b/include/uapi/linux/runfd.h
index 7e8673427ce0..dc948fe8715e 100644
--- a/include/uapi/linux/runfd.h
+++ b/include/uapi/linux/runfd.h
@@ -8,6 +8,7 @@
 #define _UAPI_LINUX_RUNFD_H
 
 #include <linux/ioctl.h>
+#include <linux/types.h>
 
 /**
  * enum runfd_flags - Flags for runfd()
@@ -55,4 +56,17 @@ enum runfd_flags {
  */
 #define RUNFD_SHARE_NSFD	_IO(RUNFD_IOCTL_MAGIC, 0x02)
 
+/**
+ * DOC: RUNFD_GET_EXIT_STATUS
+ *
+ * ``ioctl(run_fd, RUNFD_GET_EXIT_STATUS, &status)`` stores init's exit
+ * status in a ``__u32``, encoded as for waitpid(2). It does not reap init
+ * or consume the status. The caller must be in an ancestor active PID
+ * namespace (including the run's own), otherwise it fails with ``-EXDEV``.
+ *
+ * Returns ``-EAGAIN`` until PID namespace teardown is complete. Use poll(2)
+ * to wait for ``POLLHUP`` before querying the status.
+ */
+#define RUNFD_GET_EXIT_STATUS	_IOR(RUNFD_IOCTL_MAGIC, 0x03, __u32)
+
 #endif /* _UAPI_LINUX_RUNFD_H */
diff --git a/kernel/runfd.c b/kernel/runfd.c
index f7738ba8d79f..73de586fefe0 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -17,6 +17,7 @@
 #include <linux/refcount.h>
 #include <linux/spinlock.h>
 #include <linux/wait.h>
+#include <linux/compat.h>
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/anon_inodes.h>
@@ -63,7 +64,8 @@
  *			``RUNFD_SHARE_NSFD`` returns ``-EBUSY``.
  * @RUNFD_DEAD:	Terminal phase entered after PID 1 exits and the PID
  *			namespace has killed and reaped all member processes.
- *			``poll()`` reports ``POLLHUP``.
+ *			``poll()`` reports ``POLLHUP`` and
+ *			``RUNFD_GET_EXIT_STATUS`` reports PID 1's exit status.
  *
  * State transitions advance from %RUNFD_NEW through %RUNFD_STARTING and
  * %RUNFD_RUNNING to %RUNFD_DEAD, reverting from %RUNFD_STARTING to
@@ -276,6 +278,23 @@ static long runfd_share_nsfd(struct run *c, unsigned long arg)
 	return 0;
 }
 
+static long runfd_get_exit_status(struct run *run, u32 __user *statusp)
+{
+	u32 status;
+
+	if (!pidns_is_ancestor(run->ns->pid_ns_for_children,
+			       task_active_pid_ns(current)))
+		return -EXDEV;
+
+	scoped_guard(spinlock, &run->lock) {
+		if (run->state != RUNFD_DEAD)
+			return -EAGAIN;
+		status = run->exit_code;
+	}
+
+	return put_user(status, statusp);
+}
+
 static long runfd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct run *run = file->private_data;
@@ -285,11 +304,23 @@ static long runfd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		return runfd_get_nsfd(run, arg);
 	case RUNFD_SHARE_NSFD:
 		return runfd_share_nsfd(run, arg);
+	case RUNFD_GET_EXIT_STATUS:
+		return runfd_get_exit_status(run, (u32 __user *)arg);
 	default:
 		return -ENOIOCTLCMD;
 	}
 }
 
+#ifdef CONFIG_COMPAT
+static long runfd_compat_ioctl(struct file *file, unsigned int cmd,
+			       unsigned long arg)
+{
+	if (cmd == RUNFD_GET_EXIT_STATUS)
+		return compat_ptr_ioctl(file, cmd, arg);
+	return runfd_ioctl(file, cmd, arg);
+}
+#endif
+
 static int runfd_release(struct inode *inode, struct file *file)
 {
 	struct run *run = file->private_data;
@@ -313,7 +344,9 @@ static int runfd_release(struct inode *inode, struct file *file)
 static const struct file_operations runfd_fops = {
 	.poll		= runfd_poll,
 	.unlocked_ioctl	= runfd_ioctl,
-	.compat_ioctl	= runfd_ioctl,
+#ifdef CONFIG_COMPAT
+	.compat_ioctl	= runfd_compat_ioctl,
+#endif
 	.release	= runfd_release,
 };
 
-- 
2.47.3


