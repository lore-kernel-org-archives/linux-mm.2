Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 071A8606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g1zrYuwg
Received: by kanga.kvack.org (Postfix)
	id 5DC276B05BD; Mon,  7 Dec 2026 08:38:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58D1B6B05BE; Mon,  7 Dec 2026 08:38:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 455C56B05BF; Mon,  7 Dec 2026 08:38:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A194D6B05BD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:38:25 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F2E731C445C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:24 +0000 (UTC)
X-FDA: 85517291328.04.84F5FAA
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1682D20012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:22 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=g1zrYuwg;
	dmarc=none;
	spf=none (imf03.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.54) smtp.mailfrom=matt@readmodwrite.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650703;
	b=YZJp1kj5suv4JRYsxB3tdltvb+ddc9fT9p5TiSIniDkLjicTWAggQ8XQIxe0P3u4nKTDVE
	BNdOvxbMgfBBEJ/PRhonNi8SPOTewnpmSkSLRBXYv/TGcKZJjWmAINMi3C9NmaQOh5NSHf
	hfQ3GzCmv5nGhPfm4AFGdnmNM8oXLQ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nqlZj+bJfbNJD9GD4NLzAvezgoX9quxXJYD7s7YNK3I=;
	b=G/4GfM4p7V9PQkMijPf03AxWr+bYqCXS18Omv4HKBcMsHiuLsAEcWu4nVaKwJZ5myoLlCY
	kk+TSQmF237JCeQbCnjnC78f3sNfM9qPIUAzUdpx+3MsmqOuiSD0gQDnDR5cEf4eGPuWXb
	HJRF827gPiMpxGB1v7Y3HyVObWBA2qk=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=g1zrYuwg;
	dmarc=none;
	spf=none (imf03.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.54) smtp.mailfrom=matt@readmodwrite.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2207089f8f.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 05:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650702; x=1797255502; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqlZj+bJfbNJD9GD4NLzAvezgoX9quxXJYD7s7YNK3I=;
        b=g1zrYuwgYJmStlNKRV5qo23EHBjcgfQtLy3mn1B+bcirl+JS0M/hhM7b643f2zVoxB
         cDlOPXDR21jloUcOjIfOXchZHlvcNJbgG07Bd+CphHzLdFYVFytexxkb4leAI8tCjCQg
         g5vXUoulGkTvGIPqKj6qUuVOBUUGoExhL6RlB4vmz5+GAmQIKYXDuWi4SJyrti9RLbru
         4YjLF0sVGaRve8+DTPvbXkRlzqDImaYd/zQQQPwYmVWqawp+mmj1cl1MKznWCumd1iJL
         QYzLHLIKvE2Rk902nz/YH0GKjGtC/4SeCj0w0yQcPTpSvdDEIi0jNVszsby8NLAjm0r3
         605A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650702; x=1797255502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nqlZj+bJfbNJD9GD4NLzAvezgoX9quxXJYD7s7YNK3I=;
        b=c72qwGwI+4d8bPjgqG8QgQuU6lVhgAqL2O74+elCrOZWf8H/XGp/5VqjeUIlGmZO2t
         ACgqUiSrri0wo9PUqsO8ux/0+blL5CJc4kWmpxnZ5d5yUVdOySrgm2w8VuyVUBuwagJt
         I/Hyl7bzBQW4VPrVlS6r3BVVAygM5KKdGU2BoD2xGaMhoHC4rP+WZrQ7VDUb3KUmMYYz
         rEiUuVQ/0AnRDjAdoA0q17IRfMeIiF50HOwvmetp18nDJJ2xfMoOigi7eR+J0R2IgahF
         XTImY/m9fzk64CeghQj4at+ByFvLW1PW0oVsmHbnJoWu9c2MqlpS8CqkG9PljU+N2UvX
         xMYg==
X-Forwarded-Encrypted: i=1; AL+hErEMRianP4gxIYDjYNLeRC9Mri7UTP2qIizTR4ecKyjzu+bcF9ZVIC4esN4YOIU5oo+TQolDlfkpmQ==@kvack.org
X-Gm-Message-State: AB4q+uE1P8zxufmO+TOrY8K/mAmUvEG+kwUT3txv5QF1BGDGNC6bprMy
	+NBUQWrdPN8cZ94F5SrJZ4nJpDjXRz4Wnktf/69UF9VpPKh70CDd8QfGOPRNvTyXELU=
X-Gm-Gg: AZFdTZftCsMm9kr5wDnQsY5VmGVm8TIn9oBCJbPp3ncemaoGfzJEkMtqpgNFGd1p34Q
	1CHH522MAohPKnyprIUnk59Y3pDSdIvJqT6dLSAQedaT40Sp5+DAFSFsmDWMTxmJc7leW78lj7s
	VkIF0rJ/15un/Grlp2FuCJ7ienYY9mLGgP82bqv7oyjYTsoPaoWMqvt7A4cApadlfS6FBqlPw2G
	RS7eWzU0A2WS6sPdsDYC2m7hvq28EJ39KKLwIIJb/d4s1N+j51Rh9Mn7C7ChuzBcXOOw0S7+L1l
	vDU+bKdlCrb9CFq6mXXNbUYRwd/Kef3rB7oPWcrjJPj5A0tBearca1Dds+AgCMNkRK8yMLsbf3s
	adcsnkZSBKDi4cYcdgw8NSJEDlJK9JsCMLQyQlvNOCYt775eQPjpcEoblsb6nbovLWt7n5OvUni
	OhaWJzWxJaSr792wTZWTcY3tvWzZUC+p9lddmlh1WW/zSKwzQobeogrdkYOwFP15Ym1luy9TxFe
	6rJON8yyhEkVoSJhwAB7EoydJJrufjDUU+khrQcUG+4UXueFNDB/WBCKBqpEw5h8z6CIMV6AVzy
	44RoxEnle8pakzIO++8XPWHAMDRaqZI=
