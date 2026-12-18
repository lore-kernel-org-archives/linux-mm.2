Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BFDB606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gwx6SRF/
Received: by kanga.kvack.org (Postfix)
	id E69406B05F6; Fri, 18 Dec 2026 07:01:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3FA16B05F8; Fri, 18 Dec 2026 07:01:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D560C6B05F9; Fri, 18 Dec 2026 07:01:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 979256B05F6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:01:08 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EE1F51C408C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:01:07 +0000 (UTC)
X-FDA: 85556962974.02.24A261B
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf12.hostedemail.com (Postfix) with ESMTP id D71B540015
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:01:05 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.s=20260707 header.b="Gwx6SRF/";
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of harisudhan@armoriq.io designates 74.125.82.172 as permitted sender) smtp.mailfrom=harisudhan@armoriq.io
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797595266;
	b=W8DZbwiZcfiFbxp/buMOkrYmiky8OBSBCMPsLf0J6bXZigBm7RjJeHT0tpLJLuWcY9sd2e
	UOI1ZiczRepZ7wXIQiaT6tZYPH4tdfIEmMEwDVGvUvXF8aim0SVpT+w4xWaQ37GhopHWxU
	1T0CPzPbdVDuVf0pkF1sy/gOXxwnE2A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797595266;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
	b=Qb2haC6eNjWPO0zE5Qu8NWq69kNIYV3eHW6WCsZY8j12qLgw5zzskDRoaHgTvAzqfNHkCn
	fMuiuvea42nTwbsbEdky0nrlpkStudka5S29r7nMS8yX/dVgiV3ZLUhrvUn6qH9bnXth3P
	GcRJj5SAOH3ZsFLO6tgT6kljmq3YTco=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.s=20260707 header.b="Gwx6SRF/";
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of harisudhan@armoriq.io designates 74.125.82.172 as permitted sender) smtp.mailfrom=harisudhan@armoriq.io
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so4630126eec.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595265; x=1798200065; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
        b=Gwx6SRF/0iMsjrkkiRA5Fg03QNZFLB1Cl2WVIkH2ysWd79y4s8qDEAsVLVqty1ZrR0
         CyN6imFrxeOirU6bRGNk0f71Yw+srt6rSKxxEDVPzvOWsIDndZWVSPy72aWTiZbhMWee
         w/U4BpC0T4p2Y9RaRbY6igUBaIf8VDrGE5xTMTxqmw5iXPSVBSbj+0XxCBVR7z0RXpXB
         tet02BhV8Ct0czpwAS7yJ4imhc62NFdxB+/+pbsVWvGMsYWLb5ozvjaSg3DHLgapL1BK
         Cy3B9uBjNDGDl+EhbCez5chCXvarFd6mG+MBLSjTHw/ZNT5C53Aw8i4DZjx6ZFvy/DyH
         atTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595265; x=1798200065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
        b=AddeboazEiot4DcihLF8zuL5ZKSJ0vmvLUqy3qQ94Lu5dl2NJCN2UBfWHYlZYeDq9p
         ZP5PpT2/tjVfxeTUSwoiWTe77xZxxjC2xCzJ8m4CU8bEZadNXtW/tqNilTbMqJPS6FiG
         zfOy2UHOnpniaW/7u60KK8w6bOny7hlYkxPc2p9YOhjLRYtH9LxSCaZ7LCvsqoOGCfhX
         eXH4vVKIei34VIGk8ZvZlMhXpCAhZw/sa2H+R/L0mAG00Bb0dakDEVjvUJuML0NIF1/K
         G6ZnU9HPU3TIq9ffC1oS738rpGWR3r4BHlZjjRTKg6LeoJhOzMVhnRe/nsf1NTd4ITzg
         PRlQ==
X-Forwarded-Encrypted: i=1; AL+hErHDEf/gq9ijprf6Kbbf2gXWufT27aDJYF0XR5gU5ImOLc1RPg3qS2MdkwqM04QZjDA1+K/sx9n8rQ==@kvack.org
X-Gm-Message-State: AB4q+uEyHRoGz7wcol/08LUHq8mgL6kza0ifpLj49+GsffJ1A/q6itLj
	YoXJbpc931dtqv1ZOJuFAB0NMuUkUAOhZr1KcaT3fqX2GHL8X/WnUujSGgvEzTzz3Gkp
