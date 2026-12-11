Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF3AC606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FDaaeKfF
Received: by kanga.kvack.org (Postfix)
	id B75C86B05C0; Fri, 11 Dec 2026 14:05:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B4D1B6B05C1; Fri, 11 Dec 2026 14:05:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A640A6B05C2; Fri, 11 Dec 2026 14:05:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7E7546B05C0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:05:07 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B48FC40B73
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:06 +0000 (UTC)
X-FDA: 85532629812.10.9010DC8
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	by imf09.hostedemail.com (Postfix) with ESMTP id CE63A140015
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:04 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FDaaeKfF;
	spf=pass (imf09.hostedemail.com: domain of 3X0kcawUKCMIx1w0qowwotm.kwutqv25-uus3iks.wzo@flex--ptosi.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3X0kcawUKCMIx1w0qowwotm.kwutqv25-uus3iks.wzo@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797015904;
	b=yT5H+b8aSbDlsSHXuWTlQUjBCz2Nqg0DRGZ+AqpND72WxHyvSwxIFo+zGtLTwKLDNkEfeu
	v187X6EEp5QrW8AXRq4EsmmtTJ15UXFH3kZejWnMKPJK8yRHkggwYNna3L/8oIW+CfyCwV
	WGKQmrL6QeA7oENID2Anx1GRfRykats=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015904;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zGI2kwXnb046oVemrq6HVPuzuMOVYnub9LoCu1MCF3s=;
	b=6uaDKcCy3Lx4Ffgk9hUK3q2nsmnPIRLlDaxJTiRTq0sc40c9ytPJHGcL79sMFpazeQD9lz
	eFpSi2de92jLAbwLXl5izdmnxKaOM4eR39r+TlodD4naMMDnmUJoPPaHBbtFvJ+6uvgoZd
	gzZ/OG+I6CSnNadzzoDknVQCs66pMjg=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FDaaeKfF;
	spf=pass (imf09.hostedemail.com: domain of 3X0kcawUKCMIx1w0qowwotm.kwutqv25-uus3iks.wzo@flex--ptosi.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3X0kcawUKCMIx1w0qowwotm.kwutqv25-uus3iks.wzo@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c514c051a65so142854566b.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015903; x=1797620703; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zGI2kwXnb046oVemrq6HVPuzuMOVYnub9LoCu1MCF3s=;
        b=FDaaeKfFxPOvB64Qw6VP9GI+ZL/5G3uFjRN6k/zth7ZyrjCSkbIOtcU39pvsP2JkUx
         9x3Wy4HaUkoyhOz2mTt45s1FMDVuw2tGpqLM9ISl6dTdxFsP2x4bGXpNXVTxxyG+Aw+E
         RaPBA6UIgDDvARE6BTkwLu6aC8tVUK8J4UXsp+GqFjU+8xHP6Pg4bsfegFm1Ji80xj25
         03nsR0NDJhbKWeVoW8jtotjKEb9c5oKEYkdgLFZbV7GqPKTuHrUcKFmvUPZaeceS/YV0
         8fNuY1SKVlMtWZqUIT3m17aLahv/mBH5OyRt+I9b7iw/nhxoNfdjOTAHHMF8z73cknzG
         iRrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015903; x=1797620703;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGI2kwXnb046oVemrq6HVPuzuMOVYnub9LoCu1MCF3s=;
        b=ZHkGuRhp5xtwFHHiEIizR6+61Ezmt/cmVlVJ6W7dftVdqblzSy+ahAEGZGsiCjZLFl
         7v+5kjT4t6kvYfMJVzmRhwGvkh013Z/m86Kaw+N5zc1B808z1DM9KCCtfoFACKwPnRj0
         8YOOhe4rA37QTM8L5UjG/yeDEVhUIyQuWXXOPO2eq8QmbFY1Z25P4QDv84PmOSw4pbb/
         AzvSDoMX13devbVuBTMtVr1KOCX0P6KHLjm0nUIr5vlomexH6HEWMiZ8KSmAVcWbIjJz
         j4q+hCEagjA9pAbSzXfOBMRVKDuEKVoLvwTM43n15+HpOiDQtDRsmdcWz0mCvYrDRWVN
         NJTg==
X-Forwarded-Encrypted: i=1; AL+hErE7HNXWUq80YbcBGV26fYdrPl6sTQK0ebXeS7xYfPRIm0O9MXXQLYiXFUqmr953XcOca99J2dUkWA==@kvack.org
X-Gm-Message-State: APuU4Z+ydCwbV6t0uu0lA0muHLY/JqCU9cUUtw7uoYZGAmRcMqrO6qIq
	pu6RsAcOhTJwHXZPnVsC5DfvNILa4n6KA+pveoDcuIbvUVIYisCLw4mjTkVrxKUgKm5mK5ntR8d
	imA==
X-Received: from ejrp18.prod.google.com ([2002:a17:906:6a92:b0:c51:9af7:3169])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:1b21:b0:c55:6e5d:5972
 with SMTP id a640c23a62f3a-c55d154ce00mr236271366b.44.1797015903156; Fri, 11
 Dec 2026 11:05:03 -0800 (PST)
Date: Fri, 11 Dec 2026 20:04:56 +0100
In-Reply-To: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-unpoison-vmalloc-v1-4-ed7a0adbd1cd@google.com>
Subject: [PATCH 4/5] kasan: reflect KASAN in kasan_vmalloc_enabled()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CE63A140015
X-Rspam-User:
X-Stat-Signature: izc6bnmdfnwiqfierfuof85e6c5djinq
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797015904-267170
X-HE-Meta: U2FsdGVkX187n/+uctGA6sdxBi1mioV/rLc3V5YjGGznTh6B6JskdmslwZbXH1rNLoPBTC/WjivLEvN47F2tbjX1s09DDnOhLPBMDIjU5PjW+EcWXNHcJN+RcspzGYmkbBuAByu3eDdZB1CdEdIABnra0jLviG2u9ITLgv0LrN2VhXcyDgrMxDtvqz8qOTrCgkWxjcHbp/sgw6xBxVXOmA/F3BYno/eaeYZhk9BcZP9Kd+NFCjTXBXBrORnX56sPKU7M/vpt23K/finC7dyCOlosjq9clCOPSDfxUisHahPryI7zVdjQgJ1lU3xImJ4HJ1yJZLP04cHzd7uhsvYZcTxyeJ5QzfES3pwbot5GdcAFyUVMpHQqVd1O0mL0r3JpOdKto72Y7cgQG591WFDyTM+HUG3PBLLwosi4mzdu6mXhdQqQWJf40HANLMz3rhBVzCK9n74MQh+LswxrvYE0oLFdz9otJ01Shsm+wlVePNIYTp9E0zpK7IL/g71zYecz2uI4rEyQ75G5+6uNhJLfFTE/qkHm6iBKMg/EGjjGw464VIBMjhudEijXofsC34ut7dEfpAYGnw41hGbjh6q6j2JPquh3KSInrQxdKfA0IHYGAoN+K0DWKmVIV56iwSqBtS0F2fGVcqLff20SGhTP0BroKw+93XMhrA8CJ+dkQJ/oNxaWiKzoG9aWDkyJS9xJJFvY6qQ4m5gbSzE5OE3TlA5haBMc8ETg1I8sysxQVIn4j2YT0wnK0YckDzlRQgEH8cTsGehk9QFVs6dQM+xZX2jbGHM6zZaNX4mtuBuUGJ3HN9Scg2WZw8G0DrVHSfvgc7jx/o0oUGK+Y3+4EH1EPqivoRdG6ebFdD5UGMo/ytB99yxvApjKSrHckZloYP6vRa7wiHbeuaovM0GU/0u8cY5UzkQapqxSQxrirNWh8xEMrlVexDM/bvfwmeTdhxEW75JaXhtDaYKlDdWV9Zo
 2VeWthRB
 H5X3q5HpqcMge9dpAY2WE5/Suzo2NWfW8QXrtDCpVB1aGt540BQjU2UI6+zFDX/s4I/y48Ke94C7CMNakYpV/4Lej3Z4+s3S6XEQKvAVWPeBv5I3ECk1sJuA9EwcKWTruVp0PEMFahUovBt6Uv/KQqDiAaZUwyVjyL1Qxt7FMo/yqt8VpFO4qiWeJ7W7cIfz0TlKQg1j5Z3xxsyynf0LhOF6mSsJmzT6/ywDEMawHldOAUyvhy/kuDH56nBPWWpMvUx0nROj5q/lhJ0PEgo9fJg6pdmOE0bybHp2KZ/xSZuHR+Dy0El+bKLzqp8usVscj1fcirVoYnjcNlV0vk2AGPpB5z6szAYKfw8zqT3VDS1xFX+21XG++3sn1CYiA/8sjf/RjKT7gjdnrFgSeRfO523/6ohf1hQAHLipwg0x5k3eecinhEnpxybAfRxNYqgixGUcpAObFL6V74FBtwe6KGqDDzRQaB44HMXoNN6EXPPfS70P8adA3djemwhMyv8i3RF085aZUIU5F+CwL51nASnxwiKSTrJRU6UIl8uNQHAV6hP3cdV+GK2DFODS9RO++I6nS5YaMOCskrUTKXRrzp/PWlilrSWBeDxGkRYHEXSbOX1qP6itZiaNg7Kj6aKK9Gho4ocYYPaFxkWpTyrqxPFP6VeZzj9l7BYK4Y4mt5J4+IgtQsqMLS8rSFm7iyxjWM6UfmQzgW3Cxc1N+MV+Q4UzfgO6rqBGe7uUWM1Au2mX3UQraxCFlYE/kPXdXqifmIxbdlsuo6q4nGnWqo/HcQ6dJXis3DbPVUUus5KYJ90Dsy6CmZuWXQkX8tLuELv6bpz+J146V2MkCu6YbF3YgDiNibLLMyXXoFgCatIFC5J0ZHVLgsarYfChPVgXjdKpf+sTIQqqt9naD28qD/l5+eVuCI2hMRMknH5Eo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make kasan_vmalloc_enabled() imply kasan_enabled(), which simplifies
both callers and the implementation. In particular, it removes the
complicated handling of the static key across build configs.

The invariant remains: kasan_vmalloc_enabled() is only true if built
with CONFIG_KASAN_VMALLOC and kasan_enabled(), and, under KASAN_HW_TAGS,
when kasan.vmalloc !=3D off, but from simpler code; no functional change.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/kasan-enabled.h | 13 ++++++-------
 mm/kasan/hw_tags.c            | 24 +++++++++---------------
 mm/vmalloc.c                  |  3 ---
 3 files changed, 15 insertions(+), 25 deletions(-)

diff --git a/include/linux/kasan-enabled.h b/include/linux/kasan-enabled.h
index 4f9e76b37bfe..be306f081efa 100644
--- a/include/linux/kasan-enabled.h
+++ b/include/linux/kasan-enabled.h
@@ -46,22 +46,21 @@ static inline bool kasan_hw_tags_enabled(void)
 }
 #endif /* CONFIG_KASAN_HW_TAGS */
=20
-#if defined(CONFIG_KASAN_HW_TAGS)
-#if defined(CONFIG_KASAN_VMALLOC)
-DECLARE_STATIC_KEY_TRUE(kasan_flag_vmalloc);
-#else
+#if defined(CONFIG_KASAN_VMALLOC) && defined(CONFIG_KASAN_HW_TAGS)
 DECLARE_STATIC_KEY_FALSE(kasan_flag_vmalloc);
-#endif
=20
 static __always_inline bool kasan_vmalloc_enabled(void)
 {
-	/* Static branch is never enabled with CONFIG_KASAN_VMALLOC disabled. */
+	/*
+	 * As kasan_init_hw_tags() calls kasan_enable() first, before enabling
+	 * this static branch, the following implies kasan_enabled().
+	 */
 	return static_branch_likely(&kasan_flag_vmalloc);
 }
 #else
 static __always_inline bool kasan_vmalloc_enabled(void)
 {
-	return IS_ENABLED(CONFIG_KASAN_VMALLOC);
+	return IS_ENABLED(CONFIG_KASAN_VMALLOC) && kasan_enabled();
 }
 #endif
=20
diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 4e647ded035a..f6bc184bc4ae 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -54,11 +54,9 @@ EXPORT_SYMBOL_GPL(kasan_mode);
=20
 /* Whether to enable vmalloc tagging. */
 #ifdef CONFIG_KASAN_VMALLOC
-DEFINE_STATIC_KEY_TRUE(kasan_flag_vmalloc);
-#else
 DEFINE_STATIC_KEY_FALSE(kasan_flag_vmalloc);
-#endif
 EXPORT_SYMBOL_GPL(kasan_flag_vmalloc);
+#endif
=20
 /* Whether to check write accesses only. */
 static bool kasan_flag_write_only;
@@ -258,22 +256,18 @@ void __init kasan_init_hw_tags(void)
 		break;
 	}
