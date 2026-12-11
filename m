Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DFB3606A6BE
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aDpCT7NQ
Received: by kanga.kvack.org (Postfix)
	id BBC066B06B1; Fri, 11 Dec 2026 04:43:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B92AB6B06B3; Fri, 11 Dec 2026 04:43:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A82826B06B4; Fri, 11 Dec 2026 04:43:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 80AD86B06B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:43:58 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EB47DC098B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:57 +0000 (UTC)
X-FDA: 85531215714.10.54875A5
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2508720006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:56 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=aDpCT7NQ;
	spf=pass (imf31.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796982236;
	b=5TXAYl59WL5YynLbVNODVYuq9jxjNx7sW+PArhhvAORKhZXrNgSR2CQnOEfzBbNT4UWIWW
	LJ3TvoJwRFnkCI49d/glXw9qSGWy8QLZBh4QYfKtampyUNXhJXbN1DK4Xp1rWiRjeA8mA/
	GivRUYHtyP+z2CqJoUQ/5Pfm/WUSpqI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796982236;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LxV8mdePwl16rCurmW5EI1reewUXhZAOZaGY/5t/Qq4=;
	b=4fNTK/rTPYVksL7SqJun2WCa+TfhjiOPIUVafHlQzKWgOjNSQb9PCw69UM5hI6UTtBh6CC
	QOOU8gWwp5DWMF8sHJuqF3KeqzjPyTTo6/8OCWNKyzybylsoRsmCZEn5oi9X5Cz/upcN2e
	lLX9iuDAN3blFowzBOwzSS5UJwpVwKk=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=aDpCT7NQ;
	spf=pass (imf31.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso373175a12.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796982235; x=1797587035; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxV8mdePwl16rCurmW5EI1reewUXhZAOZaGY/5t/Qq4=;
        b=aDpCT7NQm377GIzdUGkGrzZOrjcQ4CtleSZMmwWy+z+AmeqnB8kfQE29/s/MmcOBMb
         SxdGFUHIEvMJPFPYv3UTCowpExoPse8RTyWX6I88MtVz/K4Ks7usDH1FVgOsqQNE1Q7/
         nrF9I2mEgSPIl9K5uDPGBaoyjVFFE2wpNph6wfuzliwTH1ZPzBlsRONXmoTKCI/nFb1P
         0G+MbeA2wKokzI3IYfqxgQEbJn27psJK0TZ96Z+HwIyoT+PXtc0qIcb2wREEAVpGKFWF
         t3a9IqnxyNTZlQ1kOBvmAldNwGRP2jxaw6vKro0YBBY6YOSszli4+5G5kmLJXiUCnSIs
         6wEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982235; x=1797587035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LxV8mdePwl16rCurmW5EI1reewUXhZAOZaGY/5t/Qq4=;
        b=LrtjifwJFZ5+vT9/DwA1rO+mHypautVFEgEH4E8J2HzIdwdt7p9GTe50Hs7hGwaAL6
         zr0eL5ph7KWhlajHX9ZyLO+GW3nPn/bJD4lvLHMQ5jqWZtlaokGMWPKD5UVDEfK3ao42
         TkILh5p9sC8n1qTfhb6mIbiqgOH8nNBpIBLGzD5Chgv9Igk7ikqGGY5SHZh23cvw0Ejk
         dgpb5fWF/AnqtXUosZOeq0FoUBQOxsmrECXaYjY2s7xfMTAPrMwRSd1Q2vS143Xnqpx8
         AmST1Vivapp8uG74zxg/tIwV4IqkH7jBoAWzx03UApfzz+x38/QwY6reFAz4h6pHER8+
         aPOQ==
X-Forwarded-Encrypted: i=1; AL+hErGYjPTaTRqtrShmxYd3u+GNq3zXss09xxN1/jzDuUimPDSePREtnYBXcyR5DgxexjsA/ZAdAMuBow==@kvack.org
X-Gm-Message-State: AB4q+uGWrxpMZUFU0w8HBiXth2vy6U041ktMCtHv8Qh+Hhm17vzTHN5B
	etlDyxVKkg76ScWM3i17CbGzHctP/v//vz1gEqT3R1D/5RbljsY1RMoI/aRqo5nAOM4=
X-Gm-Gg: AZFdTZdYx6/CKQoWGD5NqQPGTHh1y3zs8prNnSbkX6Jb4IdhSXnULijkWxnpRnweTrZ
	oC+W7zYetA0eYsIbrXcZaa8c6Kzyn695DRX1oI58LQUPSCCrkN0cDWGkHQOozJKzE+a8nT2L8eT
	IOXkPZPY8JyZKCQu/VvtbpjdHlAg2yZReswIY1l6Ry48Svpm32czMvJWLSRkZ/SnjyvqJw5Kce3
	nBeJ+cRMMIp+he+wcHJ8/AgoRy9hKUJmYNgGYkFR6n8neqn9qu5pSvEMzsfJ55M2VmisDWOPGAm
	mKlxUbS9zTzXKlR4gxzbnVn/IM+6iu1Fx0vWRqP2LpixgslcV69cBSAYj5Lhag6QNxE6uB/D9K7
	1TQ1ywySdvuZPe3uF4EEnM0aPRhM9zuiY343tMUt/vN+kBTrGgcowjR5ZIMn6dLPXdmi8yrWycV
	wkJ/DJg6f5LNiHqCxZ/Uc9+6MUYZxweGagRpo9hZK6voB2WRvekJa0klZEGtU+224CYi1CEA5fE
	orkqmQ1t1Tb5jNVdiofE+DVlUcI3qaejWuMpkucj7RqCZAKDK1ZnfaxGngSY0Etd722ZJEldw0D
	wovZOKPSr1AOcC0J5GP8igd9W8Nz+lg8ea3PE1rC/iYt7TN6tQ==
X-Received: by 2002:a17:90b:2f8c:b0:3ad:eb15:aed9 with SMTP id 98e67ed59e1d1-3b8ba41ffd7mr1677621a91.9.1796982234891;
        Fri, 11 Dec 2026 01:43:54 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm1335869a91.2.2026.12.11.01.43.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:54 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 7/7] MAINTAINERS: add vmemmap optimization reviewers
Date: Fri, 11 Dec 2026 17:43:20 +0800
Message-ID: <20261211094320.1731184-8-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211094320.1731184-1-songmuchun@bytedance.com>
References: <20261211094320.1731184-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: eyst8gpt7y6ncfrnrb55cogsppi5767k
X-Rspam-User:
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2508720006
X-Rspamd-Server: rspam01
X-HE-Tag: 1796982236-543526
X-HE-Meta: U2FsdGVkX1/E/K9zIPZLRZMm1oW1FPHmgSvLff9ZM86sU6hDJQBhcmwT0+5MoCKcC8WFtPOWwt4n7eY/c3+oVPezVjQrdAsfJPAYkg/TUzcI9G2dLLFN7pdhBwwKKubc9fQfrj0s5aQH7vZfXaD9cAWguqekLdsGr+c70Wa7TZ0BH8d5wTsTFNLNbXnnk1nLbAIZcXIlQKAlcoWd133pDRRorqXoodkd9B1PVie5hcIrZp45cK1Hdt9HCDuRAAX+LnTXBJOSzms2JAbMqcHPwgmmCapnpltEUFCS8mEfNbFqhI1ovgND70BF3tPX6wf7ZkZqrn8I29iYH/vXHhZMuhe/HQkQegOfXZNYd5CH1mgTj2FsD84bqHW7pChSyJ5fUOIJsUSyVuxmBCGUeiq9G7mXWEi0FLLYZDPpUg8slLOBqYYCueXQN69gr+PTN2BcaUGBDsRkrM0+WHLAam0qJflA6N99qb6WpWE4oN+BCV7B9GS76RknnpjuMxijlG4D4trFTPaULHbckNFkEQXWpAxtVrvoJ4Ajqa4SoJXurQsO2rQeZeWhErno8QHbHyN2ql4rn20qjVqoXXfcqH+1lupqeWpZIHFRwHgZpQPUt0/upgGNi19fGhuhEQ2oOdlngdL+nxX+lYLseUGR/plsZR+ov4DiU+nCCTMU/F7fw2WnmcAsr1ouIoS/cZFjiOEbLGOjHV7Sc0aru+urbljugPw7+SMcgeVkMTBf2XxGUc60eZm7Np+ZWEow9+4jgicRiLg4W3MLdu13mMEKdIejAFDAlK80i0DIRJwuG9+dkbXVtUR04wr9A4V+v9n24ds8L/OmwKnQNhn3ulHiq3DcPSKtPzVDDP5DBO2jRqX+mbV9UCA58BfFMvTqXdLPIz5rYw08j4o75kRD+sYjm5hFN/ZDjGaElYoCPtgx6NSOUD5Hb4rDw7DRGy7m/zA1zCzod3hpAZ1zEbb647sQQTg
 t8z9RXJL
 bzHIQGQH/1DbNfCXiUbDKEU9NzsJ9xNavZwWMMktxq8ekMw3ezw8x13BxvDaFjZodFl5edCFwhVifwfrCc4qruyYJjEPyvHp4UkbbOdTekD1MgS9775IRc35/r0vLUWPfQu9/ZFhvF+PKT7Mn5onZ1YP1gyS4zvpsLergHNTTkryq843QQhsXlq58vmzQ5tF3Xibqd3SxF4MklBsureUd8U0QsJrtw8ZXbT0rNvVI46osUj5Z+qwpyhRiU0tFd1qtRuiiY33FMlb2RqUJkCxTqwcBfyD9IkhnLwUcm60hJTSlaGKd123p4s0/1+ewFwCGbZZBeItouAtCveCOljJWe409f/LIwcf2UunE+3sKxnIgyWcdoY0kvM7Vs+T6bEEeqtUgSWwuhOUUUYsnQH6aI2ZXr0O2IQ3OmTfhwAIygORR8G8D2L7xv1zxdArtVhPYjfokNpxi45rZVBmo3JRsi2KEoz+7ttmcssYwWgUkERhD1Ny7LrcoTwRXZfpOm2myElD7zwxiK5QP3GAg6Wf0P9XzegWo88Z9fE5TLszGQMsBeElZ0J3d/f/xzE6j7DqJSyHMqcR1R6OTxZ/bYIRUgKfn8OKpwKvz/EW5NSPm7h5kxKk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lance Yang and Qi Zheng have consistently and actively reviewed a
substantial portion of the vmemmap optimization work and have agreed to
help review future changes.

Add them as reviewers to MEMORY MANAGEMENT - MEMORY MAP, and annotate
their entries to make the intended vmemmap optimization scope explicit.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Lance Yang <lance.yang@linux.dev>
Acked-by: Qi Zheng <qi.zheng@linux.dev>
---
v2:
- Collect Acked-by from David Hildenbrand, Lance Yang and Qi Zheng

Oscar, would you be willing to be listed as a reviewer for vmemmap
optimization, given that much of this code originated in HugeTLB HVO?
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 422447e55e88..ff2c2118be79 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17616,6 +17616,8 @@ MEMORY MANAGEMENT - MEMORY MAP
 M:	Muchun Song <muchun.song@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	David Hildenbrand <david@kernel.org>
+R:	Lance Yang <lance.yang@linux.dev> (VMEMMAP OPTIMIZATION)
+R:	Qi Zheng <qi.zheng@linux.dev> (VMEMMAP OPTIMIZATION)
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
-- 
2.54.0


