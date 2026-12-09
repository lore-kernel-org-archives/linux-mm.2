Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3E25606D0A4
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIfptwld
Received: by kanga.kvack.org (Postfix)
	id 0B6216B05BF; Wed,  9 Dec 2026 09:53:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 03FAA6B05C0; Wed,  9 Dec 2026 09:53:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E494A6B05C1; Wed,  9 Dec 2026 09:53:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C24FA6B05BF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:17 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4F6CC1A041D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:17 +0000 (UTC)
X-FDA: 85524737634.24.378987F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 84BCA180005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:15 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IIfptwld;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827995;
	b=8Dys3TVnjipmzQq6XOMQ4wa5scB2/wAhV7zy02kyK43QfPr9bVtXTvUaFxow4NGdYa24WH
	mWCb5emj4dZ02ODBmoaSl1vOF+9le8l8Hb+XK23CrSpa8Cc3jpKkeJiwRdgXUT+CwXg9p0
	TbHoruWi/kV2VMJ/f5vSEz8A07vlD6s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827995;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ieGSt4A4SYT8kL4IR3gIAwfbbsk8LW30xZx8/OIRdRM=;
	b=nUbl6uJD5o/DUSvKhYIk6edwOJ2QO/Gm3IT95AdpA7QZdUC/tcjh4w3+Qr6SlZ7g/GuBF1
	jD7Rar8VfcClWgzQ1lcD1xm2G9t3Qcz7oZImJvzFa2PqkFDPOPI1T7xdGhfGS3RCwi704x
	wSyij8pvWMKcxCI41/bbHLeXOJeYO5o=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IIfptwld;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D501C4142B;
	Wed,  9 Dec 2026 14:53:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8905F1F00A06;
	Wed,  9 Dec 2026 14:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827994;
	bh=ieGSt4A4SYT8kL4IR3gIAwfbbsk8LW30xZx8/OIRdRM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IIfptwldWzM51pdx2Q+nppp435koh2Nz2J/VnYPXraqi0otNhC725PCzJzZWruIxw
	 q8BCLA2nSN9Filn2q4BEjbL0pv1YaAbiPmEVxuXb8y8aHGgEvlxQtQaXBkqhf7TJpi
	 T5eP4kRBJBNuAIXf1F2CtO4hzrrLkdGEA18+R9MkDhncQh9R3SOXbxzrZ8sYQpoeov
	 4ClJ7b0pdNimqmcK0LCpXpu7PrFRHTxpF/ciRjFXcmtjASnsKzJ9oh27Wpb53UHUn4
	 u0gk7Hf7dBW/WAPMdg77j1NGEBHdKZlT8B/7siv6oecNPNgb0ixtBOkwHaClvaldWw
	 lYgl74zZe2G+w==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:49 +0100
Subject: [PATCH RFC v3 06/26] selinux: close inherited files that can't be
 replaced
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-6-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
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
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWscm5qEBObsBrorqqxPwbfMF0Ocjv0bzxRVf
 pKbQapb3dSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrHAAKCRCOsFbVPuyx
 LT9cEACo8SK5msvXJXnY6Vf/YSbtscmxQl5Z/bmPTJbXfRsSKlW6YqbOZmi24iXDHB0H08pnIck
 hugRPZ9H3+vJVBG5xSvYEvMTmWFqhhhj1bcITrhxn1qtroerVuX5EwOQiFp9ee/xm7z8ycbaSvV
 zf2ILzAeZgKkkSlDHEK7xyDGRoFXSopB+bcgd38zJ/p0ocok+IrWuCeJHs6yF5vE/so9CK81pRN
 Rs5Z6XBu1dk8RLcg9rr1W4K+eN5Tp9694XwrddOYvXxmKrFW4y+or5NdU6jfvo6sAGLPsslxSQp
 ZQpwZzVT4x7ZAC1ON+BAq2f7YEhnx4nyTgLLGrlrJ/2e489MZIAWX9a7zG717LDGWE//1/xoOgs
 gsCqd6dmenXZ0iDkEcJ9rGE9y2DFRZ6NfTNqcQni2RQ7mE2rNAcH7ht/jbjJWHaCXM9Wz8tHnSG
 MmA0nJIcldCm4JjeaMWDBBn2jAH7d4fZER3hg96uXNUI3W5rzAqDGwvPKbsHYpef+vDxOtBAliq
 f5jdxEBwRq7WL0y6inVeEEHMQWFSLxQyC1wjxpW27rV7+muEX9ijTX2S7E90Jf40VWux44NdLaQ
 q7k0LHVSoW51/CyZabr+7dSEswecLvNNxg3Z8+6+vKLuXSzIIo2CKd9uk8VoTE9rjbDWUGW1IrP
 43Qs3tHpWmWX63Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 84BCA180005
