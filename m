Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76C6C606A335
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgpidzIO
Received: by kanga.kvack.org (Postfix)
	id D5C506B05B1; Sun,  6 Dec 2026 23:41:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D0DC56B05B2; Sun,  6 Dec 2026 23:41:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD43F6B05B3; Sun,  6 Dec 2026 23:41:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 85A936B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:41:09 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 643021208CF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:07 +0000 (UTC)
X-FDA: 85515937374.06.49BB666
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id B4AEF20005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:05 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lgpidzIO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618465;
	b=M8SpzqeP0psISOt7f9MyKpC6fJXJyTKTUtjXMolopqhV56LephaLN8VsDvz2nypxlTc91I
	b99o/+rxsKIoT2pIMrUNH/yx/ctA6qZYlKBt4GeajGAsigB0vHHgAr0S//MujnaqK3ujWz
	VoQKjM2+3ffZ97hO6flLSVowOC8JfEA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618465;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o0RLcA90eG5offoHvNX16pFdtlJeOKEhXtoR1ZTA+08=;
	b=nC+fFiAi2VW+w8C7jVImnBzLaAdGsViau5QmqAjWNRMyxgLHa2Ctcn7Swbi2aXGYFJOK6q
	irZq9xl3lXC4ewDP+iefbP2EsXs+QilOyOo8c1ITFzjEMQX3e/OYRdR8oAZloZJnIvlBf4
	BlYgclDzvkmauptWNTslDGEVza0sQf0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lgpidzIO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 0C65B43ABD;
	Mon,  7 Dec 2026 04:41:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3EA001F00A07;
	Mon,  7 Dec 2026 04:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618464;
	bh=o0RLcA90eG5offoHvNX16pFdtlJeOKEhXtoR1ZTA+08=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lgpidzIODJcbKBXRU9vgwVgKOhpjXFGVCv6yWmloGl5HbL2Mo0GPWkJh2WdmkbFNo
	 DH0y3wN0cEkE4Eb0RkSbaXmFnyyVlX1SttJMc32N1rvAuqwkEG3EXpplgvTsh6ScYf
	 Js4iitRfd9iz0YI1TK+ky0VOJUP5pZV0oPDQGJw9QTC1W0JEwCXfXR5oEWYYb7VvmF
	 oyFyZwQlZNUGwEu5pBjx8seL/tgoojR8gXF3EEHPeFyU0Uu99Y8zJFF5I3ju/sVUUN
	 5UA+4bt+tKBsap3eHVjxn0gj45Jwa3aM6rP/33j5TxA4JYqKBwYkeDnoveF3KlUVuV
	 b48J2XUXyy4dg==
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
Subject: [RFC PATCH v11 02/29] userns: Add NS_SET_IDMAP ioctl
Date: Mon,  7 Dec 2026 06:40:15 +0200
Message-ID: <20261207044042.3902629-3-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: m7agdpw6jxtcocybit4jdbpgf17utpib
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B4AEF20005
X-HE-Tag: 1796618465-195690
X-HE-Meta: U2FsdGVkX1/jPgWWFBtRPlbB0/rcp5H3EyoNRoxX9HuJdUcSmdrARlL/y/77LpHhn5EZ5GmsZVVi8psKeMQ2Zuw9L02YtQaAS5qLTuTR9DodiAeuTfX+mQV+q1YJf6ljn18QXBDgEtMgWgVk9zrlXN/lyHMS0VZW5AiVqH32NttAAiC+F3pjIQCwipPiGe9fc+BDGdKx2NGDRmy/lBs8f/TMIoZHWiOlrCnOjW/ndFfTHtzyhDKAaL6FX+HadMhri9Df3RQVnlPUujIT5fcASBIL9bA0AZJqPN/dk45stiTXLrLVqVcPt0frh11asKjEfkV4zWLZ+Ul1OevtCY1vZPzOFmdESdJYEDfP/2W7CIn+Yc2Mmi+TAZPhUD7zCBqXykT7FIrtw2ggCIvVAH8KjqFe7SoAujV4aJt9xpSNc9sZLiHbjitSPEF0HP34BdpfDGgSPE/3D6WSTv8O6h/0dJ6wJGaqAqLCgRD2haFgqVpcDfXDTRxAYH+VHnFQIDZZ87WC58CaI3E9GjqlfXp0HXGjPkuUy9O88Z3QxXi6NZLmvyc2oI09gMqSFE3NSjE84FeVnj7Kxtajd6R0NWuIqNM7O8xArVBO7mMHtsmEM9Tt5M8wljxYMev3AfYcYAEyOf6jFbd5znRSjLf3MvxlMtf8IkB8XBTJAbZDfkvG2GDcTKH5KjdLdOlz2MR1hj4TBjUbMqyTVqfa+b3EcsE/Ui+5EBYAM1T+pD9l2n4hYlsQ8sydoOy1bYY6WhQ9J41zNOux6ILlbE8Ub7Hrh9iADBvTMWTFxHqZjkaWwczVILI89AlcB8emzTYeGRMniASQiGDmqpYnROvy26v37lZWjraTpSTu6VVJfoaxC6DsphjL33l6XTyPXeQUp/w5p9EL9pbgutHqly7L2XmHmBa1AJw0qm/9DaJlH17XHofm2/eoOX9aO9l49h8iAiUNPAT0tEq78yni4Gn8dzu+ae6
 vuKS3qOk
 LFF+Y57R9UH1DtKlH36lwnO2IEWTKSjUD12TkXizWjIc8lWze99LP979lcnSP68EP5ClTSiH2c7I+61q+ZFIWRRtdeQMnGI/KDyJtQe2GXkbD1PvllrslEt2vhd41YxWpQEB/kNzU8U/Foe4EVcz8Dq69c3rjTSA2M9O1AQR3jfsTmiesxiC/2vmgpN91FRuMtTV70PCNMgzvhslggdKLWEOpPEYm/YLaMwio5IqQwtMqrhSSDzibgs9soyzycpn2WUz2l/ECR0MthYLFOXq+6g7OJcdVPI2ExEe9PwTtIi+p3uKw7p2MLYWaleXfYMyXmXQz2POrcaRKAA6RtLTaZ5Snd3qETspiN4UbRBIlm+0rJoGYdPhD549wYJD6ZSleDhVMdS9mG09UY3SRLE8A+5VrY6YMwMXoTRkyaLx1Gx2dMmtPa/zre4OZRy0Qo6jtEVswurXgp5hsnoRS9JnqkOOk+M4sHy3ELzPHFIVPnoO3lpQ65aAQeI3mZ1p06rUgmDy8ev+RFrh7oMD/2YOn4+YEPqy5rJZmkSN6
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

