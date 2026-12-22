Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A5DE606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cAB9nmj/
Received: by kanga.kvack.org (Postfix)
	id D541C6B05C0; Tue, 22 Dec 2026 11:25:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D05BE6B05C1; Tue, 22 Dec 2026 11:25:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF44A6B05C2; Tue, 22 Dec 2026 11:25:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8F0576B05C0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:25:07 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 04BA5A9CB8
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:06 +0000 (UTC)
X-FDA: 85572143454.05.6FB96A1
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf27.hostedemail.com (Postfix) with ESMTP id 19A4840007
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:04 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b="cAB9nmj/";
	dmarc=none;
	spf=none (imf27.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.53) smtp.mailfrom=matt@readmodwrite.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956705;
	b=zbaCpfCBxOdaeoOAGb/hQMQmtEGQSTrDTWH20q0HLg47UD6cBtu6sWEODJe1Q+CHaeVcqS
	crw2l5fIyr6tO5gO76nMHAXWUuDgNL4w0DVldYnLr9WEJtfQkQzT6VCymo/xLXapzos9Sn
	hWMgzEIoMGetnt6YBf39o1e/2SRhmgE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956705;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SP0bYQmJMt0Py4Y/1bDx4AMIJjzKSW+UfZPDtiEcAQc=;
	b=JYb6OnhXhaMQMaxbqIuQh3o1aDn+HgGdlWphbCY+qEOIpaJOlJ8eJloVIFu0E3bL+OlyNh
	isBHTfGy95SgKJBSsqKN5Kmf8aeGg44VQ/ck3GUjjSpWqcxr/DVMMD3YNfkMm7QPvKs/Mi
	XQSVF9Plj9JeibUaN+Bqg9CBAt9gFqA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b="cAB9nmj/";
	dmarc=none;
	spf=none (imf27.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.53) smtp.mailfrom=matt@readmodwrite.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efce28383aso633242f8f.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956704; x=1798561504; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SP0bYQmJMt0Py4Y/1bDx4AMIJjzKSW+UfZPDtiEcAQc=;
        b=cAB9nmj/CekZ83CMUSrdnf4hOn46RvHsTjls4qIhDv9gd8oAAfTG0Z+MCGoxKNg/Lh
         GhoO/9vF89QHBv92Xt+8rHMpTnnU205gRvvTh7z4UNjHbIJJxFVXu6L5lMQ/qdgqijnw
         s0AsoQ8Dp+QKSQi7MM1b6RgbzMXkY5tSunxGOfA4ZqRbpcCo/PGaBz8e67PTRpBMiFzM
         U5oTl28k8hsoABpup5l9yOXQXfb8Lo0pOw+O7WcgWQR4qfd/xjol/fsQVkMhrzHrNOGS
         9Vw32NBAAXjwfgdM/G2dE27qdM2QkS+nCznxe4gWF3K6zWM+kdJfZmnSeSFKPU23sin6
         6Miw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956704; x=1798561504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SP0bYQmJMt0Py4Y/1bDx4AMIJjzKSW+UfZPDtiEcAQc=;
        b=LwCJ+0WitJ2BIQzUcwDVaI/Rr92DUwJR5ZZNh6+wax+2XrpCAg+NsrJaMuCc1AjHxX
         2MdOMNxohAaI2gF52MaWbnM9KUNb4aERvUeAzyXWwEpDR+l/ldpx7ilYqvAFGaP3Sdp2
         E5SRdbHuttu/Z9iiYWJ/YhXQz6iaZcv0/SaAwnqMT6qLxNlhX7sArbUwSTzyF6mQG4ZW
         LD6VWGAOL93sYjyHrjcdLjyiDsJtveXk/2xYkn1uZXBoUqc41Gp3IMpg0FERhixAxVff
         mKHTNoyRLU8lgebwBaGyB9AXbK9KLTyk4J3oXlpq9tGH+PaoxT1Y+phUmk4wyTlEQXwG
         TuHw==
