Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E90F9606A321
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 01:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IAtuyLZc
Received: by kanga.kvack.org (Postfix)
	id 9E3716B05B3; Wed, 16 Dec 2026 20:23:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BC2D6B05B4; Wed, 16 Dec 2026 20:23:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F7D76B05B5; Wed, 16 Dec 2026 20:23:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6D3106B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:23:25 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E8C11160172
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:23:24 +0000 (UTC)
X-FDA: 85551727128.05.5AE06D7
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by imf07.hostedemail.com (Postfix) with ESMTP id 347434000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:23:23 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IAtuyLZc;
	spf=pass (imf07.hostedemail.com: domain of 3ijkjawYKCOkLgLRTYRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--avagin.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3ijkjawYKCOkLgLRTYRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797470603;
	b=B60C1N4aug2ETRaiTn49GFOxZAcf/NmzGUQvA52Dd3r4Vus2sFGZtvIbuAg1Ge7w4EJJGR
	GGr5lIXkjBGvae6CZN0rzqx6dfXWPQS46AtQP2HU1USN9zdOLAmIGdxQJ5nICHgToge3Ty
	1GU6RpyxFI4HJd5ghx3VAmziOgZsayc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797470603;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dY5COxn7SMbBLxY/xfjjZ3UrplRH0/k8QX4INgKYpNI=;
	b=1nU3DSgQdkDDEW/H5jSIUBfCHDz3XPaB1LllMkI7v4G0TM03PsyncB+Q41lOXfiTaIouyk
	diAbhJOFPdNR6bsVXhS/fi/3YZGveJQTI+RYeKAe+M6ArPi6YE3+fHz9zGQ16ptuXq85RM
	j2psADYvjRzJ/CW+VTVo2PhGhA8Xs2s=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IAtuyLZc;
	spf=pass (imf07.hostedemail.com: domain of 3ijkjawYKCOkLgLRTYRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--avagin.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3ijkjawYKCOkLgLRTYRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57eb946e261so301628b6e.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470602; x=1798075402; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dY5COxn7SMbBLxY/xfjjZ3UrplRH0/k8QX4INgKYpNI=;
        b=IAtuyLZcDBr8Dly05LP6WLHLH6KFt7AA3HuZGSiyUVyK7CWATe+oYvWgALQ1uV4iKA
         RSujenkOgHBmHneIluEy4/VkAn45I53jLsCjBT4S2s9PzdtutIzT+8ov/gujja+NmxDQ
         4iUnCIhNbHrjUUe/TVO/4rW1TFZzjPGj6kYw6gr85xF0cyV8ZhfUZUaFrZ7S00erOqi3
         vRB7JwHbpFdCkzVCT6/DDRowQtfNVCyLOSsgJSuj3ziXc+Zli4yFYva44+Fq+NbQmQcC
         IiMuKqOzTCSPDq7z2RGGz6V2zCByHIBTYAf4X4hxIkwCR5YdQUH6PhGZYGVslxSSE8mX
         wL4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470602; x=1798075402;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dY5COxn7SMbBLxY/xfjjZ3UrplRH0/k8QX4INgKYpNI=;
        b=o4YoWBQscZJeNcbtC9as9LrS7J0pl6AusW9tMNyJyqBCojER+XB+udSuPBSL4n1wgD
         UyEX1w51nD4nNVpCP8sKPnKrHVhlgIDWUVLzx1pUtxcTeKpl6OR5NzhPSDpQORMHiVBr
         UkifXpfVLmuqMNluD28e08JuLWAJ87seZsyMct5ha1tH+PPgx7/zi5GJ1a+leBHd71r8
         +q/KkQynuJpNt9hrdYR4isVrZBilt8KyPeUPsuk7g1wsAtn4wDtplJeFtHmbjOIyMKUs
         sOQMjr2IE1pANP/it+VA6FOcZ0ddGKNpYVfMTzn/cCnAPMzrVMJMKbkqz2iE7GGdNw8L
         zJeA==
X-Forwarded-Encrypted: i=1; AL+hErGpF57ZyYHLlEOLQ67vCz45uO5rSI9qvAFCIuHCFkqlj85BTJioD+m3n0dUWW3K6x5jC3daPkdZZw==@kvack.org
X-Gm-Message-State: AB4q+uGaCtxryPasNGEv0yFPfdGv4zEbCXekg/2RsVXCKg83HTtisqJP
	b5Oiu/MlSB3EjOtaXCjG+Pgy5ct8OwTVRoVKYpgj6gUjkdrz4DJJRxklNKCsVoMNI+EBYceMxzZ
	4BqAQSw==
X-Received: from jabh5.prod.google.com ([2002:a05:6638:c305:b0:620:5afe:8b1b])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1512:b0:57f:56ad:54ba
 with SMTP id 5614622812f47-5827255b5f3mr174105b6e.25.1797470602162; Wed, 16
 Dec 2026 17:23:22 -0800 (PST)
Date: Thu, 17 Dec 2026 01:23:06 +0000
In-Reply-To: <20261217012307.1618576-1-avagin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217012307.1618576-1-avagin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217012307.1618576-4-avagin@google.com>
Subject: [PATCH 3/3] selftests/mm: disable THP in madv_populate test_softdirty()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: gnrmhp5xppjonnsg9145jurijgzrejtx
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 347434000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797470603-671133
X-HE-Meta: U2FsdGVkX19Y/nkDpK83u00wcor7Fi7tNkBV8HDW00UZ5w5/ImAVk+OpPUA9c0fT9nJjZsi2FWCgIg8TP2zM/TGvXPD/H3vaJx97ox518uGwuSWP8/svAIzBk3LRJ86d09rtD0BgR0qz6Y6OiiHsczkk6nSiCxji7ir5+698uhMJml0AoJ18gD94WKpade70aLlcK1bAO2eEeiRdqdlXPKl/Ul1jNhp+ln9WxafKlvJ0yGPLmQS6gWyVffoUWvu2HK0uZxk8Z2lq2cXfTJwto93lQ9Zw9kbldzJG8FuhfyU9mheU7pvr98b8ZZbvo07LsKCzFlQWpeV8KCKECzbR+q2VIB7wZdqc47kW35oB+RZ9jl/A67iLjUErY2CmIB0RKBwgfmJfCF0RrOX7razmf0vX67B079FC1yKrV31TGzZnFvcNmGOcbOoNg5euGaoak6XNk7LDij8k17qW6XYY1P3Pj6Tnz3tNbdvF3fHAslBsaycKWxd0o8fkF6f4nQNB/Xufz/72g2NBQOdGb6WWbUQRqKSY6o08B+SQlqLyx2FLW0CRIgZxRB/wtlTz6+pK75aS8OIJcjeLb3PT3LiZVwUIqnI6HVt82Sg8Exi13nR0HpuHFI2iQz4ov9oVahgTBwzJGrKx8ZFX1j7eX8MR8+vWsfynjl97JNX2Y/3/R6I4EDNRiCFshhcK99l3KeDae0thyG60zgU+/lbZVJ08swbGfy1SHSP1okxsBeilXN+8Ey27uKTkMOxBgt43Y+kWKwi6vLIEz1ni5HHDYyD09mGnnDJn4NBdxEpgD2ts+v17OQl4OPp8NAjCmqXHb9hW4YXIEaRsbYd/sLMf4LjciIz4IXOiMuA19V+9HOUs1CVlYHd/wE5CjkgeW4EnZpH+akr6v7LBZ6/VsT9DTdyHldOmrazlCEbtdhK84FpH4Tc4WTm4KSwWqTjUNd7C+oNsttJhhIBqrvhx2j5toGA
 29okolPs
 un9pIhYKHBiLSzoPGtJPMOVww7O+VwOwBkw0rQy2QnOg43V8NNlQGzCBHj7d2mFmBUpsZAn9kC0qlrj17VgiHtIeJZz0aA8GXKmA3RE5EJ0S2pFlVHYimFenPn57IMEu6yIYOYv+WkzS7gLHpNGtFWPPulzpGM1++tyrD9x38j5k8bDXoGGYiQDAISwLxS60GqJP4S9oVTgJN0vghWagMh+AWMoFchKxWm6oecRMGTjiAEU7dR2vUeqJc5jFWOsMv7gYBi2X9iWb/VzjJnu+/bfU7KNxlkngnMGKQcN3vZgRIarcKtN0nyE1wNTQx1C0wkCjnnkeNEXvV65XY1X6NIRQifrsQOymlZSDsDGtOWJRrYrB/XR6SIb+0RefY5420fNDEaHmrfwmzYLL3oX7iqZstlVSZGir8JVC8XV2Lb/XtCfAabhMx5/eG/0fZX2AmO+otdeJrbJBoT29U2W6wmRT2mA6QPpnXQB8BHqoMKQHFLjMXGdEfyUunzXmGbuFvz95QW24IsZIaKole6eSZ1JkTN3H7uuP/a34gCfTPDsdOZI114nW1e73g/P2+yVXEXBpkMyiOvqnsG0fSqc54qvcjijnByflAB2hipE4VxVOcbOrU/dAXdCmEUxcomHLZ1CiNBDlwEs9xmGFyPXqrNz/DL4oLfT0YLsqMPyfNIo9yWlPh3So4hIbhF3icmv/ojGp+EOPO12UP31NQtL0DZaVITtrEyY+hF5H1MCWvizK4eGeRu3EuYchkQo2/e5v2yzFvZM//8MkqWHzHWRlUdy4QZ6OpIyS3dzhrdv7jbMrPt3Vo2e2YU7Fxs+rt0tJ5+vM3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

test_softdirty() expects a range to stay clean after MADV_POPULATE_READ.

With THP enabled and transparent_hugepage/use_zero_page set to 0, a read
fault on the range allocates a new PMD THP instead of mapping the huge
zero folio. The new PMD is mapped dirty, and on x86 pmd_mkdirty() also
sets the soft-dirty bit, so the test fails.

Disable THP for the test range with MADV_NOHUGEPAGE, so that
MADV_POPULATE_READ maps the shared zeropage.

Fixes: e5bfac53e310 ("selftests/vm: add test for MADV_POPULATE_(READ|WRITE)")
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/madv_populate.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/mm/madv_populate.c b/tools/testing/selftests/mm/madv_populate.c
index 7fce5d0b622b..84b374cab70f 100644
--- a/tools/testing/selftests/mm/madv_populate.c
+++ b/tools/testing/selftests/mm/madv_populate.c
@@ -244,6 +244,13 @@ static void test_softdirty(void)
 	if (addr == MAP_FAILED)
 		ksft_exit_fail_msg("mmap failed\n");
 
+	/*
+	 * Disable THP, so that MADV_POPULATE_READ maps the shared zeropage
+	 * rather than allocating a writable, soft-dirty PMD THP when
+	 * /sys/kernel/mm/transparent_hugepage/use_zero_page is 0.
+	 */
+	madvise(addr, SIZE, MADV_NOHUGEPAGE);
+
 	/* Clear any softdirty bits. */
 	clear_softdirty();
 	ksft_test_result(range_is_not_softdirty(addr, SIZE),
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


