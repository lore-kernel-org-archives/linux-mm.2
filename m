Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E148606A33C
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWenxe3v
Received: by kanga.kvack.org (Postfix)
	id BF1306B05D2; Tue,  8 Dec 2026 09:46:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC8556B05D4; Tue,  8 Dec 2026 09:46:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB6FA6B05D5; Tue,  8 Dec 2026 09:46:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 35EA56B05D2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:46:05 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3B4C2140B70
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:00 +0000 (UTC)
X-FDA: 85521090480.12.5DA8887
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 849C340015
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:58 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fWenxe3v;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741158;
	b=yD/qZzm4G7arSC4MAHnkd5aNEZbLYjkb5T415W+kbZO/Rpj8RS0wfc2rqo+koT/qD9D+QL
	F+J5olCbCPHfIwe+yicMkbfKDueEnj+0p+cH04DmtniXX5zzf1t+JkHxJRCIdws7WR9hCJ
	yoJbVsTSH2TNUHDNO3oktugU5cLRKNQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741158;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aQawgbP1d7+5UN6XzYk+1VNCjWDpMH8ru9DwslprICo=;
	b=CG6pu0zh7g6mTVc0ChbWiCd/MdU6xRBXNDrEWuYeuVFTHFxihGLkNk9TAR9CP9JQH0npI5
	s3oOR4LQk/9PKoz6YOvtTT2sgN68UCf9kNDvREHIJdE8bSAfm5AKbdxyv8SbWXQzdNIjP5
	8xRNMEDat1WR1QNwwmoCuVgyLrXNCkk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fWenxe3v;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 217606260D;
	Tue,  8 Dec 2026 14:45:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1C4DB1F0092B;
	Tue,  8 Dec 2026 14:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741157;
	bh=aQawgbP1d7+5UN6XzYk+1VNCjWDpMH8ru9DwslprICo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fWenxe3vWp+x2s12kBZesI6exCNeVjlAccmZa/xi9X3MIRhkWytnJsl1pVCmilO3s
	 bDYEWXw1fLAchVB3tLu3gL0BaTwSwBigXzFMqLkNFjjo0GPyyAhQ3ulm6msCPTYKxp
	 Thp7a8m1vL1qhSXQeQ1qPRzFS37uFdNwPMl0KLKDw0CpCSrkmSDh1Okd/2LwiPSAv1
	 ejF4KUNvVyErZMuK2gFndBEaa0n3/uaZcRmKFMpFTpEmI/nHssGB4hsiyzXsS9jx84
	 jvzHqpQV5gtmekENfh8mCxPz0e+2rlLZL01ozYQrchsoax+wqITMyTCCLjRf1H1WXg
	 2MyVQoWsfH9eQ==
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
Subject: [RFC PATCH v12 12/30] landlock: Use the common namespace use hook
Date: Tue,  8 Dec 2026 16:44:42 +0200
Message-ID: <20261208144501.1176622-13-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: rzhemz6fzp1y1dgae4dk3trnqkmchh9n
X-Rspamd-Queue-Id: 849C340015
X-HE-Tag: 1796741158-382812
X-HE-Meta: U2FsdGVkX18LgGm55HBtO3hzHsCkwHClvSWm2SQogkKmQAG1n84rRuF+7IcSpgrqzZAOpi98n8vTIEr54oxlYHQqkab39okIF8uar0sPymuBCcdLzvqBbLuKh4H+4NpkDZcVrJrgKxX2NUi3X4iTrsQ9R+8KnHChi69Wk9bxFGgPCse9C72eLE9SdO4xoaRQXnB/+al581DuyO8YqnH2PTK00JtttSzAeICChineR/9keXWrSfEdB1cEZuLRS7qFUKc/UOYv4htK8qFGQpFSppzgFrlCrHuXMqRdzF7ANc/Y+dXt1/nwMi+pMTKo9ZtZC/7mgDUXP1WVcnGvatDPclpspVj2uNOTZ6jvn3qkmAuTLoHJ/inpEq/PXT7ncIiFPaZdjI7hknuQSyhwPYnA6USpnxsvUYSH3h+uENHgTCRs9x6ux2oxzUfdGdL5rBnBfMpFioOg2EbN4cOIb8RbnKVkqHFZgd5ck0/Seo93OSVPERDsDQ0jStNwoUFLOmn7XVz6x3GzCGW0nnjHz8Wdmw+byl5yEJLzuRS56BDGMPm1wteIhzc1S6lWEmMdarTrId/o1Q/kS8HqWn6+C/AUIkASErRq3b8faCcX9CFBx3/3OtY75a1X7F6F7/d/DKS3Ks5TU9hbQBvwNTs1CCl5xfeRJ11hZj3AU6PxiGn5N15VjNqC1go4+pcBiuz0QLZWPRcq7U7u6IZrz/4YdbPEmIT/9r5j3uLctifmrnxPQcHAi3sQu6sLxMoGNyNPGEXyvxi3ISXrnzqQJrAIwUzGaz4K70AeLe8PtVyB1z9kSJ5iiRstq4fZ/T8JiLXgANxQDJsNwRP+Gt7XftpNU20M3Dl5SB0c6A1AmkalfQUWyf+9HVOuostPWSBAx8k5/k2F7umGWWE96ScI2zJRkjPyWgtDJ4wHzA7pktXUPBvwGKvqvg1bOazlq5B1MC629IXD2YEc90vqy6Sp/jnKaHD
 yTIsf2eP
 hAMmB29ha9bJUlfup4UeScwaqxD3iGGTv0FRlwhMtcYZKwgwLANZmUOFr5ExRqxfMzklLW04RSLjhvyD8heComJEaniyWVO9QJ7ldwNeKJI/KqMcpthBX05/4OjEwTDjJ90FWSRYh4WtI6uqI8EmfZo7obzufEHpDT5sV4+DqQ2yXAIsIvh4C7ktyClJrbndZiO9r6euHVSxGZDBJ6WFLZrgUCHcvJxAcWKlrxwkhKD/Gr64xLMkfqSNzDyhX7N03KW5ICWLUV4bWImiSMmTYrBPB6zAezJuUUygVDKqswGKhky+VVClu8vc1EhsEb2Tlm9SENWPhk4gsi2/mzuXwU/2QkI26YG/sDX9JUq/Y7yCSW4cHaGb3Ec8CTjy6dHitvIjvoGDX6/QDQSFaSNOM9zwGK+dCEC6o1jKtVeIShQcJWa1IiASN1jk5LZbDfgAvEU2CVtpUDbxB/Aq6DXIT6lFOs7l7PaNq4Jax5XGXImP1i/Eb1ByxG0k21w==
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
 Documentation/admin-guide/LSM/landlock.rst |  3 ++-
 Documentation/trace/events-landlock.rst    |  5 +++--
 security/landlock/ns.c                     | 16 ++++++----------
 tools/testing/selftests/landlock/ns_test.c |  9 ++++-----
 4 files changed, 15 insertions(+), 18 deletions(-)

