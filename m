Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDD34606A6A7
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gr2rwiDz
Received: by kanga.kvack.org (Postfix)
	id 315AE6B05C4; Tue,  8 Dec 2026 09:45:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C6666B05C5; Tue,  8 Dec 2026 09:45:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 167036B05C6; Tue,  8 Dec 2026 09:45:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E7E356B05C4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:45:25 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7969BA8B43
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:25 +0000 (UTC)
X-FDA: 85521089010.18.015833C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id C0F2C10000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:23 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gr2rwiDz;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741123;
	b=rXYPDLhLZuoIfadQNCKiY3YlXydL+LH0TJfx0ZX+uyvZuUVW8Df4vxXeKafK2eA70dTAvl
	o7BIwOLWq6mJjBGbzkQUwrZY0achIZCuvcovC/8SRwlslYJQIksE3HG34SwLFKQ+xWvMbU
	9TwwJ13SldbryxOfe4sfRQjbDlmml7w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741123;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DvcjGI/c31/6L7nJrk5FdxKP71GauyhC8X9v1W01Ck0=;
	b=iBfKfv+x5Y+FjPfdhl0kHwKhZVzYZWzKm4Fzr0IVEpkH+nz8X3zIzjQ7s8b7/kLRZoqYED
	t1eC2ve97V+SD9Yv6p4qYdgXq6VAF4RItFEO4xChVXDgVlkoZ/27169x2wl8xENvpxaQw7
	uLDAvCO/5A+aOCuJ5FxPh1rqbvIPdgI=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gr2rwiDz;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 10E3242ABB;
	Tue,  8 Dec 2026 14:45:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 33B3E1F00A07;
	Tue,  8 Dec 2026 14:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741122;
	bh=DvcjGI/c31/6L7nJrk5FdxKP71GauyhC8X9v1W01Ck0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gr2rwiDzW2uO7hmm/EA8Kn7RIdnsf2jGKR0kg7o8vRZ9LWqPp/2OQXZRUtuuWUwqO
	 gQhO5ufceQ9oa6N38M17ucZ8StPnxq8wo8nHfX3b6sIanDSfrSJchxPDknkdxkR/wv
	 Qjt1YA4yOCIXisklj5jxs4sYjHdSe8iCoOVq8fp509m2vHVl8K7v2u2dhvkjXQa8W4
	 UQ7jxrei8OstOv2cq4/kuup7T0dPuh0fqZF5dkJ7rualCpq6T3K2Xk7AAZCTFyQoqE
	 /OeBXMJHSDiWvXSVplao7gj3WawxW2YScyQ2HyZjVuMV3rW9T6thlVhwpaLbejYyVS
	 rFFLDuKSpg27A==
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
Subject: [RFC PATCH v12 03/30] mount: Add mnt_ns_get_root()
Date: Tue,  8 Dec 2026 16:44:33 +0200
Message-ID: <20261208144501.1176622-4-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: C0F2C10000A
X-Rspamd-Server: rspam03
X-Stat-Signature: hh4hch1gw5n8uhw1sswt3n8c8aq7u6o5
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741123-121630
X-HE-Meta: U2FsdGVkX19OUZn/5t9Y7s/1zRUqv4S7aLL8bkFlCLgRZwOEHiG4eh8H/2Zrs/S2XObdsWzapXxfCXp6gtmxQkyJNPQRqmGBv2GDYIVm5gaas4e/XvozQE01RpGiIGx2OUcq0LvJ9uky8lG/VtJl9MPjHboVq+e1eAX2isvvRKmsmVvUw/EhJ4ssGk/F3npwm9viMfpsEZCn3QK6R03LTAACIRvbdzUB1+ZoitEn1/3o+tt2LNvHhjAKpM9mJ9v37CFyglsNBQEfCMQ/Lgx5tRB0oe5sKdw684TcLRRmh7NKN9LqEAPyyVrfsWgDohX1pvACSg2GM5RIpF/Sc6s8MMqBxIwCxrcAKpyMFlyK+PbNt0wxvaqfd7HK0s2HUIIXHyZmjjhfKVkUeNgy720hUFlZclwBYq0n5ZETGPljVtNlhDuR6B+oSRrmhwPthKLmI+n0tRerF6yxP3+fMUnYNjwXS3W3zSvLt4WH8sjuhFTj5jem6xXHI+TsER+qQsobJ4LAAb8yN1Igdznu2Wog6Kf9D7FADPb1+gHUePxAuZZQSXmgSKOVBdOdoORMm9Rwt4kEDIz8GlQV4NJy4pf4Ax1K3UKk34rb7PXstz4CarQuOz/HF3Zz98zRpBwXRy5KzCV3WdBPBvlbH7pJfZqAf7fk14i9dL37SWmL160y7kJnGEran5umzuCqAdJNn3Dzssaal3yt2kJWznkg0AshLegEfCA3jJ/fWZ+OzkJfe0R7/QWJVHP5yKhha0fioX/A2EnRk5ueXcEIIzw6UDei2vgFEe8aCpm5r6DsTH0+DfFMkTEREUakJrabGwUzPVEa7J/jrEDFCIiQnU/edf1DDzByBh1Ceel0vVnb25YDHdX2XlUzlUNHz2DBX4HBq6g1onxSVdn30KP4CZXJFbAdsbflGcfT0jXlMDcF2BxjM5S6wFV7YkZLPABM6b+SaCwg6nXYowpDqnTwP23nlXP
 14pdlWbC
 xLegHa1aro5mN3Bivfw59bTWizCz2wCbb/d46GJt3/cClzJF/H/QWelvTX6zjxVAbUZxNVjMprkJ/UiD86LsCOedcKBoxmfKQ2Hs6OAfni8/5RnN2NmucfQTsT0v1oUltI1ADvvLMeqYxSE/TfGJD3+XaUFn2Hf9ewx/XdOVONQbMoJA5KbHn6C0ZVr2/22c1JaP/VUBeBqrSfozNA4hV1jLWFRAZAT1xiiHcpCt72/8FBpipmpYXb1mkOeCRahUahtt2qhDiBoTnLFY5BPC1/MRWmRgK8CKPJHl0ghuaLF2Xjbuxhx806ZjzvCQG45Kx+tBzvqWswUvpzJdq52MYoZ1m40i+sI285Ih8jaTZl6SQ9x2wBQpHWmzDMwhmarVPpoRKXZkYFKtx1Bkv+srAqdhje+EPDiaFCoNZLEq1SVmiBTEttE6X8flJkt5l2pLncAdsGZt16lyePwDk7y2SHr6QbT/7DWCmesYg1k9dHCHfjyUfznk37/fn4oMyTvTZDaGXSbLIfv58XjVHQqgH9A8CszUuObM6gBituOd2UrvjWLim/MRfyxRDRQ==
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

