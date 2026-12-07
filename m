Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21EFE606A697
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eg1etXsa
Received: by kanga.kvack.org (Postfix)
	id 384406B05B9; Mon,  7 Dec 2026 15:58:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 334A66B05BA; Mon,  7 Dec 2026 15:58:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1FCFC6B05BB; Mon,  7 Dec 2026 15:58:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EB8646B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:44 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9FA07A0A97
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:43 +0000 (UTC)
X-FDA: 85518400926.07.1D3F0D3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id CB350C000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:41 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Eg1etXsa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677121;
	b=y5CoJMwdK9cUeXUviHW6JbW83Hyu5qCsC2DLtymY84/4BNOSncJu6Cl0y0e5zfzK338NSJ
	AwLPnE/EA99mQ3/CG112doPISfdtc0I/oZPVeztBv+8OJT/1NS/n5JHR5xb0y4A8aAXE03
	xBezh2px0JquSGUHSSA+sjqVn3MNRTU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677121;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ieGSt4A4SYT8kL4IR3gIAwfbbsk8LW30xZx8/OIRdRM=;
	b=2d6BE5e1wDpAe+VD9I9kkdi7jnTr/XpabZmYN5yMs2xzTTAwBN5XKk+hViyfqAqv2YaM0F
	dBOHjyV97RHcMpgqqTyy9pUR4s7yc7EpfRD77bJsnEcr0zPNoG9407uhv7AhNYfuNZue8v
	FfY+QQxw4FsRDvj1fcmVJ9rt4vuZxVM=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Eg1etXsa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 62BC06244E;
	Mon,  7 Dec 2026 20:58:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 194031F00A15;
	Mon,  7 Dec 2026 20:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677121;
	bh=ieGSt4A4SYT8kL4IR3gIAwfbbsk8LW30xZx8/OIRdRM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Eg1etXsa1qH6xaF6juaVPoRgqDuDE4GeEUS2ZNBF7y8Q/h/JjmKwPHHokt1S6jh0H
	 nmn2jNU8zYFIRJGY3GwD+Rb+aPSLw7bPFpEFFWJhZTC8T5QpMtSmdgo9ACDpgtzNFT
	 DrqRQudjh/wsoZX6yPSuDBUJFBq9X0EtLNDM+NzigDhp08cwJGdb1X4La1pfkzfax6
	 s5cFnkV5vKQzEAx9jliJTs+/Xs0w6Nwv7Gwpq01TEO8qqHy5mVvy3myNYANExDvWwf
	 b3e7PUZD1at709G3fXv6qJIaXibacSTGZuug4zBL8qC4YlugnOVwqWy5HTMTRvZzMU
	 9XvBKHp0izkvA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:11 +0100
