Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63DFF606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 15:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZEU4Ya8
Received: by kanga.kvack.org (Postfix)
	id 1BDD36B05B9; Sun, 13 Dec 2026 10:07:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1968A6B05BB; Sun, 13 Dec 2026 10:07:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 05E676B05BD; Sun, 13 Dec 2026 10:07:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BA1546B05B9
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:07:39 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4EDF0A0E61
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:07:39 +0000 (UTC)
X-FDA: 85539289038.20.322CAE1
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf05.hostedemail.com (Postfix) with ESMTP id 705E4100010
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:07:37 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZZEU4Ya8;
	spf=pass (imf05.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797174457;
	b=ALnNqz0ZNAiWKXY13Hhik+Rfv1QL275u7Px3h8fxvB3Wcd83qa0lSBaFmGUcgCK1UAqeSs
	pFOKQc2ZuD7RzBC7yR71Gl2674iTDhrrQo60HAL5OOqDO7X20nq0xhe7BYlkfKOeKjxQp7
	PYwXCAG7eG/MTYjoVqJJUO9fYdfFB+A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797174457;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=04sgD5YdXBRGg8VtqzFrpU3Py794m6dVAjRErkkPKwk=;
	b=IMpmFfx2EazIO67I8143Bm3e2daSU6f8ShNTOpGqolp8LbtLz2Zc5wyD7QBYYyYJ9DwWcZ
	izJ8+Vzha0gWmxLyV8dFTjGJS25bnDipEilxdKm68XV6i/gwO5YPAMZKHOZNfqFwV18NvG
	tgc+6HPLBmkQwicHihaIALTluK7h4Ts=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZZEU4Ya8;
	spf=pass (imf05.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3869f03af6aso2776947eec.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 07:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174456; x=1797779256; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04sgD5YdXBRGg8VtqzFrpU3Py794m6dVAjRErkkPKwk=;
        b=ZZEU4Ya8dCgyP5s9toUZeTPNUOTTy89hhN0vo7Ae4Peapw8mF38RPsUUalBIB+a1i1
         uCMOCv8QGFrlMl9SuBy6T9nd+w5zkqS4ZmIPLmBLiG5fAXhAtZmzxVG4fJKSZBcoVO/k
         yAKvKND0zEeqnm/UB22yzx3crbI5qqPxZVNnukvpFeH5q3cWIT0HH2pL3QWYUGBXs7aA
         RJrzX4MdIUb7Yecy8Muemz7zs/a/kMR9xw8gczAcRaogQOlmuZuXcksPZ4ER5/utUzBK
         taAE9Wk/ZOsHw19qwvJB9tVrBG+pnhBiNhqa7CjDJ1ZH9AqY+rPixC5fzQm2j4ile58B
         oLcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174456; x=1797779256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04sgD5YdXBRGg8VtqzFrpU3Py794m6dVAjRErkkPKwk=;
        b=iPBqkVjKcp3lInuzbCA8TY02wx+l1tg8cYdgh+ay05UMyWoJA6KvAF6NJCTZYeGqQM
         kTnTRe4MCQKOFmF1fj+JAVswt2K4UhyJn8E2ah1gZ1+sLg+Z07pRg4V92BcSFDzPfcTP
         fRH3HqArQuLLPrgn7yrD2NRdRNeOgka/oocgqaLd3MM6brPZ7qBKQAvYg5gH23ZC8kaw
         0R2o1HcWB/Id89E0I4qn3ioMC+hyXZ1/ZsOdgo7/Na+8IuCqjjjPp8nN2saZJBEorip4
         UevTsSzvxd6Z3h3ukaNsw8lQvY7C4M7Rlc/kXFgUCsbwNsiFD92Ox1bpdsouf9VVkGPx
         qhuQ==
X-Forwarded-Encrypted: i=1; AL+hErFjvBFPI+6NdkN8k8WvPdCi6B8V9PNquUshyzICAGTfIhPvSgfetgZkSuLzqAWqhY59YVQ3ITNMxA==@kvack.org
X-Gm-Message-State: APuU4Z8SIXNkFhaPHFCfoJ+1lfxSVK26qJeV60Mnf9M2KKcrGnVF0t/k
	HcU1sMO1aShVWQL7qb7pWFqaZ3ox7MNUhDk0yqnIaLj0hl22mY5OZqI5
X-Gm-Gg: AZFdTZfFJqf52pyDxIVktXMO7tYwmPfZJAnFw1naD+jKCwIdVG8Ugw/vLE2zXjBckZT
	VJWmKBDLAtCEARMBGilTqcVpmi2aNhMJ0itW5HdlEUxzI5wwcnI9rk5KlpLiATbFBXiKxSY64Ol
	VsYckCiHKy5gsosVnZ4szPXY4SPuIAqDoc8nDmkKbQTzl/0K+RZEGvpAUKEQFsDjSyVIp0xXNaw
	4ViFM1/QZimFasKT7QZNTneOVnmEZPjhsyW5wVeHbkOQsKQFfryaUVh/nyJJ9u9mufVYYzObvL0
	I8/CSdm9XYTvjlj/PQQywLaDQTXc5e+pOwqduebmfNw0SLJnhk5iMj7F9BLtVdctMJmvh77sup9
	in5Rwz/Nc+Xr039xtW5kzIY3CFUEEybBnLGSTgNMWHNiQV3IX9u0lc1TaseJSZGAoV6sCVddUnP
	OQbu3jHwNjWWVLvNC+9dodF6Xcxktft4tjVKh4K6OrD75XLsxIk/D/dwAC2Xa61NGlaE5tBJVhg
	GyCMwdQ+Bciwcz+csrlfxIWu4gSUj9wxIhachO94gka4cydPmAwYGbPyCE62wYkzFZhuskDhZ9W
	5DeRrd450B2xYQbXaVfzV16E7dZIi+dwsxciadO5T88dHIOnmHGRnhc=
X-Received: by 2002:a05:7300:26a0:b0:386:a10b:f709 with SMTP id 5a478bee46e88-389f492b499mr4879314eec.21.1797174456180;
        Sun, 13 Dec 2026 07:07:36 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:35 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-mm@kvack.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH 2/3] dax/bus: fix device name leak in __devm_create_dev_dax() error paths
Date: Sun, 13 Dec 2026 20:37:16 +0530
Message-Id: <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797170921.git.ritesh.list@gmail.com>
References: <cover.1797170921.git.ritesh.list@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 705E4100010
X-Rspam-User:
X-Stat-Signature: 6e3xuhm3ap5r9r9r1e9qxhxfomx16bfw
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797174457-860460
X-HE-Meta: U2FsdGVkX1/piQ9dX2SytvxrLG7aT17wzkRt57d3lthd3qJaVTttVOBvLlxjIJb8jmZz3NbFXaxLvbxZcOLj2FfBn9PbI7LsVXjcC9llMjqMXDLiK5zWbYq66vHFRvnlhHW+PdwZs1Ff2qCY7FfKcR1+G6yZNRyaxhDNAj1SBkV0VSArTlTZkilTqZjaU91MYrfohObTwNEJg1WGVpx/tt2xapf9PJltFV3sgmhymuPLw8qCPsU0y87ew4GwO995eby+M8EtndXCe50M6JOR6ur3SQ/2gUXO0vGp7Kew704Q3kV+DW6K7qTs/n38OZpvyOcVH9XOZwgTfa3tUYFpbogMcZKY7L0ZHI7G/eGKEALcqlAfulE6mU1Z2Xwb6H0Ck6XJBaIk8unEIRkZfxEDtBctjxTC6zpPNQDlZ1rIq3V9vxoWAya58v2ndJvUIIi0nHh1N6+xXG3Fra8zWeWvFs/6JX5UgzcDb5quiSCZHUToSImSeLIX3T4Fe7BpN/u2pCXiR0uzszhvWVkl8vljhAidTPyO6eWMApArPu0qtQ664dHwr1syGvTpKcb9myKHW9QCppc5nAuul8hKWsnFOKVTjiH9wpYzvC1QVnN64FEqCo3tsbY6snKyR3LUNTHdZMY3aiwG+gRFBLgOCqdHAqHsX/qyZ7S4/Ip5QD2mD5uh7Wo8PEAoRCosd1q7Y+zP5RKd+cEr8VfIhG+Z5lcZ4yTkSJB/Eq5cChrAavLwKKSZBOXCO+MEfzM65ijlgQEtRb3AJX54OraT6n1HKD4kx6gCaHtcmTJi4cgWqbr9PVyKpxJT/B202VAN08lNtwy544f9s44KhtTifMbnNVE+uBaFxAjgMZ9wtJAFRxj72KtjqCBLpupbG+iZenFxYJFw+hr9yrur3kAKPuzpSVJ8d7DLRKXYlj2frPv5cHVP9xIjRod1POCjq//0oVmGLXMNL4OKPaaD+9vPpqkZXLf
 c0ftkYNv
 iImSVMJ+7esRlGGrLl9JeWuApQupE6RTLyQTajpmuKQAGkS/lVWFx58hvZ/aeKcG3AOZGSoUaXgFJUfS/4LhyuYcSqz1m3QQi+b9bmdpUCNmLJmiLuua/bFFJdWloEYqVmCKhr3zxMucIcvD59aYzlakNxhCWg1sCGjugWg1FbM0GzIRteBki3kgFe5b+kw0kxpszhIEuiYP6zpPRmCh1Vs3QivroJjJHwbe/LsUXmCsAyU5uJGojCvbauYfebpZdn0tln6MpbvVS48pNbCmJ8ZoF2ooaMqenOZi4sXslt+qfrLs8kAd3FYRPe49H2W7F+/80Qb6t1FXe8/fRsmo7CEY4BhH3sf6tCgnSZ1Fu8MtqzgWS+DyLHxfg7ct1T1uIvPT4RQZ24/etB1AV3Ba+KGDeN0BhbQBYU1laKh8Jp08LRJExbktXhURtNM3/DGcLRjGp03Ucjp/pk+fTYFd4pPTy6ntpEz4BxMqhtBpKzpAlazVKlArXcA479xJ+lrGDngMMGlsn+iWkp/mdU4BkB1VuNOykOBZwR2JKTMaCfDHePWeublg2yL4K+Ra72Y0ChbJo86x9NNqFtTxJ6eHi9o7zh8SHMZqy+HcKFbk/9oSxktkTyeSyGYu67LciQ5RviUw8igyFUFinAva40GuJGWRihzfX/Jz2ZuZIfib7Zg+IMLiM++Yx/hdlA3EvqehfKA9Necy4Y5sluXFF7+aX8Y73yDc3RN6z0WiAJmy+BUDh6DTXtTFMuDAikw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__devm_create_dev_dax() calls device_initialize() and dev_set_name()
before it allocates the initial range, the pgmap copy and the dax_device.
When one of those three steps fails, the err_range, err_pgmap and
err_alloc_dax exits free the dev_dax with kfree(). The name that
dev_set_name() allocated belongs to the embedded kobject and is only
freed when the last reference is dropped with put_device(), so it is
leaked.

While at it, let's improve the error handling and route every failure to
err_put, after the device_initialize() is called.

Fixes: c2f3011ee697 ("device-dax: add an allocation interface for device-dax instances")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index 83442430dc01..7c750665ae74 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1486,11 +1486,12 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 
 	dev = &dev_dax->dev;
 	device_initialize(dev);
+	dev->type = &dev_dax_type;
 	dev_set_name(dev, "dax%d.%d", dax_region->id, dev_dax->id);
 
 	rc = alloc_dev_dax_range(dev_dax, dax_region->res.start, data->size);
 	if (rc)
-		goto err_range;
+		goto err_put;
 
 	if (data->pgmap) {
 		dev_WARN_ONCE(parent, !is_static(dax_region),
@@ -1500,7 +1501,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 				sizeof(struct dev_pagemap), GFP_KERNEL);
 		if (!dev_dax->pgmap) {
 			rc = -ENOMEM;
-			goto err_pgmap;
+			goto err_put;
 		}
 	}
 
@@ -1511,7 +1512,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	dax_dev = alloc_dax(dev_dax, NULL);
 	if (IS_ERR(dax_dev)) {
 		rc = PTR_ERR(dax_dev);
-		goto err_alloc_dax;
+		goto err_put;
 	}
 	set_dax_synchronous(dax_dev);
 	set_dax_nocache(dax_dev);
@@ -1531,14 +1532,11 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	dev->devt = inode->i_rdev;
 	dev->bus = &dax_bus_type;
 	dev->parent = parent;
-	dev->type = &dev_dax_type;
 
 	rc = device_add(dev);
 	if (rc) {
 		kill_dev_dax(dev_dax);
-		free_dev_dax_ranges(dev_dax);
-		put_device(dev);
-		return ERR_PTR(rc);
+		goto err_put;
 	}
 
 	rc = devm_add_action_or_reset(dax_region->dev, unregister_dev_dax, dev);
@@ -1554,12 +1552,11 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 
 	return dev_dax;
 
-err_alloc_dax:
-	kfree(dev_dax->pgmap);
-err_pgmap:
+err_put:
+	/* dev_dax_release() frees the name, the id, the pgmap and dev_dax */
 	free_dev_dax_ranges(dev_dax);
-err_range:
-	free_dev_dax_id(dev_dax);
+	put_device(dev);
+	return ERR_PTR(rc);
 err_id:
 	kfree(dev_dax);
 
-- 
2.39.5


