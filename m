Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 456A7606A6B0
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YST35ZAM
Received: by kanga.kvack.org (Postfix)
	id E18956B05C5; Fri,  4 Dec 2026 22:27:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC8FA6B05C7; Fri,  4 Dec 2026 22:27:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF9726B05C5; Fri,  4 Dec 2026 22:27:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 69AE96B05C5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:28 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CCD41405B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:23 +0000 (UTC)
X-FDA: 85508493966.11.CF13735
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 287F816000D
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:22 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YST35ZAM;
	spf=pass (imf08.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441242;
	b=uU0tFt3PF1fDBxQbKM5fg7WPfg4A4h3VZSKw4eWLBAx1fm39gpV2XYwA8vfoRCypYUJEfe
	BGgzM9cnGa33yPOiA/Wpj4IQvt5QqkeOGnD1zKJILWpFRuuFvUaUcEXP9Bf2WjB6VSJc0S
	ikQa+5Wn1ZBZPSXiNb3QnKM9aD/BtqE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441242;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F2Ol1lF265V1g1JPwAM/ff7YhL03z/LDanU910+cv5U=;
	b=iwEAwOaHYzByetXv+dunLpjIiVt2HqX7HaQ/cviyuIa4F/7141JTBZFHC01E1rK6LdNeVG
	2TRE5uC6bFF2f892FUmJ6dg0/Jw0/Xp9YUAM2ZEGzZ+uKEtXvp0oZ4Z+ixkeZ30XYYTjDb
	Wye7m5hb97bmZZXp4l+vD8LMEcQggkA=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YST35ZAM;
	spf=pass (imf08.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 6EE32411FB;
	Sat,  5 Dec 2026 03:27:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 907EB1F00A12;
	Sat,  5 Dec 2026 03:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441241;
	bh=F2Ol1lF265V1g1JPwAM/ff7YhL03z/LDanU910+cv5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YST35ZAMQHsfl60Cb+Q0moggTFxbLgxk0OUKdHFpmfcuAS/fdqnrRZ8BQ3MKwH8kI
	 iFbV7prJJRzPiI7VlTAIacAO1Aon8IV49U1gL5CJm/DH72yyyqMNyPCJTzKbJ4Q57Y
	 6ctvtRqYOrLIZ0FBNqPpBQn7sJTDwpBXjGf4mddBpE0t0AZkRUoAgP3+WB/SYi1Fyy
	 opyiIuCSfqtpUlNMVh5ikMSdMOT4SddrP6dahiFnzS/zPJxqjM2Ze89ZfTkz/xHmon
	 oNDvUp+q3UUo0KfDyi2bS92dCGiJonqdsqGaSXQ7r4TinkEfliIVjU+1ginz3h75uI
	 faRJMPSRKdiBw==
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
Subject: [RFC PATCH v10 08/28] apparmor: Mediate MOVE_MOUNT_CLONE as recursive bind
Date: Sat,  5 Dec 2026 05:26:13 +0200
Message-ID: <20261205032633.1702772-9-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 287F816000D
X-Stat-Signature: yo53jxqcgxpiqkj4kz99zrax7icj6wz5
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796441242-505682
X-HE-Meta: U2FsdGVkX1/xHaMk65FcrvQWzGWD2OtEkiqp0ci0W5vSR9BKsBS5gBP1vxcVqYu18F/GrdM3dz9vUoaadY1RMhylhITCXk26yw3H9ZiLnyELCY+dhfR+I0N7ilOkki8bsf50dHoIpMN+UXUZ1CAyr0WS+8Vxt8aFI79U6MglH0YcprU+Fb6zrOWRba3zA6VR1+Q75WG0gNsaH75V2qTjxnCMGho7gwHVX7p8z3Nea++uwpyCANjMGbp3hY6NNsOpqjv5imMVMYCFo2iKfW5NMvkkZIPa/rRxpPTapDvaJJwpXB98I4pLKeDbalJRDkoG49OY2Q55BBuy3JvNE+Yf8Ve5gHUxVDg2wNqXU5QeUiLWElf7q7ucz26JB9HReZ5pB4/muRqiYQMc2jTu0zh54ZgwyL7613qvMwmYqckXFSlxLDH21bCJuFQ90UO9bMGKgwpgBEx06nu02hW4KymfTKN6CLzrCn6IwrkCF3ZilqRBlU8mfM1478HLXMW/mqYqH/5/Gy1kS9T1YJORdFgb8ilScZOeunFt/KkgEw1ylSlbP9T4pj6SCyHB7C9M0QTsMtN0X7JyAo1z/OpJMfkPx48p+gPCd+W0Ohd8ou1fzR0S8Eo5FQ1JLqbEn3bxpCJ15XIBmesvqemtSFUO3tZ5KtAVsJSjaEk/HYoJ9EfQY7DCTzaizjCpyX0pdCl+xljxvAkNDMX7FgjtVZ/ZIbuHFvP+6U9U76RIR8fmGRhcu+Q9A8Br72eYSu/cN0Qc2m6ovJTKoaBHqIOBZdNJ7iKEF19Van+/GLiIY7Oq1f703cgLlojBMrGyD1uoZCe7I0fRipsriGQ9H623ivp7eK9PSrR9MpLmjOt3VF5oaZGLj5MrVMkvPoMPPi/sXI+fvrUAwB1NJ4Zd60a/YLUt7N1+50uOqCnqFfOIGmL37pvk1hY/CrQIAUyM8TZ9SV1bzdw4UgReuu1gxRWBa9xnyb0
 hEf9HV7R
 VMEGp6l9Y2VaH3VMSBM0EhofR19/bUrBAvF+Pg2pkNQYymMHmabSjOywFLKmI/olW2HLIUbvnroUdQJau0fD+sIJba2dPtVNevpxN6xLqxV7eGcveTVdd0vLPfqyONG/ZswrgZTFgcUInilJe0Evz4/ehC+dXxnon8iRJfCxx2KueQT0l8KXmp0xEJS3dC8c0Jeu5EQx4JxQyf0QnjsOtA31Frj5rNDolXEitWuY6LNS+evrF3E24MWhVB8ps6XtH+W+JGJ1ZHoXmjclGEoMKjVPMuf8dqNVn8wEbSr7J1xysaoB23Mnm6lxJ6IWHsz9cwmEOcJQ9psIGWtbNkeF61v6+ZgEKiQVhCYI2fwW7zd/DMfKq2ZEYKG9CupRbsNiz4cB8qP/jsPEocaV2+DT+fcN2ORwFYrw3IlXi0TWk/qaFGL0qJR84PCtH/DZNFFdTxaW8MBPku6mVW/47PQJWUEYbYmEfVK9b1XYujWPBQqtcYV6rWsca7WHcNQQ1DdSwNlzsjBuI7JGrdrJ3u+QGQMyEMqrr/ZgHj/bY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When move_mount() is invoked with MOVE_MOUNT_CLONE, the source mount is
recursively loopback-cloned from the caller's mount namespace into a
target mount namespace file descriptor rather than moved or attached
from a detached anonymous mount.

Pass flags through aa_move_mount(), mediate MOVE_MOUNT_CLONE as
MS_BIND | MS_REC while keeping from_path, reject detached or foreign
MOVE_MOUNT_CLONE sources with -EINVAL, and resolve cross-namespace
MOVE_MOUNT_T_MNTNS destination paths against the target mount namespace
root instead of treating them as disconnected paths.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/apparmor/include/mount.h |  2 +-
 security/apparmor/include/path.h  |  1 +
 security/apparmor/lsm.c           |  2 +-
 security/apparmor/mount.c         | 50 ++++++++++++++++++++-----------
 security/apparmor/path.c          |  6 ++--
 security/apparmor/policy_unpack.c |  6 ++--
 6 files changed, 42 insertions(+), 25 deletions(-)

diff --git a/security/apparmor/include/mount.h b/security/apparmor/include/mount.h
index 46834f828179..d771ee240d42 100644
--- a/security/apparmor/include/mount.h
+++ b/security/apparmor/include/mount.h
@@ -43,7 +43,7 @@ int aa_move_mount_old(const struct cred *subj_cred,
 		      const char *old_name);
 int aa_move_mount(const struct cred *subj_cred,
 		  struct aa_label *label, const struct path *from_path,
-		  const struct path *to_path);
+		  const struct path *to_path, unsigned int flags);
 
 int aa_new_mount(const struct cred *subj_cred,
 		 struct aa_label *label, const char *dev_name,
diff --git a/security/apparmor/include/path.h b/security/apparmor/include/path.h
index 250812a77e11..22f420d54950 100644
--- a/security/apparmor/include/path.h
+++ b/security/apparmor/include/path.h
@@ -23,6 +23,7 @@ enum path_flags {
 
 	PATH_DELEGATE_DELETED = 0x10000, /* delegate deleted files */
 	PATH_MEDIATE_DELETED = 0x20000,	 /* mediate deleted paths */
+	PATH_TARGET_MNTNS = 0x40000,	 /* resolve path in target mntns */
 };
 
 int aa_path_name(const struct path *path, int flags, char *buffer,
diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index aefa71bc1cd2..797944de8273 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -751,7 +751,7 @@ static int apparmor_move_mount(const struct path *from_path,
 	label = __begin_current_label_crit_section(&needput);
 	if (!unconfined(label))
 		error = aa_move_mount(current_cred(), label, from_path,
-				      to_path);
+				      to_path, flags);
 	__end_current_label_crit_section(label, needput);
 
 	return error;
diff --git a/security/apparmor/mount.c b/security/apparmor/mount.c
index 4ed7b9136beb..2dfe26e99fc1 100644
--- a/security/apparmor/mount.c
+++ b/security/apparmor/mount.c
@@ -231,6 +231,7 @@ static int path_flags(const struct aa_profile *profile, const struct path *path)
  * @data: fs mount data (MAYBE NULL)
  * @binary: whether @data is binary
  * @devinfo: error str if (IS_ERR(@devname))
+ * @pflags: extra path lookup flags for @mntpath
  * @ad: apparmor audit data structure
  *
  * Returns: 0 on success else error
@@ -239,7 +240,7 @@ static int match_mnt_path_str(struct aa_profile *profile,
 			      const struct path *mntpath, char *buffer,
 			      const char *devname, const char *type,
 			      unsigned long flags, void *data, bool binary,
-			      const char *devinfo,
+			      const char *devinfo, int pflags,
 			      struct apparmor_audit_data *ad)
 {
 	struct aa_perms perms = { };
@@ -256,8 +257,8 @@ static int match_mnt_path_str(struct aa_profile *profile,
 
 	ad->mnt.type = type;
 
-	error = aa_path_name(mntpath, path_flags(profile, mntpath), buffer,
-			     &mntpnt, &ad->info, profile->disconnected);
+	error = aa_path_name(mntpath, path_flags(profile, mntpath) | pflags,
+			     buffer, &mntpnt, &ad->info, profile->disconnected);
 	if (error)
 		return aa_audit_perm_error(&profile->label, AA_MAY_MOUNT,
 					   error, ad, audit_cb);
@@ -294,6 +295,7 @@ static int match_mnt_path_str(struct aa_profile *profile,
  * @flags: mount flags to match
  * @data: fs mount data (MAYBE NULL)
  * @binary: whether @data is binary
+ * @pflags: extra path lookup flags for @path
  * @ad: apparmor audit data structure
  *
  * Returns: 0 on success else error
@@ -301,7 +303,8 @@ static int match_mnt_path_str(struct aa_profile *profile,
 static int match_mnt(struct aa_profile *profile, const struct path *path,
 		     char *buffer, const struct path *devpath, char *devbuffer,
 		     const char *type, unsigned long flags, void *data,
-		     bool binary, struct apparmor_audit_data *ad)
+		     bool binary, int pflags,
+		     struct apparmor_audit_data *ad)
 {
 	const char *devname = NULL, *info = NULL;
 	struct aa_ruleset *rules = profile->label.rules[0];
@@ -322,7 +325,8 @@ static int match_mnt(struct aa_profile *profile, const struct path *path,
 	}
 
 	return match_mnt_path_str(profile, path, buffer, devname,
-				  type, flags, data, binary, info, ad);
+				  type, flags, data, binary, info,
+				  pflags, ad);
 }
 
 int aa_remount(const struct cred *subj_cred,
@@ -346,7 +350,7 @@ int aa_remount(const struct cred *subj_cred,
 		return -ENOMEM;
 	error = fn_for_each(label, profile,
 			match_mnt(profile, path, buffer, NULL, NULL, NULL,
-				  flags, data, binary, &ad));
+				  flags, data, binary, 0, &ad));
 	aa_put_buffer(buffer);
 
 	return error;
@@ -384,7 +388,8 @@ int aa_bind_mount(const struct cred *subj_cred,
 
 	error = fn_for_each(label, profile,
 			match_mnt(profile, path, buffer, &old_path,
-				  old_buffer, NULL, flags, NULL, false, &ad));
+				  old_buffer, NULL, flags, NULL, false, 0,
+				  &ad));
 out:
 	aa_put_buffer(buffer);
 	aa_put_buffer(old_buffer);
@@ -415,7 +420,7 @@ int aa_mount_change_type(const struct cred *subj_cred,
 		return -ENOMEM;
 	error = fn_for_each(label, profile,
 			match_mnt(profile, path, buffer, NULL, NULL, NULL,
-				  flags, NULL, false, &ad));
+				  flags, NULL, false, 0, &ad));
 	aa_put_buffer(buffer);
 
 	return error;
@@ -423,31 +428,40 @@ int aa_mount_change_type(const struct cred *subj_cred,
 
 int aa_move_mount(const struct cred *subj_cred,
 		  struct aa_label *label, const struct path *from_path,
-		  const struct path *to_path)
+		  const struct path *to_path, unsigned int flags)
 {
 	struct aa_profile *profile;
 	char *to_buffer = NULL, *from_buffer = NULL;
+	unsigned long mnt_flags = (flags & MOVE_MOUNT_CLONE) ?
+				  (MS_BIND | MS_REC) : MS_MOVE;
+	int pflags = 0;
 	int error;
 	DEFINE_AUDIT_MOUNT(ad, OP_MOUNT, subj_cred);
-	ad.mnt.flags = MS_MOVE;
+	ad.mnt.flags = mnt_flags;
 
 	AA_BUG(!label);
 	AA_BUG(!from_path);
 	AA_BUG(!to_path);
 
+	if (!our_mnt(from_path->mnt)) {
+		if (flags & MOVE_MOUNT_CLONE)
+			return -EINVAL;
+		/* moving a mount detached from the namespace */
+		from_path = NULL;
+	}
+
 	to_buffer = aa_get_buffer(false);
 	from_buffer = aa_get_buffer(false);
 	error = -ENOMEM;
 	if (!to_buffer || !from_buffer)
 		goto out;
 
-	if (!our_mnt(from_path->mnt))
-		/* moving a mount detached from the namespace */
-		from_path = NULL;
+	if ((flags & MOVE_MOUNT_T_MNTNS) && !our_mnt(to_path->mnt))
+		pflags = PATH_TARGET_MNTNS;
 	error = fn_for_each(label, profile,
 			match_mnt(profile, to_path, to_buffer, from_path,
-				  from_buffer, NULL, MS_MOVE, NULL, false,
-				  &ad));
+				  from_buffer, NULL, mnt_flags, NULL, false,
+				  pflags, &ad));
 out:
 	aa_put_buffer(to_buffer);
 	aa_put_buffer(from_buffer);
@@ -467,7 +481,7 @@ int aa_move_mount_old(const struct cred *subj_cred, struct aa_label *label,
 	if (error)
 		return error;
 
-	error = aa_move_mount(subj_cred, label, &old_path, path);
+	error = aa_move_mount(subj_cred, label, &old_path, path, 0);
 	path_put(&old_path);
 
 	return error;
@@ -524,12 +538,12 @@ int aa_new_mount(const struct cred *subj_cred, struct aa_label *label,
 		error = fn_for_each(label, profile,
 				match_mnt(profile, path, buffer, dev_path,
 					  dev_buffer, type, flags, data,
-					  binary, &ad));
+					  binary, 0, &ad));
 	} else {
 		error = fn_for_each(label, profile,
 				match_mnt_path_str(profile, path, buffer,
 						   dev_name, type, flags, data,
-						   binary, NULL, &ad));
+						   binary, NULL, 0, &ad));
 	}
 
 out:
