Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 688F1606A68B
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYd25PH6
Received: by kanga.kvack.org (Postfix)
	id C4C4A6B05BE; Sun,  6 Dec 2026 23:41:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BFD0E6B05BF; Sun,  6 Dec 2026 23:41:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9D316B05C0; Sun,  6 Dec 2026 23:41:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6D8C66B05BE
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:41:43 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B805AA08AF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:42 +0000 (UTC)
X-FDA: 85515938844.17.F31B136
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0F4A6120006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:40 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gYd25PH6;
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618501;
	b=ZoQshvpWdbOep4+qnL3YN3W/EAnBZIgVpXFVYYpE0T1C/DiNMIURmk6MskR8oh7zHJn10y
	u9/0u7NmPKFV64zDiiI1h7e6RKpAtOqQW5uIZuUcOvVWcY7NSnNfjXtkv5JrDB7OA7ZsZK
	0a3CiMDvhMOS3j9KNNc88R35nmxJLhg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618501;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ce7UtxtVecDScK9A8H4uu/iUZMeth+ndBTK8iwKeKrI=;
	b=KZ1BfbEbpW5Rk85w61LQfDq38ZFMpbt9hqaGuY/Mn7surP5G6e6///75HxSqI8plJMPg4T
	57wRRJ9UfUA9H0H+rcrG4uZjOHylWlsjxFP7sqC9fzD48RayMCZKGoxKaDjJUF+2EEQhHp
	vxfI9yxvYBKqwKVqpbUObhPZDYzHiT0=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gYd25PH6;
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 5819D436FF;
	Mon,  7 Dec 2026 04:41:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8992E1F00A13;
	Mon,  7 Dec 2026 04:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618500;
	bh=Ce7UtxtVecDScK9A8H4uu/iUZMeth+ndBTK8iwKeKrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gYd25PH6+L1IhRKH8ftGDUmQAs3JOwc5ELm50RCdulLMUYOAD/LB0r5JKDcBpAJzz
	 QfnZFeg76NivZeMKjL8Z8A6bi2jqDfrO+1PX/KAs/5lYC+WQb8GHR2wuSXCFZ4Wral
	 zY9mS+PXE6ThfTiEJRKGv6oiu4thI9VASBx1m6PooFA9PZQySrB2MO+fVGNzgXLfhR
	 kkdIVX001GQlHQ9V9Y9hf3CCY8yYFPUIkZpjvNCthjAv9vzsU7pj+M/llD79Lo3v9K
	 oz78qMKi1Z+g0xv49ObjKFhqUXlklNalLxdvkpfNTRFaEF7CasbMyuoxRxxOj5ENCM
	 cZ+kIYrsgOOTQ==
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
Subject: [RFC PATCH v11 11/29] security: Add namespace_use hook
Date: Mon,  7 Dec 2026 06:40:24 +0200
Message-ID: <20261207044042.3902629-12-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 0F4A6120006
X-Rspamd-Server: rspam03
X-Stat-Signature: y3kxrkcaq6hbxhomdk3gnsyd8fop66h1
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618500-766069
X-HE-Meta: U2FsdGVkX1/hSc9bSPn5qvgaHEyoJkp9K7h8a6KqhpnxbqpPRMhE8trTjRW4D2W7KuIvn93Rbb2McGIq79AqE5JNsgcb238URv2Lf+Nkn1xZKBbAH6+8hef1yXj5T+QIL0YXxqg9fRgrxHrhvGHNhf2srcl34Jyy5mzH/YTd1gfv7lUtxUMujQSmfRzlGyuAeR3zDPQLswIs58A0VI6oFxeTRZeEYBxU5QF4LYQYt6fysq68BSA99QB4BMuZprH3x6XKDCBzDNqhs5wtTn9BgSfkvsihvQ2mmny+KKlpzw2lnkcb7q4FWFcCwYKg5K1TO6ROlC152A2nzGYXk+i05gZTLq6K8nEIRKmLUl/XetBAkGsDd9Rk8YUNpIjo3Gc1HXXsvAnEbusIxpmDI4MifjVjfhowrClDFhlCR0LICPUVx/idmGNTkJyn2NjW+JrPBa1yA5zberQLYvmeKLOW2Czf5h9j6PqlFMFh3Yrwgk5kn1QoblQmTxyLbDC8qyYgyHVQf6tWDV4gS7eVykwsruhb3jDHO5FIknRsXuivdqBtjfSpDql7GsAhCY4S/om9ueBoEkQNL6+GvVV/UOEjkfwougN/omgTG6zHXLPTfzS2ZMNeHqwLZPBHzkUCQm+X9vfhAkxQtknB1V5Gjxr+VEV9lU8xFa72g4yd83vyAs4eN/K+Q9oC9NSJ7kriCfKHixFuCqE/AV94mFj9oFQ+U8pcGfKWadPaC3TBgO9OS8U0HrKs6KsF5WvUAzK34ERB7ZoQIIXQR1Cewp9Y7QH+Na2obrNzdFxzK+RCD0ZInxCqH+n2K5pYjAinpX1j4F5AA8UhlJglz+1XHyRKBqYRsiDK3cbsOk1wy291+OrQoO1xlG/72lAu3t/xFmqPFAzej8XfRvMoRnVJM9uyxCjZW4a8cDehXxNvrYBhVmRSwtgxTgfbQ/Zx2ijXFmvtHO35Mp0TgIe6vukU/WV7JJZ
 2CuIRDjR
 qfix6PrtCtYI1sYmZYjOwAZVHHeyopFEzhviaN5+uw1XOx8LkOTTPs6MIU1H/zdZOPAgqm9Sf2Fw7525/j/6RZ5I5oRTKexbPPi8WYwOQHxQ1YogEuqCxsWeymYS//HQYgZPAAMo9Nfz8S3JKvNHPtXO/FyoB+UY4SpELWVGB60FwqHjjgPoA+jieKriGN8oeArSvLtV5iuxwleLi5jRIcer73GpQF+xwohvvv2eBWaIWiY+XJS68A1QbfEcQc9m1fW1mP4x1zFS+ZBbr3bQuZOEl3GGGJw6DXqnjEIcZBW4nBNObk6cDsAavLF+op/jaV5bkm5A7tjheeJ2mr5aYM+dgNWUlDmWlPuPz4QApvezv8HKjK2z0oUPGqjxCMTxiLoxeNRR1nGe7kNN7GuDPgxVJAfBBi8+x++/SD5iy6DdKwHtL+zo3D3ReV+XQimX6X6LQUT8zsTqdnfSBjIjV8jWlpYCWjaV6FB9IC+iLMsD6UMMW/jJn1V7i75qX8gOMSLmHUEWpOD3FhpPJAVQSYQvIooVA/5adXyMq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