=20
-	switch (kasan_arg_vmalloc) {
-	case KASAN_ARG_VMALLOC_DEFAULT:
-		/* Default is specified by kasan_flag_vmalloc definition. */
-		break;
-	case KASAN_ARG_VMALLOC_OFF:
-		static_branch_disable(&kasan_flag_vmalloc);
-		break;
-	case KASAN_ARG_VMALLOC_ON:
-		static_branch_enable(&kasan_flag_vmalloc);
-		break;
-	}
-
 	kasan_init_tags();
=20
 	/* KASAN is now initialized, enable it. */
 	kasan_enable();
+#ifdef CONFIG_KASAN_VMALLOC
+	/*
+	 * Enable the branch right after kasan_enable(), so that kasan_enabled()
+	 * is always implied by kasan_vmalloc_enabled(), with no extra check.
+	 */
+	if (kasan_arg_vmalloc !=3D KASAN_ARG_VMALLOC_OFF)
+		static_branch_enable(&kasan_flag_vmalloc);
+#endif
=20
 	pr_info("KernelAddressSanitizer initialized (hw-tags, mode=3D%s, vmalloc=
=3D%s, stacktrace=3D%s, write_only=3D%s)\n",
 		kasan_mode_info(),
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index e2df276660d4..b902ac616745 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4198,9 +4198,6 @@ static gfp_t vmalloc_fix_flags(gfp_t flags)
=20
 static inline bool should_skip_vmalloc_kasan(gfp_t flags)
 {
-	if (!kasan_enabled())
-		return true;
-
 	if (!kasan_vmalloc_enabled())
 		return true;
=20

--=20
2.56.1.987.g2ec0ab4260-goog


