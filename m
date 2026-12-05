Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7AFA606A332
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdYP13bA
Received: by kanga.kvack.org (Postfix)
	id 7B1F56B05DB; Fri,  4 Dec 2026 22:28:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7628B6B05DC; Fri,  4 Dec 2026 22:28:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 602AA6B05DD; Fri,  4 Dec 2026 22:28:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 233C26B05DB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:28:22 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AEF69405C3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:28:21 +0000 (UTC)
X-FDA: 85508496402.17.CB98B2D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 30B0D1A000D
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:28:20 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UdYP13bA;
	spf=pass (imf19.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441300;
	b=AHzpZZDRytGGNdEyAgD37v/n3CptqTHHbRdk/mgfjQGCDwLu4341LejQtVbrgyz0O9BOqv
	Lh2ztFgwtxNF/uu3MXY+/e/oEcfFVkwFx5Wmdl4sJQp2/HPU72ETCjR3OAPKxtnAm3ukZu
	Qw1aG+IhRYVN0sjANAhQLpPSd1Fzn5s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441300;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kWqp3VTb0MLF3FJyKNP713srnxvpacsV/m/BoRWwxMg=;
	b=M2zSRh7pXQIuMUG5qPTpaQEtv4Qf9MQH5GanxFBD5pThYBR8Trz7N5hY1cKCwvgeAz+7G5
	fLHan5S9QRKQuvwKpW15l9/zIrvPrDM+LZHj1mIXviBYnQ7yOymozjEMICo/3yhlsjXN9+
	djEXMlHwWcDEhuYPr+JbYsreFO+Wbls=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UdYP13bA;
	spf=pass (imf19.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id BC1A961B1D;
	Sat,  5 Dec 2026 03:28:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id ABCEE1F00936;
	Sat,  5 Dec 2026 03:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441299;
	bh=kWqp3VTb0MLF3FJyKNP713srnxvpacsV/m/BoRWwxMg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UdYP13bA5cJku2JzN9lZ2cMS1vXljONVYUTs+HPj4PMqIqIh/dS8YkKn7m6eGw9Tn
	 0gHbDTHTMR7HLxRIaa1eR4U6AQiL2HM4YCimKTwSB15rSlFJMaJmqH37tFQ0AcbSQp
	 jl6lPM4LYeUdPqvAe4ntKUoDiau051ZuTcPeCpXDzI9qdvA0JhMc1IeeWlvYf2LJqY
	 e5HPpFEjprnRbypL6jvoX5AklcSHGSGFu4h7OIIPqIIOpnhxcEppAwmihWTdc9KaSA
	 3ltcRYQ4mlIsXir0QcwIowGIC6O/IbBM2rIF74sNSWYsBzC5AmQWN4OWF+o+0HQfEW
	 Z4JXapY7s/49w==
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
Subject: [RFC PATCH v10 23/28] landlock: Enforce namespace use restrictions on run
Date: Sat,  5 Dec 2026 05:26:28 +0200
Message-ID: <20261205032633.1702772-24-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 30B0D1A000D
X-Stat-Signature: ndj7cn4jsb4j6zib96z7k5a6sgkxrmgd
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796441300-93083
X-HE-Meta: U2FsdGVkX18lv4ceYqJxNCCx1OV4htfGwuANVmDTshMY6EuTb3SnUi4UjvbeiMOTOxch69mS7XdXjNDNxwSp/2USW0Uxkc2ksgb7TMlq2fKlafBH1jZuj0JWO6C2YO7xnYGQ/nrkkFZYRIZmjKprXw5aZ3Wr4CC1/aCzmUoKM/bNoLWYyhmUFCmYe0Zpy3X/cWj5gZQLbc+aU0XYGLTw0lh1KA9L+boQKsf+iRggF0hL3xHfR3/Rb7/F5+Fg4qDXnIajJr1qkyXxFBCAHgCEF5QRWHVGepEs8ETrJMSUmvAE/K9Rg5dC953WUGCw2yKGpRifbgiG38W83SM0zUEw56n1GuaNOrKHQNBZPalBu8fEBFk/PUF6G/b5espagkeko6f99qO5KuGUJWBE4Sgl6o/R9l3ZMCsjlS0CyVMWOjzwP/KzeldSRQL2rVJPnHwMpMEuvzq33YdEHytb4iLxfDKcLDFnt+EnZZDAbM0fXee/h6ZC+1t2+s/l1KzVugrC7R7gmHngXmMpE46nA56w+gUgMzI9MZmBfq8QOB6XMU7QBBMRUxfnBSG/e2SNdlYdLecN2tNlSaHRh+OT80RIyW296mdbcq5sf0UUGQ1Byieqv+hDQ9lXVFz2FEFDQ33cDdk0K4ysYLEOUie5r0eEdn4Kw06mZ7iNP7HzBpRJ6VVip6M499WUYsu4QQIP6jhCIp2LzrvIUPQ2Lo5r1fQHyQm2qIAqg2WEO5m6YHgwBHClkXZn4Sfn7JcXW02iqpH08by+MQZR1dv2d5tq0DOrFy02ljqqn0o/rLXd4psOSyzX2VA1MXY4YfgL27SlVmpMTfrpZAZEMXpxQNMXKXLW9WNBciXT1K0d7cPF2x7k9hzUKJaRk0P2HbqqoYd4dDLOmy1YxF+zPw6o8NuuvxsztXq3pNF5kaPI212BdN+bRB2KxWtAgcjEiLfrQ4ZNyNaUN2/Vao35rslUPUJDghe
 jNFPJUqO
 LX4HEiekRYnTe3co8fQdVVsk1Ffjn12pgwOY2WEsEau0FrH0P176s18G4W9AsdjWAJ3i3VyomVG9XjyyBAqncSmufcLrsGLCPgCRwaQKDdYPntR/T/HVhhs6Lg9e21/ZGHxPbi+hS4KliDs9TJTsMlviBsxFhtHp8BMFBN9mr/e8anBaz1EA7kCEDhIsSFkH7O6fDFfrDUYW33BwtHNcwn9NJZ/0m8+USbRKHpUhGOYgQombKRPcDaxR+Cdw09fn8IAmanLGdjn+OZHPJaLUgn+r8weRJxMKHV8sPxMBCoJAxxxA91hSAnquC95K6BKQAEHDmpdXvd3fyjFtfjGPT9DYADnHvEjqr3kUUDKKSHl42W2kA+971PHxxDC/L5Z8gxudJQWnDLCLPLqJwQHO2HkXChDUklSqZatitoUBfW30CDcb1TNzwnX/0193V65r8oEZv9suFcTLIQddETEKezqoEMmj5KpbJN39iHlKIreNrO2m48wZUM3SCrA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a Landlock-sandboxed task holds a pre-opened run file
descriptor, sharing namespaces via RUNFD_SHARE_NSFD or spawning a
child via clone3(CLONE_INTO_RUN) switches into existing namespaces
without passing through security_namespace_install().

Wire runfd_share and runfd_clone in Landlock's namespace hooks so
LANDLOCK_PERMISSION_NAMESPACE_USE mediates sharing a namespace into a
run and entering any run namespace that differs from the
caller's current namespaces.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/landlock/ns.c | 63 +++++++++++++++++++++++++++++++++++++++---
 1 file changed, 59 insertions(+), 4 deletions(-)

diff --git a/security/landlock/ns.c b/security/landlock/ns.c
index 3d443599b16f..5851195e31f0 100644
--- a/security/landlock/ns.c
+++ b/security/landlock/ns.c
@@ -13,6 +13,17 @@
 #include <linux/ns_common.h>
 #include <linux/nsproxy.h>
 #include <uapi/linux/landlock.h>
+#ifdef CONFIG_RUNFD
+#include <linux/cgroup_namespace.h>
+#include <linux/ipc_namespace.h>
+#include <linux/mnt_namespace.h>
+#include <linux/runfd.h>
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
+ * open_tree(2), fsmount(2), or run(2)), namespace_install (use via
+ * setns(2)), and runfd_share / runfd_clone: denies when the namespace
+ * type is not in the domain's allowed set.  At allocation time @ns->ns_id is
+ * already set even though the namespace is not reachable from user space yet.
  *
  * Return: 0 if allowed, -EPERM if denied.
  */
@@ -141,9 +152,53 @@ static int hook_namespace_install(const struct nsset *const nsset,
 	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_ENTER);
 }
 
