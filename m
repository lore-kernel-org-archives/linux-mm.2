Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E75F5606A32C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlCb4TmM
Received: by kanga.kvack.org (Postfix)
	id D5CC36B0603; Tue,  1 Dec 2026 14:16:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D33FF6B0693; Tue,  1 Dec 2026 14:16:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C22DB6B0696; Tue,  1 Dec 2026 14:16:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 889946B0603
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:16:50 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CC16EC1030
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:16:49 +0000 (UTC)
X-FDA: 85496371338.25.B3AEB41
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	by imf05.hostedemail.com (Postfix) with ESMTP id 1556910000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:16:47 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dlCb4TmM;
	spf=pass (imf05.hostedemail.com: domain of ndokutovich@gmail.com designates 74.125.224.53 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796152608;
	b=bNGFVhSmLTuYuRDz0n+lFPWIzHxpxKF4ZQTxVXlQ3zEBi6vDkAKCAV+1w+wIHNVS7xc2iZ
	5bWeEXPjTwTyHIOrAd+vreUMpNdtV/754qhho86Cpph2MWVL/lyyZE6mzgh1PqMaZjBPsz
	oWKUnoZdUtBlsqX+0jwny26OCuvIcr0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796152608;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=6p82Eq45aBAraJ/oVOisM5DFNHCqZ7wab63z7lnKH8Y=;
	b=3mb70mzZdGGVp5JX78g71iU5BWNDd8hIoNuUhgHZ9lpLuGCRA5Vs33k5dmVy+5bq97NqW9
	mYR6Azf9Wc5uuDyxxbdOZvDtynoQTDhGZ8W08c0zecZoE6Q116x1Zkk+ohe4vKLTVRVVg8
	68RsfJAxzhm0x2LILn3wFKXxbthTHuM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dlCb4TmM;
	spf=pass (imf05.hostedemail.com: domain of ndokutovich@gmail.com designates 74.125.224.53 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db763cec7so12502277d50.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 11:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152607; x=1796757407; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6p82Eq45aBAraJ/oVOisM5DFNHCqZ7wab63z7lnKH8Y=;
        b=dlCb4TmMGoFjqMEXL4LwHE7myf4yMkQxm8+CIJ9osy+1t0VbOnvxeEQx8zzntYTw2F
         +9nYNm3QgdAmPp6UES6mEwhD01iBYHrHNKfAOIjDVWT6XA76yIrlQbDbM85sl44lQ4wp
         tvtviFbC2GQOTwmH4CIV3JrtCSHy3kYentH8G1CKsk0rn+d0aPZMajzwXV5PVaGGag0H
         +8EVYhj70YvGspN7Q5V6h+JTR1L/BBXf4gbDfDSSFkY1H84+eK8/YAJ5oSNnaG7gT4q0
         z3DjVssVxHcjMmZoj8sjJQfRLGgOSejfj7VPCvqwredFmo4MQKj8m/u6li0BrVi0x/Hi
         msFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152607; x=1796757407;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6p82Eq45aBAraJ/oVOisM5DFNHCqZ7wab63z7lnKH8Y=;
        b=NbPV+fkFg7UdvWNTXAR2a4Z0Pex2+z0ZDCcSiaVBRHVaODTzljCs5mSbJo+DfNusrG
         0ZwJmAhTvwW1Be/bv+6jkaN8Qb/wjWS9Fr+bFYbdt4WSGR+U/gABuG9vLpkaKBjoEo/4
         1mH+8FVui1UjHcyT6zGQVyRn0JFCP3pKnpQVnmLhlJjdrMOFQpgYT4SKWUubhFGM5IBZ
         3GCr6BlBPT5QZ95tVRFzZwX5ma7lfsUgLyRnnRsqz2uPHJZoT3u0ONeMCs7OOlZ++h1N
         FdZRHN0Qh88R7l8GB3d/TNommwB9X+mgc1dFpmSvDZeaneu6XI9/ZybQ8JNbL/fQtQyd
         lX9g==
X-Forwarded-Encrypted: i=1; AL+hErH39Gln/OcEE33rLcVUn1VPpThM8wkAT680T6QS2CiTzrytQ1T93UgOt8r7uv39wFn9MLh9aPnk1Q==@kvack.org
X-Gm-Message-State: APuU4Z/Q1Ehzgu+izs4KyUT4gEXLa6odprr16yJEOoIN82q02v1KUrnv
	qCghjZLRuWOOIAuhSA0O3DfhjTcmig/aOh9cpWfuicEBaZ7tbwwRKiR/
X-Gm-Gg: AZFdTZcBhLg4u1LvFF5CNrjB3X9cuCgd9GtJsyKivq9Ad2AWQxibW3RB2XqMa9cgQol
	ZK7QAPF89dx3rG5PIecYIbcb424XW6RPmZUx7i6QqxW7RC5EKSxCH7djVr5S9HoBoM3HFkawBU4
	VQjGWC4vZ/DMmCTXJmNXSc0Gb/+mHkLpThvPDptyNBSg4+OnBmRtsFkAIrgVoKyCi0vmWY1wX5W
	ifGIqJWeSmfQEc9J4X3I6hnn7uYZiPQe2adIDF29vAGkQzOCQAsR0g/DZ+955azEril8LRqPLcp
	LJbr7S1zDkbIPidd9i7WxDVbnc3OjOSqeJf6PWcdYmy8hddL2aY0f7+VW364sBqJ12li7F9yHSI
	afzJaD9HfUUEKbrWYTAqNh06rRtNOqKnZVMu08Sw9sXpDhASTUD9U8YAlFEiod6tKko3cKp8j8F
	10S8lSxw9AB8g4s+Feimrz6L9YIbYJ3nmq6zOi/VckfJXUDN8dnj0Ev145ShuchxkiMgsl+51Tu
	Ej3mFsytAJq6yERoR6L1wTZ6lXfL1wuu41e1QGaFMoLDgjhI1J2qpYNwLpVpxFbXx9ePu59D008
	ERqllV10rIoBuzlHpDNlVOzAQ1lXwXVWMno/7gfYIhtal2PDuZB0XkLY9mKedGSk9Fd7iU+SJv3
	9E7H2KzhGVwVYn3bkB8G2yWo9tw==
X-Received: by 2002:a05:690e:4501:20b0:67d:a224:6beb with SMTP id 956f58d0204a3-67df4454dbbmr9381804d50.61.1796152606915;
        Tue, 01 Dec 2026 11:16:46 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a5a201ec4sm185919185a.26.2026.12.01.11.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:46 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Xu Xin <xu.xin@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v5 0/3] selftests/mm: skip tests when FOLL_FORCE writes are not available
Date: Tue,  1 Dec 2026 22:16:40 +0300
Message-ID: <20261201191644.44219-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 1556910000A
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 7ofj3ymfr49y1s3ybdn6ewpq5qc716aa
X-HE-Tag: 1796152607-315026
X-HE-Meta: U2FsdGVkX18fvGyzbRZ83+FeGu4QRLgml9Pg4edJvASNlva43SYM/1cZcZWLMSg842MED1JLk2aZ7dnNXHwFrC15bC57LwtnFSQkQxMOSOJSZ7Q8aHiuEYqKaL8kkdOP/Hpvhi55ZKpcfCfEH4+PGaRCEIgIsIKsYpljNDqPgCVA4kBwqsn09IB3IrknFAD3KIfKMlwfTforAee/zqHhgRmeqVSa8PaRSPL0CGF+evs2coDFdhIIGZ9VbXL637gwTKq+1rYP6BKsNUfjr0fdnGaly+rnkB4s8JzX3MF09DhB4juWNkqFB0nYXD/i/sk7+IzMr+Y937nlY226E5iNIuXt6jwr7pwDRqJgmp7cMnxls1d++Gs23BWhG3V1U7nzGAdBv8zENwzXwFxxHhzlZh/tKgv6wHFY1FPF693hZVkRqcX6p21VqArqpgneUq3gcY5zYKuWcR2LJDKPtYb6/v0v19MDs+IXbEtec0bOyj6ZDndxVKQJkdqUGpSRoc+dMs+sNmvqLiiD7yUw1pFyxnLvum34jAy5o74J7NgZk0cdHdFfJAnB7kqaVSFZJaQWwaqppOaoBDH80tTR6+s9eRyMPbslXjnssTzqkC9gn32y7qZEHUwUvIar3RdrluY6pP3vXFsdhUZ5HyOsaQOqvjy1IX4aKyFuwIFk8Na5DotQVxcszGaW7k6a/VazJrhbYh2p2r/Mb5L5gRaULKUSLXHkr5dcMhqg75QMoUNBl9kxBnzvGsA3dWZD6f3MHzMWum98uzvRUsGkTACJf/2Kgt2raWd9OWCyie25PC2SBGCNClriM/XSzlbaDxmIdWGhQlZTsCsz0o+Ax7WtV1hEAxrUwWtR0d6wz/wGDNtusWVF+f0dpoXO/MmmAKZFkB+fvfHQ2+4/B3fUGkc2dW4bQ7x09Wro0VGz7Pl3kW2YUo+O7jL1WT+CcvOZeUUTh7DpBiPU/3b5l5Pi5qogfwv
 YMMRoKYK
 LeDd8xGNCjHmKLIhfwGSmQESvr16ohuJB7K3ESMOYCUyEXkJnjC4lmow6/APhQNC+cBCEH+9Q3U13Mu3g96AwK96Srmwi4bPPR6rbhJm8XacUUvjBQq5bmChZrymIEkZvtouz8Wwasz29v0mKZFdi4P1YsUSduhZ55VGc+KxPREIkZZ87JuHfMPWwfsP704d/u+c18WKBlNoAbjqCW8EvcItCgEuS1a2SAFPoc26LTLq/gI7ckemiI49llASUH9ZFAnNRQrhFhbmaJavTB8h+xYEmwVtDpiiXKaGeBX22h6iIC9VQXZpQSjwucxLAiQGfhzGuT30dpSXWR2TeA6Kno25731gH1iyJlqBrRye/tHY27fxpbqCR2fKwsR+jwAzvedfsvwJpQ1nDwcQ2QX0k4fxgrqm97MrpQdeyNKc0UWxj9bsuj74xNXmCHEMcjNRW3J9ttBElVhE+CBYJ1K3VRBZJwQ2NMc8BS4EbuCFgKa3VsuIAn6HxMPm8bwD4cHuDrVYZtk8CLG4GEAJMdQyZsEPCFY/z4MdGO51Br4bVdrWKTCqQAN88ALY/e4zxqMTgOCl1h0igypPCssxOUKdsis01PnWYTiz1NzozIoNPK1pTC18wj2opuWsA2/dpheW/hmAMxoFRVjRcDDiGfc/OsrtyqwGZncqjnmr4z5DslZjXtBdQmFywJGLGbJMXNpKRXUi6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A write through /proc/self/mem into a mapping that is not writable needs
FOLL_FORCE, which CONFIG_PROC_MEM_FORCE_PTRACE only grants to a caller that
traces the target.  mkdirty and the ksm PROT_NONE test then fail instead of
skipping on a distribution kernel:

    not ok 1 write() failed
    not ok 5 ptrace write failed

Add a probe that performs the same write on a scratch mapping, and skip the
affected tests when it does not succeed.  mm/config already asks for
CONFIG_PROC_MEM_ALWAYS_FORCE=y for harness runs; this covers binaries run
on kernels built without it.

Tested on x86_64 with a kernel whose .config has
CONFIG_PROC_MEM_FORCE_PTRACE=y, CONFIG_CHECKPOINT_RESTORE=n,
CONFIG_USERFAULTFD=n, CONFIG_KSM=y:

  default boot                        mkdirty pass:3 skip:3
                                      ksm     pass:8 skip:2
  proc_mem.force_override=always      mkdirty pass:5 skip:1
                                      ksm     pass:9 skip:1

Changes in v5 (relative to v3; v4 was retracted):
 - Drop the inconclusive branch; the probe returns a plain bool.
 - Shorten the comment and the commit messages.
 - Skip with "FOLL_FORCE write not available".


Nikolai Dokutovich (3):
  selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
  selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
  selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE

 .../selftests/mm/ksm_functional_tests.c       |  5 ++++
 tools/testing/selftests/mm/mkdirty.c          | 10 +++++++
 tools/testing/selftests/mm/vm_util.c          | 29 +++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h          |  8 +++++
 4 files changed, 52 insertions(+)

-- 
2.43.0


