Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7555F606A682
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 15:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLMHZLvH
Received: by kanga.kvack.org (Postfix)
	id 9CCB26B05B0; Tue, 29 Dec 2026 10:05:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97D086B05B2; Tue, 29 Dec 2026 10:05:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 845316B05B3; Tue, 29 Dec 2026 10:05:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5BD9C6B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 10:05:26 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D6BDEC0705
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:05:25 +0000 (UTC)
X-FDA: 85597344210.22.F163A11
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf23.hostedemail.com (Postfix) with ESMTP id E576D140015
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:05:23 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iLMHZLvH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of kazuruuni@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798556724;
	b=R1nvrRK10MkveElRZTtQhIB4V5lEKrip45jXn8h4dbpwNdhy7liLoHpteDQnp5fC+ow6S9
	mfFt/8lajmjNs9PpwY2IVk3iybvNb0yZ9sZCcRx4iGqelPP1NFHyxzOfvFMwk7LHCXpypp
	daWGRBtBQHK+p4dok1vUSSHHW0MKPCQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798556724;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
	b=L99xFT/XrHtEnsVi6BugtEaN4lSDqscOybZuizftoL+vVBoWRwBwxCWzjRgEDXRVBHqhys
	arMudVMhFqL9AX/hFvQxvVCO1bZ9Myq5wd91eZD8ecTbLk5/qma/b0WIF47iyHbC2lb5Zs
	yIjqWphVwtdo3j8N7dhe0QDWdowAZ9o=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iLMHZLvH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of kazuruuni@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so43930105e9.0
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 07:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556722; x=1799161522; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
        b=iLMHZLvHRLdkYAzAruWlXvO+ZwAC2035NMMvZXloJdskO0xuL7MF1vig7OxZ3G+7rm
         tYVkHSH+GqeOs1cbohPDoE349gTr2MpYEqmdG87TXdFph2p7h39GePftCPgz4EC6cL4k
         zVlkFTEuJVq+Yy8BTYD+J/psjR7HxNGs3mqOw6sfkqScYtSXBRqUngHf0VaG7C3xDZTa
         t4CfibNY9+2YCJQGXsLqZjs9co+QBEXq6zf1RboCkzQO3y8wtjLBl6d1SS82goW/pRhn
         c6SHPkSBo6lca2jfuu0c7DfopSpYLwidhQjS1SMMyHfNQxKuC8N/nwEMVPAqWhL/RCgO
         XRyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556722; x=1799161522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
        b=oD6tTSWoYW0QC7pvkLU+Djrfh5iZQA4ycY5w3C/SzU3X3NoYi19CKn+IxB7lvvSWRh
         rcXkt9wPt9LGWNf+tSvvexyCPy5GZJJEY/Cpb1FsClU2RvmI0F/jiaNcSsr264UB1CJR
         BkLI+79PEbIveATo+qVA4xGUyIwxLhGPWg+FsRHkiPJ6TgpLuy+F9KFwdmozy3TbUhLZ
         r610hr0MlcQQ0ckS4/3JALvcNhoJdAB5fh4zUFgzmVDEPrntnZ4u6u1BY91mTKz08yVv
         XTHhC7GxDVdR2C6hiy82L4GMqn4cr7G85R4/6PaYuAu1USl9hajxOhBOPW9NjQmPElYI
         gxJg==
X-Forwarded-Encrypted: i=1; AL+hErHrJaLH7QjFuA1Cm6yX/oEedpD5Du6mYYbhb21Tbsjw6sOlfhmxUw1nebBhGhRYKDjGUA5yWmlZjA==@kvack.org
X-Gm-Message-State: AB4q+uE9dJHY2CaUYpvb6EnwLev8ck6lwIAeMnljncigYCZzkklNVlcA
	t0QFFYkSH2bMKpm+fj0K9Xjm7wX90moMaqH1kVNv0BNv3aLUmoOdAsGs
