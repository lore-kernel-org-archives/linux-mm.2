Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 171E0606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JlrCCApf
Received: by kanga.kvack.org (Postfix)
	id C60366B05B7; Fri, 11 Dec 2026 14:02:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE2336B05B8; Fri, 11 Dec 2026 14:02:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD15A6B05B9; Fri, 11 Dec 2026 14:02:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8138E6B05B7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:02:19 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id F09C8A8786
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:02:18 +0000 (UTC)
X-FDA: 85532622756.12.FB1AB5E
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	by imf27.hostedemail.com (Postfix) with ESMTP id 2A83240017
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:02:17 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JlrCCApf;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of 3t0gcawUKCBoFJEI86EE6B4.2ECB8DKN-CCAL02A.EH6@flex--ptosi.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=3t0gcawUKCBoFJEI86EE6B4.2ECB8DKN-CCAL02A.EH6@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797015737;
	b=ZYWeQhJU2cJptwn7uOPkA8+vs84WmjCBk5t9lzzsX/ZbZxRFuvwb/h3h+WwOhn6usaKQCh
	viJrFMrKT2ZaScw4BSh6E4Pc4yQQiqcJOMAnQRvadOBQQFW8MNo+Ys4dTP2PDU6L7R/rIq
	F/0GnTfrneekSuwosq1oGo3S/hy80UU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015737;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1eTCFtqP9ik8aw3pqndk2M3GB8XZQLXmZU9QOJqtNJQ=;
	b=h6BLuR4tgJ1+0Elh5svezFpOoIhLarEN3IZAnuEazSQPPzJQC5daGnHRU0ugOlSaROYu1v
	9LYp4Ujr9Bg+HWaUnwpca4dlD1zJbJm1arsWrcCZZKZwjd64e5u7z/ImHM0Ig45K9SkfXA
	Iv1EdbHtbDU7XlalVAsQNPTOkw5o9oY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JlrCCApf;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of 3t0gcawUKCBoFJEI86EE6B4.2ECB8DKN-CCAL02A.EH6@flex--ptosi.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=3t0gcawUKCBoFJEI86EE6B4.2ECB8DKN-CCAL02A.EH6@flex--ptosi.bounces.google.com
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c4d288b67ccso103137666b.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015736; x=1797620536; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1eTCFtqP9ik8aw3pqndk2M3GB8XZQLXmZU9QOJqtNJQ=;
        b=JlrCCApf94GyuxB3d3D5tvckL+MLNYJ73zYDA1zQXVmu2z53yC3H8SaBQq00x940/R
         KAhLLwzGrS37bj3xyYrQCQksrwhvaaElKVQiitstcTyJyiXipxOE+KmBAQQs4qmLkXfa
         6Ii7sdPbDXl8Gxs8qD867Y8blZIl4t17jk+kq3VljEwmwOCwTvcnYW4UCSKMIGXCZfrD
         DI+tZ+czN58DhwSba9ZbrJ23sLf8DtN2/2G/isGtyRT//rKou8trgTx/9GYubifRfgQB
         SLghwVSLjt8k/kleb8nsN/kdNLGpzwYn0kwILB12Mr4BJrh9mU8j7HU14jb0fv+SbZQd
         gcpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015736; x=1797620536;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1eTCFtqP9ik8aw3pqndk2M3GB8XZQLXmZU9QOJqtNJQ=;
        b=k7rZ6XqQOKldQPEWQF2KcaheuvZG2gcKhdER7o7sY5Tpi5d6L2GIoH+VjZ1n31sgi9
         d1SRhJ+xsg7MhK4iuEZWKddylA6hNubCEnvLnb8BBpCjTu0/oezmB8Xo+LKbQArO75Aj
         7l/jFavUnzkbXuis2GF8Msn2yi9duuOtfPOTwTTHQv8yeTKok/mq/YisAZebjq5zjGZo
         r6n8DVreG9NjNfHE9lrgeCQpS5cBERMkexlroCo8VRJb+QH0kxI91xLF67iuimu+Lvv3
         Z8bHkgfY+uWrkTrqnCrYiOCdNm9amew61bsjIQuteMsQbOEUT09cMw8qtDhske0aRAQy
         GHEQ==
X-Forwarded-Encrypted: i=1; AL+hErGqdlTkMvWPEG7z9pnav0b21n6V2D0mqtNjiGbYTSVj5sTrGnYXi8K41ujbk721uFX+ysEyIFCTQQ==@kvack.org
X-Gm-Message-State: AB4q+uFR/J+sLsCvWe4TOiAIjvHNlnzPvz2J9P0iDzFEKEfI8oneIhhl
	Tr95/HYxy7i5FZ8+UNbY8LJ98PiX8+ASx06tR/FhfB7K/gxFc80HzMfuy+4YlqlX/qlqjcCDbU9
	G1A==