namespace_install is called only from setns() and receives the nsset
being configured, so policies cannot use it to mediate other ways of
using an existing namespace that do not go through setns().

Add a namespace_use hook that takes only the namespace, call it from
security_namespace_install() before namespace_install, and mark it
sleepable for BPF LSM programs.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/lsm_hook_defs.h |  1 +
 include/linux/security.h      |  6 ++++++
 kernel/bpf/bpf_lsm.c          |  1 +
 security/security.c           | 20 ++++++++++++++++++++
 4 files changed, 28 insertions(+)

diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
index 005a350681c3..8ab37fead906 100644
--- a/include/linux/lsm_hook_defs.h
+++ b/include/linux/lsm_hook_defs.h
@@ -269,6 +269,7 @@ LSM_HOOK(int, 0, userns_create, const struct cred *cred)
 LSM_HOOK(int, 0, namespace_init, struct ns_common *ns)
 LSM_HOOK(void, LSM_RET_VOID, namespace_free, struct ns_common *ns)
 LSM_HOOK(int, 0, namespace_install, const struct nsset *nsset, struct ns_common *ns)
+LSM_HOOK(int, 0, namespace_use, struct ns_common *ns)
 LSM_HOOK(int, 0, ipc_permission, struct kern_ipc_perm *ipcp, short flag)
 LSM_HOOK(void, LSM_RET_VOID, ipc_getlsmprop, struct kern_ipc_perm *ipcp,
 	 struct lsm_prop *prop)
diff --git a/include/linux/security.h b/include/linux/security.h
index 9c8f8da83251..bcfc6806413a 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -550,6 +550,7 @@ int security_create_user_ns(const struct cred *cred);
 int security_namespace_init(struct ns_common *ns);
 void security_namespace_free(struct ns_common *ns);
 int security_namespace_install(const struct nsset *nsset, struct ns_common *ns);
+int security_namespace_use(struct ns_common *ns);
 int security_ipc_permission(struct kern_ipc_perm *ipcp, short flag);
 void security_ipc_getlsmprop(struct kern_ipc_perm *ipcp, struct lsm_prop *prop);
 int security_msg_msg_alloc(struct msg_msg *msg);
@@ -1457,6 +1458,11 @@ static inline void security_namespace_free(struct ns_common *ns)
 {
 }
 
+static inline int security_namespace_use(struct ns_common *ns)
+{
+	return 0;
+}
+
 static inline int security_namespace_install(const struct nsset *nsset,
 					     struct ns_common *ns)
 {
diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..d24fa8952c79 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -404,6 +404,7 @@ BTF_ID(func, bpf_lsm_task_setscheduler)
 BTF_ID(func, bpf_lsm_userns_create)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_setintegrity)
+BTF_ID(func, bpf_lsm_namespace_use)
 BTF_SET_END(sleepable_lsm_hooks)
 
 BTF_SET_START(untrusted_lsm_hooks)
diff --git a/security/security.c b/security/security.c
index c93c94103d2e..edef3bb3b939 100644
--- a/security/security.c
+++ b/security/security.c
@@ -3431,6 +3431,20 @@ void security_namespace_free(struct ns_common *ns)
 	ns->ns_security = NULL;
 }
 
+/**
+ * security_namespace_use() - Check permission to use an existing namespace
+ * @ns: the namespace being used
+ *
+ * Check permission before allowing an existing namespace to be used, such as
+ * by installing it via setns(2).
+ *
+ * Return: Returns 0 if permission is granted, otherwise < 0 error code.
+ */
+int security_namespace_use(struct ns_common *ns)
+{
+	return call_int_hook(namespace_use, ns);
+}
+
 /**
  * security_namespace_install() - Check permission to install a namespace
  * @nsset: the target nsset being configured
@@ -3443,6 +3457,12 @@ void security_namespace_free(struct ns_common *ns)
  */
 int security_namespace_install(const struct nsset *nsset, struct ns_common *ns)
 {
+	int ret;
+
+	ret = security_namespace_use(ns);
+	if (ret)
+		return ret;
+
 	return call_int_hook(namespace_install, nsset, ns);
 }
 
-- 
2.47.3


