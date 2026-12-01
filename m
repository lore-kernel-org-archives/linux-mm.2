Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1067606A699
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cFJi64z2
Received: by kanga.kvack.org (Postfix)
	id C3CD36B05B9; Tue,  1 Dec 2026 04:07:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B770D6B05BA; Tue,  1 Dec 2026 04:07:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A40826B05BB; Tue,  1 Dec 2026 04:07:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 78BA36B05B9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:07:19 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D1CD41A0CA1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:18 +0000 (UTC)
X-FDA: 85494835356.30.AB2FB2C
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	by imf24.hostedemail.com (Postfix) with ESMTP id 013F1180003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:16 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=cFJi64z2;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf24.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.45 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796116037;
	b=lGtRXA9fr1Gum5xGlm52YV7INz5/M8pydsx8dzxN0SYESiBzp6xk/hTQTR9tW++VPx63yB
	apBXkELx5ItrVeNURmZcp4d2MDbWybaooy6yx9uNXDiILJAqeOhtkdA/rMcgZ2/S+vPMJ7
	fj5hNNrN1wHtJt0ZMgcbqrBHp8/7Na8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796116037;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xpJzo9Srw1AhttOYJQQxNCdXMRJ8Sc6F58JxbCaeHts=;
	b=hS44DvGS96tqnKyFN1iBJlB78nLuYnshI8yGhaXP96kiaU88zP3Myyzh4x/oySTVwAIoTv
	zZ4hE/X1WxFHUswZYcWUhCwFcdodkeK4S6iEl6ZCWGXxPnYVhWxlxukfAsEWn+KX0aTcf6
	wJJLGl8nqsxXklxr5917eI6o8XreqXM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=cFJi64z2;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf24.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.45 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso5609425a91.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116036; x=1796720836; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xpJzo9Srw1AhttOYJQQxNCdXMRJ8Sc6F58JxbCaeHts=;
        b=cFJi64z2q6Q3ywOT1CxrR4I/F/5SWKVoBVLzNQVoLBleHbUw0L7wDbMJ4v4VxC8fz8
         qUdTmjitJ3FGzS6aXJspSfiqIYDuAOjSZOrb//AqYtaksx2uLmEaNhFx9rwHW4G7wjxs
         fAVMHrz5uhXQPSKpfOadLMDsjTbmRMTvnhNEA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116036; x=1796720836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xpJzo9Srw1AhttOYJQQxNCdXMRJ8Sc6F58JxbCaeHts=;
        b=WQNfTYQHk01NvKUuiF4GATDYFzJcq2PdseCOD+0/gq/x5Qj+DiJBAIPZldBpEGYJBW
         5IlTEAA7KpOTKi0AvSgJsSiObgLgOI7frD+3xaVdt1AOTvzYzVUlMtAkYLiuYnJPyizp
         2/03A69+QkHmwQa9yoLNG2Igk56guCYUVzDSFZdMYBMAQpohZ4rkDk2CTkztOA3tn6cI
         9JMf2zcLbQRR9WCYkdHQIetoTBo4WvdMG6S3MI2Vo396/AA36+0IoitK7ltC8gQitN4b
         xb+ns0+j/8kH1yC2NPplY1CIpae57dAul7gDAXR7EjA+ogSasKoXq5yxZE/4KGMm285U
         eJfw==
X-Forwarded-Encrypted: i=1; AL+hErGMr5/F9KJZI9K6xyCNXckAluogf0b4HyWwBkrBbu6jlu0OVEt4Nnc8045yhvoDFcroR6Hau2bemQ==@kvack.org
X-Gm-Message-State: APuU4Z8A2LGGGbb5SSQUUi9k3VLoKACnOc0MFHZxGHeaFaUsga8mFl+M
	XAV7ST3332QTrHyVJ1RmxoM19mOb3of3NZWL4aacsvOzoA6uQJdIRnOYeqnpot5B5Q==
X-Gm-Gg: AZFdTZdZF3Tb3FE+nOwHdJAkYfYUW9QBDAmRZCLEbqBALNKK6ud1w1+My2e/1AKlC+d
	ogwbQdRWn47++XvpKcjayyG+yXckRwEdHJXxycylBU5JTKSC9k37aX2Z38HBCC9qM8puPfXcZtC
	+T9M4tqzHdDxOGyStRmQDHdn4lhGjIs6C/U4UG8cJQYLN9eZIBim3wf/IcaSp/P2U+SrYE5Rd+w
	4OFRTO5XIOcUlIfo/epVJYqrozOevIjfOIit5jBOKpwnPAQMpfwKyjPvXCAlumYKKxO8P2RUVxL
	AWzmtVb+0dItRxHIRmCY2avdTMQ1jy1fSRb5adLcYdBbqTyHKbbFJIK7Th5OvZDMo6ONeC+MSSt
	Ko5IcsZgfFiyZD0Zc8SZ4F/BaCsKh8slb4P//f3C4vXcZdJs/4bpFwjTwoIVQWJlvhOqTlx2Tzw
	cEEXfJbB8Rmzwb+0GHCJGor6OEBBRZRFGNbPi3kWOYHASGdJdabLHm/Yc8vauoiCGdGU/afVZGb
	n0WcvF0gCkljdjnr8ipuWpXTmorgDxtWOVEu1+aXUzf+jav4xM/z4rRipwKXFbQt6CCKAVoxsbW
	8znfN0x9ElvXo08l/P81Loo1qbn0ncNQvir/U58c2dwSSZ2f2kaizw/hxn515W72JJ89IhBrVEC
	iWwwc3J42d1IP7U7INA==