X-Gm-Gg: AZFdTZfVIaZ6hRdb+cnWDrlwC3bxJ097Zgf1ISBg4nY9nOwtzvEqAABVJmV9DhCR/ua
	6/ckqQzEjUiqKrtej0kfJ4mHrn06o8nGYYABD3MMAphRE3WA/1eryqqblD1S42mNCDVsesEREM8
	Gczr5kzS0aeZezzlnMK3uqfouZf4W9bromwi+8bhwWYiAjX8oJW5WWHW5Al43HhY8fKVNC2N4g+
	a45EfpDN9uzh627v+aaX6R1oAX18Y98Fo1i7YMkiucw3PB5M8wteUuhsp3sE16xZ9ysSN67a/SW
	PP0oYyQGDYYh65jPWWHvKAOqgxC3sBWHLYl8aG/W/aT4K5BVQMVp1K9t0v9mriLgN/HGQ6Yg28e
	+5RtAFp4l2gwHLwC5BXqt1rEi5LAWypir54v+kobsag7xzQQZojQaTA5hyaGmiBYIEWJu9uWvyR
	x91D0pW4QDQ/Jw+ZrKz/mnGUHpBojxT4KTcAscpJQkLp9OIz7w53LGhaAqL8QTpi0Zmng+rUWqR
	UfkXeF8xB4nmWI1C5lA0chIv8iumqaHd0dn3nyqtz4GssfppJaRm+mInOfMFT8GQQJ5r/JQWTJ7
	yH0LZoFU7AIx5MrCjZKuAd+q5UJIhpcxABwuZC5+pz7C2GmXrnl3/m9EnAjnqWO1h8QwkL8WOqN
	F4lJZY297QOg0Odpzti3DWSf37Cwm6FU1tKNfqUEoMz9gLXE62CY7K1DZ5WXK495yY7jYgF5OOA
	==
