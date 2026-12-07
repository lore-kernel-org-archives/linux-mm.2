Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74B76606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FmM9cA5F
Received: by kanga.kvack.org (Postfix)
	id B0C796B05BD; Sun,  6 Dec 2026 22:09:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A95D06B05BE; Sun,  6 Dec 2026 22:09:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9ABAA6B05BF; Sun,  6 Dec 2026 22:09:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0422A6B05BD
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:09:30 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8DF211A07F6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:30 +0000 (UTC)
X-FDA: 85515706500.18.8637ABC
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf07.hostedemail.com (Postfix) with ESMTP id A520A40013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:28 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=FmM9cA5F;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.132 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796612968;
	b=5rvtkPerGLjPQGi/64LyU7Tgs1l8nXjTuiYDdHD6OCFmTzd8nmwdKdh8dnGP7w+JP2SEG2
	aAkHMGMKl7ATKIxA3Ufnd1M+GUiFds8clIBPBmT2gEQA5so/rMmBscbBwgCTl5QXYDED6m
	T5dkwQpi/CPrsz3qvBp3PhMy2LNeACs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796612968;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8c/YOFfDy6tM67Yz63oTJ6EAhuHg2+MAD/YDzL343f4=;
	b=4Q7+bFJzY2A8f6xTkl+Aan3ifKgyvhcr5VIq0dm2Oc9C3WlnWUBJy2Jay/H7/+iVm+79PX
	ScjSET1CtniBdHrM8tfWbwzqy0WRD6aW3+cqVSDp17gh16b84mazd4c8nD3jtylmBahCJd
	iNcqYT6FhmxvF61RfJtNfxQ/jOhlnjA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=FmM9cA5F;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.132 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-679a0b1c35eso959865d50.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 19:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612968; x=1797217768; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8c/YOFfDy6tM67Yz63oTJ6EAhuHg2+MAD/YDzL343f4=;
        b=FmM9cA5FZ42C1f+BfvU7NNlJ9v74DNOZ1zTwJemFUhij6k8OTM532qY6c6U/Y9TbR9
         +Dq2cfJs5EWIyL0G05yKQ4FhbV+1nme+GrNopd3aei9eCZ3e7Yt24mTE2MtvJ7RLZtzM
         a0G/gePfAt46EHB/ZOnNzNI2PVteFQyeveMao=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612968; x=1797217768;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8c/YOFfDy6tM67Yz63oTJ6EAhuHg2+MAD/YDzL343f4=;
        b=w1jJzoVpvSjedP4k7qRXZz141wwIMacrIWWfGSN25AvN71iMswdO2+2CxTatYYyRme
         afRhWhDXq8FZZ3PckyktFrCl2aGbBbmXMjeZF4XzLhInwRHOOiW3Qqkm7li9yqsMVL5O
         kROm2f8A7B4leFU1YHTebqPYh93ANILX0CM5LwEmRj6atCpmUdaXaa8+PtIqT1ZlqX8M
         Amqb88P2nrHqpzTJgGzsua3vA4zKKa18fZGls66bGrTW2VCaq3HUly81uSn7a4VI0dNt
         c/TZzIwOgnCswYhbX+XJ7/SMHMdI9vj0aKmxcN95svyv0b4go/Qga0yRWqvMPrbAP8Q7
         kWiw==
X-Forwarded-Encrypted: i=1; AL+hErEXoDiE8285kMe7MCEoyxPGEYvFn9IsP2B1Y6mzT1U+uCeBrlY6Sp5juUI5Q5jttSG5s8yp4qLIZQ==@kvack.org
X-Gm-Message-State: AB4q+uHOK7k/PsiwE5iuKtgiVMoMRazSsrP4m0FPPpgypEapQh9S1e/c
	GzyRM5knSJnHuMFKrYaVj8We50QiMQvOQn3FPYYWKxAKwAPVM16TRQJpfjsds/m666w=