diff --git a/security/apparmor/path.c b/security/apparmor/path.c
index 2494e8101538..3443f5a86871 100644
--- a/security/apparmor/path.c
+++ b/security/apparmor/path.c
@@ -116,14 +116,14 @@ static int d_namespace_path(const struct path *path, char *buf, char **name,
 	}
 
 	/* resolve paths relative to chroot?*/
-	if (flags & PATH_CHROOT_REL) {
+	if ((flags & PATH_CHROOT_REL) && !(flags & PATH_TARGET_MNTNS)) {
 		struct path root;
 		get_fs_root(current->fs, &root);
 		res = __d_path(path, &root, buf, buflen);
 		path_put(&root);
 	} else {
 		res = d_absolute_path(path, buf, buflen);
-		if (!our_mnt(path->mnt))
+		if (!(flags & PATH_TARGET_MNTNS) && !our_mnt(path->mnt))
 			connected = 0;
 	}
 
@@ -143,7 +143,7 @@ static int d_namespace_path(const struct path *path, char *buf, char **name,
 			*name = buf;
 			goto out;
 		}
-	} else if (!our_mnt(path->mnt))
+	} else if (!(flags & PATH_TARGET_MNTNS) && !our_mnt(path->mnt))
 		connected = 0;
 
 	*name = res;
diff --git a/security/apparmor/policy_unpack.c b/security/apparmor/policy_unpack.c
index 24fbce2e4322..0965e2f65509 100644
--- a/security/apparmor/policy_unpack.c
+++ b/security/apparmor/policy_unpack.c
@@ -1244,12 +1244,14 @@ static struct aa_profile *unpack_profile(struct aa_ext *e, char **ns_name)
 		goto fail;
 
 	/* path_flags is optional */
-	if (aa_unpack_u32(e, &profile->path_flags, "path_flags"))
+	if (aa_unpack_u32(e, &profile->path_flags, "path_flags")) {
+		profile->path_flags &= ~PATH_TARGET_MNTNS;
 		profile->path_flags |= profile->label.flags &
 			PATH_MEDIATE_DELETED;
-	else
+	} else {
 		/* set a default value if path_flags field is not present */
 		profile->path_flags = PATH_MEDIATE_DELETED;
+	}
 
 	info = "failed to unpack profile capabilities";
 	if (!aa_unpack_cap_low(e, &rules->caps.allow, NULL))
-- 
2.47.3