Add NS_SET_IDMAP, which installs the UID, GID and project ID mappings of
a user namespace fd in one atomic operation. When a GID mapping is
installed, setgroups(2) is denied unless USERNS_SETGROUPS_ALLOWED is set.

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
index 91232053775d..795893d1292c 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -35,11 +35,11 @@ struct uid_gid_map { /* 64 bytes -- 1 cache line */
 	};
 };
 
-#define USERNS_SETGROUPS_ALLOWED 1UL
-
-#define USERNS_INIT_FLAGS USERNS_SETGROUPS_ALLOWED
+#define USERNS_STATE_SETGROUPS_ALLOWED 1UL
+#define USERNS_INIT_FLAGS USERNS_STATE_SETGROUPS_ALLOWED
 
 struct ucounts;
+struct userns_idmap;
 
 enum ucount_type {
 	UCOUNT_USER_NAMESPACES,
@@ -207,6 +207,8 @@ extern bool in_userns(const struct user_namespace *ancestor,
 		       const struct user_namespace *child);
 extern bool current_in_userns(const struct user_namespace *target_ns);
 struct ns_common *ns_get_owner(struct ns_common *ns);
+long userns_set_idmap(struct user_namespace *ns,
+		      const struct userns_idmap __user *map, size_t size);
 
 #if IS_ENABLED(CONFIG_KUNIT)
 extern int uid_gid_map_insert_extent(struct uid_gid_map *map,
@@ -258,6 +260,13 @@ static inline struct ns_common *ns_get_owner(struct ns_common *ns)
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
index 12fdce33fff3..9e9f50a1fd63 100644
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
@@ -1034,7 +1035,7 @@ static bool unpriv_idmap_permitted(const struct user_namespace *ns,
 	if (cap_setid == CAP_SETUID)
 		return uid_eq(make_kuid(ns->parent, id), cred->euid);
 	if (cap_setid == CAP_SETGID)
-		return !(ns_flags & USERNS_SETGROUPS_ALLOWED) &&
+		return !(ns_flags & USERNS_STATE_SETGROUPS_ALLOWED) &&
 		       gid_eq(make_kgid(ns->parent, id), cred->egid);
 	return false;
 }
@@ -1177,6 +1178,201 @@ static ssize_t map_write(struct file *file, const char __user *buf,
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
@@ -1265,7 +1461,7 @@ int proc_setgroups_show(struct seq_file *seq, void *v)
 	unsigned long userns_flags = READ_ONCE(ns->flags);
 
 	seq_printf(seq, "%s\n",
-		   (userns_flags & USERNS_SETGROUPS_ALLOWED) ?
+		   (userns_flags & USERNS_STATE_SETGROUPS_ALLOWED) ?
 		   "allow" : "deny");
 	return 0;
 }
@@ -1315,7 +1511,7 @@ ssize_t proc_setgroups_write(struct file *file, const char __user *buf,
 		/* Enabling setgroups after setgroups has been disabled
 		 * is not allowed.
 		 */
-		if (!(ns->flags & USERNS_SETGROUPS_ALLOWED))
+		if (!(ns->flags & USERNS_STATE_SETGROUPS_ALLOWED))
 			goto out_unlock;
 	} else {
 		/* Permanently disabling setgroups after setgroups has
@@ -1323,7 +1519,7 @@ ssize_t proc_setgroups_write(struct file *file, const char __user *buf,
 		 */
 		if (ns->gid_map.nr_extents != 0)
 			goto out_unlock;
-		ns->flags &= ~USERNS_SETGROUPS_ALLOWED;
+		ns->flags &= ~USERNS_STATE_SETGROUPS_ALLOWED;
 	}
 	mutex_unlock(&userns_state_mutex);
 
@@ -1347,7 +1543,7 @@ bool userns_may_setgroups(const struct user_namespace *ns)
 	 */
 	allowed = ns->gid_map.nr_extents != 0;
 	/* Is setgroups allowed? */
-	allowed = allowed && (ns->flags & USERNS_SETGROUPS_ALLOWED);
+	allowed = allowed && (ns->flags & USERNS_STATE_SETGROUPS_ALLOWED);
 	mutex_unlock(&userns_state_mutex);
 
 	return allowed;
-- 
2.47.3


