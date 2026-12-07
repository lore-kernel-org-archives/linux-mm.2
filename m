Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F132C606CF90
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkChCLcK
Received: by kanga.kvack.org (Postfix)
	id D36686B05BF; Sun,  6 Dec 2026 23:41:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC0B16B05C0; Sun,  6 Dec 2026 23:41:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B880E6B05C1; Sun,  6 Dec 2026 23:41:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 69CB96B05BF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:41:47 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 94D7F1208CA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:46 +0000 (UTC)
X-FDA: 85515939012.15.BDFF295
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id E10621C0004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:44 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SkChCLcK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618505;
	b=cg1woxOw54g7L9xLaz1sq6tLdJ+kJeHIdbEYpv6nQT/pB9HH/z4s6Z4RqlbK2GS6LTvUHu
	vwrIwtohVT5Z/DzGhKJUDWwnQdbpJ2B0s0GjouVUua5z1wrZfIT9F10R9hNw520PqhVsVe
	kMRq67rZYYbBgQTlJN9IiZiEipfiInU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618505;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JGcAxv3B4Ukf6aB19bcdEvZ73nOfYRZM6r8gQKkn178=;
	b=w2Ues1GyYiEzJD8d+dbv0XUErHrBUXybocrUisQY4gWGaXX61YOK2dlPm7OW+Nb2gE8pIo
	4laPcwmYL1Qn0nsDsgM2iLQVgKzhXkyoduuK+oOtdgUd36351hxMyL7uKrsZLjk37fJe0B
	0ad2+tW58332/igHlDOKjMYt9U4tEzI=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SkChCLcK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 35213450DB;
	Mon,  7 Dec 2026 04:41:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 684AE1F0093B;
	Mon,  7 Dec 2026 04:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618504;
	bh=JGcAxv3B4Ukf6aB19bcdEvZ73nOfYRZM6r8gQKkn178=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SkChCLcK97++shvSZMO/3aWW+rjzgCnbiFs5RmRJhyEd67DdJMDOGM9v/1c/pxeCn
	 nQ3FMKGnfx2Uvu14oGnudcq/OkJ91DDHxMEBG4ZFQDCh8BLDX1JrXJBSRiJIuoL7TT
	 ld1Jx2SKfaedMrqOzRvDAEsD8qB7seUv15Rdlst9ctgwoxhGrVfe2gsp+8JLGbyhHe
	 CPk/L6E09kjsz+ZCQz5VDlHJUB2WRLjH1jV/eYTLHobm8mO+p4HxG6Gr1pUwAKtqrq
	 WpeCR6q1WK7X7U0tzBAFKVFQmN0eyh+l8jTXWACzZJIe0XWdRs0HPeFYy49AnjgvED
	 xvrfEn/vSKAcw==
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
Subject: [RFC PATCH v11 12/29] landlock: Use the common namespace use hook
Date: Mon,  7 Dec 2026 06:40:25 +0200
Message-ID: <20261207044042.3902629-13-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E10621C0004
X-Stat-Signature: 4hdks5eii8eicza6heh55n6ogo6ysshh
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618504-293924
X-HE-Meta: U2FsdGVkX1+CyL7TS5VrjdCYlZcCrtgV9vWQ914d5oemOXns3h6i75R4NsIdX8+/KcagijuHfi0kzYzIwUeswwY5AvWQh2puVhwuOAfR6JsXW1OynPcvb4J2LTFVWEerWegEoGT2V8fnKwwvuCmN8bsJP1G6cwpa6MHbQDzzD+T/H9ImeTKAv3ZBnXc6DDbeEZxn1GRXRBPeiFdcKNfjqdutYE9IOADptgoWw/tTjITpwyPsw7mWztefSJyLefxDzjbX0H2RdAR5+4E8/iu0SKusP4wcfYEhh0Vks0FBaDW+Hrx4p2wkwgR8DYGDjKMz1G99S1NJqrTQ9oWaWnGyomu68htU8QgPdnnbFrtf00GBIKEsr997KoGleceD/eMMx4V1nP59PwXH/geVBYQMGob8dqn9D6w/TRpaytQ+Ww4fBxvgtpSEtm81HNjBdWcA6uTPI7kJfHxP7J2AH8ws0u8FMldUAxsju0Y/siu0NwBcRtJzRtWkPmce6W70xixt2MpbgeZ5QbHriZmPVhe+AjSquFM1cQrHfKEdvlrGiQgQvF6p5/Y9W/YJisb7WGS5zwTOTDIUs1gSyJo0VEiA9ZHnzDqWWQCMtSvKEWU7Vf/PkGd+wp2Nl9pLGHjm87B8CkBcD0Dpp7gUwpxcnadhJEPozW3bQOf3jgU5HV9J4iakL0O4jVULEbWkqPLfuyN7O+chQmdsBvlUUIlr0W2/UOJbGOFmKdjRh5a6WUSV6I5y6Eq6VcyyG3kTUI46DgyvDgqh8ro06osGa59nbvL8nAXOLF9pqWs2urQ+Gk8m20Ey/UcjXV2RO1C1iYvcJQJD4qXy4j9tFRxr9vXuV10TLJmRtU+FwY+msswUzaDz4LoJPzY/WR0fEblPTJMUcJkYn54Nrg4gkFjVJRG4/ojd3FgU3AjDSQN9A9/HWgw+cMt8AANhlxVy0HSkksQulfc4/2eARxmxwa7Y9oqg4Kd
 xk5V2Rfn
 61welSi3bfHy9U5+srVd5cp7QTxvXefimeSOlU+8qM4/IFJ4Ds5mvmUVyFEwzTn6VdnAJ02CSo16A+fbHkWbxc8S0OUl4nsU1ICrut0lfXBUO7nMp5R/vLLd9tI8SEBf2RFqHaPcylKqNg34iWTajSBe/8R38B1gdDZ+c8sJPqebHikhFTcAs5a55sOFNEwwx3dm4wB8IZa1qFsgtsuqv0Sm5qWd5szwOfB748PhKwbKCV0k8nNkmA/SXL1/Y8h75Fi4Ioo+MTWy4H6xH4U2NkgB2M/qLNXtlGJA/ADPo71l/GYDjtUnVzTBQ9Cu5Gpe6a3kB++H4zsPJ11ejAqOERWy+bQcbcu8utc50MGvE+OkJxZMflbXhwDRPdA6qb2xHySNmAWr0gBI0d2aaZw7iy37IvVOxFdCOTe4tgvjIg+lMg4V6dqbOVS1VutaBuSWdX1NJgFH97xJrCpBBOUq0/CYqKnV2Rd5zYFDY9YXz5rCuzOR2lwSyzH9PkvAHIHOLXzxYtvqwSGuEnz5BC+iDjl5TPw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Landlock checks namespace use in namespace_install, which covers only
