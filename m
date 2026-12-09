Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70BC3606A6B4
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4BK896o
Received: by kanga.kvack.org (Postfix)
	id BB4646B05D2; Wed,  9 Dec 2026 09:54:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B16786B05D3; Wed,  9 Dec 2026 09:54:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 991186B05D4; Wed,  9 Dec 2026 09:54:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 780E76B05D2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:54:02 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1D28CA7F1A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:01 +0000 (UTC)
X-FDA: 85524739482.23.CD833F5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 6093C8000D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:59 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h4BK896o;
	spf=pass (imf30.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828039;
	b=NoDTfmDlWtWgajh0RXHVFnWwqKA3Y6Ed8mPTMBOiSk5JmoXccAE3frAtU6wR9uTY+nYm/X
	fDDardfwki705sAzHwM2BcSQKE0Reov0twKamDhUdLJJjg7z8TNyw5F86z+SIbrq5M//x/
	hypTq7z8rGW2MYBX+wJ+fK933MdCP1A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828039;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LiEuh5HMI2UB3v6CorK0Ur193poIfgyxmhak/Aw4FC0=;
	b=Ye/fcQoCUNdZ7FKR1s0MgrAaeNWG7I6xt/T9w1AnCo2A2i8SqoJm2Pbxpk/ftvhsYwVPAa
	RGgOZIevr9pWflQjA+GI58hOPYbsqTU63JusYXCFpB9YuabaFJoBxqXYOPYHvGg7nJlHIQ
	Qp41+OjPis6PzrOGrKJf60p3y0hZM6M=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h4BK896o;
	spf=pass (imf30.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E6C6962558;
	Wed,  9 Dec 2026 14:53:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA95E1F00A11;
	Wed,  9 Dec 2026 14:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828038;
	bh=LiEuh5HMI2UB3v6CorK0Ur193poIfgyxmhak/Aw4FC0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=h4BK896o0tYt8ChN7KZOSk4/wvx0jjUdXWI2vA4qz1B/0gKl9MnN0e1RAnH/kVLKE
	 tm8+GPWaxvaa9yg0hDXrCT3fJYzk4CSVwhtobE+1KXXraTMEmHrNomLOJaUu6147Ix
	 gItx7V6D8oCLqP/dXHKsHPTSJGOBqxFQpVYe0lbS71yDPiyr3loAzDoXXInWkDM1bv
	 BjG5B6bzu7TZj9MOnPCmIssYErWD5y0EIeJY8qheWY1vqjayv4OlsZoNS0NzGse0jt
	 hWX3dOLNJs+Pqz8RdarwJ+MYZPoA7/vXFx4W09NuXXKmodPGTw04ROq/u76ppJXa5l
	 QeqiJ3hxvdG7w==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:02 +0100
Subject: [PATCH RFC v3 19/26] time/namespace: add timens_on_exec()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-19-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5347; i=brauner@kernel.org;
 h=from:subject:message-id; bh=SgLe2pxYaZweozNBGdjI77gex57aWzBdadJebVqOQe8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsxzCaQ7O0fxfc/iXFZ14Z6fJOz8RlvqsS1N
 2KpLmq/tReJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrMQAKCRCOsFbVPuyx
 LSpfD/9jS0c75ZENYCZHZtbg7hEwdwrfYT05WXsIW90s6v+EcKQNlISXCpWpFjtWu5483bwBGAd
 r/N0ZSjy2SnEduwWQbkEuIGaTOKj5XX/+XbWwoL65JHeUTmlQyLe1eF597cwmLRX4cGfeqkak6+
 KmGzSTip+5vsZVVFGGraDHXysSG4QzdMLg2MHmYssPfsEHOBEeMOQrhmuEQ+RBSx0RKr7vhK/Ft
 roS9oqKpeO/wp9xDo14y5ef0CIb/OJkg7sS9YYJ8msb1rRtTSXUkXnc2MTNiltv2is2xH4MqDCV
 o+46RGUmy/U9YARBVbCdUSNUqm80ZkvKLcsh0/SAQHxe9irxq9o3g3hclSz00B60LI2Gnr/vfmj
 zLyH7vnMVg2M1wNSgDYO7COoYMQnXD+lUADbKPEncmgajuYaEEQ31YAzE+SEIrhzurUvddNTqxh
 ERhzYXJ7VmcZX9hnp1b19B017+d3ReEFzfUfhgHS3R5Q3Z0PO0bYuFAJ9ZaDVa2KYcZ/3/+grFU
 n5+DtKL1QgS2E+AeHV3nPMJ2wvC6BG+IPkzhbOoSNqJadw0IoFM+2gpFQs93FK7iiVV7Ik/UNk0
 9T8Wku9cgT8SJQWtRFidLFKpQ3NaUQCyZp1qc1fHyI+D4qM4h6s/oWEcdQ68B6AtFFZYl4/Haxt
 rg1G+ugVX/w+gjQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6093C8000D
X-Rspam-User:
X-Stat-Signature: 1h631dseuf4mgt5pxkk11ix81piy8h74
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796828039-399436
X-HE-Meta: U2FsdGVkX1+zSx1haIRMfskRT94OBsoSIK8EZOPZHiFWG0aZvqbKupKT/x99jMt0R0ZA8y8bo8fOaL0KRSzKJK22l6pgaaBuEdlK7LnvtQFGVFfTCxLytxnX+qnFsRbtSf/Z/1U1T+KdtRBsrzBgYd1Us3c1wUSUhu71WLesbhShY/XZIxh8rgqAoHUQGgJEmnrMU8+XcWRStbvkyY6Nq5PSPsuJza/oxM8Da0ao9uhrXJhf/o8yO/dAXxxRf0+EjDgQvZkJA36kunwMycPFfJYySGObvJG6YwxLUZCfCKHcZVhROqeMp/fdktTzPx2ir33xxegs0NhJA70lzvDOS6EItenCaHkQkaSbGSu/IG3X4LUbY5S2P1QwafT2sjHpM5IrjBcMUAr/avzXvajGYMF/kMYuWM2gOlSBNe6eUoA12j+6UvD+Pn3r2ufjuXOBg05gvcyZxND9UH86WKzPdmNcFIWncdS4RHKt3uzKf84yjzlKKI5IMm22IXxUwQO4AosWVH+EzwTZxrvJEB5mK1tKAhWuV82zBlYp2LSIDOxyydB2tGuL2Zjm8C49OQXoHITYP10jd+VY6sRDNnuHWpb3yxcykX9CMshmeU5f/gHhiqzUPfBVqUNog2wIrQ7eFM9JlEb2isbPBZRNBCiYNmittHLWmX7jaT9XiXzs8KOzZclZ3fcTCBifGywlY+4t8Zm3qGn0lSPLbFHJmWiTO/1ntqK/C26Fz1+8qpIgcrV6IR1u99XhlJs0F2Ups+yFewBy+mfDndGoK5NQNvGLmLXquRzRiwM+2KstE6FT8fKEHB17E7XoebgjG6Xdipr1RsAB6Q6qopc0ach6YSiMwBgXWlAbwwBWT2uQmP/K52KJSOxZeJ6ueTLZBQ24T/R32Nxev7NVM/rrE4ANG/nTTx6tKoLzOZB4OoT9tI/JbEINCh4DNSqlP9mI/0K01MjRTAPNjZB6cTpuTtEjykg
 WpJPQ05p
 js/vb0LRpZoNoNDHGq9im1TQ0+RXZOqhlBrAaGMXBmFNEqn1JjdJAXSl2Ho4GOoZ3nQXYyfg8NSDc9uZaOYMrMho+MA30uDLZ3f8PQ2aOOIdXYtx01ALgkhbgnDyUu+68uOrqSDbyT0+Z3jHC0cIefCOxWPN4nkxsr5JKGSmmpRwzlhRqc4GCyyjM0OctryBBnWAfewfkOM5h2PVAbrgAN3u9NtXgHdanWQcyc/UvZnlUkqQLQfoo4O3I/+M9n2S2ov4L8u4Q1IJDiBWHzbB9ixWhrQcQR0JHJWCBsbBp8bMEt4EdhYuf3MP3C5ZjHQ1Z38hT3CPfFngguSlvS1+01FDBAFNFUj+HXsbFJcUsc4zyGPLcfR3Ej1ILS1gf3LcepIdQoac6y+EIA6SFYLvQf7RFKGbT+YK0RjlYJzQf09uYpL3Qw/S+shFjMATNnSLSbX6JJOxjbn4Xb/LM2iydQEzg6q91mSUMet+ZcHX+sChwgQHczx9p+4oUUGunbkbrKpFrRxhLZW/uiCbUBJL9cvbu/ujEFIonytYz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A task that has unshared its time namespace is moved into the new time
namespace when it execs. exec uses timens_on_fork() for that. It moves
the nsproxy into the time namespace of its children, freezes the offsets
of that time namespace and unmaps the vdso data of the mm the task is on
so that it's faulted in again for the new time namespace.

But exec doesn't need the vdso data to be unmapped. The task is on its
new mm when it switches and that mm doesn't have the vdso mapped yet.
The binfmt maps it later and vvar_fault() picks the page for the time
namespace the task is in then.

Add timens_on_exec() which does the same as timens_on_fork() but leaves
the vdso alone. It doesn't look at the task or its mm so it can be
called before the mm is switched and it doesn't take the mmap lock.

exec will use it in the next patch. No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/time_namespace.h   |  5 +++++
 kernel/time/namespace.c          | 28 +++++++++++++++++++++++++---
 kernel/time/namespace_internal.h |  4 ++++
 kernel/time/namespace_vdso.c     |  5 ++---
 4 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/include/linux/time_namespace.h b/include/linux/time_namespace.h
index 58bd9728df58..e382d177d5bf 100644
--- a/include/linux/time_namespace.h
+++ b/include/linux/time_namespace.h
@@ -53,6 +53,7 @@ struct time_namespace *copy_time_ns(u64 flags,
 				    struct time_namespace *old_ns);
 void free_time_ns(struct time_namespace *ns);
 void timens_on_fork(struct nsproxy *nsproxy, struct task_struct *tsk);
+void timens_on_exec(struct nsproxy *nsproxy);
 
 static inline void put_time_ns(struct time_namespace *ns)
 {
@@ -142,6 +143,10 @@ static inline void timens_on_fork(struct nsproxy *nsproxy,
 	return;
 }
 
+static inline void timens_on_exec(struct nsproxy *nsproxy)
+{
+}
+
 static inline void timens_add_monotonic(struct timespec64 *ts) { }
 static inline void timens_add_boottime(struct timespec64 *ts) { }
 
diff --git a/kernel/time/namespace.c b/kernel/time/namespace.c
index 635f7e544bcc..3229d03b20b2 100644
--- a/kernel/time/namespace.c
+++ b/kernel/time/namespace.c
@@ -210,20 +210,42 @@ static int timens_install(struct nsset *nsset, struct ns_common *new)
 	return 0;
 }
 
-void timens_on_fork(struct nsproxy *nsproxy, struct task_struct *tsk)
+/* Move @nsproxy into the time namespace of its children. */
+static struct time_namespace *timens_switch(struct nsproxy *nsproxy)
 {
 	struct ns_common *nsc = &nsproxy->time_ns_for_children->ns;
 	struct time_namespace *ns = to_time_ns(nsc);
 
 	/* create_new_namespaces() already incremented the ref counter */
 	if (nsproxy->time_ns == nsproxy->time_ns_for_children)
-		return;
+		return NULL;
 
 	get_time_ns(ns);
 	put_time_ns(nsproxy->time_ns);
 	nsproxy->time_ns = ns;
+	return ns;
+}
+
+void timens_on_fork(struct nsproxy *nsproxy, struct task_struct *tsk)
+{
+	struct time_namespace *ns = timens_switch(nsproxy);
+
+	if (ns)
+		timens_commit(tsk, ns);
+}
+
+/*
+ * An exec moves the task into the time namespace of its children. @nsproxy
+ * is the nsproxy the task switches to once it has its new mm. That mm has
+ * no vdso data mapped yet so there's nothing to unmap and this can be
+ * called before the mm is switched.
+ */
+void timens_on_exec(struct nsproxy *nsproxy)
+{
+	struct time_namespace *ns = timens_switch(nsproxy);
 
-	timens_commit(tsk, ns);
+	if (ns)
+		timens_set_vvar_page(ns);
 }
 
 static struct user_namespace *timens_owner(struct ns_common *ns)
diff --git a/kernel/time/namespace_internal.h b/kernel/time/namespace_internal.h
index b37ba179f43b..f037439d12cf 100644
--- a/kernel/time/namespace_internal.h
+++ b/kernel/time/namespace_internal.h
@@ -15,6 +15,7 @@ extern struct mutex timens_offset_lock;
 #ifdef CONFIG_TIME_NS_VDSO
 int timens_vdso_alloc_vvar_page(struct time_namespace *ns);
 void timens_vdso_free_vvar_page(struct time_namespace *ns);
+void timens_set_vvar_page(struct time_namespace *ns);
 #else /* !CONFIG_TIME_NS_VDSO */
 static inline int timens_vdso_alloc_vvar_page(struct time_namespace *ns)
 {
@@ -23,6 +24,9 @@ static inline int timens_vdso_alloc_vvar_page(struct time_namespace *ns)
 static inline void timens_vdso_free_vvar_page(struct time_namespace *ns)
 {
 }
+static inline void timens_set_vvar_page(struct time_namespace *ns)
+{
+}
 #endif /* CONFIG_TIME_NS_VDSO */
 
 #endif /* _TIME_NAMESPACE_INTERNAL_H */
diff --git a/kernel/time/namespace_vdso.c b/kernel/time/namespace_vdso.c
index 5ac7b6a6d3a8..59777131981c 100644
--- a/kernel/time/namespace_vdso.c
+++ b/kernel/time/namespace_vdso.c
@@ -83,8 +83,7 @@ struct page *find_timens_vvar_page(struct vm_area_struct *vma)
 	return NULL;
 }
 
-static void timens_set_vvar_page(struct task_struct *task,
-				struct time_namespace *ns)
+void timens_set_vvar_page(struct time_namespace *ns)
 {
 	struct vdso_time_data *vdata;
 	struct vdso_clock *vc;
@@ -138,7 +137,7 @@ static int vdso_join_timens(struct task_struct *task, struct time_namespace *ns)
 
 void timens_commit(struct task_struct *tsk, struct time_namespace *ns)
 {
-	timens_set_vvar_page(tsk, ns);
+	timens_set_vvar_page(ns);
 	vdso_join_timens(tsk, ns);
 }
 

-- 
2.53.0