diff --git a/Documentation/admin-guide/LSM/landlock.rst b/Documentation/admin-guide/LSM/landlock.rst
index a79912e8a684..12d1564cf82b 100644
--- a/Documentation/admin-guide/LSM/landlock.rst
+++ b/Documentation/admin-guide/LSM/landlock.rst
@@ -73,7 +73,8 @@ AUDIT_LANDLOCK_ACCESS
           :manpage:`open_tree(2)`, or :manpage:`fsmount(2)`, or joining via
           :manpage:`setns(2)`);
           ``namespace_op`` is ``create`` for construction or ``enter`` for
-          :manpage:`setns(2)`.  These values describe semantic namespace hooks,
+          use of an existing namespace, for example through :manpage:`setns(2)`.
+          These values describe semantic namespace hooks,
           not exact system calls.  ``namespace_type`` indicates the type (hex
           ``CLONE_NEW*`` bitmask), and ``namespace_id`` identifies the namespace
           object.  For a denied creation, the new namespace never becomes
diff --git a/Documentation/trace/events-landlock.rst b/Documentation/trace/events-landlock.rst
index 0647a87677a1..c04678717c31 100644
--- a/Documentation/trace/events-landlock.rst
+++ b/Documentation/trace/events-landlock.rst
@@ -189,8 +189,9 @@ a member already present still emits an event.
 ``landlock_deny_permission_namespace`` reports ``namespace_op`` as ``create``
 for namespace construction, for example through :manpage:`clone(2)`,
 :manpage:`clone3(2)`, :manpage:`unshare(2)`, :manpage:`open_tree(2)`, or
-:manpage:`fsmount(2)`, and ``enter`` for :manpage:`setns(2)`.  These values
-describe the semantic namespace hook, not the exact system call.
+:manpage:`fsmount(2)`, and ``enter`` for use of an existing namespace, for
+example through :manpage:`setns(2)`. These values describe the semantic
+namespace hook, not the exact system call.
 ``namespace_type`` is the denied raw ``CLONE_NEW*`` value.  For a denied
 creation, ``namespace_id`` is allocated for the new namespace, which never
 becomes reachable, so its ID is not directly visible from user space.  For a
diff --git a/security/landlock/ns.c b/security/landlock/ns.c
index 3d443599b16f..92b94376757b 100644
--- a/security/landlock/ns.c
+++ b/security/landlock/ns.c
@@ -11,7 +11,6 @@
 #include <linux/lsm_hooks.h>
 #include <linux/ns/ns_common_types.h>
 #include <linux/ns_common.h>
-#include <linux/nsproxy.h>
 #include <uapi/linux/landlock.h>
 
 #include "cred.h"
@@ -89,14 +88,12 @@ static const struct access_masks ns_permission = {
 /**
  * check_ns_type - Check namespace use permission
  *
- * @ns: The namespace being allocated or installed.
+ * @ns: The namespace being created or used.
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
index 52206ad94eca..6431116c73a0 100644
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
@@ -1358,7 +1357,7 @@ FIXTURE_TEARDOWN(setns_cross_process)
  * LANDLOCK_PERMISSION_NAMESPACE_USE denying UTS, the rule-based check applies
  * regardless of which process created the namespace.  This fixture exercises
  * only CLONE_NEWUTS; the same enforcement applies to every namespace type (see
- * hook_namespace_install() in security/landlock/ns.c), so per-type variants
+ * hook_namespace_use() in security/landlock/ns.c), so per-type variants
  * would not exercise different code paths.
  */
 TEST_F(setns_cross_process, setns)
-- 
2.47.3


