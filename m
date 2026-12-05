Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 091EE606A691
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yo71UpKI
Received: by kanga.kvack.org (Postfix)
	id B58676B05B8; Fri,  4 Dec 2026 22:27:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE11D6B05B9; Fri,  4 Dec 2026 22:27:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 95B0C6B05BA; Fri,  4 Dec 2026 22:27:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2D7D86B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:05 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 90D5FC02F9
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:04 +0000 (UTC)
X-FDA: 85508493168.13.D9F6518
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id E7214180003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:02 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yo71UpKI;
	spf=pass (imf24.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441223;
	b=t6cedJKMLa8hnQLsERvfZCKs76vxs2oWnOU0ES+NNIiZjB4VzH5lo0fmxknelnxEMNXAxq
	pHMFQmT30eUXXhayqfPh2kKhb0g9JV1HoTi0wFQr7D+K+xCrdyh1efDStQ+r6JV4DsLIff
	hiAzfNTVKLvcvQ1l+wAg+96cdZjXWTI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441223;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vM1mKrQLSyzANBNyG1aKfJTP501fkwwz9TXQLi7bGuQ=;
	b=rtAf954N76pZakBFDkFXG1kT1JQ2D6t2BcTWk2Mi+b45U+UYqJgLSi2NUR2DqVFXbWbg6F
	FkTMcwMC98EuOaVsbbz0eSfF03aPhoayL/gbqsjOhAaSTGrzdQlzje0A8NvBAElEQqM/GT
	myPGzrEu/Hazxr64+g+FOpnYXpwLfcw=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yo71UpKI;
	spf=pass (imf24.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 440C9618AC;
	Sat,  5 Dec 2026 03:27:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 369E91F00AC9;
	Sat,  5 Dec 2026 03:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441222;
	bh=vM1mKrQLSyzANBNyG1aKfJTP501fkwwz9TXQLi7bGuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yo71UpKIPdKNJYNJpR+eWuvPM0eyt2yReQVFiTCaMc2eLgDYqQu6L0d3jFJ/plERZ
	 ESuopCv8RWii7TSmqTN8wvnuXsLLZAFprD5Se3+n9rdV2Wwi/9EMP4gibWyhPZQZoe
	 RLeI87zl1X2ED0DuBC8R+/lg4F0Wh5YugCD+VjbnbPEFHBuuAu7XGK2fJyk5FJNnOa
	 kOugj4qhkSI+yUhONL58INz4Ya7z9Ixs+pLHdKHhMdQPzlPPK6LImKIznzzc1Hp9oq
	 ww+fsufwi01AYFR6BZoYISFLa8N0j6DK411sfwHuqPhYCd6kmjTkbk5ExIOcIGCIUq
	 XPl7qM4R4hDoQ==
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
Subject: [RFC PATCH v10 03/28] mount: Add mnt_ns_get_root()
Date: Sat,  5 Dec 2026 05:26:08 +0200
Message-ID: <20261205032633.1702772-4-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: E7214180003
X-Rspamd-Server: rspam03
X-Stat-Signature: ugum8os37sq4an1kqmkykr4tdqju8uhh
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796441222-293251
X-HE-Meta: U2FsdGVkX19ckXntuqLArh5QevKT2ysP4/3uBk4q9CbtaqlLyq9nVxYj13Tv4k8uJgpb2h7cg7zbCM0KDDXY50ZS0SJmzSjWpu0YgLUPUxdkqKpKXxnL0XTLRhQ5tLTIiWWZlctiEL8zvbZibkn8j8xrQkJyYjRPBiTSaabVLteGB3YXM0yp0oZJ/p+VklQvUTcIOjbSEPm+bE1cibeg5dQZ55slZFKHapzGrpCWcUYQnVLPtbwlDyJLJUtzRQdcveIDO/AKFi7McqjPvwgmilN3ciOcDaHbS055oDNzGoHeHiDhzXGYSZEpE70yH08m0z7N+2F/Y3W9/icuNHxIReJp84tpaKeALKsz8FXYnCkTwowY7XT2Nq0HEk1xWEqrQLsJuCnHC6Hcp5WzoUtNqsPv4z4JXEs/CmJ8aSuXAAMGF+3ZrEKsTa/w0sYZXbwF1v6Fm9RQJB6YS7AUEVkxYVVrmFjxOKXbH4YYAxZhfoTsIv+0vXTe1VTKYmNesbfn28W4El5cJ+GI4MfYWSvypDlLnOenpyCMgyFCZtttUSkyylIBrowTD/sR4UtFOFUXQzRzGnXsSECpekQ73a7lg/rEOrdJZD+cDj4+BFWRrryxxqjYV8SmKgF78a0i3Ge3f2EbJH7bSZZkZdsFFO90+0poUzzeDwzQcAZN5NVlntHpq6bzIIAwIn7JfN3zkz3kWlym8/4wgN2+cJQ3J2LCf2p2ywg6qb7QK2V9goI+CpmzJuIP5oqSGo3cjwjBAicn+DMTU5nF5EKURwNR/jyivVnAehuHVxkhCB5LOleMdfEvNXRktSqxxatgKJj98sf5jF8o8EXMbrJhsHPID7IPKEwIAEyMELsmY9Fau4g0WwnOZUXUIWgUDGVjbIJXT1yjUqzifVhYydV1Vf/9gAaa3FBhvb4lrW5p5ve/rdNKyxdznlkJA0V7bfhFdtJJ7OCIENUbuysQ4afqMkiOSVz
 FjO1856O
 qLrn7Vpgnvpq2VyCTmCPYLGP2QhSs1m/sbsGuHJVxvSOs+KWUAfJGEPTtiKWoy/WGkD1DfIXhAeRmFdvF3BmVg1V93QnUq2Zo0l0m9mHQAxyYmnaR5zGf3a9pD0cCthDt64L0opKXhdyxjK21/cdwRFwzAQtfwRsRcNno0vNodMV1kSq5dqTm6RKsITTu46ES7EsLcX8wJ8Oss+g18y+EeKp7e1CCojFO+Jm097pbkrINCc651Uw4QzdMd3/7miRyECusQrh3cOSbwZI/TbIfE0TVWb2rf8T/SCMQ+ufq3nU2JHwK3Se3JSViJuk7sRU3uuZ/KEyDYH6b5HX4UPldUBU22azUIdysajZLoyApqEri0fV0xk3ivaECzhf2NMlGGLySD/IWs/z8eVMnE/0sSTKN3qqQw95fTgOXoAY19rcRLM189iyET8/+WsIrMMFprpR7FLeNSN6AJ72VweJ9T11u05YI6d634vNR2ooypx8IsMNYI69xMR16rQHPZOA5PvnfbNhYWdlUUa6m8VYsDXegUfDIAQ/ryyThxYAg6LM17fF7f9WBUhQRcw==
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


