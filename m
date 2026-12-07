Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2ADA260A260B
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4BJPx5q
Received: by kanga.kvack.org (Postfix)
	id 08AB46B05B2; Sun,  6 Dec 2026 23:41:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0150A6B05B3; Sun,  6 Dec 2026 23:41:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E1E586B05B4; Sun,  6 Dec 2026 23:41:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3E8BD6B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:41:12 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 52B33C08A6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:11 +0000 (UTC)
X-FDA: 85515937542.10.54F6963
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id B11FF1C0009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:09 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A4BJPx5q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618469;
	b=bc/ivtsNvVVMphCg2noH6+u7Jb+1fpO2IUDVw+smvRGjqX/4fFEqyerZY76IsOwAgJyfSG
	JIDUtOzGPACBwH9ekwV9w585v+620jXfvnmxOcjIS5UIQhYFX3kKYlwv3k8kzzXWomKxBV
	EGJcR+fH2LVpaWmArDRbiUT7gVYJ18M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618469;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cRUeHXZrUT6IoFLTJUkmt9QJ69L23mg29Rarn242jyc=;
	b=pL9mfYbv7CcqY3eZd3dntlRb7MFsxv/iZKzyCfVT2+m3S+TWCet8pzeV5UYYcJzF1itvCY
	kHVN4dhuuyDb4k6yUajdcRa++nSHVvOrAti9OlX8i/K9//CAy520tzWeX9BKVgnKDKjlTq
	jPMUSlmIZMx9VBfxCK1uzQsCyKWGO1k=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A4BJPx5q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 23ABE61CEC;
	Mon,  7 Dec 2026 04:41:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2593D1F00936;
	Mon,  7 Dec 2026 04:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618468;
	bh=cRUeHXZrUT6IoFLTJUkmt9QJ69L23mg29Rarn242jyc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A4BJPx5q073D42/nc8r3pYka5eR1deY0OKysFNDBdsFDKEyW4fwm2Jan+h5fS6mAU
	 TOWGkI++Aw3ypsOH42UfScu5YlD7H207ANkb48iKZbQ1ee/vqBTTNKxgqNcLd6R14i
	 zbhnc8Aa6J0czDEMbx4IrUJmwSt6+IqfeCTh00OgSjX7MXfwsI6SXpPaWuX/S0/0rq
	 U6qENt08zEtt7LcftpX6jCxgsMD7FhTgBYJf9OiP7wD79wcQT3rdbcZ2fzki8HufxW
	 0xyIXhYRjdUBz3qXKZfhYr2zr4QlfhaIR+G788yLsJLvUaB52dWSJTUsGXen4G9OYq
	 LQucy30VUcw3A==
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
Subject: [RFC PATCH v11 03/29] mount: Add mnt_ns_get_root()
Date: Mon,  7 Dec 2026 06:40:16 +0200
Message-ID: <20261207044042.3902629-4-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kcg148xix4dcqgphmzyws45u1sfa9roa
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B11FF1C0009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796618469-341793
X-HE-Meta: U2FsdGVkX183xpgLZBMBNe7nT5N8k7VLqKeDQrLqXEyr3J5NMAdAxWKpueifL/LhXBfz+ru1C+CoPPgI779ncG0eBSXIKvs87d5L/A4U0HVfRaZ7tdyLe41jBDKxVwTrPBcnaVqy/BS5cBDDDWs/vFZO3AFzjmGud0lgh0Sa39QhBmM5P6OR8nDXzPo2BWEL+vTe7xFSpVmVz4vh7AlRj+7s2NGTTgDIcQuJmC29si/xj3Zi6m4T4V1FjMhADeilooWwXdYU62E70V5IJsPNVnXlenNYTYT4PCLjLKhf6RNVavzTLq54Ou/OYM1fm3ZQgINdn1U9s92SqmPCCiR2+OmDXoJQxgWUh2wtO34GCBHUl+C/cw2WWiq2d+RrWxFcP5a9DeVzJaqsC2loRr0X7gfcAE8f7AR8ZvJJ9EpIwjddeqxSgbEPr89HUVHZwJ0h0JxtC6I2f9Cr8l6Yq4xZ1ROOe4f+jra5t8NhHpFRcY9PjIS6lXyUHARdHGtizSLSSAZcY2ydKKqIPuI7Mc+QkSFUKphaAsmdPoquuyrX3BY8LPkdIy8oTVcxytZ2ugrJXbGYmd6eqT6QVeUaVuAFAjvw7oszup5/Qd1UEbBClAcUD4txehqf9y3IAdYSRw+cpgKqeGk6wEfJyuESS+zYj+UiZzq+0eYLrT7VJdQ9J0jbD2+NDBFClQyB1waQljtoKwKIIqUodMF8Rnx35m4anuZhq85vnUn7UMXAyHZewPoU68cQKcwyjuJz32u7jRlYhe/zy37jh3Xv0JWWPDBUFSS/25X/C3oEZ3JJkSk/orgvImXbt/3/WjEm3ZthO9UjCeUK3vR4FON2uH5g69mIA3cHzII4EB/QUVyRRyo2e1eWPPBkPNlCkBnchnbYZb6GL0tBfvEaECO26RAytU7axDnGiCZDgYx+pbySSHTYOUAA7850N/TgTgdlmp25KZ7bv154XxYy3CvFMnBel9Q
 wJU/0R6B
 0b4jy1+TAmsjLS/XnIDkbUhoegAa2aD1XOGqDKWOd3EJEoNW0sQmjxdMRaUTxM4+nQIPiKtntCcqYLzBxNW13g2qVLj9d4nLgrNCRiidcU9xhJrb/CX5a/xqIb/wHdOi5XA6x0eelHYxSj+ueaDmaAt+CqI5CTBqI/rxr2551gyskrPC8R/1TnZggSrEn1SR74Up4yj+j1bmpPqFDTT10kOaMjbJObK25WXOE9DbmG4iQJsnaqHhxlWxEyJSQ3kk+/hmz79p57+AisxREKmpLdNjuKNZd4k9aIhK/epvQyOEi9193vhWPuxopzo8Lh2hBjp1TLLpRTblkfss74ACx9KXsAWqmYMRXk5vkS1d/JKEuW1pr5ZgEc/0QRqjYpZf5hBx6OSbHS8lf4iy8ogBFcsfn6bJPBpryMk/EZVww+Ot6SHvb4UzAlIibKUubWeFKsPOt6NwAy9epe6vtF6BN0sFOUQqcMYUXsABsM2SY7Cb4nktzx0zgTGTVh6Vd1wBcROGgDGRjTBGe6GeduCDsIS0nHPBa1ixypcSRTBXcDbn7SK2qvuCeRp97ZQ==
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
 fs/namespace.c                | 28 ++++++++++++++++++++++++++++
 include/linux/mnt_namespace.h |  2 ++
 2 files changed, 30 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index aecd05ac0170..e762174ea2e1 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6708,6 +6708,34 @@ static void mntns_put(struct ns_common *ns)
 	put_mnt_ns(to_mnt_ns(ns));
 }
 
+/**
+ * mnt_ns_get_root - get the live root of a mount namespace
+ * @mnt_ns: non-anonymous mount namespace with an active reference held
+ * @root: storage for the referenced root path
+ *
+ * On success the caller must release @root with path_put(). If no filesystem
+ * covers the initial root, clear @root and return -ENOENT. On lookup failure,
+ * leave @root unchanged.
+ *
+ * Context: Sleepable, without namespace_sem or mount_lock held.
+ * Return: 0 on success or a negative error code.
+ */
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