X-Gm-Gg: AZFdTZfKr3omy8Zq3ZsLhk+9DEV6wu+Vj0cis7cqugTJWMLs2BlBEWJMzMSuiD67M5O
	8I/jHJyB6xE+SZiO3eSr34e36fIrq3Cl/py73B0FoG077ApkAixkAzk9Q4PBad/JTYxLnDM6CcA
	dhLXMsEIY/av8XhSJddV8oEWvpKROdVjHCd8Heh0erABh3nZILXxRsGNft7BxeV3S8TwSm8oGZy
	OUhIegg9VL62mbpiWZ4IuzFqlMugLnDdx4AcC4P4iRmW5wOPcWDNAxQbT6TjovnHIKWukiDIRKD
	vBXoWDA9ywzn+HPM2ndoe/pphT8qKmgqh1sNPakf9iQmKBU1G0nqgBCo0Q3UY7DWsMSMXcX3GKz
	YO0P07XLh+/NfmD3OsBnaaw5DR0H15PBCOVsIrZMc+svbyjD5+vNvQz60c3mRFxr/glyaolCWSO
	fhsAliPdIfQJpFwud4zTQUR0CSBTmCvTgMlEDhincp1scgJ9cP9xoYpZCky3z0zbSwhr145wpRo
	0iGu37rrpIY8AmVTUmC+J+vRHB1+sv+yPlvngMN5DuqrYVb+7wBQ/5HmEJRcvsCbwiHhH4vm13j
	JSuNeCytaUVYQwkM3KX2VXsJdwA8C05JZzdy90qb3iThe+YnipiJ+AskIYcVmatDdr01RtjEBDX
	bxBc2QOnyCgCSxM/upRA+g7iO/yQ6+yhhIR2OngJz8x6mbu3kR6PuqBmAjQjuwPAkRam/d37z5k
	1frAwpTEzBFNkZURHfmGhRA9Mc7j70AFVMnXQCHrE0lD0jddPpZQ29tXrAEXmZuVCyr6vO7hcH2
	CAF3BPdYZIl8VEJJSbm4VU=
X-Received: by 2002:a05:690e:191a:b0:67c:332f:3fdc with SMTP id 956f58d0204a3-67f7248bd41mr4262467d50.82.1796612967849;
        Sun, 06 Dec 2026 19:09:27 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1e19asm3923302d50.18.2026.12.06.19.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:27 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:25 -0800
Message-ID: <52dee5b5e00d5f469729485690e981800184b5ce.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 5/6] mm/slab: Support disabling KMALLOC_PARTITION_CACHES at
 boot
To: Vlastimil Babka <vbabka@kernel.org>,
    Harry Yoo <harry@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
    Christoph Lameter <cl@gentwo.org>,
    David Rientjes <rientjes@google.com>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Kees Cook <kees@kernel.org>,
    Marco Elver <elver@google.com>,
    GONG Ruiqi <gongruiqi@huaweicloud.com>,
    Jonathan Corbet <corbet@lwn.net>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: 77u871eqfrp63gh3bbodacanopmd76mk
