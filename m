Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EB70606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fRCefPjr
Received: by kanga.kvack.org (Postfix)
	id 85F776B05B2; Thu, 17 Dec 2026 01:56:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 836BD6B05B7; Thu, 17 Dec 2026 01:56:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74CBA6B05B8; Thu, 17 Dec 2026 01:56:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4E7BE6B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:56:01 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DF4F91201DE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:55:59 +0000 (UTC)
X-FDA: 85552565238.15.37B3AAB
Received: from mta1.migadu.com (out-100.mta1.migadu.com [95.215.58.100])
	by imf01.hostedemail.com (Postfix) with ESMTP id EAA9A40008
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:55:57 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fRCefPjr;
	spf=pass (imf01.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.100 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797490558;
	b=crCj8I2FVKVeGvVNE2aMOk0RD7lLnGpEJf4WnhMwX1YM8xzR5WH1sJaP9DrhLJXuik+yum
	PgNgq78PdmmLRY1vH1wrHtbt8poM4oyp2KA4TcgPEvS3b5AP//9gtY01maYDf/rbDwysyE
	lHjcVyCR+Ux9MQBnz5FnDYqJ8eRcRP8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797490558;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dT/GHNdZQM+GyGOhOYIRZiDDXBo8E8ZuUFUu5musghQ=;
	b=VS0nREuz95elTDChpuPrzg5YbfRJeLlGIZPn9BuJlVw54cSs3I9rE3xWnKIuPUjsnJ10b9
	QMqC0OS6l6cRE6jqU0D2wh8MOMmRBG0ZF3TPH6AiCw+CJ32JzEENwFpLjtV1h5WqgBjzLB
	knrms65MmGDLogOyO6jeUf2pGmwPW/0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fRCefPjr;
	spf=pass (imf01.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.100 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=BbYieMtRtUm+L0WuwQZM0rmm2+5NGxwZQcqONZGXDjA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797490556; v=1; x=1798095356;
 b=fRCefPjrZnMt2k1tz5HDXc+AJxU41xqusCDTnQ7BSVTH2wvVIy4nvwpDB3LCM5R+bD7/pTI+
 3a5FU/uoEC2K3DJrGbjYXhyut4LlS9EI7F5G0gVWJcw429YI7mjtBjGK9BTqOxhHzKP7MjrC071
 CZdj1DqzFrJAajxlRl3HCp6E=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 09f649f8f602385e;
	Thu, 17 Dec 2026 06:55:55 +0000
X-Mizu-Trace-ID: 09f649f8f602385e
X-Migadu-Flow: FLOW_OUT
From: Hui Zhu <hui.zhu@linux.dev>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	JP Kobryn <jp.kobryn@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>,
	davem@davemloft.net,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	KP Singh <kpsingh@kernel.org>,
	Tao Chen <chen.dylane@linux.dev>,
	Mykyta Yatsenko <yatsenko@meta.com>,
	Leon Hwang <leon.hwang@linux.dev>,
	Anton Protopopov <a.s.protopopov@gmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Tobias Klauser <tklauser@distanz.ch>,
	Eyal Birger <eyal.birger@gmail.com>,
	Rong Tao <rongtao@cestc.cn>,
	Hao Luo <haoluo@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Jeff Xu <jeffxu@chromium.org>,
	mkoutny@suse.com,
	Jan Hendrik Farr <kernel@jfarr.cc>,
	Christian Brauner <brauner@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Brian Gerst <brgerst@gmail.com>,
	Masahiro Yamada <masahiroy@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Paul Chaignon <paul.chaignon@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: Yafang Shao <laoar.shao@gmail.com>
Subject: [RFC PATCH bpf-next v3 1/6] memcg_ext: add cgroup-attached bpf_memcg_ops
Date: Thu, 17 Dec 2026 14:55:12 +0800
Message-ID: <4f6c05ba14665ee6acb542aae7e3c4a395ac0434.1797488932.git.zhuhui@kylinos.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: m67z3498accwwkjny11myicr5u9fqeiz
X-Rspam-User:
X-Rspamd-Queue-Id: EAA9A40008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797490557-630598
X-HE-Meta: U2FsdGVkX1823U8eOpsRq6DRmUZ9ZT5I+TnxgK3FSMqbsAGZVSGLoD1jrqmyUZgaRraV9RKNbYMUx16p7T4nET2IkXiUF8/b6HuT89Q2MtvhN5e/n60EXX6iC3J7AVfJyhQQ9kyKRuUTXcOlqkvzfzGMGQRHPKhI7JX3efm0KbS911b5/1E2xJpWqgVJJkhpBIRQC6hbWcMXnvcswD9mbJEROlRxZ1Bqk17Whw3iECRNuhYQMfZ6Piyvicde70sMdg2DEBo6pQSoLMj7hiIWnDVQc1+5B2CV7LexNVss49/W6+bnJ1Sui0wJQXfXfsQqWXz2UiEEWqZTyw1xDv5EYAPM2F/gOp4P/DVpNMbzEavcG6QcVgSz6l/ERHhy/tFlY5kfnwRUJtRHL2jPlUJ/l1li6tU/TSVrIp70QZD5pvh0qmHPjhiSLNUyIY7eQSdXxzDjOorAVroL1imWJAKFfqVbvydn7h5ITBfJ6bJgkrv5ESC6U89Srz8U/GLgS51vaxCL+ttS/k5k9flu5pRsIsaeeaHX3EAwR4I6FutN+cAcMh4uk/FAACxxrDSzMdO1Xeuvrb+LePEaX6D/EE3q5XCMXCTsBBOhpVLop0NPq5mqPwwwp5QNI+/Dj9ykYok65quhossKjZyFa2vLBa1mXb9cKsxYoue5P5GpBXMwqGzG6tURXfNhWBBM3rlw0JzHpsqCZvpnNmRfodbQagP/IvXPoSh5wS/0sZBCf1Gp8bs+nv321qevFheb8k8L7C40Kdu5AnV0p9y24qnb7XoZWlPy/yUKP3j4U8aqJDTy9asM/Ba2Ml67CWtIqjBBETGHyZy9jPEq5sxwu8wteoCD9w30JeSt/fC1it7fEPoyN0B9QJkkNZ8+6twllbs2dbgCXJCgaBJLKkDl5w1dM/HjGVqAJLYA8S8kHHsikqlFdzO/InwyoMkI28cYiU98w/cG+aoUvyBrj0giEqrp3jo
 hRcPut17
 GVe/ic9ZMVk3QyiKHgs/58JZ5BpGUsevRjSLz0zDnU0cwWKmgH419vsteJeKpIiwQjlLOryG8U6t6KDaH7m5EqIudqBxijpvsFA54DBg8r4WAXCR8TdbuQ9zx3kja+Dj7icObm3fNvdQOclJOgXvyvToNnh4Q5KHMAs1BSOPtDuGi6+k2WuQ+OGHenlNzGpgiqcoC7KlrTbq8ODqYru+XyZK92GFNnlI47rnGvvTCVf5qLCLyWkItmei/wYs/ovw/FWL3wHUpZYzbuQLP5yjTPXhxlN3eoMIvmXM2AxMupy6v7SF8VFvJdHo3QT8o//0RnayNp7yahkmEH/ifmgcw1Uf+iUUV0duxjWnpexOz2urUe7a7zdM2FkeZY7TLdhfIQxQyJXKbbZQrh8Ln+/iIfv5FXzEjQKAkzz3QJFM4a8uRWqbBvECsNfPnOMHbdh/QvckPBYBYWi/M/ithuLxPkF2Ox4JTJTxJCTfhY6agt3mjzUyiIredviyqjJCAjx8kPM62SxO/5CVDV0g1z0DtQFtgF++pGQONbDiF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shakeel Butt <shakeel.butt@linux.dev>

Add an empty bpf_memcg_ops type for attaching memory policies to
cgroups.  This is the first patch of memcg_ext, which makes memcg
enforcement programmable one hook at a time.  Policy hooks will be added
later.

Move the cgroup BPF attach types outside CONFIG_CGROUP_BPF and fix the
struct_ops registration stub so all supported configurations build.

This does not change behavior yet.

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Tested-by: Yafang Shao <laoar.shao@gmail.com>
---
 include/linux/bpf-cgroup-defs.h |  21 ++++---
 include/linux/bpf-cgroup.h      |   2 +-
 include/linux/bpf.h             |   2 +-
 include/linux/bpf_memcontrol.h  |  17 +++++
 mm/bpf_memcontrol.c             | 108 +++++++++++++++++++++++++++++++-
 5 files changed, 139 insertions(+), 11 deletions(-)
 create mode 100644 include/linux/bpf_memcontrol.h

diff --git a/include/linux/bpf-cgroup-defs.h b/include/linux/bpf-cgroup-defs.h
index 671f27ba6a62..7480b9633b8b 100644
--- a/include/linux/bpf-cgroup-defs.h
+++ b/include/linux/bpf-cgroup-defs.h
@@ -2,14 +2,6 @@
 #ifndef _BPF_CGROUP_DEFS_H
 #define _BPF_CGROUP_DEFS_H
 
-#ifdef CONFIG_CGROUP_BPF
-
-#include <linux/list.h>
-#include <linux/percpu-refcount.h>
-#include <linux/workqueue.h>
-
-struct bpf_prog_array;
-
 #ifdef CONFIG_BPF_LSM
 /* Maximum number of concurrently attachable per-cgroup LSM hooks. */
 #define CGROUP_LSM_NUM 10
@@ -17,6 +9,10 @@ struct bpf_prog_array;
 #define CGROUP_LSM_NUM 0
 #endif
 
+/*
+ * Plain constants, so a subsystem can name its attach type without
+ * depending on CONFIG_CGROUP_BPF.
+ */
 enum cgroup_bpf_attach_type {
 	CGROUP_BPF_ATTACH_TYPE_INVALID = -1,
 	CGROUP_INET_INGRESS = 0,
@@ -48,11 +44,20 @@ enum cgroup_bpf_attach_type {
 	CGROUP_UNIX_GETSOCKNAME,
 	CGROUP_INET_SOCK_RELEASE,
 	CGROUP_TCP_SOCK_OPS,
+	CGROUP_MEMCG_OPS,
 	CGROUP_LSM_START,
 	CGROUP_LSM_END = CGROUP_LSM_START + CGROUP_LSM_NUM - 1,
 	MAX_CGROUP_BPF_ATTACH_TYPE
 };
 
+#ifdef CONFIG_CGROUP_BPF
+
+#include <linux/list.h>
+#include <linux/percpu-refcount.h>
+#include <linux/workqueue.h>
+
+struct bpf_prog_array;
+
 /* Locking: see cgroup_bpf_mutex in kernel/bpf/cgroup.c */
 struct cgroup_bpf {
 	/* array of effective progs in this cgroup */
diff --git a/include/linux/bpf-cgroup.h b/include/linux/bpf-cgroup.h
index 0b63c2cc1399..ba0862d61d6e 100644
--- a/include/linux/bpf-cgroup.h
+++ b/include/linux/bpf-cgroup.h
@@ -119,7 +119,7 @@ struct bpf_prog_list {
 
 static inline bool cgroup_bpf_is_struct_ops_atype(enum cgroup_bpf_attach_type atype)
 {
-	return atype == CGROUP_TCP_SOCK_OPS;
+	return atype == CGROUP_TCP_SOCK_OPS || atype == CGROUP_MEMCG_OPS;
 }
 void cgroup_bpf_struct_ops_register(int atype, u32 type_id, void *cfi_stubs, bool mult_trace);
 int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr);
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 2b2d7df14575..5778967a8758 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2544,7 +2544,7 @@ int bpf_struct_ops_desc_init(struct bpf_struct_ops_desc *st_ops_desc,
 void bpf_map_struct_ops_info_fill(struct bpf_map_info *info, struct bpf_map *map);
 void bpf_struct_ops_desc_release(struct bpf_struct_ops_desc *st_ops_desc);
 #else
-#define register_bpf_struct_ops(st_ops, type) ({ (void *)(st_ops); 0; })
+#define register_bpf_struct_ops(st_ops, type) ({ (void)(st_ops); 0; })
 static inline bool bpf_try_module_get(const void *data, struct module *owner)
 {
 	return try_module_get(owner);
diff --git a/include/linux/bpf_memcontrol.h b/include/linux/bpf_memcontrol.h
new file mode 100644
index 000000000000..8204d894761e
--- /dev/null
+++ b/include/linux/bpf_memcontrol.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * BPF policy hooks for the memory controller.
+ *
+ * A bpf_memcg_ops is attached to a cgroup.  A charge runs the policies of
+ * that cgroup and of every ancestor, and the kernel combines what they
+ * return.  BPF only picks between things the kernel already does.
+ *
+ * The type has no members yet; they come with the policies that use them.
+ */
+#ifndef _LINUX_BPF_MEMCONTROL_H
+#define _LINUX_BPF_MEMCONTROL_H
+
+struct bpf_memcg_ops {
+};
+
+#endif /* _LINUX_BPF_MEMCONTROL_H */
diff --git a/mm/bpf_memcontrol.c b/mm/bpf_memcontrol.c
index d8f579c28560..fd6dff150f01 100644
--- a/mm/bpf_memcontrol.c
+++ b/mm/bpf_memcontrol.c
@@ -7,6 +7,12 @@
 
 #include <linux/memcontrol.h>
 #include <linux/bpf.h>
+#include <linux/bpf-cgroup.h>
+#include <linux/bpf_memcontrol.h>
+#include <linux/bpf_verifier.h>
+#include <linux/btf_ids.h>
+#include <linux/cgroup.h>
+#include <linux/sched.h>
 
 #include "internal.h"
 
@@ -235,6 +241,100 @@ static const struct btf_kfunc_id_set bpf_memcontrol_reclaim_kfunc_set = {
 	.set            = &bpf_memcontrol_reclaim_kfuncs,
 };
 
+/*
+ * bpf_memcg_ops: memcg policy attached to a cgroup.  A program returns a
+ * request and the kernel acts on it.  Nothing here reclaims or sleeps.
+ */
+
+/* CFI stubs.  A slot points at these while its policy is being detached. */
+static struct bpf_memcg_ops __bpf_memcg_ops = {
+};
+
+static const struct bpf_func_proto *
+bpf_memcg_get_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
+{
+	/*
+	 * The base set is all a policy needs today, and none of it sleeps.
+	 * Anything added here must be safe from the charge path.
+	 */
+	return bpf_base_func_proto(func_id, prog);
+}
+
+static bool bpf_memcg_is_valid_access(int off, int size,
+				      enum bpf_access_type type,
+				      const struct bpf_prog *prog,
+				      struct bpf_insn_access_aux *info)
+{
+	/* The context is read-only. */
+	if (type != BPF_READ)
+		return false;
+
+	return bpf_tracing_btf_ctx_access(off, size, type, prog, info);
+}
+
+static int bpf_memcg_init_member(const struct btf_type *t,
+				 const struct btf_member *member,
+				 void *kdata, const void *udata)
+{
+	/* Mandatory: the core calls it without a NULL check. */
+	return 0;
+}
+
+static int bpf_memcg_check_member(const struct btf_type *t,
+				  const struct btf_member *member,
+				  const struct bpf_prog *prog)
+{
+	/* Members run from the charge path, which cannot sleep. */
+	if (prog->sleepable)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int bpf_memcg_init(struct btf *btf)
+{
+	return 0;
+}
+
+static int bpf_memcg_validate(void *kdata)
+{
+	return 0;
+}
+
+static const struct bpf_verifier_ops bpf_memcg_verifier_ops = {
+	.get_func_proto		= bpf_memcg_get_func_proto,
+	.is_valid_access	= bpf_memcg_is_valid_access,
+};
+
+static struct bpf_struct_ops bpf_memcg_ops_desc = {
+	.verifier_ops	= &bpf_memcg_verifier_ops,
+	.init		= bpf_memcg_init,
+	.init_member	= bpf_memcg_init_member,
+	.check_member	= bpf_memcg_check_member,
+	.validate	= bpf_memcg_validate,
+	.name		= "bpf_memcg_ops",
+	.cgroup_atype	= CGROUP_MEMCG_OPS,
+	.cfi_stubs	= &__bpf_memcg_ops,
+	.owner		= THIS_MODULE,
+	/*
+	 * .reg/.unreg stay NULL: the cgroup layer does attach and detach, and
+	 * registration fails if a cgroup_atype comes with either.
+	 *
+	 * .free_after_mult_rcu_gp stays false while no member sleeps.  A
+	 * sleepable one would also need a tasks-trace RCU version of
+	 * bpf_cgroup_struct_ops_foreach().
+	 */
+};
+
+static int __init bpf_memcg_ops_register(void)
+{
+	/*
+	 * register_bpf_struct_ops() is a no-op without struct_ops support, so
+	 * this needs no guard of its own.
+	 */
+	return register_bpf_struct_ops(&bpf_memcg_ops_desc, bpf_memcg_ops);
+}
+
 static int __init bpf_memcontrol_init(void)
 {
 	int err;
@@ -248,8 +348,14 @@ static int __init bpf_memcontrol_init(void)
 
 	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_SYSCALL,
 					&bpf_memcontrol_reclaim_kfunc_set);
-	if (err)
+	if (err) {
 		pr_warn("error registering bpf reclaim kfuncs: %d\n", err);
+		return err;
+	}
+
+	err = bpf_memcg_ops_register();
+	if (err)
+		pr_warn("error while registering bpf_memcg_ops: %d", err);
 
 	return err;
 }
-- 
2.43.0


