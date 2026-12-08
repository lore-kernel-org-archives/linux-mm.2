Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C58BE606A692
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chuZFrhX
Received: by kanga.kvack.org (Postfix)
	id 0A5EB6B05CC; Tue,  8 Dec 2026 09:45:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 07DC56B05CD; Tue,  8 Dec 2026 09:45:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EAF3A6B05CE; Tue,  8 Dec 2026 09:45:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6E13E6B05CC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:45:49 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B697D140B3F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:48 +0000 (UTC)
X-FDA: 85521089976.18.235EB6A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 0CE6B100013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:46 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=chuZFrhX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741147;
	b=7WuiDYttBGv7+zjyZygd26KZUIlwwr0qhMA+A+oAaSBzfQWAtaC9KDp3YhecicrI5N+6qU
	3drD1/eT31qOEnaee1fyHOJ9IpvZtbdLKCnoyAMclGDVzjiffCRP7Fh9Im/EhMOpxoKGvQ
	1G+6MSYJmhgMid9tZ5fXLqELbf+CYwM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741147;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dx8lDmfMcTQQLXQn75hjEBHMwSRbd7B7KZ/L5fEXZsU=;
	b=RO/AIjqcNw2kDfA9ZDSI6UdZk2Sz2MiEO6m18m+8TwO2h8uapAa3TpNB7aWDC8/L3PxhTz
	2vTmbic24e2PglFKb0/X7SS2+OtAPWlb+GqyrBF8dc1THvJf1A14zGcCmebbuBsJ5UPQus
	f0/SHXvRoXePGdP11N4b3a3tNgiI4CM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=chuZFrhX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 59B9340C18;
	Tue,  8 Dec 2026 14:45:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7F3101F0092B;
	Tue,  8 Dec 2026 14:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741146;
	bh=dx8lDmfMcTQQLXQn75hjEBHMwSRbd7B7KZ/L5fEXZsU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=chuZFrhX97OmLHhBVFV0bHEaIthuJzFJX4dwY3fM7To2pUICTTBOZwWAjy320vP8T
	 MVan3+SmWcIm8orHowhZTD0htijZVO3MsOpt1RHMtD1AfWDZdgR4eh7Ba+hrXyOkqM
	 sQwnF7kl77fcUjRoidLBANvkK1mmY1SQP1LChgDIFUJ4q4f8CjrC9zhlEoPfOlw+Y5
	 wC2TWNRBxFUBQtqVkOsyxhLsqkv+0TDp0y+RSAzCVZXhv9St1u57+y48Ll6DuLlEEm
	 EIh1nYbrv21YPvggXHZw41ZDd+VeRZTYVwnk0yk+bKTBHthZEKRrqVqeKSseAlKfU7
	 hLCRhzSLRgB2A==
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
Subject: [RFC PATCH v12 09/30] userns: Factor out install_user_ns_cred()
Date: Tue,  8 Dec 2026 16:44:39 +0200
Message-ID: <20261208144501.1176622-10-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pbjf9a6x57tcj1dhnumg7cyhjao4k9qx
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0CE6B100013
X-Rspamd-Server: rspam07
X-HE-Tag: 1796741146-508245
X-HE-Meta: U2FsdGVkX19EHfJa4A9OkjN3CkHoWmAR2hysAE0o1idQn0DESCQTXRuQqWssu/uZpAhQ1RRuXHr2773hbMxd5DY1cWTe7prGnkfVY4iCqNjSh28HsG5PnuV0+z3ggQieB7V/5dhFMonJaRpMReT1ZctEenM83mL85PKelrHvvWVXdfm7Nve7k56HD8j73LiTY93mXSCb6K8Mg+ExzRvluLWaBPWIR044UaKRqs7JYbMl9uGrBa4URN/IhcYWCucBmnbYVf1TF6UhrvLmO9ztawrznU1SB5nemyLypVasdQiIcuRvcdqBZIL+c2kpzjwyN1vYwnd2AZtuAP+rxiN/UHZGI7lBd7M3IuQYVbkJ9Fng0Ep1QFw7FcwFgbLJ0qhtGnIpPH2xSGaIyjDbzOt2X7twPLU8qGbCDdcu2Xo1P2Fb6FZIMOXep7LSLbsPeQt7ovyYzUopMRlOn6TkbxUvfk2LTRg3SekVWiU7CdMxeYLFjvUCTUhNnbpoOrNwvmZt14mLJzbkH8q6/Ff0AWiUCJwLYrrlwvc7+xBnpsmuprvFxgZmyob+7yr5NFlTTHL7NBlftTwyHH7OIaU9t2PqAr0SWK/9ZJKvsV8gWYsCwToGmINpz2KC2FegXLl8K/yjNHRymE/0vX+Hg7vFLeZdR8gf2R3q0PS+Xd/aXETyfSzENDXjQlTwTrNUqqT0QDp3D917aT5R+HDP8QQ45Ys1qN5WIZSZh3FsTHMAKMZbuSpfxZt4Dr6s58byRVVqKDMIM+Hoe8B7z/nxyByURtaBubYqdL9JLVm77HlSsEyLVeZ54jzJuqeSIt2akHuJO6biMo3laoi66eXZAZt2W4ZU5vkESnNZorPScF2sCSb6NuhswiaSWsBz3WWZVvecPGPa7vP05zUDXhhaoHkW9xe5U9iB3PLwQQ2QHTLlqEfnuTzqJBOmhysDSgRKfCVpCnSQxZ3Z6SLBw+pWrLZDPdp
 hmvt5aST
 K4RSOxMUXCK+eN9CHM6KS7j5MNsV2vSpC7Jja5E5+dv4D+9WeyC5dfvP8IDpX1t1XYBNcz5hi7wYWBZ8yJIs+h05T+RsqO+YusWswXdNpa3z1V1WUn4QTDNG+yPzC2OPU9FwZahTQdqVKCJRon4g7NN+8pOqoOSC4+VRH7eiTmspFLoPRbpSSx76tDKiHg9YRN4PVA/E2qa4QVh4z0boiLdG4Qa0StbMArjgbdu+QFDFuzcDR1RXb6XKAfndv+T1CMnNPdtQUx3vtZ2h1y/0U6K6yugYAeEf9+KOavFhk4we4/z9tb3jjzZGKygZKc2tW/xMbgbScHKD7yc2Q/8Ls80NfEvN5Rks5Mn7CXPUd/TZr6etOecJWF5XDyPQyD14GQK3evSaR0tDg5ycjgx3ZsVw9eSXPE3UvbNf+zQZK3qVwRhHeeO7rJDAojlhRJnUaKrnbSdueeYhIDeAyYKhKdqWsYsdsYQ26VPSoStf5sCRVGpPznrQwPbPfMzazEhMEaonAVa3OS1xp49oGir6k7kpRVycCUeEpDuuT0PwJ8de64uP4ugg5whSXXg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

