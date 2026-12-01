Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E57B606A333
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9gFcUj8
Received: by kanga.kvack.org (Postfix)
	id 69F156B05B6; Mon, 30 Nov 2026 22:10:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64FB36B05B7; Mon, 30 Nov 2026 22:10:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5179A6B05B8; Mon, 30 Nov 2026 22:10:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EFDC56B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:10:43 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 53C9140319
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:10:43 +0000 (UTC)
X-FDA: 85493936766.30.88259DD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id B115F1C0004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:10:41 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E9gFcUj8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094641;
	b=oq7vqnNxHEQpct0T/JYgyD3vmgbrwkCWKYhGWkcp1r34UyLishr6u9G3vnuEyVENPvL6Qc
	WosJBItVAqIxJNeYZZUA+No7XPJCOrLD9qZYV4EvNPGxpWJZLVButB84po+0bhvSfstlH8
	2J7FsHVJmprLQdPw5evFCcVpwmFNx+I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094641;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vM1mKrQLSyzANBNyG1aKfJTP501fkwwz9TXQLi7bGuQ=;
	b=bFnBZiBSbRk3GyobhHfAJAvie/E97/lMUo6qmvbbiKtItOjVmAYG0kDG/dsaGUbNQrWXnj
	YoHaFEXJP/HXP/0N87LReIPIAaHXS82C9ZpiTICbUcqka/s+ylJ5gzF1tKb44eSsPwy33t
	7KMnZN5zCAgOEUebO03A2AEpT19pDXk=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E9gFcUj8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 04A23620B1;
	Tue,  1 Dec 2026 03:10:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A556F1F000C1;
	Tue,  1 Dec 2026 03:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094640;
	bh=vM1mKrQLSyzANBNyG1aKfJTP501fkwwz9TXQLi7bGuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E9gFcUj8x1CeFoITDXd6lTW0XVbx9aFg6z1LBn65J4Ow+l+uVTgvvZbBs5M659H9L
	 d2Fra9az0Z896WBrMn8JW+AwjFensHdUjT5tEOZ4hb7fQnKGZwVh75et+KvPaYczhZ
	 GsGSYguMJKNiLfo6bOx0Ul6BYfVN7rrxaSZQJXeDeoMAwmVHoGyj/LkkwBdMgKIU46
	 d2Wk0neY7ZeNefoZCUiIWTKU7iMGK8bNI0DX+rhoxZJectVHXH6yrW9yPwOTMDtP/g
	 jaEJaw/ZAZSDZdL5EbjWsb9ZVE7gTYLG5fa4g0R0BloL0/FNaFedTItj5hW/m7EvBF
	 rfWYvv1pjC0wg==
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
Subject: [RFC PATCH v9 04/29] mount: Add mnt_ns_get_root()
Date: Tue,  1 Dec 2026 05:09:36 +0200
Message-ID: <20261201031002.593830-5-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: B115F1C0004
X-Stat-Signature: 3uc9xq48cbjnt8q1wahhjjqtcrg5sppk
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796094641-478402
X-HE-Meta: U2FsdGVkX1903AoMHJ6CPByeT1tGqAEZVQ+x23q1/iQJeWtSITYCi03NqupPOi0kgTih0X8i0Jids+UxHngsoWIShmx32Yk5Nh1svavGuu07Z4D/FmXYqAmV6Tkqf+NMS0opUE+GMLvB2Du8Ou7DSYwri72QRpuptmXnWkeqFNsZ+1OjoB8pLVwDPJ2+WB/QI9eMCTZ0EI3K2WlWO14+l8BQLHJGrXDKM8Vtpbo/nENCU6VEMQCNob8CyvA96y/KuHUnydhxVuhMfBGhXMmzrJ1lf4YAQCKLAIKLyiG9OVv8Het668lT2sYrQVmFZN4dSn6Htqjxy5aRWoChjhJapoJg2wESxVnaR2fx3xYojJNUz8p6PwyIqduD7g8m7KhxJmu6HvAe69WaelygiOchFKNNFZX9F4+f9Gbrvd6tGsS9ZwlVbrqhN5SddLPqZ3kkb4xLUozi8/+hC/zK45/QJX9GfooFFx7DNn/tJJDmkSTWcBmP9B/Zqu6UmFLIqS5gIQhNrBRA0pBpAQ0ivT1uE5cLHM4pckViHJzMMXi/9lRQD0r6DAhYPn8prAiNoLj/RLWgstKkeeFak/5kTXYXE1VeAYaSmdTrOc3mBKzPNM3siBBA9SFzv68oBsUXJwm1IXSGGgUJhzpLfuA8/t7WYS47bBDmjUA7Fjd5z7Rs2QZ5VGQryQlu0s/yCC7KAhwtE6lP4CKSaF0gAj/jT1acVdc1gym5sncgaSUhpUNcpsRXrzuXykKr7gY7T1Fu3J0QueivcqhJRKOTobSy0O5BDh4o55yQzqdNNSJE3bWVvJknAtvo1hcLd2K3iR5JHuzavoG+rnjBtvuPQ+EHgRxIbnZABxt+6NXHR2FPjhMCZwJkRkoozd8RKYhC9gysBydMGlq2ImwYGpVN94k2/wu5Ai49NF/My+JawpgD4vWShLx5NIR4aaF7q29lr2Ov7CSUYetLIWe/M/y8xZ+ZSqL
 5cxB2cPi
 cmVYNYNzzRzIXnRSWt1J3MFXrMtb4C8mIq0/huCG//25Ra+aSK1etOVN3AEqhXdyEJdwdHIJcrkQGy/idx6jaUNk+wOmofrfrT6WwuN+g/LaSOXbAfeuma/7VWwAR6T+tz6K+tb0a/exu4ai0kG54jySF+3MYKcOYEDcGDgk/cA+SstUFEcXfbSvGuYmoCX8zM9D0Lz8jbZEXHElBMRUc85QhTAJNhxgIJrf7Bwes3mJdd4YbVRn/tHzpEy3+mM+BqV8TPuIV+SCyICOaI2X/7K+1HA7o76LrtdECalbDsXMvoXCP2XRTZD4koEsHhkryBr9aHhwsI01Sbkh2cdYRqLud1tGKMzQL0kdvpq412GNxW0YaD0dkKp+PQ9XoEmBN0r4V2/0p+82RuPMs6rTEHdMqiaZJFsLULbW46afVX6Jcw3WjakVwdmwnCP7uq4JDWKKG1SCkL4zgLWES5w9tjS80ms//Ne+6Vxv4mGDszaWNcK2gesHhv2RwGcjmpYgcLLc0dmQlIk2AF4kFBFDo4Qt0dsUxaHKaw9Ou4Rbs0267mEfh65dNVoptqg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Empty mount namespaces created with CLONE_EMPTY_MNTNS start with only an
