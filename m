Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93BB9606A331
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 20:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D05FMaX1
Received: by kanga.kvack.org (Postfix)
	id AB8CC6B00EF; Sat, 12 Dec 2026 15:15:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A67EE6B05B1; Sat, 12 Dec 2026 15:15:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97D846B05B2; Sat, 12 Dec 2026 15:15:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 737E66B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:15:43 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 01E6D1A045A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:15:42 +0000 (UTC)
X-FDA: 85536436566.11.3A84CF0
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	by imf13.hostedemail.com (Postfix) with ESMTP id 414252000E
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:15:41 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D05FMaX1;
	spf=pass (imf13.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.169 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797106541;
	b=JUAvjW+d+6IOIJJaUTX9Zz9LPU/jnTbmmbt20IaTXMx//0aXTxBdUOg8zjvuLIwHYtiZRq
	7vp4HSLmBJzwMGGmAmDggo0vipfBQLc+rQ/dPoq9jOxqyckyv1LFZ82arRxtlqwMA7LMjT
	grzdd3OMQe2b9y6ssUhZO8uZqhs9xyA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797106541;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=jMwp9e/ELLULPHHH+f+ELWNg4vyoHNq77cCeBJGb3Co=;
	b=329kFd7IDOD9GEqmpB5vD/NHDfqS4q2xE7ducreFMoB3H4TseQvy0lJUgrtmA/9jxuv9Ho
	XWE7zA5ioIH7xZnGnxwpucRGX1FMDFtAF29K9hOUHhaUmIgsrPKUm09lv3iPZOZIsaBbNh
	cUTi2NRjrtRCLs0yWAeV2tqumoMui5o=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D05FMaX1;
	spf=pass (imf13.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.169 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-537548b811aso14074351cf.3
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797106540; x=1797711340; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jMwp9e/ELLULPHHH+f+ELWNg4vyoHNq77cCeBJGb3Co=;
        b=D05FMaX14vcmvv5+lfu+3aRauNurxj8MbmTxIvZDJHoZKvjrmhd8mZXOJD60znCJrJ
         kOKKECvxr8tLps3YoZzRPco39fQvkJAcCwDzNH052ee6+wpZVXbnsdhRKJkDbypAWx7O
         Pwe6Iv+c2azG0XN1GlxLq26PmKKX5nEu021ZRBhjqAZQQ8oEl11h+pHU7l/E8YugNCBl
         SsnqAwuKV1ma+TYuzyrBN+LjlvcX60e4KV+HxgObbHgEb65ny0H92SvR82UKPpMugcGk
         l6LE0Z8NcRm7XZA44Qr0ZeQ2yw5iQzyKipXWmtRrtXFbZVUcNEZWXy/uEqhBTvW50DDF
         j8xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797106540; x=1797711340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMwp9e/ELLULPHHH+f+ELWNg4vyoHNq77cCeBJGb3Co=;
        b=Quf1xQo3q6UgrqbrB9zBJpedVObjbhW7fCPkBAD4147mhBFAx0WWas0c+t6w5kj9aR
         GLHRQIVxP1YpQo8Iv16NcME128vAoeGOcW4jfOOaoQSSd3BiSNGwbRBA693TrbN96ErS
         Rfnr2sAkQR2RM755zHSR8WzVA5sUhhQN2xsPwUBkwL2q/WpfWO1RDKbxJIk92nR3j/FO
         qLVsvTKZUymIUs5JurS+QEwhkJ184urjMM3h1TNzMksJzYr0QVTlCuue2tIXdxSHqLeA
         ow+rnriRogNsKzdbUOb8z+SA+VRWWO4tkrLnXH8umFGdGfP7kCUhGzxYkqHm32CSFDBh
         Jq+A==
X-Forwarded-Encrypted: i=1; AL+hErE0uT8Lb7gxESN6Iv10s+0SUmnfXW6YJgk4/Cy8z1GV4KdPaLxwqQKFayuvQ6EU1aB+ROld8unYAw==@kvack.org
X-Gm-Message-State: APuU4Z8gUWb99Jcw8IUMEpdnMJeEhtVBjViBx+ub94MKx9cR9D1tm5ce
	C6WGOItsM/V7EjBJ0aOV7jk8hYQwbR6ao5RL/FdUnnI0cSLjLCrC81BU
X-Gm-Gg: AZFdTZfvTPzaEi2ip+ujHcHhSq8n6uakPo9W34DcFgO4eoZK0GTu9NJ/ZhU7NZOlLUl
	FB+2epzcUq5MAKmQ6s/p2TMBCT5Ebg/Hw32/hlwqolx7Ag80YohL5l5tuv41d/m6RuwoDQ0oQrs
	Q8lEtvZnzj5VPiPPJgEORZnuK1pLq5CJt905DSHiy8PA5l1f9fyjXmk6gcZVh6v1iFM15oLfBcT
	QxK7mYF58WWen9CK6Bq+q+SQD9OHd048LSvelDJg2ysTCh85nqAuoJtDMkTPGhPkdhmBcUaL7Cs
	dqDrypCRe9WM2UvMoEepmLtfyRW98BXkxxxIN0sBQjqRKaFRRaT978X4P/tsxq0+l0i0Anc4AvP
	Za5QTZ6+F4lZqaEnvmNyiigQeEyrGEgXp5BQBcwJ/5Riosc4hN1TbrOs4vqQYpqKX+1YtQLn6b/
	rSe0ADBBOUpCkImtoLzfaSafAncl1cb5aSPnGq9sAc7ej/A5KW42Wb8nBQhU2L91OPXHwqmpIt8
	GnvxQBUJ7JRSYUrI9+Yo4asATH5FpjbSCD1XcH6z1DKIebJobV8j4soahMBYkoe0Ov8cIS2Nuxc
	0bCh8g5eHje5tAqdn1kKfBl34Kpvn8ewV2hW9J1KX+dc/69VbhVD6+1KAmsvjzJ9sr/GDqjHDFO
	hKCxd
X-Received: by 2002:ac8:5d88:0:b0:536:71ce:5d53 with SMTP id d75a77b69052e-55eab5806ecmr32367531cf.15.1797106540329;
        Sat, 12 Dec 2026 12:15:40 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92405713685sm811256d6.4.2026.12.12.12.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 12:15:39 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/memory_hotplug: add kernel-doc summary for try_offline_node()
Date: Sat, 12 Dec 2026 23:15:36 +0300
Message-ID: <20261212201536.20-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: cgoyhcfqeas38adrs6pkkan39mrcbeio
X-Rspam-User:
X-Rspamd-Queue-Id: 414252000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797106541-270112
X-HE-Meta: U2FsdGVkX1+crr0q2zx+SdUzD9FEXkHBhFMDKYZFo+NTVwBT3FziACCTG34fNxOLKv+2cLyYmEJMEMeB6SBwaCLjkJhHq1Df9m9WlfqiHX8yjI6tjHuPaqJ2Qsz/PT4+94DQKklY1UW7Bvz0hrqD6hLloXTs9IQlI/KBzIy83X1o1bvQ/cHMbkXJwg5wmOjTTlzSyHFO904J+l/CHTUvp9+FpNnKk+Dy9ZSO2sF4p8vnbc+3sbK5nbp6N+lxO139zXhOpM5y0Yj358t2Ty1+GEBsVfHVm21CqxPUKiSmOyDsB+u3LHCqPlVtl3KfMInJ7Tz/VWs6gJzOtJJRYZyJ+GkNB/7NRJySzX8SKxWo1xHaWj2pZzCfFmvjCscX7y2VmIXxy5VG1ZkpOaEItnMcmYPnHymvdEyFCCgZiJJrk74sWcE8FNoc9aUtbUaokN2Ra+/D8+Em9qAAgUPX+kmQr1nPxeIO2cJGl0NrP2mBCAlO/DHz/WAh12K6ZrLCzlRNNd0/L16/05iYVaibLFo9/SwMtgbZjLLAWiLRSdtesuRWwlSpAdwferUXLiWSPng0XkMwXd2KPPj5i6MKyS3CSpsdUBUO78GTBW2r6dcPH6hOkz4wVPkQEdGOh6Tion8/mqaO2U5yW8+YtWIHNvNOMxOI9djGpuQIh3CjgfgugYZHmKBm6/XO1wOm0ezaid3MaQnGby9O+UxA+j8jhF3IRlvjwT1j6tDn+xMYkIYCWMMZy74UNTGIWkbv9fMBMG+YzV9HHl4w0IF2z5CjV07o0WTWjLcsIJnHqzGwFgX70DdBqkIVAmuQ3Hjagg2+5QSF8b64ffMCIqdh9fqJpkzkWdchyLfrCsRvKFzTBVHErNMa3uZNihL7YntFgOvLPSkszDg7tepcGtrSFQvF2VVqPL8YxtfUFbatFZfECXDDRWWB8mozXp5Xt8JK7a70Tm36JMalvBVIq+mpxUhd0B4
 AvpEAOFR
 94Jfas2+7M3tYTmnAQ1/E/v+h+hegsy0yZ60I8YcP9fCAPNPxNTuBVKHPPvXjOmJ3hkR3qy3jvpYfZHtPUHnVr5Z7FLy7fdvM2gb5lpn/xIjKlKMcnByfixbe1YgJhxKATPe9BcFVa3Uj7S3h7ZRsRzCOjfEXTTC7QHNSCRrssS8BurZ43wojTS0UubThQUJLcltDaSSoBgB+ppaxJ0n/zX/cRoQYMbj/atzaCdYphi+FZTMWQXT7aNyFpSi4SIFQLZ9RRMcGNdTTExs9tT1JxJLj81SMRz5Ssu+BkV2xaKqsrOcH1HUvlmbrB2i++XLe6YsCmEl5ins9RblJBXoOZosErgyhHqPpi4FXr/Wo4OZd0ktpQhDU9s/XWHbGAhdxuK8gaiW90KW7dBpA16SWRTH7HYyqTz550nIV27cQiR2fiWScgbioHHr3PS3FyMdERTsSRHmY9Q6wNghxR99QbOMpz+GafFV8SRUm0mp+lmQH7BIDbNENv9KFqmAKBcAHdc3E+M8ZaJmY0D4lr+NDg79eovObKZv8VfRJ4DqkklpElqYdzT6JpNKsEK1xSgQUJIy4SHThH3nlrsDfQrMGK1nueI5Wu4ePvA8EZXVdyXiD8HLVldgrp56+nNSVBRdY8BE6AKxLt7HO05mwsKh7p8Hmqn8WL2nr2SBbsSLGJ2LKfDJE2apwG0De8XCWeuhGKnlXJXtdEKz6Mf8nGvgQKVKaRJPb/IfGYmN6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kernel-doc -Wall reports a missing initial short description for
try_offline_node() (mm/memory_hotplug.c:2249): the comment starts with
the bare function name and has no "function - description" summary.
Add one so the generated MM API documentation has a summary for the
function.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 mm/memory_hotplug.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b9f02bc6ed0d..37ea6f8dbb33 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -2247,7 +2247,7 @@ static int check_cpu_on_node(int nid)
 }
 
 /**
- * try_offline_node
+ * try_offline_node - offline a memoryless node with no present CPUs
  * @nid: the node ID
  *
  * Offline a node if all memory sections and cpus of the node are removed.
-- 
2.43.0