userns_install() updates a credential's owning user namespace and
rebinds its ucounts inline, which cannot be reused by fork paths that
switch a newly allocated child credential into a target user namespace.

Factor this logic out into install_user_ns_cred() with a !CONFIG_USER_NS
stub so callers outside kernel/user_namespace.c can install a target
user namespace on a prepared struct cred.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/user_namespace.h |  7 +++++++
 kernel/user_namespace.c        | 12 ++++++++----
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
index 4b6c46b3db46..8c35f423f5ac 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -191,6 +191,7 @@ static inline struct user_namespace *get_user_ns(struct user_namespace *ns)
 }
 
 extern int create_user_ns(struct cred *new);
+int install_user_ns_cred(struct cred *cred, struct user_namespace *user_ns);
 extern int unshare_userns(unsigned long unshare_flags, struct cred **new_cred);
 extern void __put_user_ns(struct user_namespace *ns);
 
@@ -235,6 +236,12 @@ static inline int create_user_ns(struct cred *new)
 	return -EINVAL;
 }
 
+static inline int install_user_ns_cred(struct cred *cred,
+				       struct user_namespace *user_ns)
+{
+	return -EINVAL;
+}
+
 static inline int unshare_userns(unsigned long unshare_flags,
 				 struct cred **new_cred)
 {
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index b15cc0c62dba..4935192789ba 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -1559,6 +1559,13 @@ static void userns_put(struct ns_common *ns)
 	put_user_ns(to_user_ns(ns));
 }
 
+int install_user_ns_cred(struct cred *cred, struct user_namespace *user_ns)
+{
+	put_user_ns(cred->user_ns);
+	set_cred_user_ns(cred, get_user_ns(user_ns));
+	return set_cred_ucounts(cred);
+}
+
 static int userns_install(struct nsset *nsset, struct ns_common *ns)
 {
 	struct user_namespace *user_ns = to_user_ns(ns);
@@ -1593,10 +1600,7 @@ static int userns_install(struct nsset *nsset, struct ns_common *ns)
 	if (!cred)
 		return -EINVAL;
 
-	put_user_ns(cred->user_ns);
-	set_cred_user_ns(cred, get_user_ns(user_ns));
-
-	if (set_cred_ucounts(cred) < 0)
+	if (install_user_ns_cred(cred, user_ns) < 0)
 		return -EINVAL;
 
 	return 0;
-- 
2.47.3