X-Rspam-User:
X-Rspamd-Queue-Id: A520A40013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796612968-990737
X-HE-Meta: U2FsdGVkX19vI2IqkLkGYXaSAfu670vs6qW58DAdyj56GYrioiVHhwImd3aUuV9hWgu1RMzHVvJgs3oXEwgxP/JK57nEBK16iJUJ3Hm+YJpGsOSe2rPBGyZTp7nkFtw+3NJ24yT9heL/cfyAEXXsaf0x+wC/h9bZExbMrtpQK5s079gZOnJhw8eB7qB7hkolqt3uPClS6tnoZTi0hPLJFfvBOXZS6xID7U4IFlo8RZqimJs56WznA7i8kkVn+qfb6RWM0x5CSu/+Nl7WxyqSQbbcw3UAGyrtRkeTZSctbtmOoWvadUtHlN6mgPoZs++yjzbQhTm0lLE05HMuLdHIRciClWSJ89CbaDOFF6uMzRmFDBeTIBjHZvz8u2o0uprJYclg8ozJ0J/1fFUweUo0QEc8KVCUJFsAp/63jpabWvkKgZELHEb2d17aQqzFW0MZ45qpc6Uvh1/klKk+4QfzX4xtsY/fgQXD+3umfKGiVn3KV8RQgoCZjYpxyQKW5AzRmdZmoN0/lKgksAzwUJkyuOusI7Xj1keLBG2QfFgJW/tn+sKcSa/u+voqzVvKOmUtFdZAJPgoqWLeWd2cJX6bz0V6UWTGGQ/rBV9TA08H53akkGEFT/XLzalZ6UKRqYxtp0M/gqAwSUYyKittrssbgcxVCvPO4mYXLysZeJDwrbaD/ViNmOsOxXsWRnrWJmGX6qUL23zQ3aC9Rpp/mxh7X3/C9BU9aYRgZ2QYOe3XkeotIvkW/w8HC9MqzlibGJ6tGTj2ZIzKU7D//EJdpNe2mHAzLv3J2GW/qLz02xF5bON9rJ79jBCAbmJhvA/e6Pai/imwpI9hnKDtIdk+UOR4DSQ1byS5ud++wiim2b4O+8Ce8wnU009wDp7Z8ezOQ8dsDWjkBH3OpC53tH+ycKBIGyoeDh8Idjyh4MVQP2mY/uOG7ZlvMofyfrRY3+ZBNTLdV2OuJtKrKwSu4sR9F3D
 lulhplz5
 yJl/6IU/deY3BcQodTO36zP3TqeduC/mTUR76IFIVTyOiVMtxhLEeibKqeistoGALtOOsNASO+97KUmtoIaJ1XAMBiSUidxAeIPkmiqNc9O0huUKeVhLC/QUnNm2xnTBRarxMVpUsTjL79m/uixbwtmimwzmdcTU8caFIV9yQCqoS1GryRo39+cO14xJPQifbdoHZYrEr4pJRmXbe7m41S9jZhwPjeURowKiPIX7HeChp/lD9aj8FV7Csie3I7pPgNByDyEymSGQxUaMtDFUILwuPfslZTLDhS4EDv/qh9K5dXbsLp26aAbd0U1IhwtMgvZY2F/QTjo8S4abMqLRdoLPVknuNcJy9w5QVXf5bkYnIro4HecQzLvGJXD4oPjw6V5TU4mN/2gwaZ6QY+opE8U8R+H632dPrjSjgs/wRgsw8+nTavGu7+Rc8yW+jhkqXA7UJNWK1T2Wl1ijAhBzd6Y6g6+G7WAZMLXDyxLG23mj0a70418Dztv0MvUc2tCYhCYH4U32UPVDv9ySJegUtDy/vxNf806vJp4ueVnCHX+DNPhwoirrJ3bXALrIYJj65RzkIzwtT+qs6wXk5uRtCz6MYLv4ORdHIxYUu1QX+ZPjC53WjC9x6wISp33MlpG7Y2uy8+IMsGr3BVj86ZZ3QO4hgkLd42YAvDAehFGqTDu2iNB9kxbd0P4k+zkQEMCq4Oc3YFq4pF+MV5S31UOVI0EQWwQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KMALLOC_PARTITION_CACHES creates several copies of each normal kmalloc
cache and spreads allocations across them. That costs a fair bit of
memory: Harry measured about 18 MiB more slab memory after boot on a 64
CPU, 64 GiB VM, mostly from under-used slabs [1]. It can only be chosen
at build time.

Add partition and nopartition options to slab_hardening=. Partitioning
is still enabled by default on kernels built with
CONFIG_KMALLOC_PARTITION_CACHES=y. When it's off, the copies alias the
normal caches rather than being created.

