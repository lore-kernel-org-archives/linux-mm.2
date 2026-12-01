Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 868CF606A331
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYtQZ7Hg
Received: by kanga.kvack.org (Postfix)
	id D32F06B05DF; Mon, 30 Nov 2026 22:12:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE3B46B05E1; Mon, 30 Nov 2026 22:12:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BAAD76B05E2; Mon, 30 Nov 2026 22:12:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A18D96B05DF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:12:14 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2A6B51A09B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:12:14 +0000 (UTC)
X-FDA: 85493940588.19.7C1C302
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 736A9180006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:12:12 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PYtQZ7Hg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094732;
	b=dzHL3K5tARX7IXqUcNHFtjG+YGljdwpwsMiNyYdpmzj/NRA/3vl3x5c+2QurliLa8LHm6B
	JLWMCa5eOJNeAiiCj4CebiIj10NDoPKj2YqEiiQmUYdzZanwZUx6waIFFNi4/XZQJPNxD6
	MTRGgwx5m7jKLe3X7df6BcojIuS04Dc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094732;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7nuyiRFOSJE+MQavj0aymw72fW3qFHCBabIlY8TkG8A=;
	b=1DJT2QuNIUefG81rMcAVnntVhocjDswNHcB1e1YhHXR7/7NMsrOzu2/kgIMynjT64/VYAa
	nTrdl2KokICniYkCHUR++gWdbvsAixYWo8xDD+Gq5RIbBvjWvTsrHRnr9TynDXnZ0hL5yf
	YqxQcTM2+Mui6NDYEEvaCiQwi0L71Fc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PYtQZ7Hg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id BA6CB43832;
	Tue,  1 Dec 2026 03:12:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 83D101F00A1E;
	Tue,  1 Dec 2026 03:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094731;
	bh=7nuyiRFOSJE+MQavj0aymw72fW3qFHCBabIlY8TkG8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PYtQZ7Hg2f1yyr+XDKh1/BBk296E9vx6Cmui64zEgBiiPbe25CCvPon984DNyU8us
	 ur8vfdtbjBmA5+TpRXQUSyx7tlTR1l3YGYG6uWYxjgSs1o/R5ohNSydraeWcsmnHnr
	 GL3D+rFIdLqP+BSjuiSNbJLJxAAIPralDbVkNBl8UmoOTo2ZFD9zwkPIcT/NST3UH9
	 BRKSjKVpkscj0yI5W02P2aOi1OvB4blg/ZPe/1kcl5UTgp6efZpCCZuMOr9vF8hNg7
	 GaLOZHvfLu76lOGCh8pBzJRdeyjR2T4mfgBR2MOOcRnSrcddAiC9WE472iHaRgwQA1
	 qwn6deq5WhDKQ==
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
Subject: [RFC PATCH v9 24/29] landlock: Enforce namespace use restrictions on nsexec
Date: Tue,  1 Dec 2026 05:09:56 +0200
Message-ID: <20261201031002.593830-25-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: s7cfehhqsifhk3trtjtqsci4sb1z9f1q
X-Rspam-User:
X-Rspamd-Queue-Id: 736A9180006
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796094732-413974
X-HE-Meta: U2FsdGVkX18o6iiK5PNhP+pgEkgyc4TTugei78koqUWBlF8XYY/DDicRSr8ssRd1BeBs1p1tJhu7BdpCdhfCKVvdMjbQl1AZLn+/eSIPLb0ZDQey++78tRgMvDTGRVPYbcTQWYIdeuNnw5zk3fGE1M7Wd8r9L6Wob7KM/XBZCJg+cFmcxB2pgctOA38kjNZcvBAtCFD2wfAYzZjEop0LbQNXLajebZ59ZSlNJw2QYhQj1hisLW8U2U/W895q/9NMnybhYxbinzC4xblxvaDdlpPLXKkcPRxHmc91UMUk+/aTq9NxlVrYb9sHcH3rHgVhtVsBWwi5GZ27LKDJBt1Ki0eu7l5aeonFB1HxYwItSwtvk2rqUdMUX9kfX3VGlZa174DWevNSThPpIwsZt8LH5G3guewjcbr72aZ5mXh8eNw8CZg/Ov8FvZAvCjzb62/vo9pV5nvWlLxbUqD8wzAbgqRxGlDzU8Xj2RixTuMNAHBoniYAJ0eKdIsAg/J4l7Hwwjm+VXF9HN7OvpPZXMX3lw0pq7KwqUrQvdTVUPSUxPu1JJbWi+qHEkZZQo21WeCqYVKZz0eVZOaGSF0e3wZe+QFdkFj9VXINW3ZWFJ4MxFKEkBvNYL64PuFeNKqrVr6n5oxSlG+6MryLC4qduA1wADTb/qEGWpqP8CyVx4LV9N8/3pdQIiFsw4JF7DVfQTDcWCVKI4fWnVAslKWEByr7LHHfE78kdAUvzJtH5iY9z1IHNvnHN+5QLIQAI4JLvWANoVzdA830aZpU6YaFcbp1iroNwOmuqIaKU9y20mNkdFMZwGQ8Hw1bokg3xg6RdEi4bzfimxT5G4x7hlHjupUWEg1NJeRPGRRPOURkc65g8TJK8nxfUmkV3aYHnKCYjRVmymvbXAJ+3wy9/5kxwtwLWd8Fbwf4YeMJVr17crKoGQ2IuTCfagCK8A8OhGHp0tnopGykHl6gkG8t9TSVJRo
 3lj/+CSV
 q4oJXH/pLZnmjTrlVqROQFeX/y2ENp+gGqptskBX1ouQ5DXnwTezNyViCvFP9Y2LEFe1xzmsGW40QjGla4fhWYm/IjgmaEGrNDIjWyTYjmkOxgwnT6Do6sN0VKJ6ukiMCt3YhTO2OSmRdOxHIY2/PqURn4FX4E9HWXEuxSTso3BiR8IpXTpIKkKwYhTRP7/J2/mD0n4OS6o4Of7VBtfFTiUMbgsuuBhKrfwausMdDBINICshcVvTwBaiXqdwpvizccXdYQ7JiVieIgcNUg4duUE8jvDjzlJp+NBnde+pzGOYfx/6b6T4GlGDF8Gn8cm3aEFX+CQ2H1ySl4XKGAVz546qfN1zW5Yro+kaH8LJnzVvF3y4haUeNpK6aPEWUA9dXN/Po+dwfH+6XOCGgRNnQ3BC1n/hnUnHqtUYPmCshu/an0yRvWkN8EAaLH0c8NcgpmCsoFcjzkyvgH+VbzmmUsGgN8AK+iJmV5Dxw2/2o6nVwzjEGcxDqJktJiQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a Landlock-sandboxed task holds a pre-opened nsexec file
