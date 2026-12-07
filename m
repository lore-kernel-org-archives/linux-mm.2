Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 958A060A6F6B
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsP6RXcm
Received: by kanga.kvack.org (Postfix)
	id DAC696B05BA; Sun,  6 Dec 2026 23:41:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5C406B05BC; Sun,  6 Dec 2026 23:41:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BDB586B05BA; Sun,  6 Dec 2026 23:41:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8C3FE6B05BA
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:41:31 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 029661208CF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:30 +0000 (UTC)
X-FDA: 85515938382.18.9BCECB9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 548A7C0002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:29 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LsP6RXcm;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618489;
	b=DzFZKJa6jFKe+ltVG/5DLdae+53dk/35qdn0eBTRj3vCWUvPfeXT7hdBQl5zrE8x4O28A+
	h9hfvuQCYRqbEeRexh8GhgCAiq0P5pbQPZ4k6kU8zHU0P/xu17lx7nDdnKlTdY5cttzWqv
	hmjXMe6VKf28G0jo/lw+RUD5alBeVsI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618489;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wvy/9I9tW2OUD8Dca+qmbvjQN+lCkoqlLVI2hChesSw=;
	b=4pxWh+YU388/92hPGG+CSHRjrKvpCRZggtJ018tQpYRQrDmTvTIy5sJm5sqJcLP8E5ims7
	Q9JWQhRuvJY08muQCbPgv/ThaA5+gdap4DL0ozgcofhWSFZhX3/A78qZhYF/b39VusGiFB
	g47PtvAm+2DLgcICytNYYIp2VVzsEwQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LsP6RXcm;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 94EFC408EB;
	Mon,  7 Dec 2026 04:41:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B7D011F00936;
	Mon,  7 Dec 2026 04:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618488;
	bh=wvy/9I9tW2OUD8Dca+qmbvjQN+lCkoqlLVI2hChesSw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LsP6RXcmjToJG4jtKPz4cKmnjRjocZbExS7bSu4jl5b7dq7sD5starHwvRDiwLRAr
	 HBvgVB9NEJv/X+I6pkTUmHp8+kn7aZso0LEKrZmr2y4UKEplE0OkaQ6FMCskOSH8T3
	 ztQxogDsYhOAh+cMmWrHJJQuexn5DUm1LdAEbdZi+xtt0EsRFkqKW9r/YhDXZUcid1
	 RG+wlu8V6C79i/F5jMc9EPJ/tbNCyYTTNMDSyvSCKiE9s0LWPsqURzTqUZZGMM70fk
	 EOWg6X8aEisMH94m2PKePigC08IBbA9F1OttW9asAw9EtxpU6TBzlnucTmXfKv8uDU
	 qi+Jt3FjbO1aw==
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
Subject: [RFC PATCH v11 08/29] apparmor: Mediate MOVE_MOUNT_CLONE as recursive bind
Date: Mon,  7 Dec 2026 06:40:21 +0200
Message-ID: <20261207044042.3902629-9-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6bpfiegf3uz1dbxy3m4wem9bsxk7b8yb
X-Rspam-User:
X-Rspamd-Queue-Id: 548A7C0002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618489-106654
X-HE-Meta: U2FsdGVkX19sMJjTYetkUlihGaqmZ5tpvh20GFELs9Im2kXy0T1x3HWUG54vyZts/eLor7EmN03/pB/6OxJgKT7tvrQz6nmzLcKYvrfE1gIISQwyAIKMiPp7kqonqFU89XIOC5KhC8/4NY+XW6yjtunD/EJsLBfQNi038UNhu0FhhZbzux3N9bNMWaoCqCp2PzguAzy+o9v/3vaJ7rEPQ4/RHWETC8o6WGWO6XmxAIUiQbQp+vvezc7lkcZ7Hq22diypvQyrDo5oPjBXe/MylCGbkhjrNJUegN7Rl1N6MIAQYoExk1C1iwcYX2FfV/t0FOL5Ou+lV/QMntOq9743jRygqIoA3IciID33AjgtMB7Mg5zR9fhhCqyqbTJxU6Vf49mE2JD9pA2f7X9bE9DgmyD7tPY27/uKNX2rcqU5mTHghOvvyd4hGuHjhnFQJUOTz8J9T2SzNdJ0v0zZjrhDrDZggQja99yPNPRGwkCxZbWhuPa2CALzKwcnfF+J0qp9rybEt/aZyPB0uBcPJVEeOxtKFYvQ8GpT+I8Ri5ZkNaBp4hOtqDj6I899r1wUnQ3Om2D1lPlwGgSw8bNM/npNuE43R8wFqhsPoq1bKzzbG3frGeLUnPKASPQiSk+KK8AyOgrpNOHw4G7ii7g7yiLm+4fBFNAILztD7rfI3zNjxGO1ZbZiMH5ZM5CnJy88oONr5qXoJyO7AeQeR9QT4SoRADLW6tOVyNQboNjT+yflwkBTM9lV9Cu+jyM/J9BBvrrMyF9+U5UgGNZAievpfzBT0n4q/vS19aBrzR2LMSd/Qtw1pvWWkI7FEv/5GODMc4bU7T2LriIBIOSusvFSLQBp7Gd2vU5idvL9Y4Gop7klFNJYluOGB/owRjDeNzR++xuM6XHUixreNDTWXKRkGII0/dwD1LWvlCh3OOetBPIfwkNtcABZy3tra07J80dIspqBpJ2m37Tc0qooWbLZiae
 iP8NWGDO
 Z/Jej0hjPF8RhPgCLz99uydNqjD4yTgxqFFCEu4sKw8KaKQvKOmvE91IZ4FUY+lfS7RXcUbcehgOuUn0nfJKLt8gzMsWuAS/2CMs5rPihp4IrMmeZtdOqG2kuNunYaMO3fA2s4VEoouk/cH4PWYXS2j2LLtd+x7vZXaeYjvoYrXDgKABwyYYJHJTnpfhzb3ID0VCv25gWmod1tYO4kRRuMLzETLWEX3Xtn6jZcxV2nmYUtWLXwFxlb9BNE3pdVEcZb7U2jFoDEJvruCYI85zToSV5iyF1Lihi8Sa1JFqzjN77EH/d9Gn+u7ehXdKUob6oNmW+PNiiwxLhbE1wFYFeCfncT5FyFk2eunQkAOZTA6cHmz3UF+sfLE6u+ib5CL4kJr7ihsvni8S6VVuv9PkYoaQI6VzlouPjqmIBD6sidYXGUdMhpdc5f9VDE5srzjGteAXzTVSf2hysjU97YnAutW+VTATLFCBe4Ojj4e+IriW9l4l8T1bOxYoCm/aFNIJnSZKusr14sDtMjSi7OmTs2uENp3KHL4f5fyJn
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