internal nullfs root mount until a real root filesystem is mounted over
it, and external callers have no helper to resolve the live root path of
an unentered mount namespace.

Add mnt_ns_get_root() to look up "/" with LOOKUP_DOWN from the mount
namespace's base root mount and return -ENOENT if no filesystem has been
mounted over the initial nullfs root yet.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/namespace.c                | 16 ++++++++++++++++
 include/linux/mnt_namespace.h |  2 ++
 2 files changed, 18 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index aecd05ac0170..781380945d78 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6708,6 +6708,22 @@ static void mntns_put(struct ns_common *ns)
 	put_mnt_ns(to_mnt_ns(ns));
 }
 
+int mnt_ns_get_root(struct mnt_namespace *mnt_ns, struct path *root)
+{
+	int err;
+
+	err = vfs_path_lookup(mnt_ns->root->mnt.mnt_root, &mnt_ns->root->mnt,
+			      "/", LOOKUP_DOWN, root);
+	if (err)
+		return err;
+	if (root->mnt == &mnt_ns->root->mnt) {
+		path_put(root);
+		*root = (struct path){};
+		return -ENOENT;
+	}
+	return 0;
+}
+
 static int mntns_install(struct nsset *nsset, struct ns_common *ns)
 {
 	struct nsproxy *nsproxy = nsset->nsproxy;
diff --git a/include/linux/mnt_namespace.h b/include/linux/mnt_namespace.h
index 0acd1089d149..98188d1f7428 100644
--- a/include/linux/mnt_namespace.h
+++ b/include/linux/mnt_namespace.h
@@ -8,6 +8,7 @@
 
 struct mnt_namespace;
 struct fs_struct;
+struct path;
 struct user_namespace;
 struct ns_common;
 
@@ -15,6 +16,7 @@ extern struct mnt_namespace init_mnt_ns;
 
 extern struct mnt_namespace *copy_mnt_ns(u64, struct mnt_namespace *,
 		struct user_namespace *, struct fs_struct *);
+int mnt_ns_get_root(struct mnt_namespace *mnt_ns, struct path *root);
 extern void put_mnt_ns(struct mnt_namespace *ns);
 DEFINE_FREE(put_mnt_ns, struct mnt_namespace *, if (!IS_ERR_OR_NULL(_T)) put_mnt_ns(_T))
 extern struct ns_common *from_mnt_ns(struct mnt_namespace *);
-- 
2.47.3