descriptor, sharing namespaces via NSEXEC_SHARE_NSFD or spawning a
child via clone3(CLONE_INTO_NSEXEC) switches into existing namespaces
without passing through security_namespace_install().

Wire nsexec_share and nsexec_clone in Landlock's namespace hooks so
LANDLOCK_PERMISSION_NAMESPACE_USE mediates sharing a namespace into a
nsexec and entering any nsexec namespace that differs from the
caller's current namespaces.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/landlock/ns.c | 63 +++++++++++++++++++++++++++++++++++++++---
 1 file changed, 59 insertions(+), 4 deletions(-)

diff --git a/security/landlock/ns.c b/security/landlock/ns.c
index 3d443599b16f..b5f0aa48a1d0 100644
--- a/security/landlock/ns.c
+++ b/security/landlock/ns.c
@@ -13,6 +13,17 @@
 #include <linux/ns_common.h>
 #include <linux/nsproxy.h>
 #include <uapi/linux/landlock.h>
+#ifdef CONFIG_NSEXEC
+#include <linux/cgroup_namespace.h>
+#include <linux/ipc_namespace.h>
+#include <linux/mnt_namespace.h>
+#include <linux/nsexec.h>
+#include <linux/pid_namespace.h>
+#include <linux/time_namespace.h>
+#include <linux/user_namespace.h>
+#include <linux/uts_namespace.h>
+#include <net/net_namespace.h>
+#endif
 
 #include "cred.h"
 #include "domain.h"
@@ -93,10 +104,10 @@ static const struct access_masks ns_permission = {
  * @request_type: Namespace operation reported on denial.
  *
  * Shared check for namespace_init (creation via clone(2), unshare(2),
- * open_tree(2), or fsmount(2)) and namespace_install (use via setns(2)): denies
- * when the namespace type is not in the domain's allowed set.  At allocation
- * time @ns->ns_id is already set even though the namespace is not reachable
- * from user space yet.
+ * open_tree(2), fsmount(2), or nsexec_open(2)), namespace_install (use via
+ * setns(2)), and nsexec_share / nsexec_clone: denies when the namespace
+ * type is not in the domain's allowed set.  At allocation time @ns->ns_id is
+ * already set even though the namespace is not reachable from user space yet.
  *
  * Return: 0 if allowed, -EPERM if denied.
  */
@@ -141,9 +152,53 @@ static int hook_namespace_install(const struct nsset *const nsset,
 	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_ENTER);
 }
 
+#ifdef CONFIG_NSEXEC
+static int check_nsexec_ns(struct ns_common *const ns)
+{
+	if (is_current_namespace(ns))
+		return 0;
+	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_ENTER);
+}
+
+static int hook_nsexec_share(struct nsexec *const nsexec,
+			      struct ns_common *const ns)
+{
+	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_ENTER);
+}
+
+static int hook_nsexec_clone(struct nsexec *const nsexec)
+{
+	struct ns_common *const namespaces[] = {
+		to_ns_common(nsexec->user_ns),
+		from_mnt_ns(nsexec->ns->mnt_ns),
+		to_ns_common(nsexec->ns->pid_ns_for_children),
+		to_ns_common(nsexec->ns->cgroup_ns),
+		to_ns_common(nsexec->ns->ipc_ns),
+		to_ns_common(nsexec->ns->uts_ns),
+		to_ns_common(nsexec->ns->net_ns),
+#ifdef CONFIG_TIME_NS
+		to_ns_common(nsexec->ns->time_ns),
+#endif
+	};
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(namespaces); i++) {
+		int err = check_nsexec_ns(namespaces[i]);
+
+		if (err)
+			return err;
+	}
+	return 0;
+}
+#endif /* CONFIG_NSEXEC */
+
 static struct security_hook_list landlock_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(namespace_init, hook_namespace_init),
 	LSM_HOOK_INIT(namespace_install, hook_namespace_install),
+#ifdef CONFIG_NSEXEC
+	LSM_HOOK_INIT(nsexec_share, hook_nsexec_share),
+	LSM_HOOK_INIT(nsexec_clone, hook_nsexec_clone),
+#endif
 };
 
 __init void landlock_add_ns_hooks(void)
-- 
2.47.3


