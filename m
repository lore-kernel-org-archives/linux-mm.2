Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 405DE606A681
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfY7joaJ
Received: by kanga.kvack.org (Postfix)
	id 61B8E6B05C0; Sat, 28 Nov 2026 18:59:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F3026B05C1; Sat, 28 Nov 2026 18:59:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 494546B05C2; Sat, 28 Nov 2026 18:59:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2AB676B05C0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:59:02 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A9E051C408C
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:58:56 +0000 (UTC)
X-FDA: 85486195872.15.BF1B93A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2C29180007
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:58:55 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EfY7joaJ;
	spf=pass (imf02.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910335;
	b=WV0AZWz9F4Q+AcVBH/lfhKTeBCyj2c4u3FTxBI829oV7NBX8J3dcp4G2Fav9pdfKJIoSI8
	T3Q5pCGHkTtuhEZoVBfDFYki3+fY1+Nbelp6pI7qQAboh8rAhjv3kSxVcD8jEFOaHgNFCX
	3gFRzZGgL8LVuydl+qPF8Mu4hWml6ZQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910335;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t2jCrn0XBQDnJAlb1mgk9niYn/JkZAyZykFy426bAJE=;
	b=YJ75U+H30nJokbK39x5n0OfLpilryzA6oniFv1FJxMLcAjor1WznucQU4HKF6UzW4wucsd
	5jxBiY9SG9s78JXwSSojyTxLDwOnUeKBGNSjjZxDtAoGg8t4h/zppZL4ws5AUDcMN+Ra5b
	JB8pPSaQSnr3YVs5B0f4PIGtCIgklCA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EfY7joaJ;
	spf=pass (imf02.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id B78106122E;
	Sat, 28 Nov 2026 23:58:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B648B1F00919;
	Sat, 28 Nov 2026 23:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910334;
	bh=t2jCrn0XBQDnJAlb1mgk9niYn/JkZAyZykFy426bAJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EfY7joaJ7q3GeOM6fXJg3bTRCE69QVZDU8CjxmcUy/PU3XsOe3+pz+bc1xqORaoWp
	 hOBXcUTKqneVFH2NyPuC6mwTFhEz/SGcueQZ15qKfMAAm3GUJkivnTLNbqkoFAi7DP
	 eq7JglhzPNF4iq3tFO/4blERjtdCp4YmAYTvyzXXkA5rO/K87EQ5t36irV2d7YlvuK
	 YHlMapH/vazDPirD2pS0pqZHJkCketXh9sYbhH1MhFTgN0ZKVafLgDrQalSCo/8IIP
	 OmWkjgAZ66r1pAsGVfRbzPHeeGsQDGLxzluatglaSxSNGVNKQng+Q+aN1UNPsMA/IR
	 gkPS7BVZIm9Rw==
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
Subject: [RFC PATCH v8 09/29] apparmor: Mediate MOVE_MOUNT_CLONE as recursive bind
Date: Sun, 29 Nov 2026 01:57:48 +0200
Message-ID: <20261128235808.2369970-10-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 2C29180007
X-Stat-Signature: e5g37hd8jkqj7x5h8s8ew8rg8e7y6phf
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795910334-117393
X-HE-Meta: U2FsdGVkX1/MXvJm6mu0nhKvDZQNnoJ4fjRvbq3oktWcosLGHgYqFdTrF5AUOZao3bbzWGboLEd+PrUaxVrCpDoO/r0YmR1iyBy0a5KoTwGSOfOsREDwFFpaiqnbCAUBGDDCc0DGeVwQQzmMRQKngvfB8GMMOW1w8udJIjwcH7ulYH/tEwmw+w3hw8EYk6IGtnWk6D43PfepSKWNvjOTjwpIvLE+MRNH4WtFGM/51eH0jbPyxRNsyCCUtGFIuUGXVkeswnqqdKvHZ706V89dlh2XGcU0vjIsEmXPd18WEu9II/vgbc2Qq8j6vdZVTzeR706fmNxwdgQ6Sm49INenDHxDnEgLucJBHL2kruTVTNP6z3tX6+wZLVgEXjWEIQXbwkYjNUeVyUuzueXACqGgbCsliyJI+tMFDyBz11uT8BCVFnk38foWveqEkgVVJiCVGi2MRdtOmapllc7sIjrdRdt2g+EP2ofrH4imB5cz+FjyEdLuMvmlDCOXgvLH4DmtjjnDRSz4cVPWmuUkLjB8rHItfPbFSdLQD+s+tSheW7at7LlcL3gXOTdxwgJ60Y2kkC5KYDVKU4g2CRb27a2ALXHzghAQwUtJk+H9z+HOA46OgdqshJrtHplguONVgxeO0KK/csBbI6HsYyfrBTneQdcEzf7+5ms0ZDGaXyLW7CdrFAMRxNEG6dzDxPT2kewuc8Wem4XgfRubmykoiho4aeD+HHRbS2CyxyaxqZ6OtFe7goj24oGQ55XFsB/S3n+K8K7PbsCOnXSFTSo40iLXhiXUhR187ktiau/AT5Lc4h/PzVhg2Ht4Fw6JO5vl6dgXN+PD9oPewU/61Cu6x1f0Pr6X4XjjSmIyx5/KqFP7EU7v581xzL2Q0oeshuhuKbjeuMu0tstb4o65BpK6ERqxAXVnVpJmnxkzpJSNqpuYtuzJtK19bWHlp+f8K5mZ+Oj3E7i2rRPM/bNfsSKD80x
 MXT6FiQG
 gSzvRoJ/BWZTATS1biMX8qfVwvZ8jpJRE1pt/h2kdlNTKGxh0hN4F5z08IcPXhXZIWO2StPD+9MlFAK8uwKIzKb4FLDgmiHd/xTImkXaIMGc/sjlgpHU9fpnJ4BO0jNrjYm1aQuQXFr47qIzGaav0qlRgBkoYLVNad+acN8J/UU/kfbGygvyq6QUJiyBA3GOZNd2+qit/Yw2JmgSwe1iCgcxIyPQ3gmnFj3d7VmgVHzG9liPNO0RFYq/QWCXMEBZh4UH4+pb8P+j7ZSsD0sBNR8kUg/moJiLYstWjLZFPBK0qRjSkfWG9gPVM8jJyg7cK+e3XfWeus5Vu7oVbKTKQldngtC/ejKxG4S8tOv5bUaO16IOpjrLzX60H/IMC04E0Fd6SF7vmRCSHPeECSfZrnwwSmmi6qLF77H4XTnyFPsy3kE1skO53ZirXZRlYyo5KHuLa8WFGUDLL+IotpZZ55gPwI5yZfE3Vs+v0tYoVAquxDdfk4j+9Kwe0fUXTTNsv9IPdmEDq7wJPFp+7vR6WJG2l7qwsL7iKwrw5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When move_mount() is invoked with MOVE_MOUNT_CLONE, the source mount is
recursively loopback-cloned from the caller's mount namespace rather
than moved or attached from a detached anonymous mount.

Pass flags through aa_move_mount() and mediate MOVE_MOUNT_CLONE as
MS_BIND | MS_REC while keeping from_path so AppArmor checks both source
and destination paths against recursive bind rules.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/apparmor/include/mount.h |  2 +-
 security/apparmor/lsm.c           |  2 +-
 security/apparmor/mount.c         | 12 +++++++-----
 3 files changed, 9 insertions(+), 7 deletions(-)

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
index 4ed7b9136beb..8d3db6bfdfb6 100644
--- a/security/apparmor/mount.c
+++ b/security/apparmor/mount.c
@@ -423,13 +423,15 @@ int aa_mount_change_type(const struct cred *subj_cred,
 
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
@@ -441,12 +443,12 @@ int aa_move_mount(const struct cred *subj_cred,
 	if (!to_buffer || !from_buffer)
 		goto out;
 
-	if (!our_mnt(from_path->mnt))
+	if (!(flags & MOVE_MOUNT_CLONE) && !our_mnt(from_path->mnt))
 		/* moving a mount detached from the namespace */
 		from_path = NULL;
 	error = fn_for_each(label, profile,
 			match_mnt(profile, to_path, to_buffer, from_path,
-				  from_buffer, NULL, MS_MOVE, NULL, false,
+				  from_buffer, NULL, mnt_flags, NULL, false,
 				  &ad));
 out:
 	aa_put_buffer(to_buffer);
@@ -467,7 +469,7 @@ int aa_move_mount_old(const struct cred *subj_cred, struct aa_label *label,
 	if (error)
 		return error;
 
-	error = aa_move_mount(subj_cred, label, &old_path, path);
+	error = aa_move_mount(subj_cred, label, &old_path, path, 0);
 	path_put(&old_path);
 
 	return error;
-- 
2.47.3


