Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB042606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 01:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cc2cHq/b
Received: by kanga.kvack.org (Postfix)
	id CA2716B05B2; Wed, 16 Dec 2026 20:23:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C7AB66B05B3; Wed, 16 Dec 2026 20:23:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB6826B05B4; Wed, 16 Dec 2026 20:23:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9EB356B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:23:24 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2D7EE80184
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:23:24 +0000 (UTC)
X-FDA: 85551727128.17.83DDF6D
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7090B120006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:23:22 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="cc2cHq/b";
	spf=pass (imf29.hostedemail.com: domain of 3iTkjawYKCOgKfKQSXQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--avagin.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=3iTkjawYKCOgKfKQSXQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797470602;
	b=H0UsWN8hMF2CyGDggRmczPGldgjoOWbISWB2yOj5f985AScT8ZbqyLbmg2rFd+dD2HtulR
	HexTVBq3NBDGfuLJy/jJ4rYyZup0sxO/gR70AXl3cVAxe8MLnFC5qHdEgKKJoNfJK6++SI
	tG2m7+S8ykxBHfat7YOBCAu9zpDBbOg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797470602;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nw0V2TuC0GMc5hUpidJ/yF0LJ0gfNlhTxYQGtqWQVi8=;
	b=ee3bO2s7tXmqgVI+KcP4dkgS0PQpiwQltBsj9Xd+fZKgrtcAMf72GL069UewB/DkGuqEzy
	Z06rptt7nlWD4t56hSCTu5zGrF5gMDelutraVbyn5/tjnUY/EFWXXTXIu4ZIRhe47PTkx3
	VFPM6Apu7drFCffee7g5Z899GpBQp0s=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="cc2cHq/b";
	spf=pass (imf29.hostedemail.com: domain of 3iTkjawYKCOgKfKQSXQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--avagin.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=3iTkjawYKCOgKfKQSXQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4b2d1eb484aso210733b6e.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470601; x=1798075401; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nw0V2TuC0GMc5hUpidJ/yF0LJ0gfNlhTxYQGtqWQVi8=;
        b=cc2cHq/btQ+2JAT8AaRTWc/GVArloZqA/9XqzKeshcZADjit35iv2pPjbMYpKdxoZF
         7zCrWZAAtxqrPMOzydHHiTubNz4QMtydY0ymEXryQiWpzcb6GU/IpLCio5UsFu8vxDuA
         Q1z41klYtfF4nKUo9kbHB7UU/Ym9QefqczZmKnJNkiX8pcvOlVRpbekBjzxFgl9BR0db
         jYQ8k4pO2veDrmtOyKOlgFOlmyNavzJA5gHEstWwA3uvnjXVtMjyKSkChvK3AZzb+OUz
         Zq6y/4bYHI9vf73ROXMUneuE5FOZlf4meGt4qIDoAQeHkKUGtwY2rEchY4Qq6GER8mIJ
         oXsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470601; x=1798075401;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nw0V2TuC0GMc5hUpidJ/yF0LJ0gfNlhTxYQGtqWQVi8=;
        b=iTQBN7fnqrmP3P/KKBRFOVu0d4KNr+BMtPNCmd9fjgGP8VvJOMsjEa8/ZM47zXjjhZ
         3P9/fUMP+EMwS+pKncrsm6dtdoW4CCjt5qZlc/F94U5wdZN3MIsQsH/hBsrBnPmTwT+S
         csoE5OC2HwOOE/n8EOkVfb44JlwjS06RNih1hZeP1SfjrGwooijE+NbSjfRwNVRe23yi
         9zxpk0gUjmSnx5R7313G4LhEKr+AZyu9R50S0/4ccBupW1MVyp6aq/fQ8dLAkSAqnW9n
         6Apmd0vlPTvjsDxxIigTpnLmYRt+5wuE2BaGAXhpTBZItRxOosQnDiWEFPHoxDDdylY2
         xFNA==
X-Forwarded-Encrypted: i=1; AL+hErGTqOOA+KHlkwpF9bubZvOFe+wUqMFkkjf2Q3PPzmadO0Q7vOgUqUnfaYQhaEJtp4lqLz704ReiGQ==@kvack.org
X-Gm-Message-State: AB4q+uHr6xTNQ+aRxqf4Fww2dUTYZCuuri7dyHjualV6VbFYf8sBsQVd
	7eqTbznG+Hb7sH5QiXNWvjqjWMnjsTGFPNb5h4IFGlwCbf0dx9UhGqYILypCfJpmgOIM0/8Xg32
	p3iK2Pw==
X-Received: from ioit15-n2.prod.google.com ([2002:a05:6602:89cf:20b0:9eb:369f:34e7])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c12d:b0:580:36ec:ef5b
 with SMTP id 5614622812f47-582732c1b39mr140641b6e.29.1797470601340; Wed, 16
 Dec 2026 17:23:21 -0800 (PST)
Date: Thu, 17 Dec 2026 01:23:05 +0000
In-Reply-To: <20261217012307.1618576-1-avagin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217012307.1618576-1-avagin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217012307.1618576-3-avagin@google.com>
Subject: [PATCH 2/3] selftests/mm: include linux/mman.h in map_fixed_noreplace
 and mremap_test
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7090B120006
X-Stat-Signature: sws6ndiaydj5gpheresmnb1ta44oiq9j
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797470602-143979
X-HE-Meta: U2FsdGVkX1/GwmTGpfSPUlv/eHGbuRBwYuz6FyP3qn41hlbrIc7TQXN5/8MQ8ma57yZhQ2+Rp1CHVVa3a6tp/mOx4kRkLkZXqaOaJrLSY8VPwyfyE7KhG2GGt4xRc0QJs+RLdZmlGp7XvgmgSuvc5ZpFPR+GPinExJCtX9bFjfFobu1CqGdyxqM90ea9CPcRW2y2BnQM5nZGwDndsze2Krk0hvenFwEJV+K+GU1xUIJ3Lrw9V3E/8C9KqYePNDNycCIND6TQiETnaMwqW0MshfP+mdx8pvrpcj0BwgU0TtNt05XC6V5n5wYYy3EjCoVJnNecmEcXE6mqpH3aejb6LqkOqSyDZSC9UBwwQfwsOrDsvKl3hczMKTDS5KukwATfXiUh3z34dVDX3Ad8x9PBvgSXOfxb1j9XYLy7Jsa/L3dqxm+ST/992dKW7jm/EdyA3xMg/qxA5e52EeUTWObfwxruyUb4xaFsGy61kj6IWPh4kux0hA1Q/Jytuerz8BycizU/xzTFhNdvQ7omn2YRJKG1VCTfcWbwc/x/o39T7RYDEK1OYwa48V1u25xqRVY31X+Ehx2CNxCRh+b/nQHKe7engkM4YVjvcpUJe0ISm2iT5nc5SMOLBnGcP67p1He8WguC7bGJw+7H03Cugg7X6te1i/WgW25b7nWtWKwV/Y4CqhRxZgbm3WmOWo3WdnQivAZN1+j3ZX7JQ0bYQcGHpyoyt3Mp7ZXV/ViqV3GKidxQf0cpSm/pTyxtUp2VE2eYmcgLE01l/afSXX4IuB/tgW+rJqMOkAGBHEuIgoAbsJEQHqiLYa5g1E3GzVXOPYlbkZDyH04l5fLOzmJ6QtpS5ypB3O/vMNCWMLG4Z+n2928T7LNP4sK7XYCB/r9NV+KjhGL0d2QkLDaV2ZvAQH33cisxQ/jzvCOvCMYt+L6b8Rmor+FgwF1eeznOsD2tErNjO0eBMsvYwco1edJeA6B
 wCz2XQk4
 U9vH7989dIiAo9zsBNbFeP1GQYKa8viy6xoWo/oUVaFDpO4n+Ip3mfriHsekQDn91gV3WqmDDC0O+OOthWF9ySeHyTBUB4ucijhfuCYhCKIQt4nqaFm9LiKMOyoiE6o8qRhqrVi7+C6jR0vevvsEtuGcl7BBRlxZMHXSvmLXNJKEGsTE1ITguj5EUxbEDq4KXfnEZm2mE6wOXtAj6Vydrt4zBYCKcnOoUsZadwoFnA5AAzIgjxykyXU17H9u7S3XVIeTNrapIhdMX+vEeNwPLhgOW4UsInnRnX/vpo88A40YwQlk2Ygl7/TM3hbzhrmP0YRwBAsJjpRz4ZwMQ33KG75OdmwfkuB3rSvOSlxsrdS+7nqjloMrVH0IWWw/yKD/1oMSnXAMacdlS7nKaxmOe4wzFnqQ0Z9khQt++WSI9fT+AVY7FbbEGpDqkyWvukjTKjWMSohNWe79hx1PjxtiWMa+3qc4dbAAE+8elcTQGr3SRAXIL+vJj0N2apl8UcPROEUiK2OYRfFLVKMuig79TmZXsDHAvCCGMecXHoIKtfk75zE73AHtFAT0LWHmGKJXxe5gm4L83jz2egbqBTaxef1NQcYY9uqfbKeXntwMc8uhmOUnLcp0UJ+kf2l7okrk1kfmiTSLDb6draOxoiFAtePEr/V95NQP4v25cOvgy8WGBVph0oPQDXkA73Gfs1ajJ+uN5kxJ8F0D5RRIbzyjHGqb5yDov00NymQ6xfGJBmbfyVFlG5qv18ZCuZUwBqSzyanQRwReDpqjkTkbneQiciJZAV8SGcnAGN/22PsURm/Wpwhe0it/+fC2d0EpH5ngJw9d3hMQnSFAV16ZQLICKMw1kB7V4IjCZSqWS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

map_fixed_noreplace.c and mremap_test.c use MAP_FIXED_NOREPLACE and
MREMAP_DONTUNMAP, which aren't defined by glibc's <sys/mman.h> before
versions 2.28 and 2.32, respectively. The tests fail to build with older
glibc.

Include <linux/mman.h>, as other mm selftests already do.

No Fixes: tag is added, because this is a test build issue that has
existed since v5.14 and that only affects builds with old glibc versions
(2.28 was released in 2018 and 2.32 in 2020), so anyone affected has most
likely already worked around it.

Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/map_fixed_noreplace.c | 1 +
 tools/testing/selftests/mm/mremap_test.c         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/tools/testing/selftests/mm/map_fixed_noreplace.c b/tools/testing/selftests/mm/map_fixed_noreplace.c
index 11241edde7fe..899ae8202e26 100644
--- a/tools/testing/selftests/mm/map_fixed_noreplace.c
+++ b/tools/testing/selftests/mm/map_fixed_noreplace.c
@@ -8,6 +8,7 @@
  */
 
 #include <sys/mman.h>
+#include <linux/mman.h>
 #include <errno.h>
 #include <stdio.h>
 #include <stdlib.h>
diff --git a/tools/testing/selftests/mm/mremap_test.c b/tools/testing/selftests/mm/mremap_test.c
index 31b484517bda..aeb6170d8e36 100644
--- a/tools/testing/selftests/mm/mremap_test.c
+++ b/tools/testing/selftests/mm/mremap_test.c
@@ -12,6 +12,7 @@
 #include <string.h>
 #include <sys/ioctl.h>
 #include <sys/mman.h>
+#include <linux/mman.h>
 #include <syscall.h>
 #include <time.h>
 #include <stdbool.h>
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