X-Received: from ejbqt4.prod.google.com ([2002:a17:906:ece4:b0:c33:12e4:e7d0])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:c02:b0:c46:2987:2169
 with SMTP id a640c23a62f3a-c55d114761fmr284157266b.24.1797015735473; Fri, 11
 Dec 2026 11:02:15 -0800 (PST)
Date: Fri, 11 Dec 2026 20:01:42 +0100
In-Reply-To: <20261211-kasan-fix-vrealloc-v1-0-609635090743@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-fix-vrealloc-v1-0-609635090743@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-vrealloc-v1-1-609635090743@google.com>
Subject: [PATCH 1/2] kasan: pass struct vm_struct to kasan_vrealloc()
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
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2A83240017
X-Stat-Signature: bwr4k6dwmu6opk7shnby5jiduxe4rr4r
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797015737-811819
X-HE-Meta: U2FsdGVkX18igsjSzpmwyXlvU/DuSP18xRpIrboBLR4lz/3hPrbAXot8C6Lc127h1/iovophOmljZfl4bxLegdFnikL7SNyk9gmfurncZxs6e8T67cMDhUnceLgS2i+vPtU19yl5CWXd5j/jOitcde/JfsXSoByCIAT0hMKzmFV3wtp7QmyuKWKiTb7u/EDpbcaeC3XFpa997U8Ws9srlErxYOurouQnoHRuJ9LvI3/BmhdbJ/FTA60AJHxH046D7UdO8ZnqEUjQKHB2oG8TpHn08ozT7AyQWS1QMSpf3B7u+NTvTNsajz6KCdMo9iC7bL0VUUPaY8ysA9BdXggcuRdSIkBN6LtyKGGeMS3Y4vqbpKv3FvgjyZaeHHclJIqq5X1fu9gscvqYd6CCcpA28+x+/sUdo9ax9pd/XJIfrQWirwNCizHPklgYwx96QQ3iv6e3bUtbQa15uFAWGR2RzbBk+hl9g6pVaJYS1e77XnAyAs5OrXGISZm73/aTEbZsDnE5O+8MpsKzAuugyUncSxLpUwicJYTW/XmEcydKaJhwiYmm91zCe1wjjopezOy1UYI+f2x8xpB86sv0dcGyaaM0krDcP60NamcqYlE/yCiZgQ9rjqq8u1Hpk9JeJ26dL+hGM9ShCyuXEfJskUMdVXd5rnR4jJ9oBmT9/el48gwvim/NpfRK9caDHJHS/TuXAA5fHZt9FnrEo7wSNR5nyOFJHnqcVeGi0hUJcQidJ9zvHljdx1Txh9nTKAYAwGRaGceS5NHZ4NBQbRbLPFfdwksBup+8FTWjCsPlqM2NZ1c2iV1h9+vxjMD1LUnLhkWaIqjye995Y/4lz80BPPwh5Cb3xB1biVsuKpRqU8OHS1l0KMcEQqzArfIYwtkpN7fp/ZwrFK9WzsykP2o828kKxBa1KEQFJYD9nOS+5S6ZPVpX9VD0Qe2ClL0xxMPFLU/7ypwHst0ojFEAthF/z1B
 DArQkF2W
 iQ8YH2HomaPC3sNymwbJ6AE06kRxuf3jwhMvXdOEzQvC8/bwo4BB1t+VmSppeAL2kYHV5wvOfwUmsMyhYFeGA7mOKrpLb7CQfYJ/hFbeiKLVQhKAO90ZuPqavBBYZb0j6IK7UDL6H/+QRRhsTvacjvrbQJUgaCdE35ll+yzMX3BgIyZ+jTFuqJOt2zk2XbYnVab1uytv8xzlpifsv2ucWeoX1plNtV8lNaUM3gusxaawo9v74HpfKTXawSNQYO4V/uYUpqECX6GIS05/AfYzz19uyt2PBKr81YhUmku+pVvKR+/pgtEBa8nLubkc51KEloabLqYCULARpU9Au6FhHvvxthqyZmJH8ui+QToG0G7VUFgjIWCoq3XL3e4MOLCvi4rpquDYM7iaKfBjVWvSOJ4Dv8rRONZVuphmlnIDCzkwAYUa1loXtLn5V6/zvfvuoXTaozkyyDL8m8VQOUtEKKjD2chm2xnXS/xrOYSe9fiD4J/p4S8YFfRc4yQU1lfxKrKjJ5r3BW3IVqWjNrVcAgrh4bVkMJoweTT3veFlaDhs2SvXq75MpCoyyGZ3WMDT/Ia381gEpD7Yl6VMoa9sm1EwigfuqrLFlSzUPF8FFa3ehDys6RNO63zaX+WUpMUvDxPD/rL1eYq9eMOtX56GO7os05mSnD3j+d7Zh0IXntksXJGM2anV4KEmV9WQLphkuL7kRy07S8ehLQ3IlMR2DQHVHAK/KzdD4ehkmGUOGFiKWQmlqu4LJAfu2Pn9BmYBza1fS+O+uTT0tdY2g1gZPK7znqRh3Ekrh3r+P9t+nRi3MsYSrjXYZ0YV+JUkppIigBBw5L7iexOPw3SFvnteKBtM7zk5IbrcSsdllWxlD3l2wriL3WaMhFWPaJC1oIG+LE5hGCQ7Zef3M077c+8b0ShVC3w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for CONFIG_KASAN_HW_TAGS poisoning shrunk vrealloc() regions by