X-Received: by 2002:a05:600c:46c6:b0:4bd:d54b:90e1 with SMTP id 5b1f17b1804b1-4bdd54b9cb2mr368175965e9.11.1798556722462;
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 1/2] kho: bump the compatible string for the bootmem rename
Date: Tue, 29 Dec 2026 17:05:04 +0200
Message-ID: <20261229150506.1644-2-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261229150506.1644-1-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: au4epnhptt7kmzt7ccaci9rgpb5f74yh
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E576D140015
X-HE-Tag: 1798556723-268473
X-HE-Meta: U2FsdGVkX19A6ohOkmI5nleO5aQd/BLnD5eEYaI4CGFs2/rriqJhPe6yp4zpsOkEfqYSJj41ezPudLtJT2RobEQvx16eFA7+kGP6i8XEs38FKHDMNv/bpY5dwjoGcQ7+MBvcnpfGYzkYl2CD2ruYtyzpbuEvBu7FJxrbTrbWY05GexAcDnXevOugCVrU3RDlK/7arw/9EErqtgfyQZyM+8RotRG1w3GdO365OQnyZsUXFl6HJAURCShZoNgoByq3RPajQo72m7vMAhRyUbk04b5bZp1eYyNrHR2AdVTIUmFR3bDQ4yN+7HQe15rjJmNIZHb4NUqTuxJcTdIwUj1EwC6/UVYDMjZQUzHcOT/FRGnxqF+XEEU2IKMXQeGkKDlank9004P8IzpLQITzpdzhejI+1cy5OfF3H3kQbnuOP+KpVLncIRdvMxgblEx5dS6dXtZb4+Hi57T9PDuBeF5+YRPlIFHDULutARmNUaKGSZsfkrCW+4wLIfjp9x3d7OElXD6A30tqWNFydISNC7G6VQ8g4IkQzKzP7dy/NTy4A64Wpx37cY6tcwVaqDNsEo51dL3Msy+s/tSRVlIQ+1Hq8l1pqEcGwcfBZaJaNSN1Y3XC1hjlj5TqGJ5Vt8huOWA2OJ8l41mmtU8m7XLAEYlJ2CKN0IyG4TJEjc4D3ClaYAmDHAIX3++GUR90SEgDIVqcJrb9hKDbtTftKD+0D8iirdro5Cf9BWCk6YjEg/DAXMYwNAPUpv5TMmUW9oZSGbLyKi6oIBXet5rodLVulZ2tKhYrvqSRZNj9pHrwsDxyTU5ByZP9nGsPreub6VffZX0YCYyv4lHmM4HRJ+1O6EGMpy1wb4ydbFQf6Y+rbbnyR9/96buuHGHgh4k/yvqDqrfqlq/Lf5Ywjkx7OSFPZqg8a3jcjZ4BQj+f79wQgmmlcDqyiGDdc4Pgo+V4XG+4LGBc0hKjVtYZrvDaOpnhbOv
 JMDNGHje
 dCfgPINP3SkIG7w3k9yullRCTaIErW+uC5it1QG64StFZ5mHNpVNvuU35X6vX7t9zjUUFnmPBcuyfc1A4fhQMBKbEquB4iXJ500pBmMvCLa4y1AsZA5Iwg/NyZSKzh5SnoCJQkL2duisSbp0+GcKKevQCEra35hGFWBGf2F9LCKGcFfg2dJcXs1b1pH2CCy+9nV0ewlVQeA7ZeaOGkbHroftz3aRYyqAQshFNt/bbkEIxK/Ik1A8FGYPfiQkTa/rxN2QKvCSahVeJLezE5FZDNII3tiYmHVn7f/fEd5COZCYDi4SdAx/nia6krlmBFoDkLKuVMleiuRtyt6xmJwpMGj4XWAU58kCq5Qb4bTUeleHo7yu7UEbZUqVqlAF5uopKznjH3Yavk+w1TN+KWb/NNwb+uDsRDSkWRmj2n0sit7J6VYgja6Oul1pUyAvsxGTzUDx9+Pk4aQsTgwzgI6FgsbREqMtOtsl8GlyXMMMkNKpVydTtYhgywF/q+wupJLdhHlr3kZh1J4tH+tAIYRqsOl2uIj+RnuoJOWoySx6HggxVnE1QVhIdtDfGiP0wTPWAL0etni+YZusxvWFanpqdXrHIJGnVdxqLpO5vhELadEb7ftvZ3AzCO+tplhBU8iyAeX2W
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") renamed
the /chosen property that carries the KHO boot memory range from
"linux,kho-scratch" to "linux,kho-bootmem", but left the compatible
string at "kho-v4". A v7.3 and a v7.4 kernel therefore claim the same
ABI version, while on device tree platforms neither finds the range the
other one passes.

Change the string to "kho-v5". The comment above it still said
"kho-v3"; update it as well.

Fixes: 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem")
Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 include/linux/kho/abi/kexec_handover.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/kho/abi/kexec_handover.h b/include/linux/kho/abi/kexec_handover.h
index 2f4fb9c63..6f12f5037 100644
--- a/include/linux/kho/abi/kexec_handover.h
+++ b/include/linux/kho/abi/kexec_handover.h
@@ -41,7 +41,7 @@
  *   restore the preserved data.::
  *
  *     / {
- *         compatible = "kho-v3";
+ *         compatible = "kho-v5";
  *
  *         preserved-memory-map = <0x...>;
  *
@@ -62,7 +62,7 @@
  *     };
  *
  *   Root KHO Node (/):
- *     - compatible: "kho-v3"
+ *     - compatible: "kho-v5"
  *
  *       Identifies the overall KHO ABI version.
  *
@@ -90,7 +90,7 @@
  */
 
 /* The compatible string for the KHO FDT root node. */
-#define KHO_FDT_COMPATIBLE "kho-v4"
+#define KHO_FDT_COMPATIBLE "kho-v5"
 
 /* The FDT property for the preserved memory map. */
 #define KHO_FDT_MEMORY_MAP_PROP_NAME "preserved-memory-map"
-- 
2.43.0