Subject: [PATCH RFC v2 06/21] selinux: close inherited files that can't be
 replaced
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-6-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org, 
 "Serge Hallyn (AMD)" <sergeh@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1934; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Ti7W5OTtHH6ud/ktLrd+rizsrYKY3OnDyDw6uy8LnL4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3EVqTL9GxjJS3upFzd0IpKlXpXDG8NcsC0k
 VybqJ+cLJCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdxAAKCRCOsFbVPuyx
 LfH1D/9FrwUp4/WFXR+F5kQBTQP1P4kGWV4b/4DH3UE/6HloPodwsoe9i02THWUPG9yapRsusGg
 NgVodQzjdb/EPWl+Wuw0RC4sg+W91dt0kj4H+2iyDst/pMU33ro9bwCn5VHsQw93JPqt58wlz/f
 eFOfZdxG/2TH9ZWji0Z1h57wDwTM8SIJUMTuLMvgIiy3o/KtlH6EIKk50bXi2ZdUh8J9JMpbY/u
 OdZA9OLLunPh1CtXRDCmQbfJvoVjy+yWvJoYeV62NEiifHI8n1je7obbQm/VMTIsbMeh3U+EVsJ
 FH42ceVfL1t5E5sAV3AfV32deGD2AhDUSQZmqvqIqBrVX81Erf1weZXX2bA0hTr5hBsH/cep8mC
 oqyOMUFQSkhpI5tIK1QRfoRsCx/kliAESA1PD7C2Ku6qPmN14Ww4Jo4/eRPQxJc/FQtUM7EKABD
 H/7596Pm121no4IKcJmfNPG34HmCqDtsioYw200lF5nJBFsN//KOtWg967TMChFzf7SEOc/9tD7
 07a+o8NDSa3gqFLaTOwXXgNcXaT4ieh7wi5U+CzBBbEiYQBHYKSXvbioL5jw8FphI6sr2crudpn
 eJ1+MAyqI0qqpcJKLS7VlZQcaqvxUCtXXZNxFtMFgERsmy3UtPSWLIEQfaHy6JjulAmNi3/bUab
 Wo9y3eLDoiFdp9w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: t6ru4kgr6frbypyh6u9pwnnsq3ppnj5a
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CB350C000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796677121-330821
X-HE-Meta: U2FsdGVkX18RjHtjjBmdidukb5c/eTWPah9CPqKCWFao3uhh5rn1WnIj9AFV6ImLUXu6sQe2kPdTK5TyNDR0Me6mv6eH0Ha/jjRIgXYdDyrR9fLfbdlLPwxm7sZhlP4TUQULusnRbNtDgfZuyIbgl4SMjYPzGmC4s8EbYWUKz2RwFsd8euk1X7ZkVjHho199wMKqZWu4B07kyIhUIOeiVVr3zKhWGSVzgDTn/NHxeHCOeVMmv867Xz7j4J00qAIQCWzbZUFAQd6mO9cWGS+FQt2HnpOuMRsfQkoTEsqCbHQsznrB1A8qv17ICo5qfiqbSLm89yr0/l12ZZLKrA2SzmfNkVuP9vV0e/tECn0L1y6txPCBl2dmS3TV+pqaHHRj0PskAuYS5pMECN1u5ciJrot2p/0r3lmBZZlAQc9cFMCeR7YkMa/Jn0HbEiPhLqrKgzUc7PAHXkEeBMuMFWzkVHB0u3PoJJOOtKhZs7YTmE8F+whV3iME0Q1J30OUdzm8pFWsOBMl6eFQxRSQjtA5ZIWpk8RB4pOuMoKcllPpU4OjnCfK5XWJmMqaLFkvCpuDUumBvplEBCdaraeGrGqZFEVZmQ8RzLWeshkvXV0O+MesGXlipitYJ4slpEs92V+FUQ8VeNaYNP5GPhSncYIIdj9rH3sjyl2LdswFpi4YP05Zj2Y2hgwdGZ1IfL17MY3qrXBkNFb2NrAzPpPjJlGEqNF1Hz88sPAE2ruRGWy3WOLk+kqnw0GXiv9ki0CmCocA4JCuEayfMYp6+qSy0XwYqzrmVtPFMfJKvsOV2vC7Mph3yl52528yX2Ktdnlrwa/5sTfV0HltoXIAEgT8JbRip0F6/H+JHXXXrZLHyY/StO6cV6aBHplGzq3W/rdRFZUzPTsFSWhKIUh7suhT+Jxc6v3Uj27mOqOCu7uwdZHyTbvJca0lmrmwiL6BSyBKz2c4ndLqv4jJk5BxaLhX+2d
 I6DfGxQf
 GlwWzx9ALMHpl8f+e3mBnVBsMMgDqNG0WScnO9AqFzgvzZTTdYV/oppDCDbkHKg+wnq9t/Pfbek8DvNI1xAfzr30oZNU/p7k0lhg4uoYk8RIUCj8eusNcJn9Ze3n25qmcbHcfLBGkGUnr2eMO1/PhYT4YMT9uPpbe8hRE7EYvCMHYcSa8IqIblAgKZGkqdFfynkc/mAbnmVpTzXGlfiuoY3DPe53UdF2Pprp81TMy0/76d+KG/NFrhyBeRJv5WpAZkDYRkQwzPuAj3VGrXNjWMtaqGUPA38zjuJbKuoQaMwyJS+alC90vAbq4LTqrh62uInAjp9pH1j9P+KeMq3d3F2s+4Vxg7BcRggWYd6VemCthrKWwjWnN1g5LAUY01oNDm5maWWW8t1nkgDGTTgiL5eYih6YqmxN+PitvmlEVUMKZqdsUpsbTF3aBgc/fojlOUPnNLF9inK9Um2Xp/QdJ3fUYsw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an exec transitions to a new SID flush_unauthorized_files()
replaces the inherited files the new SID isn't allowed to use with the
null device. It uses replace_fd() for that and ignores the return value.

replace_fd() refuses a file descriptor at or above RLIMIT_NOFILE. And a
task can lower its own soft limit as it likes. So a task that sets
RLIMIT_NOFILE to the number of a file descriptor right before the exec
keeps that file open in the new image:

	fd = open(path, O_RDONLY);	/* 3 */
	getrlimit(RLIMIT_NOFILE, &rl);
	rl.rlim_cur = fd;
	setrlimit(RLIMIT_NOFILE, &rl);
	execve(...);

The new SID still can't read from the file as that is checked again on
every use. But it holds on to the file and what isn't checked on use
like lseek() works.

Before commit ee97cd872d08 ("switch flush_unauthorized_files() to
replace_fd()") the file was closed first and stayed closed if its file
descriptor couldn't be allocated again. So close the file if it can't be
replaced.

Fixes: ee97cd872d08 ("switch flush_unauthorized_files() to replace_fd()")
Cc: stable@vger.kernel.org
Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/selinux/hooks.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 5f6a81868341..ebad9760038b 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2523,7 +2523,9 @@ static inline void flush_unauthorized_files(const struct cred *cred,
 		devnull = NULL;
 	/* replace all the matching ones with this */
 	do {
-		replace_fd(n - 1, devnull, 0);
+		/* replace_fd() fails for an fd at or above RLIMIT_NOFILE. */
+		if (replace_fd(n - 1, devnull, 0) < 0)
+			close_fd(n - 1);
 	} while ((n = iterate_fd(files, n, match_file, cred)) != 0);
 	if (devnull)
 		fput(devnull);

-- 
2.53.0