X-Forwarded-Encrypted: i=1; AL+hErEQrZfYmsPg1ulHXg+6R+L0bzVqDsdJKKh0iCfxTgztPDJ2YdY29s4kE57xM0XVEG8BEMkIeUDsOw==@kvack.org
X-Gm-Message-State: AB4q+uErIho+XzKftzdpRu5QufQRg/a+RBVgjdtwa3RWlYo0CGiFq3sc
	DbUU8AwCDSNBkIY2iugyZJktVVhn6oQrU5rWZIT4FMnKRqmm78JpjrapEiCP0kulvvk=
X-Gm-Gg: AZFdTZdnb5R6D6U0co0MOfXpBVFH5T5wzRHwi3+ZGwVuxNPn9Na5iafrjeUKvgCygNo
	9LoapOQ0BsyaGXSPc5TxHNzuaegEA9OCaD4r5UA8g1/JbXVSqI9L5+pGEFo8FKVqfqFv2ORhy0U
	p7O64pLLA1pY7o5+5Bu4SQutRi9rVA4wPypfDwjlR4IKh7m6majVT1yM8uuVKk/gZhFgcYeXYVi
	E4GYSvGO+6oA4E77KmsEce5wK8Ly9BsUIDGpQ0oI5jSfvXwzUDDjvMsDfSVShvydehyO8kkN6mG
	GAMd2QXvYkSEkHjy9zIUyBVh5lU1p3LBm+6xi6/ypB38TM8r3SOOqwBefkyfC44WcB4Kptis4uv
	x6QO84Jcsb+ISQXHvSpvERGT5Hah4KuyeFoYi/qOQjpkd8lqzZElEP4iSd22jSlvWq63OAgt24k
	y3hWF+Og/TSAZDDum+SRw9tGB25sCQ1GdtXu4KbvCGq0w3rus/Z+TzajAY0EHJ1EN7CDFXhwICL
	kzdS2qkXx4db2zHMNcde35+ortpdNfMJbkw1cXjXegU1Yvzu5tcnWaiCb5WSNqCrMLYGdxeXne1
	kKRQfKrQdMZPIhS8nZXHYblZN3jVel52vH/V+UusIxgZNt2Iv1to4GApmT0X/MQnqyA8KMyBrLk
	v9g==
X-Received: by 2002:a05:6000:41d3:b0:4ec:2bfa:c4b2 with SMTP id ffacd0b85a97d-4f005f071fdmr5261869f8f.24.1797956703654;
        Tue, 22 Dec 2026 08:25:03 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:03 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v6 06/10] drm/locking: print deadlock backtraces with stack_depot_snprint()