setns(). Move the check to namespace_use so it covers every path that
uses an existing namespace.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/landlock/ns.c                     | 14 +++++---------
 tools/testing/selftests/landlock/ns_test.c |  7 +++----
 2 files changed, 8 insertions(+), 13 deletions(-)

diff --git a/security/landlock/ns.c b/security/landlock/ns.c
index 3d443599b16f..44999f21e163 100644
--- a/security/landlock/ns.c
+++ b/security/landlock/ns.c
@@ -11,7 +11,6 @@
 #include <linux/lsm_hooks.h>
 #include <linux/ns/ns_common_types.h>
 #include <linux/ns_common.h>
-#include <linux/nsproxy.h>
 #include <uapi/linux/landlock.h>
 
 #include "cred.h"
@@ -92,11 +91,9 @@ static const struct access_masks ns_permission = {
  * @ns: The namespace being allocated or installed.
  * @request_type: Namespace operation reported on denial.
  *
- * Shared check for namespace_init (creation via clone(2), unshare(2),
- * open_tree(2), or fsmount(2)) and namespace_install (use via setns(2)): denies
- * when the namespace type is not in the domain's allowed set.  At allocation
- * time @ns->ns_id is already set even though the namespace is not reachable
- * from user space yet.
+ * Shared check for namespace creation and use. Denies when the namespace
+ * type is outside the domain's allowed set. At allocation time @ns->ns_id
+ * is already set even though the namespace is unreachable from user space.
  *
  * Return: 0 if allowed, -EPERM if denied.
  */
@@ -135,15 +132,14 @@ static int hook_namespace_init(struct ns_common *const ns)
 	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_CREATE);
 }
 
-static int hook_namespace_install(const struct nsset *const nsset,
-				  struct ns_common *const ns)
+static int hook_namespace_use(struct ns_common *const ns)
 {
 	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_ENTER);
 }
 
 static struct security_hook_list landlock_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(namespace_init, hook_namespace_init),
-	LSM_HOOK_INIT(namespace_install, hook_namespace_install),
+	LSM_HOOK_INIT(namespace_use, hook_namespace_use),
 };
 
 __init void landlock_add_ns_hooks(void)
diff --git a/tools/testing/selftests/landlock/ns_test.c b/tools/testing/selftests/landlock/ns_test.c
index 52206ad94eca..8baced1cd794 100644
--- a/tools/testing/selftests/landlock/ns_test.c
+++ b/tools/testing/selftests/landlock/ns_test.c
@@ -768,10 +768,9 @@ TEST_F(ns_create, clone3)
 }
 
 /*
- * setns exercises the namespace install path: validate_ns() ->
- * security_namespace_install() -> hook_namespace_install().  This is a
- * different LSM hook than creation, so it must be tested separately for each
- * type.
+ * setns exercises the common namespace use hook via
+ * security_namespace_install().  This is a different LSM hook than creation,
+ * so it must be tested separately for each type.
  *
  * Mount namespace setns requires both CAP_SYS_ADMIN and CAP_SYS_CHROOT (checked
  * by mntns_install), so the allowed variant sets both.
-- 
2.47.3


