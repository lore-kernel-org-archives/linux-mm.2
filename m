Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54F4A60A2607
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPIrpjUx
Received: by kanga.kvack.org (Postfix)
	id 57F4C6B05C2; Sat, 28 Nov 2026 18:59:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52FD86B05C3; Sat, 28 Nov 2026 18:59:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 445056B05C4; Sat, 28 Nov 2026 18:59:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 213236B05C2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:59:06 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AC020807B6
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:59:00 +0000 (UTC)
X-FDA: 85486196040.15.38CA183
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 0D6FB18000C
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:58:58 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kPIrpjUx;
	spf=pass (imf24.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910339;
	b=Gt8BVvfQ+zymqaonbZKy8lyaNyFD3t/qlLncGMS+fJwhHr0ChEvbYHArG3VRHjqZ3aQemj
	JU1/FpjuoqZdFLblX2aGQeS+eTFbYCacZGwQ0DOBirgH0lpl+jgx1+gjwzl2ZaxXXYGPwX
	QVMYs83oyoiXot7Z83J4fvfFtcD2SkE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910339;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PSpzlRWMQthMrjHyEFWS5Zj3yGcc76i9zn+YgalUkxA=;
	b=osbXeP1/SFSRqbBcvrzldYeYzgoBpLeRCYlQ3kfJRyFMk6ShXcZPwM/lMBJTkKC9fB7A1B
	gZWK+//8C6WhLFdkXlGvRnBLan0RyAFWCinxSBWcPpXkJQgRY/FnXw3p50pfOl+6GmtJcU
	kM/Og6qapY55b/NJy5/w3kMhpJKS39Q=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kPIrpjUx;
	spf=pass (imf24.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 5C52541F1B;
	Sat, 28 Nov 2026 23:58:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8B21A1F00924;
	Sat, 28 Nov 2026 23:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910338;
	bh=PSpzlRWMQthMrjHyEFWS5Zj3yGcc76i9zn+YgalUkxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kPIrpjUxc2XPxCdDyk2x8KfdHMmhhl+2XgnFI1QJqSmchs6MZfhJXpWE+pjy0Qpqn
	 Pi02X8ANniW9ruqvPWEayA8zVzYVsmfRXfN/hUtOz1do7BFQ+Ua/YbVbr6Dl4f1wx+
	 JN7rPcIP8dubmMc10pxz6teLVQrlUgTMX3jW+x4EDei8FoV/Up8Aqemgo9XgxPNkOP
	 dt3LAbhNu/Z5b9/T8eHCrBjxZOWMGmB8MvxUh9czi433QAMQZGts/wdxrcZYpvbd2h
	 0xulz06sKsSwYcw/l53EhnzxRYf2RJ112Rm9icLLu7q5Q+NeXA0ZaFY91zSgBlO48R
	 Siaz3JohlhXMg==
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
Subject: [RFC PATCH v8 10/29] userns: Factor out install_user_ns_cred()
Date: Sun, 29 Nov 2026 01:57:49 +0200
Message-ID: <20261128235808.2369970-11-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 0D6FB18000C
X-Stat-Signature: k57nnsdcx6b7dubbwkjyx4ucoi6igf3x
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795910338-219852
X-HE-Meta: U2FsdGVkX187r706FP+myx4QZu1VrcK/W4rhdGQyFXDaiHNOp4AcnoUvOr8AiEFpsfoXCqYTPGTEXEmXYT/NUP6EsRhStGYe+CP4mZPl48AQE34ApXAIRYC4oft5iq5Am2KLEPqULE+rejW86hBI0GMDejhZE1sTdEGpnBpUC4yXfvxmBG4KLWOdPiV+6xCJVdkJMTaYytR5N88BUFF5h3xqN6Lgtf4g9iDZSusglFCfIALTqxR+Cuz1wf9tYmJkvwEeVLHLn8kD3vKAR8IVTacFha1VHvd8cTUHdqLpoct+VCHAnvWnnp3o+WorIbI+/pSOzQHGgqQ5UwcO5USICnwEE61BeoXxe4ObAl+hecvP9p6KzJyu2iKTx9N2yy42wwX+wPO2SV2CNgiQcKUUQ6F/oallGbtW3zkn9/rLl4jCkh2A3025Bgl61salCkhMKkoAZ6ScUMsTUmReLvIf4WexyCGNoqEZKsKGfMrxeOXdoVNcUV5tF75ndA+kLZQS/oua7c5bj35o+wtcBDZC/1Ez4AcfuwZh6aIpRV+FeMCIy1xuABiS0epnk/1gCR/eZRp07gWqQu2B3Vgf1+Xj9TJi8rALJqVP0WtcJTm4lMe528hjetnyLtbX+aWZ74jo0GrRm+prN36Xoi/p6JtrcWqtT5k5OdyqxGpUbAAPOPSHTUQgG6kdtDmF7UELl/zeDbHgNoIs++KNuqwqLcFjzoc4lPiSnwNCz0oWDcUQf1ehIf1vv6wcjHHbOPDO5Zkm4mXuGGtAEd281KhGTkgu1OlZctZOhw9kZnUFVUW+9ham4W09wntHEeul9IeAaGTMVga19q/MGeYoUslgGvwC+U3ocTpRaXuaEi98fjz1wbEoiXF0SgGdAIUyXM55wsREB9sYWWhebX44V5OrQq9yqxVZApnC5OPslOMYSRsNeiQ5yKosj3WR5Hu0uE+6GgVWW9b2HNVhpv4/7C6mIku
 dYuMoo0P
 TJYyC6EqUtfwlr8oJJEDAhAw+NESSadz8KN2XnHxcL2fsa7Wo4dXLvNvxpV+RwOEXy5BOc11UVWMZp5PPruXSjRKjuFD5cJhlpjCkRZHwb/TghRcTBD2nNJ47tjSfr0Nk2e7eRo05abrEsTLTI5dxbqHdj6sL/8SBelLTOMi+CbklGhPL1+tNU+zApYMMwpm46rvCwuRJD7QioXEDD6jp0/eZuXfGAyZbfirf7V79XqNLzETdygtLVW1gDGHnUKBrxa5gjibTLd6oOVl9Y8Jo/k1R4f2r9xo+Y+tNUDap5f4WhNhFDqduHvL5JOcUeKNTtWdFB363FJyKy0UzYOWtokOiG8cb6QjHr6T7fC0UtNuPoZqRrLOamffiIBKCjQ9dEwqJh//hdDvHsbwRes7bxoTI0DmygOJtdpUxj2+xr3OnEK3Bwma8uOk5O3k4Pw15GLNk6vPvP0X1xpzBdgVmomwHbSA+bfndytUkbGChW9f7sD4Kf+jZvGHhD9BDci+Lh1GndEJkjXdjrxsuqOpputy2u40uuynguvIh5eG23iekUAGhgM7Tm27CskOOusRVVZDD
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