Add mnt_ns_get_root() to take a reference to the topmost overmount
under mount_lock. Return -ENOENT if the namespace has no live root.
Walking the overmount chain under the lock avoids returning an internal
cover mount during concurrent unmount.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/namespace.c                | 27 +++++++++++++++++++++++++++
 include/linux/mnt_namespace.h |  2 ++
 2 files changed, 29 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 229b9be6d610..a8692ee2724b 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6753,6 +6753,33 @@ static void mntns_put(struct ns_common *ns)
 	put_mnt_ns(to_mnt_ns(ns));
 }
 
+/**
+ * mnt_ns_get_root - get the live root of a mount namespace
+ * @mnt_ns: non-anonymous mount namespace with an active reference held
+ * @root: storage for the referenced root path
+ *
+ * On success the caller must release @root with path_put(). If no filesystem
+ * covers the initial root, clear @root and return -ENOENT.
+ *
+ * Context: Without mount_lock held.
+ * Return: 0 on success or -ENOENT.
+ */
+int mnt_ns_get_root(struct mnt_namespace *mnt_ns, struct path *root)
+{
+	struct mount *mnt;
+
+	guard(mount_locked_reader)();
+	mnt = topmost_overmount(mnt_ns->root);
+	if (mnt == mnt_ns->root) {
+		*root = (struct path){};
+		return -ENOENT;
+	}
+
+	root->mnt = mntget(&mnt->mnt);
+	root->dentry = dget(mnt->mnt.mnt_root);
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