Date: Tue, 22 Dec 2026 16:24:47 +0000
Message-ID: <20261222162451.986282-7-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: nu93zeqrjyjsqg9sspyeznd4wtqb88tc
X-Rspamd-Queue-Id: 19A4840007
X-HE-Tag: 1797956704-590872
X-HE-Meta: U2FsdGVkX1+6npcPgBei0cWVsZAzP5RY8e84/T2Lt5QGmEvqL4zw1LjlvxlU5mldypR6Vk/mCsdTW/LhHN23VIEcI8ar6GkGs0W/rHItH2NisQy12znnKsyoUAlBs+hRd0MdgyJv8/6pvjSrmDwYAWrt4tkA+JU6zmH65ZA4DrNiGTEUCbzwVkGO9ig3dXCrin9v8HPKbIb3O7tLhTZ48CkmxM+OkiVkxtDJ4DWxMvLXz4gUz6dxpuT5cVrgxQ1ng5kcNy/32DD1hsubckZuEeOBbc21KsovWd6YT893+hPZCS381kFXcE5cn3zi/679fUtzEh8n1n4m7tF5dhklvqZf+sY19OFDjVHShv1eA5nXK2VkyoLpUmT5zPM03KBFB6ISKqw58FrWXHN3nIASd/dj+9+hQIuvvWNE6J4MF7XBGEfpatSrV8uDpiU26DxCf7MpGY2n7YpKomrACYyP+aBF/kbNRIuihLq+jBt/v+xDeksJVp2kna5KndHiMaS2n9UXEbVcshxjfge8ZJYIahcCYrl9FczvrkM1Kw3uuumUv9k8FA542Dxj6LEnA4Pcl9lFGgsHegHuOlrKVaIK4QffGcGZfv4lMyCfC+lg7UtR+zLtK3DXBhU1UWP9yCXQYu1njICV8T6HB2sebDrzVDMWO5tovnSG65pEAYPqtAEAVIPzOda5008KB+A3GcKr49tuL+DO6o9xHz9RPqC0W7YSaWhFePKvDy4hmOc/xynoWVv2ySzU1p434nsyUCF4DyqjgF78uYm6c81ESJ+2oZoJr/533esBF5u7yU4NYHqFC3ALugxd3B6kQINrn5YhsaP7NWFwRqgUUVF9zUUwI8GmLQJJ7bM9nInnHM9eOna5hQJt8oQUSIHsNyzQNklmnmzJymcaGMNHyzLz8ucawoPHofawvhs9eLFnboW7IzdE7/cQ4iFnttWG0Kcfi61GI7i5p/oftLjp+WlZANB
 vH+oKzdy
 6+Glrp4WhUHtEeM0j5EN14V/FwAkI5ulqTiVpkfW05az0985cDU3MMhHxz4Jmc7fuGPN1kxo0YMYkcA2xuN4gqZP1h8gb9vZzy250LHL3enECSFrU3OZbNvkXo/Boz23pw21Z/HuF7Ju8FfXTh1T78vwawFstIkgeFw2EtvwemWu0Uu+HBHdNycqQ45y9z3RCqLkRHyPCI+MQ3nBPm42WBe8J6ArKSsf755bkBYWCjoEhpfgr1c6SVQCxxBhqofCM+1v0dj4loQNmUBp5BEk0QUauZnsqSif5Wc24ng/TKWuTKcnl+V3hUvYuvwA1eq2i0mWmykv0bd2CrP01v9/2Yq7OaohU50T7mL/AGf6EZcNlnEWaJb8amIlKtdIyRXvhrYlQwR3Bg5zBfq0spSCmMzDeQO10of2bdjjT004fW1LxDzR3xCuvuJNfqdjCRrsHsTwxOG5PZMWTVWmO4J7BmmekvWRF8ZCh4QtBY8ecWdNa1RAZ4zrtunrzn3XqZdmNyVs9gznS4hS6sZxpmgis3IsIKqWltTHzv9OxoCMsqLvZ1lpxxcLM/d61EaD0sMGcooaAY8ccL1GTkgVYq6rMEv/UGMOQA2FGw3pSg6cY9uAZYuBSoFdM2BC15zU+gmx/0HYYx5LRZ1f7GSQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Caleb Kan <ckan@cloudflare.com>

When a modeset lock acquisition returns -EDEADLK, DRM saves the call chain
and prints it if the caller later attempts another lock or drops its locks
without first calling drm_modeset_backoff(). This diagnostic currently
fetches the saved stack through stack_depot_fetch().

Later patches compress the frames of persistent stack depot records and
remove stack_depot_fetch(), which cannot return a pointer to them.
Use stack_depot_snprint() to format the stack. Keep the PAGE_SIZE
buffer and leave the warning text, existing indentation, and backtrace
unchanged.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 drivers/gpu/drm/drm_modeset_lock.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/drm_modeset_lock.c b/drivers/gpu/drm/drm_modeset_lock.c
index c8efa89c69daa..43316687f7f8b 100644
--- a/drivers/gpu/drm/drm_modeset_lock.c
+++ b/drivers/gpu/drm/drm_modeset_lock.c
@@ -94,16 +94,13 @@ static noinline depot_stack_handle_t __drm_stack_depot_save(void)
 static void __drm_stack_depot_print(depot_stack_handle_t stack_depot)
 {
 	struct drm_printer p = drm_dbg_printer(NULL, DRM_UT_KMS, "drm_modeset_lock");
-	unsigned long *entries;
-	unsigned int nr_entries;
 	char *buf;
 
 	buf = kzalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
 	if (!buf)
 		return;
 
-	nr_entries = stack_depot_fetch(stack_depot, &entries);
-	stack_trace_snprint(buf, PAGE_SIZE, entries, nr_entries, 2);
+	stack_depot_snprint(stack_depot, buf, PAGE_SIZE, 2);
 
 	drm_printf(&p, "attempting to lock a contended lock without backoff:\n%s", buf);
 
-- 
2.43.0


