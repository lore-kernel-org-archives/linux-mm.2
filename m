Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 984EF606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGFx+9gG
Received: by kanga.kvack.org (Postfix)
	id 763176B05BF; Mon, 30 Nov 2026 22:11:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 713B86B05C0; Mon, 30 Nov 2026 22:11:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5DBDF6B05C1; Mon, 30 Nov 2026 22:11:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D58516B05BF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:11:10 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 635C4160D3C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:10 +0000 (UTC)
X-FDA: 85493937900.07.DCBF084
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id B34DA40003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:08 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NGFx+9gG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094668;
	b=yY0hlZ125GPX+f7EQljUHzS8+Sn1BvloI3eaaFjbb2jt5P6yVIr3LdUIauC9EHg6nlYke7
	oqpiU80pDS+njYbE0tEB2ESvpS+ivdDVJV9H5qLbUrK7Er8tTvLVlMbm16qBC0oPC6UWvh
	PUYJOnSyjqIMUaHmweCYGq/R/PKRuPo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094668;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PSpzlRWMQthMrjHyEFWS5Zj3yGcc76i9zn+YgalUkxA=;
	b=MYbrtnNffTlTBBEacCdHx3TkuAe7R7DeUDUHk2kTjiYzST5ldccJ3FFqR8J3WfimxPgMUc
	wS9CNoNrLoEBg0FRVEQyVgjuDNsCFFqumkRvV5Aqi9t+s3rmYTuPdTDuWU4qe2UfgE/XTj
	GCAkC7XxQKs5MQEL46PX70lu2QwU4Qo=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NGFx+9gG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 05EF043E47;
	Tue,  1 Dec 2026 03:11:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 326651F0093A;
	Tue,  1 Dec 2026 03:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094667;
	bh=PSpzlRWMQthMrjHyEFWS5Zj3yGcc76i9zn+YgalUkxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NGFx+9gG81QSOSo7liTV3kXD4HyOnjPwowNP5EImiuomWCUbm0I8Cz6k9TUXYOKxF
	 dauyA7i4l9r6vO1ZI5aXg4yHO2rfT6uChpB38D2aunEDIDKodrBf7Bv/7CQi4ctBoT
	 RXMq6w8WuF1P6AIKp+V59/bICYIqFB2ybxOkKUvRw5N8ElFcAt9K5A+cT/+T1Ql51b
	 Nity3krlWWlYQTwXsI0bOkpkbXhkEkaLTdU8sms1LtOU8RUlwYSgQ9unZcyFqSQOpj
	 60T5M8tqMV0DOY/zY1wxYhyTHC+kw3CQ5O0DBg3u9cmlGRDs9rLr+MRlZ6u7uw6ZZv
	 dyIDY1dsHawCQ==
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
Subject: [RFC PATCH v9 10/29] userns: Factor out install_user_ns_cred()
Date: Tue,  1 Dec 2026 05:09:42 +0200
Message-ID: <20261201031002.593830-11-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kmgrrks3wofenzxf4uk1f8fi8mejpjks
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: B34DA40003
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796094668-400332
X-HE-Meta: U2FsdGVkX1/Y0pxXvMdON0uI5eucwdXMpr/kNmEovz/yN9CFzw2gxYNeerJUTMfzJ1wYZ5adB60RxW0Mgy9GVbVUijYFlisyFvWTxnjAMAflcmpeyoRK4Tyq0ntbSu7BlV9xGvY16K0PubbPrQb7yywj6FPPIk0qm9ZuJ5kplKe5t0PVNp+yd1t8U88VXjzSdACWC/Me6wRCJ6XhJR7FKD5z8II9fk3yAGLT5Tt1YOczddfdQRw1aRkJl0YJnlcBfoPXPfwj/RyroVOjicIc5pn1u4pIYnTKnDdcqO/zKt/vEi7LYeHee6hj6rbsLOu+tBH3hSj+aoSt9s2U9SVm0ivRB+lmYJ4nnHH7G8JcjTHW1UjkqIaS9Nhj8K53xau/IaPz2DOM66ABD3/GFnobpI9g3+sPrMxeLo4a+1J0UflHN2QbFPYQyAM+BRrvq4uGT+osYZ86mwQisQQD3zgZAOLJu6m1vDnjBdZnmAPLtoI5PVfn41O9OQF+ZzImYIroWsUkrM9e3v/GNpDPSLVt5b8cXQY2pErDb4zeMKfEpgZ3DODX2i3eUp7L1G/V0aFW8enlraH0gVPGaFLZc3qZDbQCLygpoYqotcKM7/HjZ0bYNPO/Z5LcRisGTTtKSp/kqubr2ZquAH2EXoM5pY9Nhrvig4pGZ+aUnTzh2uJpt0aQr0PPjGeFvvLHYg9VoThi6Hi0ecBFDiK3+IHBuOFBX41w70brwdh547VhauI4iaBa6PNsTZLfa8SrW7piBTmLioj+ZkB4g3FAgxEs4VeF2g6akqQLfyehssZj4rmYbo8o3GtYy5ddZEec7W0R5dNHE13a8MVDkdqO1qrtE4QID8pebRA3VzAnNu3JkaBr/v4UzYPK37pVA6op4fEnpg/La7gnl2D1STnNL0FvmSr/pC64ahd5zwm+xvs1ZRI9aazrwsGLUYaZsZnP4lWBdmeddL4ahTDeyPnM3MT5jT+
 ERayxETf
 ijBf4HhGfu0EaiZYW7MIYH2rjh6qvRfCBpu5B09p89N6vgOGCpwAV+UQYyDob1YYcC35CL0f7bFtciOc8wvpy0wTj3XguhWRAbDRJD1NwFZ6dHSecG2WjuX1LnaZGzKFvNZClDMIe5HjQzGwVEDLsDjYLD007/dMd5UxTGZYf6baeGUG14c+XOsQmIy4lcH1MHp5KXJ9qKe1jsp4KgxG1J2RSspA7WjRlG78qXHmHlRR7NCjipho300NM4IdoeSEvJ/+Kbuy5lCNY1ACNVM+BW/8Gd6xT+zjV05P5A1A6wNQJMd/873X1rYH4HJcm3UrrE+yOkUhz4KCxZT2vezaPO0F2b8XR7DI62R72JowoV0NCXlf9CUP9QixVHQ3ReiARIWagduikRBdhqaSmCfTdY61coou3XeMzNDZtWWvRXtWOzlcNi7EGD11/JwftmlBRoOUDzyRpXwiMoxKRn+VztLlJFbpJ35gNtTjtofJLJ3Vw/n718bWJxajWG2wBS+H4LrqZAtOczDkgIEuqheEhbALB2kMRrG5Mf1fiSbe7uanjcU8BDlaI1wVkzA==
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
index b4a50edfe003..ecee91aa2257 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -182,6 +182,7 @@ static inline struct user_namespace *get_user_ns(struct user_namespace *ns)
 }
 
 extern int create_user_ns(struct cred *new);
+int install_user_ns_cred(struct cred *cred, struct user_namespace *user_ns);
 extern int unshare_userns(unsigned long unshare_flags, struct cred **new_cred);
 extern void __put_user_ns(struct user_namespace *ns);
 
@@ -224,6 +225,12 @@ static inline int create_user_ns(struct cred *new)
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
index e5054e273e93..fe60a71f0ba3 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -1613,6 +1613,13 @@ static void userns_put(struct ns_common *ns)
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
@@ -1638,10 +1645,7 @@ static int userns_install(struct nsset *nsset, struct ns_common *ns)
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


