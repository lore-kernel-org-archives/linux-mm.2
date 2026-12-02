Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 406E1606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:25 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 21EF66B0657; Wed,  2 Dec 2026 04:55:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F92F6B0658; Wed,  2 Dec 2026 04:55:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BEAA6B0659; Wed,  2 Dec 2026 04:55:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E499F6B0657
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:55:03 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6BB5DC025B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:03 +0000 (UTC)
X-FDA: 85498584486.28.5FEC66D
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf07.hostedemail.com (Postfix) with ESMTP id 85EC04000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:01 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf07.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205301;
	b=gzmeqn1ymu6KMOVSn+czJDJ17ugEz0+FJCcp20guVbzeerg7LVKHigqX+BV7u6HCmp2Y02
	nwOL7fpld9i9PtOIHHwSGZw7v6ZxXD+aea4r5S0P5Au63MYBhDmIu8pChWUNl4VWEV+4F/
	Zq6N50sBD0xRz43Ih2ukiHGhhyCNUnE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205301;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jte/IcaDn/+8rgZYUB0jDy0efkmmQInBhUKAHLkK2+o=;
	b=LoD+s/7apiBXHqU9QPvtkCic4j4aujDGOGlbTg20LOpQlaRAZ4V3HfykbQzJ0IoI4w+b2n
	4NPbM0lchQiJcBc5d5nkCDtGPVz6jnMPuAzBD+DFZcZUYN1rTzwfzIMErYtGCUcJbBYEkE
	IxgeuIzJaBO0JNTWGZir3MePG1Mq8fA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf07.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so117427425e9.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:55:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205300; x=1796810100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jte/IcaDn/+8rgZYUB0jDy0efkmmQInBhUKAHLkK2+o=;
        b=CXEiFxy7r8iFXCf0tcr0jwJoxrUiUFnUlJG3njx0OfY34Ee81hQ+nZ8aesONBV+ITC
         /FC2+D3FtB2XKCDED/rmGp2szDw5RdAz/57GeoZR51Rog5pB673JiRyBIvme8JwMOFZS
         8zoAb+NBmLCCMlstVoLg/0c0Qpr0bf9xcd4tasb7gDQKdEhujN/Uh/ekVtViPSek4H1C
         SawpSw7MncqMSiZ7Dr/NaybOMNrKFX01boRoLIL9Fzups/eSStCR2ZNancPotO8ZTt5a
         AiCPcrwKqXqXAQ92FwvUHj7LXjO3lnNvKWAsEVk7P19KE+BxcB7Bf1ysRoyHyB9sztQj
         TB0g==
X-Forwarded-Encrypted: i=1; AL+hErF3iEKMXX4HI7NLkkWwvjhAaLSDTC7F7tdFMoq0R3T9zuzreYCY6Kh0gDvHj4VHiM0ZeJiRFKuqKA==@kvack.org
X-Gm-Message-State: APuU4Z9oTGsf6D+C0u7H80RhSO3Q+FPCT+w9yWDwgAjWWf4n8UsOZ47W
	IBokXlk7PPzF/aCR3foAgjYDxayqF8E6hje9PJr1mXOvpTV9H+OiZhenVPupcQ==
X-Gm-Gg: AZFdTZeKwEfYK1wGC+7fgjeIm4W0XqBhdQQuznL41us5NzdsobiJDmSXq21rJKJXFSU
	6TGd+YcmUV4ktomMS8QLfjBkJ4f9Bl2OobO6oVGPcqawCx7GrtLYHeSqTXxw/Vmp5ca5goVpGk2
	i+v4Ekj1XCLQBtAvuMsT1CL7nqh+X8gs9UVDxMXhcfbnrrKux71ZO4F9e3mvbBOr5fNI4Osid6m
	3K+v5RCdVQEF++4b9PAqEhtE6qpmkD93cton4iAL3L/5qrLC1tfO849oMOQfmTzOAQWdYRPM4BJ
	aMj6eVkeZ0sf846/MvEIAF287Rt6YtZ32j1ZuypmGzh7OaOs8QOjyM9LT0pNWVpG7grdzhE9jGq
	2PU6vchvJ2zaRh2kyt6i0/Mu4YgtrYJqMdLCS1A8ZFadxrMNp7ISStNup3Thz3wbEm15iaNwSz+
	KTnO0LloCynz9/94AhYEVFdXShFDXx/8rPMZSfDMTn8xY0J88uy69TS2EBL3ZRdPEGwXAGtv3Ut
	i7qcC+hxLzV9Ih1ihhoEdxY5SrIFhd47MeMyRXUoNdw8fk82yV2C59MON9FQeefJNkram8wra6Y
	SZflRK7rWMUd8hRigjmv6bgikYsd+haTKISBS0Y=
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr733098305e9.26.1796205300120;
        Wed, 02 Dec 2026 01:55:00 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.54.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:54:59 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 06/10] mm, oom: check oom victims prior to numa placement