X-Received: by 2002:a17:90b:288e:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b41c907e21mr35693646a91.26.1796116035829;
        Tue, 01 Dec 2026 01:07:15 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:15 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 1/7] zram: allocate comp only if it is supported
Date: Tue,  1 Dec 2026 18:06:34 +0900
Message-ID: <20261201090703.1040645-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3u8qk6c3xp9y8zobej3h7pyf39xswtyd
X-Rspamd-Queue-Id: 013F1180003
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796116036-373299
X-HE-Meta: U2FsdGVkX1/I3NhLoGDUbQg98dFQITARq0qlqaGsniSPmnR3Zwwfgzpn/1dinrHJqR93QKE/Kedfy71S7K6aRkQl5fZW2Gi+Y4Rsa40TLMiHKx2WIYmVy9BMD6cIoHYbdne6jLv9TnxLAfTQyKVhJpfrfw6XuSHRVgl05rovQAjlQFgDtpG3Q9lxyrI+1sI5PL54PEasCpPQO5VRxQnP5hnOUm3fVUxCYdPhyJPdx4umgV5qVm0QXEKVlWUY3Hg9e+JSsb/++3QYqORW9i5g5qppIH92IvHUg/4o1L0vi19kkxXLjXZU3LC0u4Iw1uheC6iiuE0V/hPgtEwoh1ikPNg9/EChn0pOrG0jX2XxxGOAFnp6CGwgKHBel7I1+U6d3yLm97BNf52roaCTD+ejOVaL53nD2wOt0N7eSx/vfk3j51xaz2V+8en5wxjtHIF8XcMX5hkGHDu2zCoCv3zWePHYbugezeYkn8FQQ7OcrKSWlWqCYgGD1ET0go0lgXmPUPUMeYeL7t7w+GHxPt6pbUk+0aVIM6gpcuNooyWGLOOwSxwA7E2pwUFUL98Ak+fTHvxUeNwlKBNGaH598CnH/JzP2OzHsOQqNtI3A7R7aP8lqYZmdGrqsei28g//bMhEznL5vvsNndNAJvm+5Tq2raCdYaTLyL+9Xj1UMbJtsm9ZXhA3xjglmeLLGkwrpmRYNtmI/v2GPtXIA+kQcp4W6/3Ert8Zlv3yPf/EdD1u0n+CLOReLyPqIV3VFs88eI1vvpD3YK6BPdDlXyTP6JVnIaUvOvpa3QawtE06PNHSs7oE8m2jOjXZQO7bxWcPDDUnU765UK5ao7c0e2FRLk9Z1F12LMOgtuNrBihxyOw8l6uoXSvV3S4FT+B1Uu2SsQLqXuDgoH2NAmYDPxCgbTicuBYkQZEgZTngRG4VYbCDZd0bmVI8jqmfHAnpVyibd+yneY/GlYUG55ptMBn/z8D
 gWhcvycW
 9QHmh088sFqzg29LvxC4ulUk5Ytmu8YgJxO1EMJ/vquL+wc4saFMnTLRb8ymfDAb3qz4LVk5ud+/VdXeoy19cbMrUcsBoosWuMjxvwU8xjjS97h99VxpiYBovDluovt/4kX+pTQOd1ZT88vzeiBK2252ErlEuOVqWGmoHlGLlQbtrrR77xxmSOYYDl/uhGVneRHg0bzZ672UT+R00YujAiyUECHlWJMxFdrZDVIwsSpDWHNaCideF2A3SCz4lz+JwIxuzXucRcl8IQ//fv/kHoRMwmNcEE90QXvBkxHit2XUuPYOS0YctzpWsk2paPFdHQI1CZaqJ7rTf61v9ClYQ6qclThpjDc7SltmY8wEpUi42fSa0LFn0qQmGOJmGotFhhRoKXj0FTf3bgYmPkogiP54/gpfIa53GZSIro16ZNk14buFX3NyLqDj8BLlDnKtEHdgRLqEyU1myCB3mAjQsK6qQK2JbiIGtiJSi9CELT7GXyJXKFGFDMgG1WSR9U3Uahui42p1dnOwgwfnDz5Bipa/Oq7Q+7Sp1xjQ0nosdzhMb8auT3WhGSpZgFw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently comp allocation happens before zram checks if
requested algorithm is even supported.  Defer comp
allocation.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zcomp.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/block/zram/zcomp.c b/drivers/block/zram/zcomp.c
index d05f3cbe6d9d..adf6d368ae6c 100644
--- a/drivers/block/zram/zcomp.c
+++ b/drivers/block/zram/zcomp.c
@@ -506,6 +506,7 @@ void zcomp_destroy(struct zcomp *comp)
 struct zcomp *zcomp_create(const char *alg, struct zcomp_params *params,
 			   bool recomp)
 {
+	const struct zcomp_ops *ops;
 	struct zcomp *comp;
 	int error;
 
@@ -517,16 +518,15 @@ struct zcomp *zcomp_create(const char *alg, struct zcomp_params *params,
 	 */
 	BUILD_BUG_ON(ARRAY_SIZE(backends) <= 1);
 
+	ops = lookup_backend_ops(alg);
+	if (!ops)
+		return ERR_PTR(-EINVAL);
+
 	comp = kzalloc_obj(struct zcomp);
 	if (!comp)
 		return ERR_PTR(-ENOMEM);
 
-	comp->ops = lookup_backend_ops(alg);
-	if (!comp->ops) {
-		kfree(comp);
-		return ERR_PTR(-EINVAL);
-	}
-
+	comp->ops = ops;
 	error = zcomp_init(comp, params, recomp);
 	if (error) {
 		kfree(comp);
-- 
2.56.1.839.g22a8290db9-goog


