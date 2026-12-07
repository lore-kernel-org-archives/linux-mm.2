Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96B09606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZcJG2orv
Received: by kanga.kvack.org (Postfix)
	id D07B46B05BB; Sun,  6 Dec 2026 22:09:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE03E6B05BC; Sun,  6 Dec 2026 22:09:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BCE2D6B05BD; Sun,  6 Dec 2026 22:09:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F00336B05BB
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:09:27 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 626F5A822F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:27 +0000 (UTC)
X-FDA: 85515706374.28.6AAA053
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	by imf13.hostedemail.com (Postfix) with ESMTP id 7C72F20007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:25 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ZcJG2orv;
	spf=pass (imf13.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796612965;
	b=Z3MCLgdjX5/nA6Vy/aUi3dt5By+/nfv8AdOakYGz4WXNwNlkZrPzK8ofanINs0Ltif5xiX
	8jFMNt+rhV1z1cg4yzLsigiBsndy1WUM1w+fQG1IzNOwT1hJYAHpNurZGqZvZvZFNILlco
	Z5n1V90YcBvqDh1eJ6mbq7dKrGW7q48=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796612965;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AF+7tPHlE9YgQu2AwiKRmuK7BaZSlXbTYiX9l3n6xwI=;
	b=gSpbrQYIAL2Ex9p1g+tVmjiNTrZsbDSArdeIWarq3U/TwRdJdaapwB3H3Rfk4M9wautr26
	AtUVTNkvhfS4bMGaWvvZimTWJuZnFTDNEBwJWjN+ckifg3HQNabbYyJfh29U5XD6gyh5PE
	P/GxT34hFVE/16LS8kyy7QJdfYzR4KM=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ZcJG2orv;
	spf=pass (imf13.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67c246c0c60so2914241d50.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 19:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612964; x=1797217764; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AF+7tPHlE9YgQu2AwiKRmuK7BaZSlXbTYiX9l3n6xwI=;
        b=ZcJG2orvgRC8Q7E5YvUyyEDtykhL7v7Pbsta7SmKeMMRavjm1hW4Zcffe6E+QESVuw
         QWhuoRL3StO3ZTvZ8BT/oPgL/rwyRK2cBUJuE2AUJsDe6FYaFdmqrHw6qbox7jVm13Uq
         YFseEprs5Z36bB23aasDVqGCJBBAo6CCdUKzE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612964; x=1797217764;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AF+7tPHlE9YgQu2AwiKRmuK7BaZSlXbTYiX9l3n6xwI=;
        b=Cl+XkwvCwhW3RgRRMWTvNbiWapmEzsizsNXF9r85rVqrIKIV9bVKe5tWarxN0KXpHh
         1fiNN3sezyKKPhxdKBiABT2xcSiJxMebiDNGxtqKoGb+bhp3hMhhObrYfPVlMinZCjAx
         i2W/+mweRxk9aE1A6snI3LnXQ5UhjmRZcesl6y000d+bM0M+UP90ahJyHDgnRUIVt1xs
         vTZjrhztfxElw6OQIZU2GuPuTZgSBwLG5wEMVZhX20bVtPetZfKhXzAaXFPnlqFB2DxW
         E+Vx+WsqIzsKieZNZnAprirnjVRdotpzlOxBnTwnmzA7Qr0hzK2/udHqfMWETJkxVm7l
         0g8w==
X-Forwarded-Encrypted: i=1; AL+hErEyI4amyOOP/oDIdk67zi9dj0Bazj8C+e4PQLtE6thMi2lEIh5mbqRkClghfhAXAov1X3ZBtJTv6w==@kvack.org
X-Gm-Message-State: AB4q+uGt2jLvpvL5fwtywjMBGW+BjcKZ14p8h2BwMRcCmvNmsnVnpt02
	TjWOb4/FHe8cmPL1Q6gQpWBF8ShXlqRyGves7VRbE34R3CS2da6UK67MqZhRRnEHYto=
X-Gm-Gg: AZFdTZfW5/kzkWZ7+TwGtjw+3m8fqum5h4Kqv/EHgDMt6gs9zUNK1/fY0CrcUc5573e
	uBoiPa3zBlY9S5/zgZ0DF6QnMC7Ls9JxHl0oWNI6xBZOacpMJu7FPOefldF0JMsEXKiG04wq84v
	c2kl1OFOwEh9Z+bhJ7NpcGGq0jXKgeVf0vId4WRjrQOLlHIAQQiEgKQif455Nw/FrRGpnf9RfMq
	QgYrGtt5z1Ep0/dB74EuenbiUC/Imw6lX3HxtkOeNouovvGjDsceX/IosiQlbkjgPfwTcwLRVUd
	O5DvOs4nS+/ktGlqWqMepVJg3jD51LdrXBc2BDhUd7pg61xlLb8eOfSFjvP/CtZEjhOb1dhUCVn
	qfBWLWZ02uYjPOTBjcO40mFhxG3sdrQK9nIwkoqnNdHu6ZgjcpAedRj4KODOvkPLE1UeLFm4FYd
	sT7XLMlcmwzVI+1SKH8ew4dXapUSQvBktGiyi6dtz9f38vKjC2KyduV0pgleUcRA7kmuus11P7H
	RBaM1rED1K+N/wcVF1pmg2FY7szOfGNIm253FQumnr7at8+hjBGBIqURanJx5hUZgwjhRhXmljj
	LYGW2xq1XvGRI0CAb9EoB/ksQJiwYTDm1vPgB4tvsjgdCk/WXgmcOI1Vd6Kp3SEfGfp5GjBPGvy
	0P8WqyygLvxPJkBbSmzjztWH6TeNQkHt45phBAK/FOM59G4sWfwS6gzSyCZPGnY/kZXlgMnoidC
	ZXPYOCW9aFQvK6ySNBC2C8JBTZkraBAo4Go68C0Z33Hl83EwdnyJB1+cXBLMAhhak++cO1SlHzP
	emyg9+nf8VjYqriUAsIdKaYzwa9ClfYaFLeDsAimiqw
X-Received: by 2002:a05:690e:1689:b0:67d:a102:b8f4 with SMTP id 956f58d0204a3-67ecdd77380mr5922823d50.0.1796612964436;
        Sun, 06 Dec 2026 19:09:24 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd04b79sm4252718d50.10.2026.12.06.19.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:23 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:21 -0800
Message-ID: <eb48b4b725265420361362019100cabdd1d327fb.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 3/6] mm/slab: Support selecting SLAB_BUCKETS at boot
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
X-Stat-Signature: wpucn5q41egk5jwh53pj41sf4dtsdj7m
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 7C72F20007
X-Rspamd-Server: rspam01
X-HE-Tag: 1796612965-143924
X-HE-Meta: U2FsdGVkX19zPBIDY4ZgFxwlCsza5gtd6ayYpWmG4ubnD9EkulsFA084dPtTunSKIElE7xlfXNc7Hj/y8WfnFGTFdodUC7M5l3UHjFL7pMwAPdgKzR3cH1IBRXSZNt3D4y13OW/weo1WoZhq+w0ndfJpj1JahsnaWzdK2LsmoVXLodFaDK67HyNXV7GK1ITTrk0t6Y+ZtLcvKQfhg7IABI+Cm+38Mz23kGoKixqsnd4QMpZD7VKU+w4aOwWQur1uBAo7P/CT2kzgX5PMGcjg5xpLOaIcPlcqCUxMb7sAIjVr3vyA6t5WizoojOc2iWRpaBYWWcfL1UYTHQBlMZ0475C7OUznIUvImCKjXJKbNayKZc39gRYzUGjkEA2WHV0MEoFW0+1h487kleeTA4o1JTZU5B5hrfOPf6V/veNy2KBIAzC0Y7w14oXnJ8jTv71q1wJ2OaMGZk8wgYW/wUS5e1G5v0L85CFImptsxE6hBH3UPCH0KnoHI1sYaoPV5eoLpoYMZ5PlvjXPk4dyD+Fp1IJBCqeLOIwyf65ruEZn2JaPDmrO0xxV39xgyssQhNrT4+3ZViPaWkiY99J3kp5x7xeyFMDm+iC/PIPZoq702PU5v3pkS7A0n6S9Bg5DLsi4OmHGKRdxw+rGSPGdtCuRinYkRxwQYjjhCcOBQwlj5J4UArEVWKyXOZIkPXnuzta3gTYF8JKxPs4baNWa5sOluRBzecgqv+vIrWv8qULkZbkQhCLrcmTYdi7f9qDzlnybfUD4lZNKL2dCHu+Ow/Gv5+mkUz2sR/nV2Wdc3w/gekSJEn3a8eFEzpaYCiMFQqu9qhVpP8q+BTGDpSCfk0lI9iHkzis8fgehSQ5VS+2ioQuR/4qhUxo5ualviEdJckMXdkPvHIqBAkZ7uLZWnJtA7jCFB2fakhZAaw3UCBCHgaDWXscwhSvPUksWlXxog6f3CA5YOw3DeR1LNZw7dxc
 Mpkw8mFs
 opDL/sPr2PB1bMDZKHjtJcVWNUnRtah2mA5j/zarGGOpNAEdk8nxmYGXcmEQMkyTEhlBBEBdntIeEkvIGXk9ITym2d8IerseP71GLLJHiKKMdY04dK4CPmYxzTCWQZLFInjBtZTsatzyNdmBkt5hgwjtE5AOFOfgyhtqkNgnf8jzMkyiRYRkIq7eOiZJZRrgJl5j2PHM26Yxt9/GGRzxIhKTrtyJPZE8ENgICZky3vwG/Rafbrz19+jFti/7tX864aCNJ2zbonV+PjCCBc7yLVtNPnkYCFGU3tC4v0o0vOllEdYPpPM4W+ekqUbTf+HWl91EW9RZ9AHuQv0nWkqqvtaAcDiHg6asuhMMxj+2U+l9zughpsiydw+BlENUETDi+VzUrgXqBDQwvLTnLJkk4ygtA253P90LL4+77kagyENh/YQb5MdGwglVnPSodlWVM02moz+lvG7CqnQPqOacZFVCPtLFqQEtex5wsquqKF6/2rOUr461xASwquPYkP12WG3RIe2w/S4j+zfE88fXtiASFW+dy6GHPHcaZxSKgsnljGysITHp69goaiHL78nNHTFzIcbwzRdmC06/bywG/Nfmyt9QEoR13G7fAwPMaQT1Cu1VP4oPg3lusxjAgSEEDCkkdxL7ZfKyr00KFCG1eYuOg613FrXTwRft3clnCWjYK7cow/Zu8WSfZ5Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SLAB_BUCKETS gives allocations with user-controlled size and contents,
like memdup_user() and msg_msg, their own set of kmalloc caches, at the
cost of the memory for those caches. It can only be chosen at build
time, so hosts which want it and hosts which would rather not pay for it
need separate kernels.

Add a slab_hardening= early parameter which takes a comma separated list
of options, so that the buckets can be turned on and off at boot with
slab_hardening=buckets and slab_hardening=nobuckets.

kmem_buckets_alloc() and friends now have their own entry points, so
building the buckets code no longer adds a parameter to the
kmalloc_node() family. So, let's always build it and have
CONFIG_SLAB_BUCKETS only set the default. Kernels built with
CONFIG_SLAB_BUCKETS=n still have the buckets off, but can now turn them
on at boot for the hosts which want them.

When the buckets are off, kmem_buckets_create() returns NULL, which
kmalloc_slab() already takes to mean the regular kmalloc caches, so
nothing on the allocation path has to check the setting. It no longer
returns ZERO_SIZE_PTR, which was only for kernels built without the
buckets code. Neither of its callers checks the return value.

slab_hardening= is intended to dictate every slab hardening feature
which can be selected at boot rather than only this one, so it also
takes "on" and "off" to switch all of them at once.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../admin-guide/kernel-parameters.txt         | 15 ++++++
 mm/Kconfig                                    |  7 ++-
 mm/slab_common.c                              | 52 ++++++++++++++-----
 mm/slub.c                                     |  9 ----
 4 files changed, 61 insertions(+), 22 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 34fe7d926ab2..df77d75a1de1 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6996,6 +6996,21 @@ Kernel parameters
 			option which can be undone by adding the
 			"hash_pointers=always" option.
 
+	slab_hardening=	[MM,EARLY]
+			Format: <option>[,<option>...]
+			Select which slab hardening features are enabled.
+			Options are applied in the order given.
+
+			on
+				Enable all of the features below.
+			off
+				Disable all of the features below.
+			buckets, nobuckets
+				Enable or disable separate kmalloc buckets.
+				When disabled, allocations use regular
+				kmalloc caches.
+				Default set by CONFIG_SLAB_BUCKETS.
+
 	slab_max_order= [MM]
 			Determines the maximum allowed order for slabs.
 			A high setting may cause OOMs due to memory
diff --git a/mm/Kconfig b/mm/Kconfig
index dee16cb0e238..86b10b5f2d0c 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -217,7 +217,7 @@ config SLAB_FREELIST_HARDENED
 	  freelist exploit methods.
 
 config SLAB_BUCKETS
-	bool "Support allocation from separate kmalloc buckets"
+	bool "Allocate from separate kmalloc buckets by default"
 	default SLAB_FREELIST_HARDENED
 	help
 	  Kernel heap attacks frequently depend on being able to create
@@ -230,6 +230,11 @@ config SLAB_BUCKETS
 	  of extra pages since the bulk of user-controlled allocations
 	  are relatively long-lived.
 
+	  This option only sets the default. The separate buckets can be
+	  enabled or disabled at boot with the "slab_hardening=" kernel
+	  parameter. When they are disabled, these allocations use the
+	  regular kmalloc caches.
+
 	  If unsure, say Y.
 
 config SLUB_STATS
diff --git a/mm/slab_common.c b/mm/slab_common.c
index 193b5a03bc47..3659ad7f3f7d 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -418,6 +418,37 @@ EXPORT_SYMBOL(__kmem_cache_create_args);
 
 static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 
+static bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
+
+static void __init slab_hardening_set_all(bool on)
+{
+	slab_buckets_enabled = on;
+}
+
+static int __init setup_slab_hardening(char *str)
+{
+	char *opt;
+
+	if (!str)
+		return -EINVAL;
+
+	while ((opt = strsep(&str, ","))) {
+		if (!strcmp(opt, "on"))
+			slab_hardening_set_all(true);
+		else if (!strcmp(opt, "off"))
+			slab_hardening_set_all(false);
+		else if (!strcmp(opt, "buckets"))
+			slab_buckets_enabled = true;
+		else if (!strcmp(opt, "nobuckets"))
+			slab_buckets_enabled = false;
+		else
+			pr_warn("slab_hardening: ignoring unknown option '%s'\n", opt);
+	}
+
+	return 0;
+}
+early_param("slab_hardening", setup_slab_hardening);
+
 /**
  * kmem_buckets_create - Create a set of caches that handle dynamic sized
  *			 allocations via kmem_buckets_alloc()
@@ -432,10 +463,11 @@ static struct kmem_cache *kmem_buckets_cache __ro_after_init;
  *
  * Context: Cannot be called within an interrupt, but can be interrupted.
  *
- * Return: a pointer to the cache on success, NULL on failure. When
- * CONFIG_SLAB_BUCKETS is not enabled, ZERO_SIZE_PTR is returned, and
- * subsequent calls to kmem_buckets_alloc() will fall back to kmalloc().
- * (i.e. callers only need to check for NULL on failure.)
+ * Return: a pointer to the cache on success, NULL on failure or when the
+ * separate buckets are disabled, see the "slab_hardening=" boot parameter.
+ * In both of these cases subsequent calls to kmem_buckets_alloc() with the
+ * returned value fall back to kmalloc(), so callers that can live without
+ * separate buckets do not need to check the return value.
  */
 kmem_buckets *kmem_buckets_create(const char *name, slab_flags_t flags,
 				  unsigned int useroffset,
@@ -448,13 +480,9 @@ kmem_buckets *kmem_buckets_create(const char *name, slab_flags_t flags,
 
 	BUILD_BUG_ON(ARRAY_SIZE(kmalloc_caches[KMALLOC_NORMAL]) > BITS_PER_LONG);
 
-	/*
-	 * When the separate buckets API is not built in, just return
-	 * a non-NULL value for the kmem_buckets pointer, which will be
-	 * unused when performing allocations.
-	 */
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		return ZERO_SIZE_PTR;
+	/* NULL makes kmalloc_slab() use the regular kmalloc caches. */
+	if (!slab_buckets_enabled)
+		return NULL;
 
 	if (WARN_ON(!kmem_buckets_cache))
 		return NULL;
@@ -1064,7 +1092,7 @@ void __init create_kmalloc_caches(void)
 	/* Kmalloc array is now usable */
 	slab_state = UP;
 
-	if (IS_ENABLED(CONFIG_SLAB_BUCKETS))
+	if (slab_buckets_enabled)
 		kmem_buckets_cache = kmem_cache_create("kmalloc_buckets",
 						       sizeof(kmem_buckets),
 						       0, SLAB_NO_MERGE, NULL);
diff --git a/mm/slub.c b/mm/slub.c
index 29bc004f186d..e051d4a3fafd 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5783,9 +5783,6 @@ void *__kmem_buckets_alloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, token
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		b = NULL;
-
 	return __do_kmalloc_node(b, flags, NUMA_NO_NODE, PASS_TOKEN_PARAM(token), &ac);
 }
 
@@ -5798,9 +5795,6 @@ void *__kmem_buckets_alloc_node_track_caller_noprof(kmem_buckets *b,
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		b = NULL;
-
 	return __do_kmalloc_node(b, flags, node, PASS_TOKEN_PARAM(token), &ac);
 }
 
@@ -7264,9 +7258,6 @@ void *__kmem_buckets_valloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, toke
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		b = NULL;
-
 	/*
 	 * It doesn't really make sense to fallback to vmalloc for sub page
 	 * requests
-- 
2.56.1