X-Stat-Signature: od6yyrzc9bn7d978uyoxgcqgo4oog8k1
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796827995-727577
X-HE-Meta: U2FsdGVkX19jL3PjpUXIpPj4YSfox813KyuEkSG3G16zdrxPw/S/F1iRwDLEOFQGR6tCaPlh7yqmu9N3VV6CQYPn6JkW7NgyLmrbypEtSJ1UR+UXt8vT4jilZZDIQ+qZKeYONLJyhZdxqXFGU2PWsXatDvzxi+d58k77TMnydK+0zO/574RTlsvgs2voSV4TXHarblh5lHAJAQrhbRM3rv/eLA9wjPY3TAczpGeeJFRXmNDRKelu4/MZ3Yby+2xPj/M3KnupElNBKkLi3sITAq4B7d0XTRLjTaLtl23llS4rcT2XRDKy9YeKWAvzTg93TH3p+rh/CBMskm0k1v01f2513uUu5s7aSkjvmW4t7M2D0lyDJzcdSXV6g4ww5lIzbnTvFomjBl5ixSFdyM1CKXdgvwKkVBQUhb5kt52nXfkZdrCOq49PDYyaceWuCDX7d1jcG3XB7zJ6b0H8BHv+ch5aKkM2MQJuXY2EEfSVon7vtXFG3+3ltm3VQ74fj/ltwB0eUR5dKstyMEZGCGdjPIhzVAQInvN7CBzHEZwi21xVbCQp4Jt9az621OhyhhcezltoHlmLyRStTWO7F/dGgUJNFJn0cZ/5y3TdyY4z73E03wciGuerdZivTt78KRLSjAS31Q+GaucJ3hfdswLg4S4fRFO86eTDdT0kMCHbJYb2gMTSJPw0c4CFQh0rtQ0cuQ2lmqUgWUeYCekhEp9XsIfeFx4o/rleb/xgJu67uANJwcVFRV98GNBqj93lvfmzSOPm+hQakncDzSL2/iOGHPCrgMiNahQ99XOM/5ro8kBEfSd73BkjGwrfYRhKMxKn/S1oVBDKBggJWb8fCzTRj9sgXGAaiRxOba+ni7uBpYzDSrMqvOSNZzQRI1FrVyVLbS0AlSHEXHpVNR38mItCeK/rgpnJrj8HoQZ3uSqkijINbPky+cWpRtS95Xi6TT/+k/PaGyGOHdZRnlT078S
 Oj6RGLHg
 M+RuNRAeEYxLyom+G4qUDbL9anYe4FmJ+9KxllX3nrZpBkGwqVMV090n/HeTkgpF3l9c3Z+0eyPQWwZ7QO11MEOH+mJ9uYjj1VLg4uIEE1JUWBuOLo8ZoMJHNCS9ecJYiYc9cEnfVY3UubDZUzCyZ1It5yBTedwmmZFvGfYluUr5iuKDg2RUQJrlPBZmTQLzou9vYJlbctqsXW+CTKHBuMS8mz+PPdfGQ/zDL3akda34Wg9iXwEBAjqc63OOnFgDQXf2HOpOKAu7rfLRwe24wYiGLPjgAzpDZfQlnmuyrQQrpKCw1udFSiopRG2vkA6gK3g5YADPzZp2nFKS3v6zJzFvqdDhmyc6wu11GYnYrWJS6oNX6Ixj4wcxsn4z1IRJZg1ZmQ3+P/N5j9nIwnTLWltPsVb9Y3eTEpz+kVRKPWILYxXTEPj7NiSQHzrCfM2HKsR+4TgdwK9XGoQmos4TiirKNIUUBleiLwbbC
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


