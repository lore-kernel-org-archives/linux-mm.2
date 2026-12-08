Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC5B2606A335
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EquJdbJ3
Received: by kanga.kvack.org (Postfix)
	id 401326B05C3; Tue,  8 Dec 2026 09:45:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38A626B05C4; Tue,  8 Dec 2026 09:45:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 22B056B05C5; Tue,  8 Dec 2026 09:45:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E55DE6B05C3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:45:22 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7B6E71C4736
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:22 +0000 (UTC)
X-FDA: 85521088884.14.B78B8EE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id C325D4001B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:20 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EquJdbJ3;
	spf=pass (imf17.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741121;
	b=PvWBIYaSOYqAtSNK7TEXVm2x57maIrnBTNGcRyO83M/L5qFs2tA5qBF97ME+X/EMXkEaEI
	K51PA3+bc27vtM5Ff5Nf0Z9sFS5SqmyKdCeErk5KDpG1vsIa9jcGjZJg1eLBjfb6kxVr7f
	V4DSz+SblWfjPp2eRahwRsmaEwkQcc8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741121;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xFM+2I16mwI0E2D0rAqKELiO0tsUSSPCZPVSQ7l4700=;
	b=jOyEwWaxZ/tS31t8kjfYqlkQUxBqVQj2eP3QuPfIaFkB+moDt7R6FxnMylBLkaJjw34keM
	wBOEZB+aLfzajUIE5PCDecpX9WE6eIfJFwSgDi00r7JE9hktR/3RI1sakZ4oS1GNIg2yv5
	tbu1egvuLliZLVsREsUd+SSRv2Rneio=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EquJdbJ3;
	spf=pass (imf17.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 2F31144772;
	Tue,  8 Dec 2026 14:45:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 51E6B1F00A15;
	Tue,  8 Dec 2026 14:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741119;
	bh=xFM+2I16mwI0E2D0rAqKELiO0tsUSSPCZPVSQ7l4700=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EquJdbJ34h5j2O33CCFp0DMeAvaZMwjYo9JOiX0O/49hk/WykSc9ss/ykajq8NdSL
	 GLRdB7gmu8hRjGamQ0riv/sCbuvFSt9UCqc5J/5eHnPJhi+TA3Lb5dLyD1QU6Tnbp8
	 HsCypkIaB5MkGVZKSaB2+id8GWw5yTE3QW5PmNYKXr8XI2Eey+I4oKXA1lDW5+8JO2
	 7F7y4C11+/OZNY1e/dhmTv+gV2FLtiU/Fpjs3ZXVnH8fSIVZ+Bq7eBopLjg2CcsRiR
	 dq8h+IUWvcH87D1lg9Tyhs0aYFrB7qpoNq/EEplz1BSP3ARMyscWO/WEC/mCg9CtJU
	 6riFf/Gp4r+cg==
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
Subject: [RFC PATCH v12 02/30] userns: Add NS_SET_IDMAP ioctl
Date: Tue,  8 Dec 2026 16:44:32 +0200
Message-ID: <20261208144501.1176622-3-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C325D4001B
X-Rspam-User:
X-Stat-Signature: w4j3ryd7e8akh3cuxw8if8qiz99rp1gp
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741120-436082
X-HE-Meta: U2FsdGVkX1/c30rvDfuYhfGIYEB9MtUVnSkDCyx6ACKBd3tseHls385bp0PRNaJU3oj7VlFJ0mGjnEQzcp+QxIs0yyYLLQF6JVN3zqc3H2ShZFD3rJMXsLZLwzx2pFQkCp/k+AgxoMtjCRWJgm76RrJ7ACVAsJ1SNo21dBCOxsh9a3Z7whzymCAJPQqoFzhVCpy7wX02a5YMB/Qp0uFgcsEpevnBHvmNhUKonVLTKYvX9x2NpKrt2G3tWQvssi4c0i/pP7xyq8nJg/TNLcTXLJHvMuXTBMOcUBcOKEf2coxPy0dNudR1uZHdP2g8IbZHjfW2HxZRymIlpIek5sg5TBJSd22wAN/5FygwZ9n/gqog+9saHvZL0KmqtIxxzj15GuDyXn8fnFaixt7FYqdDBTy5PECvpxkQMzjhxO+qRTkT5qpwtr9WswZUJFWhteud67oOjipYE07EYNp0xPQT8L1tSpp8Dlzi0Ukxq3KaXxyYtlHOOjRw6UqGLXcS6di8n53ux0AXYy+oX6Hzba9AE2Onjk/LgLIZyVX2hVzxvL7hVoxXVIePkL8Z6WM+3yEPY5O5Ul+IQU784vpl3bP3ClH4mOTkFls1g6A8DsgV+5ro7SEUJtobWgimA60VPFolSGQmKPRbq7+49RpRruFatPgq5fAfJqmDtl/2FXTneUoVMLn080r32UGPChslNvzy+y9QaShjKXP1fX7MgjcHlNVGASV5bKh9OohRWq//rL6eIfyvswi+Bb5IcwAChOtCx1/3EmnNIx8oQEoOpyZuQwOVDrXbGxDgnaILoUsajKNYMy4dHZHGh6dX407R520gf6Dg0ZSMY0IRWgWYXMdns+lrtSku2aJOsa+L8gFBBPjtjq9OXmOfwoLSwYGvV1FVd1bU+4vcToSOVdeVSxT/3DfwLWwW4NUlBDpDAVjyVnDd2ZBSJE1Z23vahw/zig2yk9qt0LMs4+s0QYEq9ae
 +EeDfDGk
 xzSlc8WBvakzgke2Mlyc45Go/UV24ZAhxU3PYikcdfedsR0ESgaYty4OItx8TIb+X9BfNTPh4c0BMnIhzUxjoCi/0nVg9RHrlpjzNeuS/yF/Ct9GNBNwdYdWl0UeAUA8YWqkG4dFBG+l9dXIlyeSYCAR6sok7KoCdNSyI5eP72GAjVYPS2yIRq5UNLuvOswS3Lgb50JcNpDbN6AeyovZ2alNF2lZ8DvtLHDyH68cqejbzvFng9s8ycf+/PuoK3bObLOM6v1mBfQSDr+6fFmPV6ZTwq+EIIJBYBeVXQWqDccAw00TknTMkv4YIe8Sayhgn5vmw7tqISb2nFxlrq8CwjTaegxBd5BXvCkTPxOOQIloUWd+NNNOUThiDwgbwyhQ7XiYbZ/vxely6PsSxBnNHA8ZtUwhc1sfqavBQNCUHdtOOCTjqhP6iPWMKLCgBWoKzAOyZFEp7sjSOxX1Vl8OQiNC8ePecul6mDeqhdcOiPQATw+1XWX2EPPttU9iA0NXei58Px5bJV3bTxiTdFcuOyhb4iTbb2Tx4I8Qu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ID mappings are set up by writing text to /proc/<pid>/uid_map and its
siblings. This requires a live task inside the namespace, and the
capabilities are checked against whoever opened the proc file. As a
result, an unprivileged process cannot pass its user namespace to a
privileged mapping helper.

Add NS_SET_IDMAP to validate the requested UID, GID and project ID
maps before installing any of them. A failed request leaves the maps
and setgroups policy unchanged. Installing a GID map denies
setgroups(2) unless USERNS_SETGROUPS_ALLOWED is set.

Require CAP_SYS_ADMIN over the target namespace in the caller, not the
file opener, so an nsfs descriptor alone cannot authorize mapping
changes. Check parent ID ranges against the caller as well.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/nsfs.c                      |   9 ++
 include/linux/user_namespace.h |  15 ++-
 include/uapi/linux/nsfs.h      |  49 ++++++++
 kernel/user_namespace.c        | 208 ++++++++++++++++++++++++++++++++-
 4 files changed, 272 insertions(+), 9 deletions(-)

diff --git a/fs/nsfs.c b/fs/nsfs.c
index 8179d69da038..f246930c9fa3 100644
--- a/fs/nsfs.c
+++ b/fs/nsfs.c
@@ -194,6 +194,8 @@ static bool nsfs_ioctl_valid(unsigned int cmd)
 		return extensible_ioctl_valid(cmd, NS_MNT_GET_NEXT, MNT_NS_INFO_SIZE_VER0);
 	case _IOC_NR(NS_MNT_GET_PREV):
 		return extensible_ioctl_valid(cmd, NS_MNT_GET_PREV, MNT_NS_INFO_SIZE_VER0);
+	case _IOC_NR(NS_SET_IDMAP):
+		return extensible_ioctl_valid(cmd, NS_SET_IDMAP, USERNS_IDMAP_SIZE_VER0);
 	}
 
 	return false;
@@ -360,6 +362,13 @@ static long ns_ioctl(struct file *filp, unsigned int ioctl,
 		ret = fd_publish(fdf);
 		break;
 	}
+	case _IOC_NR(NS_SET_IDMAP):
+		if (ns->ns_type != CLONE_NEWUSER)
+			return -EINVAL;
+
+		return userns_set_idmap(to_user_ns(ns),
+					(const struct userns_idmap __user *)arg,
+					_IOC_SIZE(ioctl));
 	default:
 		ret = -ENOTTY;
 	}
diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
index a16577de74ec..4b6c46b3db46 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -42,11 +42,11 @@ static inline u32 uid_gid_map_nr_extents(const struct uid_gid_map *map)
 	return smp_load_acquire(&map->nr_extents);
 }
 
-#define USERNS_SETGROUPS_ALLOWED 1UL
-
-#define USERNS_INIT_FLAGS USERNS_SETGROUPS_ALLOWED
+#define USERNS_STATE_SETGROUPS_ALLOWED 1UL
+#define USERNS_INIT_FLAGS USERNS_STATE_SETGROUPS_ALLOWED
 
 struct ucounts;
+struct userns_idmap;
 
 enum ucount_type {
 	UCOUNT_USER_NAMESPACES,
@@ -214,6 +214,8 @@ extern bool in_userns(const struct user_namespace *ancestor,
 		       const struct user_namespace *child);
 extern bool current_in_userns(const struct user_namespace *target_ns);
 struct ns_common *ns_get_owner(struct ns_common *ns);
+long userns_set_idmap(struct user_namespace *ns,
+		      const struct userns_idmap __user *map, size_t size);
 
 #if IS_ENABLED(CONFIG_KUNIT)
 extern int uid_gid_map_insert_extent(struct uid_gid_map *map,
@@ -265,6 +267,13 @@ static inline struct ns_common *ns_get_owner(struct ns_common *ns)
 {
 	return ERR_PTR(-EPERM);
 }
+
+static inline long userns_set_idmap(struct user_namespace *ns,
+				    const struct userns_idmap __user *map,
+				    size_t size)
+{
+	return -EPERM;
+}
 #endif
 
 #endif /* _LINUX_USER_H */
diff --git a/include/uapi/linux/nsfs.h b/include/uapi/linux/nsfs.h
index e5909266ec3f..cae5f099b402 100644
--- a/include/uapi/linux/nsfs.h
+++ b/include/uapi/linux/nsfs.h
@@ -44,6 +44,55 @@ struct mnt_ns_info {
 #define NS_GET_MNTNS_ID		_IOR(NSIO, 5,  __u64)
 #define NS_GET_ID		_IOR(NSIO, 13, __u64)
 
+/**
+ * struct userns_idmap_extent - user namespace ID mapping range
+ * @first: first ID in the target user namespace
+ * @lower_first: first ID in the parent user namespace
+ * @count: number of IDs in the range
+ * @reserved: reserved for future use, must be zero
+ */
+struct userns_idmap_extent {
+	__u32 first;
+	__u32 lower_first;
+	__u32 count;
+	__u32 reserved;
+};
+
+/**
+ * enum userns_flags - user namespace flags for NS_SET_IDMAP
+ * @USERNS_SETGROUPS_ALLOWED: allow setgroups(2) once a gid mapping exists
+ */
+enum userns_flags {
+	USERNS_SETGROUPS_ALLOWED	= (1 << 0),
+};
+
+/**
+ * struct userns_idmap - NS_SET_IDMAP request structure
+ * @nr_uid_extents: number of entries in @uid_extents
+ * @nr_gid_extents: number of entries in @gid_extents
+ * @nr_projid_extents: number of entries in @projid_extents
+ * @flags: bit mask of userns_flags values
+ * @uid_extents: pointer to an array of uid mapping ranges
+ * @gid_extents: pointer to an array of gid mapping ranges
+ * @projid_extents: pointer to an array of projid mapping ranges
+ *
+ * Structure for passing ID mappings to the NS_SET_IDMAP ioctl.
+ */
+struct userns_idmap {
+	__u32 nr_uid_extents;
+	__u32 nr_gid_extents;
+	__u32 nr_projid_extents;
+	__u32 flags;
+	__aligned_u64 uid_extents;
+	__aligned_u64 gid_extents;
+	__aligned_u64 projid_extents;
+};
+
+#define USERNS_IDMAP_SIZE_VER0 40 /* sizeof first published struct */
+
+/* Set ID mappings of a user namespace. */
+#define NS_SET_IDMAP		_IOW(NSIO, 14, struct userns_idmap)
+
 enum init_ns_ino {
 	IPC_NS_INIT_INO		= 0xEFFFFFFFU,
 	UTS_NS_INIT_INO		= 0xEFFFFFFEU,
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index f6d952b60193..b15cc0c62dba 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -23,6 +23,7 @@
 #include <linux/bsearch.h>
 #include <linux/sort.h>
 #include <linux/nstree.h>
+#include <uapi/linux/nsfs.h>
 
 static struct kmem_cache *user_ns_cachep __ro_after_init;
 static DEFINE_MUTEX(userns_state_mutex);
@@ -149,7 +150,7 @@ int create_user_ns(struct cred *new)
 	set_userns_rlimit_max(ns, UCOUNT_RLIMIT_MEMLOCK, rlimit(RLIMIT_MEMLOCK));
 	ns->ucounts = ucounts;
 
-	/* Inherit USERNS_SETGROUPS_ALLOWED from our parent */
+	/* Inherit the setgroups policy from our parent. */
 	mutex_lock(&userns_state_mutex);
 	ns->flags = parent_ns->flags;
 	mutex_unlock(&userns_state_mutex);
@@ -1027,7 +1028,7 @@ static bool unpriv_idmap_permitted(const struct user_namespace *ns,
 	if (cap_setid == CAP_SETUID)
 		return uid_eq(make_kuid(ns->parent, id), cred->euid);
 	if (cap_setid == CAP_SETGID)
-		return !(ns_flags & USERNS_SETGROUPS_ALLOWED) &&
+		return !(ns_flags & USERNS_STATE_SETGROUPS_ALLOWED) &&
 		       gid_eq(make_kgid(ns->parent, id), cred->egid);
 	return false;
 }
@@ -1152,6 +1153,201 @@ static ssize_t map_write(struct file *file, const char __user *buf,
 	return ret;
 }
 
+static bool caller_idmap_permitted(struct user_namespace *ns, int cap_setid,
+				   unsigned long ns_flags,
+				   const struct uid_gid_map *new_map)
+{
+	const struct cred *cred = current_cred();
+
+	if (cap_setid == CAP_SETUID && idmap_maps_root(new_map)) {
+		if (cred->user_ns == ns) {
+			if (!ns->parent_could_setfcap)
+				return false;
+		} else {
+			if (!ns_capable(ns->parent, CAP_SETFCAP))
+				return false;
+		}
+	}
+
+	if (unpriv_idmap_permitted(ns, cred, cap_setid, ns_flags, new_map))
+		return true;
+
+	/* Project IDs require no privilege, as in new_idmap_permitted(). */
+	if (!cap_valid(cap_setid))
+		return true;
+
+	return ns_capable(ns->parent, cap_setid);
+}
+
+static int prepare_caller_idmap(struct user_namespace *ns, int cap_setid,
+				unsigned long ns_flags,
+				struct uid_gid_map *new_map,
+				struct uid_gid_map *parent_map)
+{
+	if (!caller_idmap_permitted(ns, cap_setid, ns_flags, new_map))
+		return -EPERM;
+
+	return resolve_new_idmap(new_map, parent_map);
+}
+
+static int parse_user_idmap_extents(__u64 uptr, __u32 nr_extents,
+				    struct uid_gid_map *new_map)
+{
+	const struct userns_idmap_extent __user *uext = u64_to_user_ptr(uptr);
+	unsigned int i;
+	int ret;
+
+	if (!nr_extents || nr_extents > UID_GID_MAP_MAX_EXTENTS || !uptr)
+		return -EINVAL;
+
+	for (i = 0; i < nr_extents; i++) {
+		struct userns_idmap_extent kext;
+		struct uid_gid_extent extent;
+
+		if (copy_from_user(&kext, &uext[i], sizeof(kext)))
+			return -EFAULT;
+		if (kext.reserved)
+			return -EINVAL;
+
+		extent.first = kext.first;
+		extent.lower_first = kext.lower_first;
+		extent.count = kext.count;
+
+		ret = validate_and_insert_extent(new_map, &extent);
+		if (ret < 0)
+			return ret;
+	}
+	return 0;
+}
+
+/**
+ * userns_set_idmap() - set the ID mappings of a user namespace
+ * @ns: user namespace to configure
+ * @map: userspace pointer to the NS_SET_IDMAP request
+ * @size: size of the request in bytes
+ *
+ * Validate all requested uid, gid and projid mappings before installing any
+ * of them. On failure, neither the mappings nor the setgroups policy change.
+ * A gid mapping also sets the setgroups policy. The caller must have
+ * CAP_SYS_ADMIN in @ns, as the nsfs file itself grants no authority. The
+ * parent ids are checked against the caller.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+long userns_set_idmap(struct user_namespace *ns,
+		      const struct userns_idmap __user *map, size_t size)
+{
+	struct uid_gid_map new_uid = {}, new_gid = {}, new_projid = {};
+	struct userns_idmap req = {};
+	unsigned long new_flags;
+	unsigned int flags;
+	int ret;
+
+	BUILD_BUG_ON(sizeof(struct userns_idmap) != USERNS_IDMAP_SIZE_VER0);
+
+	ret = copy_struct_from_user(&req, sizeof(req), map, size);
+	if (ret)
+		return ret;
+	flags = req.flags;
+	if (flags & ~USERNS_SETGROUPS_ALLOWED)
+		return -EINVAL;
+	if (!req.nr_uid_extents != !req.uid_extents ||
+	    !req.nr_gid_extents != !req.gid_extents ||
+	    !req.nr_projid_extents != !req.projid_extents)
+		return -EINVAL;
+	if (!req.nr_uid_extents && !req.nr_gid_extents &&
+	    !req.nr_projid_extents)
+		return -EINVAL;
+	if ((flags & USERNS_SETGROUPS_ALLOWED) && !req.nr_gid_extents)
+		return -EINVAL;
+
+	if (!ns->parent)
+		return -EPERM;
+	if (current_user_ns() != ns && current_user_ns() != ns->parent)
+		return -EPERM;
+
+	if (!ns_capable(ns, CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (req.nr_uid_extents) {
+		ret = parse_user_idmap_extents(req.uid_extents,
+					       req.nr_uid_extents, &new_uid);
+		if (ret < 0)
+			goto out_free;
+	}
+	if (req.nr_gid_extents) {
+		ret = parse_user_idmap_extents(req.gid_extents,
+					       req.nr_gid_extents, &new_gid);
+		if (ret < 0)
+			goto out_free;
+	}
+	if (req.nr_projid_extents) {
+		ret = parse_user_idmap_extents(req.projid_extents,
+					       req.nr_projid_extents,
+					       &new_projid);
+		if (ret < 0)
+			goto out_free;
+	}
+
+	mutex_lock(&userns_state_mutex);
+	new_flags = ns->flags;
+	ret = -EPERM;
+
+	if (req.nr_uid_extents && ns->uid_map.nr_extents != 0)
+		goto out_unlock;
+	if (req.nr_gid_extents && ns->gid_map.nr_extents != 0)
+		goto out_unlock;
+	if (req.nr_projid_extents && ns->projid_map.nr_extents != 0)
+		goto out_unlock;
+
+	if (req.nr_gid_extents) {
+		if ((flags & USERNS_SETGROUPS_ALLOWED) &&
+		    !(new_flags & USERNS_STATE_SETGROUPS_ALLOWED))
+			goto out_unlock;
+		if (!(flags & USERNS_SETGROUPS_ALLOWED))
+			new_flags &= ~USERNS_STATE_SETGROUPS_ALLOWED;
+	}
+
+	if (req.nr_uid_extents) {
+		ret = prepare_caller_idmap(ns, CAP_SETUID, new_flags, &new_uid,
+					   &ns->parent->uid_map);
+		if (ret < 0)
+			goto out_unlock;
+	}
+	if (req.nr_gid_extents) {
+		ret = prepare_caller_idmap(ns, CAP_SETGID, new_flags, &new_gid,
+					   &ns->parent->gid_map);
+		if (ret < 0)
+			goto out_unlock;
+	}
+	if (req.nr_projid_extents) {
+		ret = prepare_caller_idmap(ns, -1, new_flags, &new_projid,
+					   &ns->parent->projid_map);
+		if (ret < 0)
+			goto out_unlock;
+	}
+
+	if (new_flags != ns->flags)
+		WRITE_ONCE(ns->flags, new_flags);
+	if (req.nr_uid_extents)
+		commit_new_idmap(&ns->uid_map, &new_uid);
+	if (req.nr_gid_extents)
+		commit_new_idmap(&ns->gid_map, &new_gid);
+	if (req.nr_projid_extents)
+		commit_new_idmap(&ns->projid_map, &new_projid);
+
+	mutex_unlock(&userns_state_mutex);
+	return 0;
+
+out_unlock:
+	mutex_unlock(&userns_state_mutex);
+out_free:
+	free_new_idmap(&new_uid);
+	free_new_idmap(&new_gid);
+	free_new_idmap(&new_projid);
+	return ret;
+}
+
 ssize_t proc_uid_map_write(struct file *file, const char __user *buf,
 			   size_t size, loff_t *ppos)
 {
@@ -1240,7 +1436,7 @@ int proc_setgroups_show(struct seq_file *seq, void *v)
 	unsigned long userns_flags = READ_ONCE(ns->flags);
 
 	seq_printf(seq, "%s\n",
-		   (userns_flags & USERNS_SETGROUPS_ALLOWED) ?
+		   (userns_flags & USERNS_STATE_SETGROUPS_ALLOWED) ?
 		   "allow" : "deny");
 	return 0;
 }
@@ -1290,7 +1486,7 @@ ssize_t proc_setgroups_write(struct file *file, const char __user *buf,
 		/* Enabling setgroups after setgroups has been disabled
 		 * is not allowed.
 		 */
-		if (!(ns->flags & USERNS_SETGROUPS_ALLOWED))
+		if (!(ns->flags & USERNS_STATE_SETGROUPS_ALLOWED))
 			goto out_unlock;
 	} else {
 		/* Permanently disabling setgroups after setgroups has
@@ -1298,7 +1494,7 @@ ssize_t proc_setgroups_write(struct file *file, const char __user *buf,
 		 */
 		if (ns->gid_map.nr_extents != 0)
 			goto out_unlock;
-		ns->flags &= ~USERNS_SETGROUPS_ALLOWED;
+		ns->flags &= ~USERNS_STATE_SETGROUPS_ALLOWED;
 	}
 	mutex_unlock(&userns_state_mutex);
 
@@ -1322,7 +1518,7 @@ bool userns_may_setgroups(const struct user_namespace *ns)
 	 */
 	allowed = ns->gid_map.nr_extents != 0;
 	/* Is setgroups allowed? */
-	allowed = allowed && (ns->flags & USERNS_SETGROUPS_ALLOWED);
+	allowed = allowed && (ns->flags & USERNS_STATE_SETGROUPS_ALLOWED);
 	mutex_unlock(&userns_state_mutex);
 
 	return allowed;
-- 
2.47.3


