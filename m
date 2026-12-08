Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37555606A33C
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRGQGAFw
Received: by kanga.kvack.org (Postfix)
	id 3DA306B05CB; Tue,  8 Dec 2026 09:45:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3647D6B05CC; Tue,  8 Dec 2026 09:45:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 204D66B05CD; Tue,  8 Dec 2026 09:45:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B0E9F6B05CB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:45:46 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id ADF4A120C62
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:45 +0000 (UTC)
X-FDA: 85521089850.03.C2B3188
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id F078C180014
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:43 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cRGQGAFw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741144;
	b=j9G5UeJVTXFA1D4S9Pjm/vSAPifn2n8NC63XjWuyvb0fOKoqGG3/erOZPZjVCeUZvQVbFB
	3BXMtfSY4YXTWnwBjNmvJNlVkE5lBWc9/ZK9BWLHsqsxx3BSdUR88ceCjEyHoezyTEk6Wd
	35i0bUvoE511EEFNFbJ4oDo8bWiZojc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741144;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wvy/9I9tW2OUD8Dca+qmbvjQN+lCkoqlLVI2hChesSw=;
	b=TOhZ34QnOqlwlu8174gIawYz1BGojtPwi4u0HWkyRPJz9/x19GGEAhrXFhu7K/Geyxr9pH
	mzv2yE9UZhjTmKXBh76f47AL3PC8vbaZ3lIv8wOcx7C7noLri7GyYQFqsb6A+GVACz+9ZI
	GWPsv7rkusp8VBTEP+F6ID9lon2vQUs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cRGQGAFw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 7227641521;
	Tue,  8 Dec 2026 14:45:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A17331F00A12;
	Tue,  8 Dec 2026 14:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741142;
	bh=wvy/9I9tW2OUD8Dca+qmbvjQN+lCkoqlLVI2hChesSw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cRGQGAFwCgcmlOxGN1YJ7F8Ok+qA1SQTEP0OHBWgSWoysKuGVtqntYpn1I09b2j8/
	 izMTxCuJMHRiMQ5zgUAiH9LcFdk1UY7RiicnzXxg5zc8AG6q9D6RSouwMNP8yEirjK
	 /sFvGxVGBfRQRjsw5cxhUlt+1aecfIwdX530gldHccM+D8yImDsKQ2cSzEGE1pgsTy
	 ujduVpq24yuJwqIGyZX4Td5hFqsuAbRoqj5nJxj+qgbx0k8u+cy+TAUT6sKClV/9KH
	 aKPJZuyV8zyaRh4VkYCZ/XIDo9+0rg2yw6fRQlIDLHmQ+DkbH2oF9FhEGlAFvadwQ0
	 rla92ev6UZPHA==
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
Subject: [RFC PATCH v12 08/30] apparmor: Mediate MOVE_MOUNT_CLONE as recursive bind
Date: Tue,  8 Dec 2026 16:44:38 +0200
Message-ID: <20261208144501.1176622-9-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 817excohsmyo1r664db1pmwt5mbd6f3j
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F078C180014
X-HE-Tag: 1796741143-322370
X-HE-Meta: U2FsdGVkX18O46IvVlU5+4SfaaPz6D2TdjiaheOyI1OtYsbiVJxxvRH20NtDBaLBsEdFBEl5BK5YhGPpe44bAuIYWYCDUcqJ1tOd0BPIQob9/Cgga7OjVOcAQskfsZAtJUud1ADcXYO+H7LThe9mCwEmFDl7NB+XWF9MhMIQfCriqFF7adzbhnQvsOtyaMwg+Kmy66zncmSrhi+0pwG0OYkk1MvO1Nhjf6q8TksjYTgQtwYriE7teAiiIbSAclrsJg4rMu/WHQR3l9hSwlZsk/4v6RwlQS2seneWOb9JfstKRNAyapell4OpHKrk8Z/Bgr6HJFWZzjRMLpCNu/DRUQKpfLKwzXIFSTKovYo9GKZkqkRlgOuLOl0+oKCtElu7kNXibcyA7n8BVuAJbtSylUcLCKBrUioGf8FNbMmqnyQmYheAFr9DWnyYLz+xAZGd6bA2yVBEcCiqxjESW8pqx5IIpzPnnVchwJNTkq+EKTP7vKbm628BK3tEbD8Wq+piCvJY01zqa742TcCYxqEvbA6PnCLTGb217vHHGwaNmcnDY9d1NqUIvSgoou9sy5lVnsuEopY0V7eyTtfVFlb9BdJ58HgWFFSSB83pW7zogYlvgpFjHfezkARe7/sNQ4W4RFQtcxgDOJk8vZf4PQvYgXGhNt/ZDi8qq3Ro9nSqz9muOY+DyrqrK2pPheh92XnuHPhAYmpCCqd4UkCnPuw3b7Mdl4i+UQM3RWvH8tX+1f2VLMWEr4anJi+3T+FOX+qY2PMLrsyrgIXt2/C7QF9OVwGCI3Myf6JVtpL3gwogtMPv8WT+ShfjcRtR2ldEalunyiFi6QSjixol2HbvYLZJtV7SnbTrgJB8XDglnX0wN+R2kfUHOz/zVyf1VfoAi/itNDZ8V/onitO/tw0faAD/FWxeXpqa4zQjs4i04hBlJhwOuQYMKeZJ0Vy69Ysua/u79BuW7SEXW+np9vNRJY9
 FxDZ77md
 h2ZGYVNieuKnSL6rvm+Nelz6l2mEug6TfZfVU3Y78lkGCZrmMlTS+P/g5BgjSlI+fdPkHLly5MUSZS7xddMaiOX3yH34lWcuHzkg+9fGw60J5Xenc+KyzKPaYu+uEZ18LgKvsq3b0eAT3PdcS2ry4VIQDsupYBFJMHOj3WHAsfO6b8JqWsQwDuLWQzOQSgkj31w+vm+em4WXb2xCCZVjHweZDrtngGn+k5iPdOF7aQh+zCdli3S14l5AqyH/67ympvSW2Ip4zAqrDoRdIZT/16Ga6u40zv4r93oDjyIglRm7A5OSit8r+uLqQ9osfL/ehnU29zek6E029XX2MsLsIV3i79PddVbpw6pgjhnyfGV0Sg0v0SyXMGzLIf+zAScS38CX73hfEf1B1GiVXT4sukaaoBeshvb8GtDBRh9OMi1lEeyPBotINGyyeRpoUI+0XyeuWm0bD+FYGh3Pvgwtz2YPNxNaFXB5HBuTxOuEuA5mYkAnN8xAReOFtAiPEaZOliVwVecKTRjI2u+aInOZEFuNjNNBjFKMq5BRe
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
MOVE_MOUNT_CLONE sources with -EINVAL. Keep existing chroot and
disconnected-path policy for the destination.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/apparmor/include/mount.h |  2 +-
 security/apparmor/lsm.c           |  2 +-
 security/apparmor/mount.c         | 20 +++++++++++++-------
 3 files changed, 15 insertions(+), 9 deletions(-)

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
index 4ed7b9136beb..d246491bf293 100644
--- a/security/apparmor/mount.c
+++ b/security/apparmor/mount.c
@@ -423,30 +423,36 @@ int aa_mount_change_type(const struct cred *subj_cred,
 
 int aa_move_mount(const struct cred *subj_cred,
 		  struct aa_label *label, const struct path *from_path,
-		  const struct path *to_path)
+		  const struct path *to_path, unsigned int flags)
 {
 	struct aa_profile *profile;
 	char *to_buffer = NULL, *from_buffer = NULL;
+	unsigned long mnt_flags = (flags & MOVE_MOUNT_CLONE) ?
+				  (MS_BIND | MS_REC) : MS_MOVE;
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
 	error = fn_for_each(label, profile,
 			match_mnt(profile, to_path, to_buffer, from_path,
-				  from_buffer, NULL, MS_MOVE, NULL, false,
+				  from_buffer, NULL, mnt_flags, NULL, false,
 				  &ad));
 out:
 	aa_put_buffer(to_buffer);
@@ -467,7 +473,7 @@ int aa_move_mount_old(const struct cred *subj_cred, struct aa_label *label,
 	if (error)
 		return error;
 
-	error = aa_move_mount(subj_cred, label, &old_path, path);
+	error = aa_move_mount(subj_cred, label, &old_path, path, 0);
 	path_put(&old_path);
 
 	return error;
-- 
2.47.3