X-Gm-Gg: AZFdTZdgNv/Dfg9seRpmgriqXUTpKtWuv0FiDYhK6TVW2Fu4cvqIZwMNoV+Uk020vfs
	U0SqgXNu5DcVDOn5C2zZdtoTkijaMFjKa5fzw3ecoFp/o37uOp3224gOvCiFHuYfZmvyocxFOEs
	sdhPfGIUwzx/auy1HHPxKhuNtiBWg0F5PKbo0gQiEWxFdsoA2ChzQ+eSC90+c4ugdwZ4gZqmunT
	aU/lHzHJyxfBusMu6WqoMNx3EKi4bhaM74VTRoCqR4Z0mKLqLUhsVOpsAMOO3JR2SKtqWvcGdKr
	c38aIcYf5TVX8uch4qHRN7Du7bD0VOWL4FVh0y4hNGEzY+sr3dTrDOthPw1g2ebUi/sqHf8y2jb
	0fslDktc0BJDGd8ZkQBKQx7W1hZV/zbHQwLDUvS+zUBhna/jLn3fNUUpgoIODZjjvx4KG69AL8x
	Srrj4HDp++08wvT1YE2FgVFLQ/v0sjF9OVNJLoa/z8HKX4e0pBjlHFiqYabhXS8YBQSmZH46tF+
	TgDo4DcXhjN+eiZp2NZvNK+/XrOiYkrQ+DSNAEQJ6UzBBhX8+r085VkzPCUYwCHKksp/wkkxJjp
	RjSZC5L69bNYYGBHwr2qWP75lvJLfr/PTd62iTHhzUwmokzB9ZP4DHcl1iC928P7AqlreVwRqAY
	mT4okKKd6P3SAAwktNrhk6jJBFMvUhng+HRrvvWSs5yWpNWoiTUhhO4gBPs/GTc2usj3vBuHBdm
	V/aFvij6UUoP8OEn3KzCo2gtD6LmABuRuVow2EacOBUCBausK+pRUXmJO0
X-Received: by 2002:a05:7300:80d0:b0:36a:1709:458 with SMTP id 5a478bee46e88-38a7262b5bbmr6787353eec.27.1797595264358;
        Fri, 18 Dec 2026 04:01:04 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.00.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:01:04 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 5/6] kernel: add KAP checks for unshare and setns