Date: Wed,  2 Dec 2026 10:53:59 +0100
Message-ID: <20261202095450.296675-7-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 85EC04000E
X-Stat-Signature: hupswbnoa53hy5cotrar17eybgzdk7xa
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Rspam: Yes
X-HE-Tag: 1796205301-857317
X-HE-Meta: U2FsdGVkX1+qLRfw1ui2vSNT2AEAYGfFILJt3yO8TPCL7teql/fHnMsYwhAEXOwKZTX0aGbcxgdQtwYipt12zcMOmsPL3z7IZzCbY2BD7jbgLwpDJiMuWjRCLFCTUekhCNQOIvQU8jtAzIs/6MxX/plw3J6yhOuxTbqN5e09Dm5puEF7BSIAsnKynejWtLAkPn/P86uyM/X1vXpibCkmwWU9FEYEi7iTEpTV7J9KXQADPyUiY1ENEYxKaOCvuUxqqwNauvCS4z0bz9V7KvzBDot4Twv8IMW2QEBjbXK8io4W7xz8pf2M4F7WCSgnsKsE0anUqFfp/EJBFdlOQQW4usSe4qekpk1kzA/4v9Tv2i+pnV8sLSGtS6k6lKcKp7FB3/fiHbZrXjI4kbC7P4Lbs+if/VdSP5Zk7yD2Fgnk4sb3BFmoV3GgTaOhjAjBPpv5/hQPaNxdFOsssiXQTleOp1umork6R/Sbs8SIk7EzAumMlMGL/r7pQZHiG8HE5xSu4zLzPxOPB+yvyYPEMmm2CFa+WUZWQuAIO71yqhohnViDp/v085qOCoLNA5RAiM0vfw/lGttCC/DwY2QDlnH8uU+rIXmgciMkq+7JaCt4RbPScChgLQwd+MfkfCHdU/L1yIv5g3x+g1Qdkov+gMCXfWNZOKSa8U53SX7K79JpQ1YQ9WRcagQq2pApJ1LT7rEsA3oxpuyzH3MtXcjX4tOLA/tXoI2ZbzMmWWzrUWU79C5VB7FrkaMO8JZLBkWfKgTitHTYnvs/fRBT83Z4RIvi6dW+X3aPCGTs7zFOyPpmIPJ3D0PKzWgv6I+oejCWDGWF48/rQIEKhmQceA7KH/ZhcfFqMlVaoKe9vpi1WtnpRdvuFttCYzO4hlNMncNxgcfvQjDGz0mjE6E2rW39AtHjCFW72q1z3SEQgIf3NKJIKHWkuth63SF0yMRlHA09jmITWBZGozifm/pQbRG0Bcg
 Uy0DPJDG
 sAqtmH9nS7sCyzDHGPtnmqOiGOPXFDyQAxvzJX5pS00hLAl10t3iCPJNPM677pNAkgsdvt1geJ+hHXiPdn2pOncH7cMVq0JtN8PwwDiZw5qaC90CErbx3M6mH3jm1HK7yv8bNsHmhQn9nmGfTZy0P1Tm4Lbkx+3X6blpaFjAZ7muic4YnwId3KcCRTY4EMUck9/J59R6XuzyBzZDOM8ySRdiJ+iLdU/uo//Sdtet/xfA7COx/oU0yX6qnzDkSorJcEJNG+cht01sF9gussrbL+SWcKJPR55VDSdo5EAtqROSfM6oqOU7AfPzKgDBD40l94ZaI7+qH0JNsJKGzCrKWorqfDSdTLqwyqpvFH1nhoy5KThra3e3pAS1w4DQhOS+oFg0fIfn84VfmeEWxI6mIW7I5qQp6v8e/i4iij/s1EP3Eu4y+/lw7obU2kS7zIXhWzehvENcV2SUkWAjaBwUH2VhZMze5ARa5FDNc59f36f6iVoks3WUEE+gmR4kgGZ0eruSswSWyEqhPnFf3vBnE++LPuzMDqdhlWUvO3DBY8CVVF7rZ7l4yFWvGsQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Hocko <mhocko@suse.com>

oom_evaluate_task checks oom_cpuset_eligible before potential inflight
oom victims. This allows to have several oom victims on disjunct numa
domains but it also allows to unnecessarily kill more tasks than
necessary. But if we have tasks that consume memory in multiple numa
nodes (e.g. via vma memory policy) then we can bail too early:

TaskA (nodemask=1, vma->mpol=0), TaskB (nodemask=1)

OOM1(nodemask=0): TaskA killed
OOM2(nodemask=1): TaskA invisble due to oom_cpuset_eligible but
it will be freeing memopry from node=1 too.

Check for existing oom victims before numa placement and bail out
if there is any oom victim even if it could be in a different oom
domain. This is a slow path and postponed OOM killing is almost always a
better choice than killing that is too eager.

Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/oom_kill.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 6dc9424e6a05..6ff1e93ec6e3 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -318,10 +318,6 @@ static int oom_evaluate_task(struct task_struct *task, void *arg)
 	if (oom_unkillable_task(task))
 		goto next;
 
-	/* p may not have freeable memory in nodemask */
-	if (!is_memcg_oom(oc) && !oom_cpuset_eligible(task, oc))
-		goto next;
-
 	/*
 	 * This task already has access to memory reserves and is being killed.
 	 * Don't allow any other task to have access to the reserves unless
@@ -334,6 +330,10 @@ static int oom_evaluate_task(struct task_struct *task, void *arg)
 		goto abort;
 	}
 
+	/* p may not have freeable memory in nodemask */
+	if (!is_memcg_oom(oc) && !oom_cpuset_eligible(task, oc))
+		goto next;
+
 	/*
 	 * If task is allocating a lot of memory and has been marked to be
 	 * killed first if it triggers an oom, then select it.
-- 
2.56.1


