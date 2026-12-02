Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48F13606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:11 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 6DACA6B0652; Wed,  2 Dec 2026 04:55:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B0D76B0654; Wed,  2 Dec 2026 04:55:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A0266B0655; Wed,  2 Dec 2026 04:55:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 31EFD6B0652
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:55:01 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B5CB8140247
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:00 +0000 (UTC)
X-FDA: 85498584360.10.51A9655
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf25.hostedemail.com (Postfix) with ESMTP id D80F1A0012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:54:58 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=none;
	spf=pass (imf25.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205299;
	b=WKvSCWAvRBpZuaLoH3lgHtN4PcmXa29n4Qi46SdQnfQHrTdDv/zXJfE9EGtZP2Cvpo3pL2
	Tk7HFWVQwpMLtUsKcVikcTSLeRHs1mTPCHlO+6xNDq9NstLCoUiOJgoY9tDjBy+QE6VzuG
	kgl1Xa1vKO0A8sxc8Tk0SqhHjqmKknQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205299;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6puvtZX8jTnpSUbG++M0Kytlqm427MwA7jj/ybXx24A=;
	b=Xm6ObSk+zVD18ANtmQVgwfr0KghsDALUd5UwtzM1h6b1DpbzsBwbV8725Ew4ObzwUmYTUh
	HWpPsgSiFV42WmYhAbYPfiPRfAWm/Bx52Zcd25Ye16tVkbcA/hQI3T128iBdyeUqMJqdJ3
	qp9IS4xPfayJ+ec5U3/k5LE3PqEFCMk=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=none;
	spf=pass (imf25.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso11772985e9.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:54:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205297; x=1796810097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6puvtZX8jTnpSUbG++M0Kytlqm427MwA7jj/ybXx24A=;
        b=anhMl108eQm3E8liNHWM+KOVU4hGZYFAzLfi5iOXdJZ67MqntwjtkHWiMbb7qfs0Ij
         9gCJWU29Fy0w3v+xH2OoQOREa9UE3hy9J4etQEhhBNgTxUf5JkHFcmQivCKemUy/qHh9
         /xeXyfkbjCXZj6wvp50FUrUx5Qi2RLwm1M3Zt9CHYO1TOW+xbh6ZWhWejmo1VlPDEhrR
         +BI6I88tLmzpYIwyZfnjw5fODADKdfdnuvcaXSscfsoKsbqErGWmY3aJfNqDYp/+navZ
         4xcv4b1XXLSlTW3lDHg5nvdLKWgSmjS3q6O9YlG5XYbjEPyExAskotkMFm3oqXLEOS0X
         tlZg==
X-Forwarded-Encrypted: i=1; AL+hErEHhxEUYP2ZBDYcVJPaA20UrAvdK6KxC8Eqftda7X7ikFmaRUJovkzG4PFHmW8jaLikVblZs6mHjw==@kvack.org
X-Gm-Message-State: APuU4Z9dtRcVWaEeh1lHLBATvQfYIGSKqlhtlGfW20Np0SVT1Ww/SZfe
	hFUDCkvo/vcLn70wUxGlR646v1vDdzRmPflaeurRXeCvDvJDUM4jm7WXDz3GpA==
X-Gm-Gg: AZFdTZeklBRIR6/pFmbm0Sv9QDFpOkfjXdK9S+p+3KyfL7P4Uj6uUfWoZoFX8+6t5f0
	nbn7mKi8MRxdQerZT0RJbwoJXis0yfHZKdiM5e2KFsOMDPY3xfFaNjy6BQ0H+d9JSyu2qUPHTqe
	WXaTNmtgyLdggFM1AkV1P8yKuzDHR7cuaTNZy4uWtVN4j2PQAS4s9FnDEDvLSvMl3jilp1ybKP2
	BPpQmkJC6uPeYZIM7M3dhNLDIwr0B0t39/x+KP5U2jwIj+d59AsSsWMYEXlPUNdG4kRuLztlCJj
	6atW2FX9ErGTVtoBDbFLGzJcsQuz8SWS6kTME3hpyNHevqe97h5m7hrlV1kQM3FY+0dyDQR3S2H
	ov9b3ZjCcis4yC6cmY7tBXZzFlPZj80UW7Kkecjh7ZsgKP6NEZcT9uIUvwQhGS8vIG1Dmhmtk92
	SmkuaWDyyK/8F67cSHUg4N+2lJE+qZ4liePV5pAOPfs/upmw64Rv1prige7b6LQbv6/Yy6CS5to
	ltJnbIB4TOTUhnKgSJNxlSlXohHwKtbwgdxs1lPulhjojlWO89ApuSUkByDKOLMd61OERikubky
	eSYr1FrzGWrHSvwrhuAXdOa3VF8EpYh6ZVSdzgw=
X-Received: by 2002:a05:600c:848d:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bb8880fd0amr783980395e9.16.1796205297505;
        Wed, 02 Dec 2026 01:54:57 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.54.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:54:57 -0800 (PST)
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
Subject: [PATCH 03/10] mm, oom: do not panic on constrained OOMs
Date: Wed,  2 Dec 2026 10:53:56 +0100
Message-ID: <20261202095450.296675-4-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: b9kku6g9rg4kop8ewburtgozn8igpyq6
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D80F1A0012
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspam: Yes
X-HE-Tag: 1796205298-170902
X-HE-Meta: U2FsdGVkX1/6FM4qLK+zhjoOaEZc0JFKRwo2nJjIwOrNL9FkZ+D3Rve7GBkyIE86WoD9M74u24cr1/FjX0q9ZFVqqdfwHUU6GyCKSfnvb4gCSIjMFLvCLsfGmAKIv5OVuT1ZOUpasakG1yIpcyZhGOhHOHSA6EIW+8h8EuQzX6Do9I2fMoUpA/I/oFCS5uqtnT600aK3hhbPVcP3g+IHq9MLJn1BfYSacsrcNERN3B/PIR2Pb2DG8OgxUfdr0OEkBmpIyR+uCRXYah4mlLfvQISUfYvnI8MAtzINHbm+d1S1Erd4Zp2nUcrR78hlvWWvDXleWkZhgr8bIGssm6tA5z5MBcQ9bNFP/hy57MrLnKfkdH1/k9OrXOmSQaeIQNAWlFIMxECsObIF6Y+oJjU2IUA/qs63VYms8sEklKgCrnzdCaWtyNDe2InBwWhRkYA84WhddYdx63/XAxDFR+mtfu06SdY9BuzE+zFDXMmtLMRMrOpRkP8X4ffc6OvIP98pRvxypxKADuOS/2ytrU1ikOs3aGo7fJIPcwgUVCc8Wa25XD8u3tX8Y/IBLaQ6U0wThlpZzzOCPq+ps2Ft4zNXeMZbVC0Mjn7GVZqgNVlGFAMLoYEcTrNNw/+p+KdgrIjBiv/JEYgrDVLMhbHHzNDXMQRf2jn5Crx2l9jrAWZNTXGEpYQoPMQLwJFdTrG+o2VvcaJGZOS3YlLWAYI+5+ZZaeXSNGs06zdJ6Iv3GWEGmJ5IdSCEvgyF/Ft7QRNuSY8vzXl54vsfnFQ48ZDCYjiGuwj+4rvHOUOOBjWEsfXbIazjQpgEINWtZ/kBKfeKJPCdxLWNcjqdq9j/o4W40ZTm10E0C0pswhQTljZ8Pg27O5XRItaAeaSy0PGW0+Zbarn9gUPPeTkh0YWj6vDu/jLQCVG1LPX5ovJGG8R9fITKO4OAh1zQ4LUR5H3dvNlrmmruoLORsIArrood6/smqW9
 tSpUDXpM
 RgaglL7geLZk50HtXkrRuYrD3v9qk7bXQen5L85WL5890EBDYINgF+Pua2wsr144RVoRGOz4KM+S6rkBk7gTbvFkKXAxDxpqxogojjRXF+U1SmPwpuxOIx1kwe7fWBNfcXqsdljWF4SBhS7irqL8Rew5YRXHjUfL9R/Evs6gK/ywOAYT+lavcjbUphTxDBZY96mBeRvfhvTwIzYZ9PTN+xQW+yZKLf/i3p/o5nFeA0nx6wf6prkIwcXthKOSgb9KD8K4Dld5awD+CaoX6IcFEDw9PueaBDVlcb1wJLDTHGt+vgLjAE0ysveHPL3CS+VX+cAKNuetJzQQmF7YeCpC2sNK2jWVj4uXtDjOM3uJfb5XYBtkl/wR5JFz2xZ1ew9+WpQ75YCrwTurB4wSxCc7rLf1zg9nY2CHVwGL7bd3gznwG19OVMXkZ41KA4bMUgERogWBBFNzp2tCL2CewNvoHzx6/Rdr27LRdTy4FWXhwn5bt+xlHve/AkEqh0e+jTgGk0/1LuxQNv5MiUIApBb7C2qiknwF6QTNNQa1hbxR3kwr1rPaNfJel27piiA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Hocko <mhocko@suse.com>

domain (cpuset, mempolicy or memcg) OOMs represent a partial shortage of
memory. There might still be memory available outside of the domain and
therefore panicing at this stage might disrupt otherwise operational
workloads. We already avoid panicing for memcg ooms. Node bound (by
mempolicy or cpusets) ooms shouldn't be any different from that.

Do not panic on any fail to find an oom victim unless this is full
system wide oom (CONSTRAINT_NONE) context.

Fixes: 6f48d0ebd907 ("oom: select task from tasklist for mempolicy ooms")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/oom_kill.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 30c314069d5b..660ab39e1df5 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1168,10 +1168,11 @@ bool out_of_memory(struct oom_control *oc)
 		pr_warn("Out of memory and no killable processes...\n");
 		/*
 		 * If we got here due to an actual allocation at the
-		 * system level, we cannot survive this and will enter
-		 * an endless loop in the allocator. Bail out now.
+		 * system level without any constrains, we cannot survive this
+		 * and will enter an endless loop in the allocator.
+		 * Bail out now.
 		 */
-		if (!is_sysrq_oom(oc) && !is_memcg_oom(oc))
+		if (!is_sysrq_oom(oc) && oc->constraint == CONSTRAINT_NONE)
 			panic("System is deadlocked on memory\n");
 	}
 	if (oc->chosen && oc->chosen != (void *)-1UL)
-- 
2.56.1