Date: Fri, 18 Dec 2026 17:29:46 +0530
Message-ID: <20261218115947.11385-6-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115947.11385-1-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ppgmg74bm99nchgsio9mc99pgwsniino
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D71B540015
X-HE-Tag: 1797595265-547911
X-HE-Meta: U2FsdGVkX1/475CMUMo/5E+sbP8UbpL1r+bzWeOV+YGfeEnes/06aiEOwlF5dUBJjsLPMz6X1dZTYBASPvQUoqkTl2yhFtbG+TUbnhltNdmoZ5QbNP8Qi6CpO/z5jIeP81YW8MUPzAnSKsuxQb/2CCl2zRGLDS0DI17Hy6FpfbE5R6lpbgX5y0WBLGZQHmdWb7uRVDjUp2Qy2HFi5biEUdSYic1ubdkTw8HQqecGW/t6Jvv0gCqhYyvyMgnucH7kc3Uiz/yaVN/dWyU2cv1RD421I2ODEx8EuJReU4U9bETqxLQOhy5k9jRuunZM4A5kmbahE4FAmuk+rdKlEgqAQ36f/5HDFysnRnX52v9BHRpoBeaEENNcQgbm409Nv+X6vnDDmdWlLp9vu3OM5cFHCsx/VqVEV4czGrUCoevIsae21iRN0aphV2aghpDt5M0vX1O+P4HfGv4wPjgdM3ae6hP5DsRk3bAr/Xfs5/8XAPGaByL4Eva/A08FwoC0lXPsaFGjvJDrGNj0tYvQq2oezQ814hY+tAZd84xgAIyyuvshK7A/tlev+AQgvoC4lkngZnR4h0K8AUi0Lj5h3GNOgnSK6oQHjVFuaCKM64MT5kjiCOx5sNNtXbvAuUn7iRrdDhWGrzs8Vc9+io2o6CGy7yrvOU3eepLCoNK3lERyGXLGUI3SQxQxuODfPkirKXAtYxHw4FDfP3sdOqCHfA9fqA1izs9TWEqspaRdBKKY/YlMqOdCTrZa5CAHyQV2sOASWHxBvwZshSjufP5QreUGDveU5ZP3HxQViOMDONehDErRexG4eNIR6YKu1GvWvPvoox+TmTw/gbhknw1hOtQDVtL/otDGqIZLGia1LafpT+6ZezNVgiKF4loo+sS+PHn57ANQBXANZypCkxJfh57LMqbJfNb381B4zaJTsdkLNiwxvPo3q2aSJ/tUHvw7gOoOTJov4UpxIYn1BocznWk
 dlG8IbMR
 NP895S5nofSV9+GFVhVI0WugF2avAjBrkr/h0bJnuRPQ8WEDyeR5CAUHp2swF/2ES+c3Mu9bwUWZVs7FS3hnWERGIkomcsMDh+OmQ4+Qc+DNaa25OY2LDe+Fp7ofeePnp8mKYASm+xVlKNk9ipukbIKCAzBKPRQooes1lV/k/TPiw5dQO1vLInNR0j5KgLKq2u/TIaAGebFq82v5fiJzrwQeBsbdS81JzQABuTZ8bnWU6YGvFlv4B0wILwLzTrOOI6e6surioefSr44ObRynSuMpsUzUfy+LOQUwFF5otLEhUaQ3pDKw7zV07HERD84195n+ibEC4cSf49Okf5HZrN0GfzBymmX5DWfZLGpW9qt1vHBNooiKF0PI82B/HE2EQ7BILR5AHRjG1RMFTx9nBOKdzqlrph3J6Eix6XE+TkpI1iSWxRVXNzuDycN7JjuLw0lUK9oqB5DrecOnxa3to4cxO32d3hmAGthgvO+WWqRv/d75fIqCEc7u7jIH/76rJWOZPR8WqtzbYcJAtTgWdvkxevnW/omRLSu1eWgK9jsnSRHpeXf2s2P4v5/Ym0OqX/Jb7Lyrt5SyRsLqL8yrAPMQVJw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check unshare and setns against the bound task's authority. Neither
has an LSM hook, so they call KAP directly. Every namespace type is
checked, and setns checks the type of the namespace it is given.

Unbound tasks are not checked.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 kernel/fork.c    | 4 ++++
 kernel/nsproxy.c | 5 +++++
 2 files changed, 9 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index eb198c8df..4216a2de3 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -52,6 +52,7 @@
 #include <linux/cpu.h>
 #include <linux/cgroup.h>
 #include <linux/security.h>
+#include <linux/kap.h>
 #include <linux/hugetlb.h>
 #include <linux/seccomp.h>
 #include <linux/swap.h>
@@ -3276,6 +3277,9 @@ int ksys_unshare(unsigned long unshare_flags)
 			 current->fs != current->real_fs);
 
 	err = check_unshare_flags(unshare_flags);
+	if (err)
+		goto bad_unshare_out;
+	err = kap_check_namespace_flags(unshare_flags, "unshare");
 	if (err)
 		goto bad_unshare_out;
 	/*
diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 3fb1595a4..d41d7f5e9 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -25,6 +25,7 @@
 #include <linux/proc_ns.h>
 #include <linux/file.h>
 #include <linux/syscalls.h>
+#include <linux/kap.h>
 #include <linux/cgroup.h>
 #include <linux/perf_event.h>
 #include <linux/nstree.h>
@@ -589,6 +590,10 @@ SYSCALL_DEFINE2(setns, int, fd, int, flags)
 	if (err)
 		goto out;
 
+	err = kap_check_namespace_flags(flags, "setns");
+	if (err)
+		goto out;
+
 	err = prepare_nsset(flags, &nsset);
 	if (err)
 		goto out;
-- 
2.43.0


