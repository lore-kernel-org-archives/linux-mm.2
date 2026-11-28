Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62FAC606A326
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1zurjGu
Received: by kanga.kvack.org (Postfix)
	id 30D536B05B7; Sat, 28 Nov 2026 18:58:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 296646B05B9; Sat, 28 Nov 2026 18:58:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D38D6B05BA; Sat, 28 Nov 2026 18:58:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D9D716B05B7
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:58:37 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 728AF80788
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:58:37 +0000 (UTC)
X-FDA: 85486195074.13.DDCB932
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id D430F40007
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:58:35 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f1zurjGu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910316;
	b=3j+fwOoB6R4cooD5y45+hGCgovvJwg5R/sHOHzaeAh3kigXIECt1YI5tD30XfBqLosv9qH
	BdYnvmkb85UO56o/QLs6kgTAKMcQfdfdJlPt3t6FtfIXkHWnM+LgBbJL4iiWaf786g3Sl5
	bBNxvLJ1NIkJeuc6yy0hTZ96dYTkbR8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910316;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vM1mKrQLSyzANBNyG1aKfJTP501fkwwz9TXQLi7bGuQ=;
	b=6agiE2/PgcNY/ztfycoBDlaapO2ShGiKV+kCoZCCtnJ8p4dl13TsQL7Dlv2aY/1CCToK4i
	MDS8KlHEFq+41I00gVQurM0UhtqO7kT76Rgv+h04OLXVg6cXJT5zpD5ECuSORAbhojVzCh
	8fpZIQKQLnoEROI94epxSVDsscCp3xY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f1zurjGu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 3864740908;
	Sat, 28 Nov 2026 23:58:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 67B721F00898;
	Sat, 28 Nov 2026 23:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910315;
	bh=vM1mKrQLSyzANBNyG1aKfJTP501fkwwz9TXQLi7bGuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f1zurjGuG+jFAemhtf714844hN3bCGSIgprksPnWr4EH43I1FzM9qyxqDQImOaPTr
	 0rCKGgFhSzccC4aC3ntyFTkuBa4XhDq2gXio4AlchUr1JuNU9ByAtHyQf4eay3LuoA
	 in3bAYq+bdOQTfxVKTrT9S1HZmNt+mlZ+sORXdt6HvOeCFKuwAMwriQCp1oxNJYeEb
	 LymPviPO7lVLSBM7uD7ZjAsf5Ig7rCAx+fY60jT0HW2xdtB7epNeajS7TG80FRrV++
	 dx9InwtsNXBNVuhATWFpr9vJ9Luitok8qmJ2hj2Hi5LWaCDQEvBmatPF5Ks6aa7AZR
	 U9stOui1yG+rA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jeff Layton <jlayton@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Matt Bobrowski <matt@bobrowski.net>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v8 04/29] mount: Add mnt_ns_get_root()
Date: Sun, 29 Nov 2026 01:57:43 +0200
Message-ID: <20261128235808.2369970-5-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kz9h9ue5gs53s8f1t74rfkd6smzw9188
X-Rspamd-Queue-Id: D430F40007
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795910315-795538
X-HE-Meta: U2FsdGVkX1+aSl105AR5BJoVl6d+6twws5hUxTZsp2SdkH4CalQPr6qkAXJ8rFZ7+6gVLgbdSnh3Lhq6Ktg1TmVb+JZP9W44vMoX0hagn80A1OckgzcxJaVHOBZneUyZOZFsSvRovvEw6BOdpSxzcuOIzL5O1cwvQv+q/5KTDRSdbMMxDcAvJ0WfK8SgjTTAZanHU1lBP/OCEk1BlunLMpdA93Gll9yGJBfYqPyuyZ6ptDamS9G40IQP4wB7cibyz5zFqq10I/FVXwjX7jRUZlpHoTvkYXGbg0tKs6YJcpnb9hJXLHQciTWjVqEu40XM+duuiZ1U0UXLJcMpZYIgEFEWj11E9D3VPFZ1TzG+hDFDAXCgnHqWSoNuy1m+cZqGSzA1jIuKQ7MiEd+Qza0vvL7Yb2DRF5pUo5osemoFg2a1tIdDbhR3hplL030vH+7bw+QAn+tkYtr/eouJ8oZ1VxFKwXfLEr2MthKrlQuiv6s5pjitLY8Ma8jJcnlKjwvWVGKzH/lzoHyJVdkLNaKBvXKnOuot41Dc0kQb7LWlEiekITeVDJ1+C59qvQeJdvUStxAO9JvwsYOC0Tya8hRViY3lN1lvWmIcZzsKvX/qv8Rb7hvg+Q+7ZHkpRUCqi/Ko0vkA3Y2NtPvpOZ5ml+pbCQYO5LPKSKFipMaWxxrFZ2M4P3c1KgUboTGWkXeN9bEaQbuS11CONJtir6XrlAu6cafqMLHBjsv85xAnlVlO2XKArzpG+7h2bqhsgzRNseLt+fVrxZX2C+C+h8g8baTFaFeoAH6/ZMjzYK44vjhv1k7LaDZncb3mzhWe7o/8oUENmW6JCSqcv8KfcElocEGdygSIdXicD8pxcwPPUlxXarO+Glovxd1bP37+Ax2BWHIDaQxJQOrE4VhRsn3yWXQPdau1r+vDW5/Wr9EmqA2glOapq8IKMNH7VqncpU8oZQO5mzxQiHvHmMQ6wvBXH6n
 xayZkjBJ
 YRVbTndc8inbRsIO1BgCCwOYUNONhTuhbxH5d6gSEQSfe/5dF2sxpmtdD9ONp7s8MAnm3s4oWGQslV9ISpSGIOPofG7m9m1I2b8hLoPIeVfwfrkQpPJ9ZzOzO7KSwloBoEhIUeE0S+b2lJ62as+tRAzu5rCg+Mtt70h8Q8lWcxOiJ0Le8f5rstcffKz44OgPV95E3LoLi8cOMwA62Fivt+kau2rBh3gixY07pk6DC9tM4XJuqzfW8apMx9JhlUOCdvWHN70vx3T0Eku60XHx0sO0PjFOGQPwON5mb15F2jNMKv8jWzFyYtOxKgnpQT4XmLN90sA552r5WY7EYvep2XNzLAwQ5hYg20xkJRBYA6xq5ahpqRSwyAUuBdpc7EvaqiRWNn/jeL0EjRnmVyaEz1fjLcn7SQTniroGJ6VbH+lsvyi+v/BgbPzZrDAWojsyuJaA1Vh66PByF+/kdoIxanAhoG0tzSD6KwkVE1R5WVLD8kONqGWAkvVj1tpHb5QNMJ5rvXresXnScQVWDVpS28zPQk+YooU0Dg59YBZB2FnpxJ3346GaWGOhglAkxEA4vUwJA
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