giving __kasan_vrealloc() access to vm->nr_pages and vm->flags; no
functional change.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/kasan.h | 16 ++++++++--------
 mm/kasan/common.c     |  6 ++++--
 mm/vmalloc.c          |  4 ++--
 3 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/include/linux/kasan.h b/include/linux/kasan.h
index c1ac7971601e..d0a297fe967e 100644
--- a/include/linux/kasan.h
+++ b/include/linux/kasan.h
@@ -648,15 +648,15 @@ kasan_unpoison_vmap_areas(struct vm_struct **vms, int=
 nr_vms,
 		__kasan_unpoison_vmap_areas(vms, nr_vms, flags);
 }
=20
-void __kasan_vrealloc(const void *start, unsigned long old_size,
-		unsigned long new_size);
+void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
+		      unsigned long new_size);
=20
-static __always_inline void kasan_vrealloc(const void *start,
-					unsigned long old_size,
-					unsigned long new_size)
+static __always_inline void kasan_vrealloc(const void *addr,
+					   const struct vm_struct *vm,
+					   unsigned long new_size)
 {
 	if (kasan_enabled())
-		__kasan_vrealloc(start, old_size, new_size);
+		__kasan_vrealloc(addr, vm, new_size);
 }
=20
 #else /* CONFIG_KASAN_VMALLOC */
@@ -688,8 +688,8 @@ kasan_unpoison_vmap_areas(struct vm_struct **vms, int n=
r_vms,
 			  kasan_vmalloc_flags_t flags)
 { }
=20
-static inline void kasan_vrealloc(const void *start, unsigned long old_siz=
e,
-				unsigned long new_size) { }
+static inline void kasan_vrealloc(const void *addr, const struct vm_struct=
 *vm,
+				  unsigned long new_size) { }
=20
 #endif /* CONFIG_KASAN_VMALLOC */
=20
diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index 4187606a88cf..9b56bb69d0a8 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -621,9 +621,11 @@ void __kasan_unpoison_vmap_areas(struct vm_struct **vm=
s, int nr_vms,
 	}
 }
=20
-void __kasan_vrealloc(const void *addr, unsigned long old_size,
-		unsigned long new_size)
+void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
+		      unsigned long new_size)
 {
+	unsigned long old_size =3D vm->requested_size;
+
 	if (new_size < old_size) {
 		kasan_poison_last_granule(addr, new_size);
=20
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index aeb1cd4a5385..d4bac018571f 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4644,8 +4644,8 @@ void *vrealloc_node_align_noprof(const void *p, size_=
t size, unsigned long align
=20
 			vm_area_free_pages(vm, new_nr_pages, old_nr_pages);
 		}
+		kasan_vrealloc(p, vm, size);
 		vm->requested_size =3D size;
-		kasan_vrealloc(p, old_size, size);
 		return (void *)p;
 	}
=20
@@ -4658,8 +4658,8 @@ void *vrealloc_node_align_noprof(const void *p, size_=
t size, unsigned long align
 		 * already been zeroed at initial allocation time or during
 		 * realloc shrink time.
 		 */
+		kasan_vrealloc(p, vm, size);
 		vm->requested_size =3D size;
-		kasan_vrealloc(p, old_size, size);
 		return (void *)p;
 	}
=20

--=20
2.56.1.987.g2ec0ab4260-goog


