Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFB76606BFB2
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osemLHe8
Received: by kanga.kvack.org (Postfix)
	id F32516B05BB; Sun,  6 Dec 2026 23:41:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EBB3B6B05BC; Sun,  6 Dec 2026 23:41:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D84246B05BD; Sun,  6 Dec 2026 23:41:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9B8A16B05BB
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:41:35 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 03F4DA08B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:34 +0000 (UTC)
X-FDA: 85515938550.21.B8D24F9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 59F26A0013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:33 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=osemLHe8;
	spf=pass (imf15.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618493;
	b=4arcX07ucPqz1KThDbU1brrTAV+TfIu1myIBo1x6X4uEzRSH/XDITginnBns+eGgf7PJT0
	QQr5jyxdPHI0MzDx741zoHQJUlvIgaxGdH3/u39Kg/M0SH7EssDArNnLRk16No4/1KhPiQ
	5rKWqs32rN3lxFPEnd2CyLDPaqMyyOM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618493;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mVHKN9gq9kHqBIaZVTQEvG+Y3BRcmfJuZonEeKK++pw=;
	b=BKLzzp5ynehFWsVsYXk+QCqipC7GjkqKsQXExX+VKKQYbXOzYnPrH/tjV7rUKdCtkLwa7F
	BkUdD0Jp4ytSpYsBRDi7ZF9PJGIAhR91/sIdpkGu2QPNka4CpIBzNdtR7jLHpyqbkZE6EO
	qo0n4KNG/wjQOpqvo1RCS2h0Bmo+uA8=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=osemLHe8;
	spf=pass (imf15.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 8C066413C7;
	Mon,  7 Dec 2026 04:41:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AA2521F0093B;
	Mon,  7 Dec 2026 04:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618492;
	bh=mVHKN9gq9kHqBIaZVTQEvG+Y3BRcmfJuZonEeKK++pw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=osemLHe8dEE5DQwzlzpt4+ZUzQ5UdFeoEGH0KbPV/TxsSWj2XBPF7eYGTApP6s3me
	 25N616o1oyohaK34RbDD8lu/wwhRDGBYzoPJtqHqbm4BsismI3FnEKqmr4hlArAlob
	 qc0EOvBprkMNkjmjztLpMSE0RapPqUKsFKRuX7jse9NWGb8P4T93wbYF08s59l9lvf
	 2T9+g7rRe9YezOnel3ZyQJo/JVvKOmXwvltu6rjb3mJcKs/mYynoUcVMEbTPAu1A55
	 gNEqY+E8bN68auntD7EaPNuR/ZGm4JwAO2WiNhrEyZ6XVOA8TvIFb/Q0RL4M8fucSd
	 cT0jd3kgvTGIA==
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
Subject: [RFC PATCH v11 09/29] userns: Factor out install_user_ns_cred()
Date: Mon,  7 Dec 2026 06:40:22 +0200
Message-ID: <20261207044042.3902629-10-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 59F26A0013
X-Rspam-User:
X-Stat-Signature: bup95p6jbpntajqmcpt4e735dxqk7u9a
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618493-484534
X-HE-Meta: U2FsdGVkX1+/HEE4yipfpQfK+eIOqSqMQgD1AES2h/3cradMHDyY8MxNK42L3pBEG7A39MchCb5y5TihCErWPj6cYQfB8y8wYBRFa2WGh80+Ot6Y9qmgUpMUEDrfIC5QibBuBaj5u78xhOOVd8eemPUsELV+YUkYqdwWvk4v1mT2IcmFwOJHcdblo5oW8lLFDebujBt/0l1ioxkCDuSnbx5YTHSxbKa2lYjGRJVAUcZXATXSx1RBA0hIsPeEP4no5Nrn2SDA4eHQlTTTKdW+pgX65H0jrZ9O10ZX6Jd//2EM7Ltnbzvuoy/u6Zfy51vFi+5DBo1qjbfe2bsVcDIIqwPyuJ5pkmKMDxX1d7zpFKqbrfXPyAm0NWKeEtwm2duPA1f5Ozd3U1m4lVWMFHHeQiFsEh7lJ4V6KqXvCrynl46BtFMwhz2Rm9hcNgaOCscw6uA1ilL3rQ4/i1KvNF2gCzrbmBRO3i2fhALW9v+pDeOnmk+gmdQkwxyrijZnzaXV4ba+au+JYMOf4q6YHTKFTb4WfucCnnx/3yErCV5Pe1iy8zYLbMxpAVVoBVAE2tYO5YPO+vRN7H5zGMGIg4mTIcl0TW8Dl/dtC1O3mdZt7sY7IosfTxOXIfB1uAjrtxIaTXknmCrh1WvEqkSAG8evUrzai4XPibQ0PowYnV0pXj8lPYb2L3Xj263pX5AMBQedEOLP3pfny1mQFIjuKuxOkLThsbDfE75mbY4LxuQ44/Ux7/4JtIUndEpt3N9PZegsUxVcfTccTYtfILHbczqI8L0IUtJEm4Sxr3YsPoHKYOnYORS3OJhXHwC6J8Luu+8iImCetdmctPCM++NjMAb7yBhWeCV5pXTqqCjue7Pp3mVpe/jQWUVxQTtbKKWzfg9Lk2hXB9c4hj4FeeB0Kjys0hBHpJ7UOvkgcbeqErFkx4KAZFWXoJsPFLB4dgTEFA7K+pmK59UkJ4hCOB45I8r
 h3+ll29i
 RPwH1OMK13ym3q1dWOFUyEFZl4ax0dD7aQG8BfMw/TngbrfUq8LOoMLm1cG7QLWLM/Gu/V05BiXRq0gkcch0kFr8wHN+u5QK8WduxnVL+UilqRwGqkwVZkqYHn+Y9gJ+pQ3h0BCyHW6c6SHh3mU5lccndcy4rEAVlGogUJHoPjuEZVhV4G3DvWlaDGVP8mz/jvJ/nnzJVKR5/AIqyTGuD/yr8F9XScbc8aD2Qrothhj+Fcc4rgZySe0gMFuhTwsy31UtNTTdGAK2WnJL0HdST9EBT2HlG+ITie5e5PNN+8/N/XJ4firh69P0NZwcM5LQyeI7IvZjc06o8J73Tm1BIKuA9SHTZD8kUkIFy1DujP9KKZJj7eeMoFVBhelTg4Mk5E3EgzYTTv6OD8aiyS7DOhH0kHui3zfXrUSTy5jbb6gql3PbHUr8n8JhqZGGvZmK3bC+xxqJ6vYfT0oHId0ojeepr/6uqWZ1rYtkyJKBszm2conybcjfTRkA5kpmLUocpx/QBPOeDR07m6tM6j19xJY3HPi79ly16+DVcWuhOCHrkShstGC9bGOQAaB5E4zpzydR4za7MkLaHvRDAWyXN2jASg09ImMPRU8y2rFFqFuJNdOk=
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
index 795893d1292c..079c66cbfa1c 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -184,6 +184,7 @@ static inline struct user_namespace *get_user_ns(struct user_namespace *ns)
 }
 
 extern int create_user_ns(struct cred *new);
+int install_user_ns_cred(struct cred *cred, struct user_namespace *user_ns);
 extern int unshare_userns(unsigned long unshare_flags, struct cred **new_cred);
 extern void __put_user_ns(struct user_namespace *ns);
 
@@ -228,6 +229,12 @@ static inline int create_user_ns(struct cred *new)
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
index 9e9f50a1fd63..6902f805a866 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -1584,6 +1584,13 @@ static void userns_put(struct ns_common *ns)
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
@@ -1609,10 +1616,7 @@ static int userns_install(struct nsset *nsset, struct ns_common *ns)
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