X-Received: by 2002:a05:6000:2886:b0:4a8:dbbd:69ab with SMTP id ffacd0b85a97d-4d1e851dad2mr21183275f8f.27.1796650701780;
        Mon, 07 Dec 2026 05:38:21 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:21 -0800 (PST)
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
Subject: [PATCH v5 06/10] drm/locking: print deadlock backtraces with stack_depot_snprint()
Date: Mon,  7 Dec 2026 13:38:03 +0000
Message-ID: <20261207133807.3175503-7-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1682D20012
X-Stat-Signature: cg6p3utk8znshhjihstesns3nxf9zf7b
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796650702-687254
X-HE-Meta: U2FsdGVkX1+F/17+pnDIdELbdJ/nZx1AMrNoDhbAP2pK47yCsj4XM91zBSFlcFG0ry1pHtlrQ/KHQ53RbGkYv0ZAluoSuJzs7vxRXyPKdr+PPPxstd0HugR1n6gC/ziKUCZhux0vIi/fuodY5kCTY4UMRqaiyDxW5X3NV9IziNK4lJxRWPj+Xq4WdOSMMfRmvfD6fHOBDIa+spEl7b983ReykzKVf5GIiheO7ETJBWFM6eSBcMdxAFnxw8dmJ+DBYuWamXPjqV/kbc7eHsJJDZAYkACsa4eUTCPaQKjV2Ol6tXmyrkwtqS4Zv7Aolu5DD9LPRC9FiDsnsP5SxpyL7BWuHqBsDHiya5EKiNSHhUCEQuNmnwkaANQziwAVzUpzjCgjB0CFzCQOaF2rAWBYwOFwKSbzyTzf2CwFBtcAn1Ctzb6089EfvnlXDUCi3gEiNFdJ53UoOpj/BOZCB2yfFIh8y47wP15GIKZcyfqwaVLEfxZf0djZ4WNoDNN9TdOjBzlw/8zI0sy733gJpr1V28Ce8AaDKvUJ65m7pmdx/YpTG+hAkRNEjYAstE+U3lj8G1SuxyVPaGlR2XCnH/Q/9gw0YkSPnO00R3hbHWLNbY/TIUBPF6VSlARe4evQ46Fzh/78oEO0W7Kigg6SNjx0ui1ixE2iL9LYqbiKdP6J6tXzIyx/BDz4kam6l2VJ7Zfx0gbm+LOCh71bhxUN52Dc5xJ6g34zPw1+3FIsVK2aqs8Dy5tE3V44ouh7S1F/L+ZKuxv3LPEhy38b5NtGuARfeSRzxbbZbNuaZ4NF8jY+mjSqNUoXQEbk0p3VF5kdybocTW66cf3eCWJcAyUuN7zlVQ3IVg+xJA9Ixl+nesWnsDiNSJAs3WETUMRZR0MzkDwQgJs/+zAWBkPug1aICC5rLZ2QJydhYDTAmVJyF0d65uIFHhRYWK12tGHGddOjtsiHV7jlg5GBdtcastrv6CR
 b6+3o2NC
 WojJ9ntDRt1gwTHC92JPdUC/d9CClBHRWVJrqHv9xmqErw3bEAmTy4IsOUWajlJHWKy+fTOiBy8sZZtDZ1TQkqQ1J5LhsDAeGd0Ya2SfW2Ea2sadE/BfdMLEMR3l9TwRrdRiyYE9fi2ZaR26w8JCh+Hxi0oVKvdmfxTWzlQ0G4QQt7fRX6TUXjZn/ENo8Cp9MvM5AWRGfrMjdenyw7FjxXdE9JNvz8jOfx8rwp7clijQtZiAemJokdIAYscEWmEaMyQ3eMdR5QqDKoOSrpjzrNnfjerWzo7WKKqVcG4gaDpuQ1A9oObiz82WxGqNkYo4iojXSnw+cOISy7jTKuqVTByqJNKF5OPa7kszrrsv2EM9wkMlyCd25m6X7X7KP7N+hREgiZEfXu+BwysyY4U7ql2CAdu4Qy0F+MoL8skFANsQilpttAzCeZQjqR5jmbfQ8ybl5HPi+d9vaHgwsotDA4hnG6JFv0y+5RU+FYsIf6OcjEBEmGovir1NOla6OVGg6vU95qXAm1PjrQuFeGCzAqp8fw+Pk2Gf4USgwvIKLaxa88JX+fl4oMA7DtSbF4a/oKWSGGSGFZBK78QbqonTX+PQaE8yLYO4mO+esn9qmahkidQNb3VPPALNBmukbxRSOc7MV/kl7aarjpT4=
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
index c8efa89c69da..43316687f7f8 100644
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