+#ifdef CONFIG_RUNFD
+static int check_runfd_ns(struct ns_common *const ns)
+{
+	if (is_current_namespace(ns))
+		return 0;
+	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_ENTER);
+}
+
+static int hook_runfd_share(struct run *const run,
+			    struct ns_common *const ns)
+{
+	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_ENTER);
+}
+
+static int hook_runfd_clone(struct run *const run)
+{
+	struct ns_common *const namespaces[] = {
+		to_ns_common(run->user_ns),
+		from_mnt_ns(run->ns->mnt_ns),
+		to_ns_common(run->ns->pid_ns_for_children),
+		to_ns_common(run->ns->cgroup_ns),
+		to_ns_common(run->ns->ipc_ns),
+		to_ns_common(run->ns->uts_ns),
+		to_ns_common(run->ns->net_ns),
+#ifdef CONFIG_TIME_NS
+		to_ns_common(run->ns->time_ns),
+#endif
+	};
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(namespaces); i++) {
+		int err = check_runfd_ns(namespaces[i]);
+
+		if (err)
+			return err;
+	}
+	return 0;
+}
+#endif /* CONFIG_RUNFD */
+
 static struct security_hook_list landlock_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(namespace_init, hook_namespace_init),
 	LSM_HOOK_INIT(namespace_install, hook_namespace_install),
+#ifdef CONFIG_RUNFD
+	LSM_HOOK_INIT(runfd_share, hook_runfd_share),
+	LSM_HOOK_INIT(runfd_clone, hook_runfd_clone),
+#endif
 };
 
 __init void landlock_add_ns_hooks(void)
-- 
2.47.3