Unlike SLAB_BUCKETS, the config option still decides whether the code is
built, because with it every kmalloc() call passes a token and picks a
partition from it. Kernels built without it shouldn't have to pay for
that, so partitioning can only be turned on at boot where it's built in.

Let's leave kmalloc_type() unchanged since each index simply resolves to
the same cache when partitioning is off.

Link: https://lore.kernel.org/r/179312451613.474906.1475329637924619088@kernel.org [1]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../admin-guide/kernel-parameters.txt         |  7 ++++++
 mm/Kconfig                                    |  5 +++++
 mm/slab_common.c                              | 22 +++++++++++++++----
 3 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index df77d75a1de1..0061767a99f6 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -7010,6 +7010,13 @@ Kernel parameters
 				When disabled, allocations use regular
 				kmalloc caches.
 				Default set by CONFIG_SLAB_BUCKETS.
+			partition, nopartition
+				Enable or disable kmalloc cache partitioning.
+				When disabled, the copies of the normal
+				kmalloc caches are not created.
+				Only available on kernels built with
+				CONFIG_KMALLOC_PARTITION_CACHES=y, where it
+				is enabled by default.
 
 	slab_max_order= [MM]
 			Determines the maximum allowed order for slabs.
diff --git a/mm/Kconfig b/mm/Kconfig
index 86b10b5f2d0c..7c1b09769fc5 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -265,6 +265,11 @@ config KMALLOC_PARTITION_CACHES
 	  limited degree of memory and CPU overhead that relates to hardware
 	  and system workload.
 
+	  The partitioning can be disabled at boot with the
+	  "slab_hardening=nopartition" kernel parameter, in which case the
+	  copies are not created and all normal kmalloc allocations use the
+	  regular kmalloc caches.
+
 choice
 	prompt "Partitioned slab cache mode"
 	depends on KMALLOC_PARTITION_CACHES
diff --git a/mm/slab_common.c b/mm/slab_common.c
index 9fadd8e723ac..ddae8721ba4c 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -422,9 +422,13 @@ static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
 EXPORT_SYMBOL_IF_KUNIT(slab_buckets_enabled);
 
+static bool kmalloc_partition_enabled __ro_after_init =
+	IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
+
 static void __init slab_hardening_set_all(bool on)
 {
 	slab_buckets_enabled = on;
+	kmalloc_partition_enabled = on && IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
 }
 
 static int __init setup_slab_hardening(char *str)
@@ -443,6 +447,10 @@ static int __init setup_slab_hardening(char *str)
 			slab_buckets_enabled = true;
 		else if (!strcmp(opt, "nobuckets"))
 			slab_buckets_enabled = false;
+		else if (!strcmp(opt, "partition"))
+			kmalloc_partition_enabled = IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
+		else if (!strcmp(opt, "nopartition"))
+			kmalloc_partition_enabled = false;
 		else
 			pr_warn("slab_hardening: ignoring unknown option '%s'\n", opt);
 	}
@@ -1032,10 +1040,16 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
 		flags |= SLAB_CACHE_DMA;
 	}
 
-#ifdef CONFIG_KMALLOC_PARTITION_CACHES
-	if (type >= KMALLOC_PARTITION_START && type <= KMALLOC_PARTITION_END)
-		flags |= SLAB_NO_MERGE;
-#endif
+	if (IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES) &&
+	    type >= KMALLOC_PARTITION_START && type <= KMALLOC_PARTITION_END) {
+		if (kmalloc_partition_enabled) {
+			flags |= SLAB_NO_MERGE;
+		} else if (type != KMALLOC_NORMAL) {
+			/* Use the normal caches, which have already been created. */
+			kmalloc_caches[type][idx] = kmalloc_caches[KMALLOC_NORMAL][idx];
+			return;
+		}
+	}
 
 	/*
 	 * If memcg_kmem is enabled and this is a KMALLOC_NORMAL or
-- 
2.56.1


