Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3833A606C298
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/J9T1SE
Received: by kanga.kvack.org (Postfix)
	id 7612E6B05C6; Fri,  4 Dec 2026 22:27:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6EAAE6B05CA; Fri,  4 Dec 2026 22:27:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58B476B05C9; Fri,  4 Dec 2026 22:27:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 072446B05C6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:31 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8F70B1601BD
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:27 +0000 (UTC)
X-FDA: 85508494134.19.B59D121
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id E50A080002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:25 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="d/J9T1SE";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441246;
	b=coq0I98SmuEnbFNWFDwTyVGeDe7swvVVvGP35f/tbjOwJC4EK3ZfXX5LtuqKq43V6vfq3c
	7Lp6Elzy5tWUgCQ6a5u6A+MunS5rZuA7+1UHhQl2bOd/u+zJpdUVpKzZlBHsSC+2wTshae
	fhf43P2W8ZqieKyG10HIMY2SOxvbm2E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441246;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o98fbi6aj2dVZyyKA0ALCxXMMSnZRQyiRsj3C+0iBFg=;
	b=dK5lbXfo9mUUEZMFXlfhXYgwgq20+983BAQJJr33n55v577MtcGOhPhtSEaYa9gQfuub6Y
	AB0AUF59p4RbKxLkzAwadDa7+EBTjP2ezSs/L2s1SdPURDRtpyHguynmakrOXjFeOQPI8V
	qrNmcqe5rVT/y4kr509Kn8Jv+Bda9Pw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="d/J9T1SE";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 371D843D52;
	Sat,  5 Dec 2026 03:27:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 611691F00A15;
	Sat,  5 Dec 2026 03:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441245;
	bh=o98fbi6aj2dVZyyKA0ALCxXMMSnZRQyiRsj3C+0iBFg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d/J9T1SE1EIQfFLeSzzeNUpHcuhK/x2ibLOa4TKs3Hs83FvXCl/5v5iiZ8sm4uxIF
	 xYBGyLpHYREY2s0S6tBdlVgOMkwnYsZKUCHgUOcxM2kgrtQpeRmCX+CQYEXEHC59cP
	 hLl4SI3in4UsTmBK6bE1ZMX7njuCVjhvjY7wv3ejxuPRfdMtG3xm+AJ0mEvKhpblex
	 6xI56vcX99rXaV6mWXbgvMwj8GB9hv4WpkkCZQuPYT6n2SZqdhcUW6fqczG4YvjCq3
	 5l1Kv4LOKpwM2RSpDVp0ydGPG50ILHjREm9JXieF1+W7IL1NC2YjcSuco1rTB8Rho0
	 M+iTseNCTEnXA==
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
Subject: [RFC PATCH v10 09/28] userns: Factor out install_user_ns_cred()
Date: Sat,  5 Dec 2026 05:26:14 +0200
Message-ID: <20261205032633.1702772-10-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 47j3519xufeqjqbbqpftpstswkagstyw
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E50A080002
X-HE-Tag: 1796441245-13890
X-HE-Meta: U2FsdGVkX19t5AY80xvyj6vBhYNPJIQR2P51w/m6nE54ZLOWtEkT2dCMlUPmkqOZX5NyqnH5DKtgCZhl/qn4LdW2TjB/mAM4p8/l2yKCA2XHhUMJS0EE5Z0q7d1gMVdPxyphj/IuNM9USNNyedUWJdemjLDJP7f3nvIncAzoJQ7M9zE7ohtZVut84RE/fjfmRNUIcFdH0K9Cj2a18qlBxzyYvkmXVHbvnnL8Iok4Lud8kdQ6U/WlL7jNwnLXxzIeF5vUrUQkVpIjK7v15uyv2Ias+hWdYnNJFBERpJm4t6Z4zWdCJ1PpM6YWrQufJitHQNqb6e9qd+RdfJJR+TX1nNUz2FM/Cer3RItlv6MziQl0k9W0z5qkOvJ6+mLkVL4Fw5PU0QmDSCKKlh2myJgsDAOYa7y/0c3nudEgP4JE32SugXlelgBw/PB1UMwJf24KBu3oGsu10J07cqA1jzwwya9NjZkNxVUTZJbHA7ghvmtkKR1Dw4cdAbniaDyH9eRwoQlccRhiCclJRJQUX/rKI2FDskNrVjtIMshV9Wez731eyrXyeU56TZAoXYq62nFiDFABDetb/9iVlDeZDhQKbifrym10gRie23HI1hgt9Hcl5FpJHuebKxFfhRkrIYnaWXbOOnpbBg4U9vuTx1QA30PLtUEH8ZAXuV2ZHk14RYL9FdOANthbjUBYewBwszmBLKEpv8xtNhGUwYxsGMSdp3w+uO++qZq0cEUGqgCQPVfMryb/axFGl5jvPUCUjmuUTrygjPb7tCfHt/NFWrp2hnQvKkS53PNJ6vJJoxyz+LyCq9ctkNPjCINYD0Nbsu1HB2Bb7fUpnGAiW7CqmzGHGlJnJlh5TTcsWShOyizFSK0w68lOo2C8pdveIN5sxUfTyJxtDkY4mzORJNVcIXF3dMylzqKoqMBiNvZe9PNMxZjrAAXE+StAR5gW/8VnTwjj0P3v7hMTelBvNSdNrm3
 B6lB5Cdx
 5ibAyC+Gwti2I5+TTRGWRXR4aj1pxYkKMK4HzLZZgYpliVuLSGTFiZKmcPQIVgpXe6+PvEALr1LrlnDpDctxentSK0uzKHLZ3PtgmejCQfk9QG3aJSdEOLO4lrtAMba/afpLSKArEA16rPDBF5HB5wUa7gmEKiR9TT6WREi1NkqVrKjjPfYhWkwfuFGEkUmEoCnN2IJFoty4WXoxLvcI7jXjYe/lSauu8HH7wLz3bBH7DVtWjcnVBVeOojvkq0MW9iu8/3I/vex7jYMjWgAL6yOVqSW3hCpcQPgNaI6PE3War7xOQoPSkY3bZL/PUPnASBI2AixmsIaexWgsE7s3xrpW9kMNZ9YtbOdB++34vHNXfrm8bODxxI8QZvQPvL6CWHmuUrQQkuO2gbYbkPLIErEcEYEf36rZJ2ePTqEXdgadREClWb28+Jy89Tb0tgF/qvXcHlhX1cZEiqtQsbNzg3Y2F2SbW9HE7w2smN56q8qV5Kyh8sRlRAunpCncNO5FAzTYdKySAAAns46pVj/HoW8sxvoyGvss7KN46bMV0Xer5Cxhi7WBtEFa2OA==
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
index 190e8c1fe202..7181c6011b44 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -183,6 +183,7 @@ static inline struct user_namespace *get_user_ns(struct user_namespace *ns)
 }
 
 extern int create_user_ns(struct cred *new);
+int install_user_ns_cred(struct cred *cred, struct user_namespace *user_ns);
 extern int unshare_userns(unsigned long unshare_flags, struct cred **new_cred);
 extern void __put_user_ns(struct user_namespace *ns);
 
@@ -227,6 +228,12 @@ static inline int create_user_ns(struct cred *new)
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
index 73daac18e634..0a6d77b57798 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -1588,6 +1588,13 @@ static void userns_put(struct ns_common *ns)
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
@@ -1613,10 +1620,7 @@ static int userns_install(struct nsset *nsset, struct ns_common *ns)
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


