Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01710606A68C
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A3w3aynw
Received: by kanga.kvack.org (Postfix)
	id B56376B05B6; Fri, 11 Dec 2026 14:08:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2E836B05CA; Fri, 11 Dec 2026 14:08:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F5F46B05CB; Fri, 11 Dec 2026 14:08:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7A5276B05B6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:08:40 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1D0CAA8556
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:39 +0000 (UTC)
X-FDA: 85532638758.30.22691C0
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4A4BD140011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:37 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=A3w3aynw;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of 3M0ocawUKCJgHLGKA8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3M0ocawUKCJgHLGKA8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016117;
	b=WwgjPo/6t4IDkpsBz33OiSbd1PST3pv19j2rkJHCxeXklz5jiZO5ZKNr1Z1HZNM80NS/h1
	isNx94CGGjW/uucn8zDdapr/OfyjgAXy1x7Oq779C8B78EvcjvaVY7i1ucCKsM10YE8+xy
	/pRsNTByTCEgtraM3PfcXwsqYgjaxNU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016117;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TF4g2WOEY2dM8am9iuf9n1oyxurHiNYAKCHxp//QhmY=;
	b=uKb/Izavs6KKfNGIJFlRFNyvrXphqYL0wGNFwKbEfWfVW49CqJbcqzRcc+sknIqRAvy+d5
	EYheLZTEnnoUC+B0RcLtMcYjfn2uVBZnu4oXHQDcsyxe+jFVrnHrklA7MPlhCY6fFPS63f
	h2S7n3XMdiBFsTYfxEblr0IqRo/EMd4=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=A3w3aynw;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of 3M0ocawUKCJgHLGKA8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3M0ocawUKCJgHLGKA8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--ptosi.bounces.google.com
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c55ca99608aso102478966b.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016116; x=1797620916; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TF4g2WOEY2dM8am9iuf9n1oyxurHiNYAKCHxp//QhmY=;
        b=A3w3aynwr61Dp2Z62idcgWfWdsx9LV4zR5cbpeSNbvDBxxnaI8wPVMLrFGgQaPv/03
         J2LOqWqJyzY3iWcYGIbUZPkL/O+C9cimtkbQn9PFzw4cbxpe4EbQ+Gi4NeioiFqI4ot+
         zUVfltUZa7I9kQ4pTQ8fPeU5aFHUKQ705OoYhNu6OlErco7kPWGiXijbasKc/8zUUcad
         7p3Xr/da98qw9iE6M0gpUZHO9QgNsxQL3ATg//Km22z0OaoRg65U9Leyi86tEuMrqLJQ
         EroYX8RX3UM0BQtsBsG45Aq2d6YhvOh/tKF4Mpaf1WongFQlhU7VrfCsr7NgI/OyiE0U
         WTvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016116; x=1797620916;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TF4g2WOEY2dM8am9iuf9n1oyxurHiNYAKCHxp//QhmY=;
        b=Bt3Qb4IeLbiLKy87szRJ3PjWbd1coWYE1VvAnGjJY6N3NOOX3az5fU9hiG55Tk7Kl+
         JFKyjAq6LWNtUuuZx6LsKVLPvloLzDM3K2rvUgYBRHZkIjrfZR1xH8Dt5zoiwn9N6rOE
         7yr4DL0TRhkhuX/O2tLcbGkJEbxk/s4Mwtin7gTSNnXQcZPsstjb5Nvdewd9N5k6oEhn
         Ki935wQ8+xJNNv1ypsq+iP9FgVs89h2Qi3qEq1TyDCYF7Tyw02UZW4G++uPqzWDtttq9
         GWyXWZz85mp0Pt4zwon7GPSwPPgdBDutwI4JbD4T10uHfR/iMlmRTBK9vKw6bO+wqGQM
         t1GQ==
X-Forwarded-Encrypted: i=1; AL+hErG2YAINryWnPMgRi4OJV4bxDQF8wOTvlwPx6JzsJqdJTnTAUSyS8mFENfRG3/JDvxSzg9CE9b6tQw==@kvack.org
X-Gm-Message-State: APuU4Z8Y2YP7LX2vyd+Bi0Y9TnGZ5Jo7ws+Xqua2G6LTAhmj6ZTQMoMR
	C4fEYNJ4piLTmDYyLAD/+qwLPXaG+q/8IXCwAKKBw2t+33iUjhG4mHfeHJUOZGTJ19TnZFmo2zR
	hiw==
X-Received: from ejga18.prod.google.com ([2002:a17:906:2b12:b0:c4d:228d:54ad])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3d0d:b0:c55:90dd:4aae
 with SMTP id a640c23a62f3a-c55d0cd3383mr277291866b.5.1797016115601; Fri, 11
 Dec 2026 11:08:35 -0800 (PST)
Date: Fri, 11 Dec 2026 20:08:19 +0100
In-Reply-To: <20261211-kasan-optim-vrealloc-v1-0-68e5ef371b1c@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-optim-vrealloc-v1-0-68e5ef371b1c@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-optim-vrealloc-v1-1-68e5ef371b1c@google.com>
Subject: [PATCH 1/4] kasan: move __kasan_vrealloc() out of common.c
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
X-Rspamd-Queue-Id: 4A4BD140011
X-Stat-Signature: sukfsp87ouey7omjqy3kgu9dxei9ybyo
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797016117-562109
X-HE-Meta: U2FsdGVkX1/t4G/LIj0nepsF/ykWtXc2CN70P43qggvlWGYjZ+QomKvghI/3tfjDPk71T32pPVVGcI7Rjedt7W3T/kc/5YDNiCnpD6RW/3Xme2Sd2KgFhyIyqTzsMuHpLe+1CpDlxr9lli3FO/PYAJ+fqPUUlDnbNNU+1z+bQwsfIxSTzxlu2UZL2or6u+G95cru0ZGNbv5TY2EBHLRBGtpe1I1fsmM0EAgg/k/KZzuQ34rep2wvzvfBRqLL6ADibU9HlCSEYJw0LGKtI+8DSDMBLPhs5LDiuvX84p3YpihR3atmCbip8KNOLq/d6KRL5Ust2/jWOXfxM9LAQa1ppZY++36Vr9EbP/s/FzbzLYZp9H6FBG+/gJoLuXbJuBMPqDJA0ma+i3+fMVn3ACin1ztZuNsM0PcDdowd667uJoLLKJzEUsL0exQyjRUg028iEMLB//G3qcYdkrTz/p5upVuvaPVAqBtRYfYw+uIRute/kt0rIDm+MPblLLwvXK3+XHXdFcdRcvBU0M4/FDbvAjA92FbGj9QnRbNWiOBHAlAWaX3Y0wPJ/o7UlTLku9M61n4Mfh1FpKfN6a4eRoZ4yP8jrnBHJ95H8YkU5VGEi+v4DTFvkatCnhqwXNSoo4to5KuC6cod7nJCmpadXKT6reK+UFJAMl9TM1hP4NJrZTqnujqD1zIHP0muyQfMlxqCm0ODwztyef+CcYPQHmp2sKcZyXb/8Kor2c9qJ6WrWFUEbscDIkzZafoIZ3Wir2aUFkhvhnHe7mf7oBZTwgbaVztL8a2vLMx4pToDrdv4I3Os1m7AoGokrPcolToFeC81rkO6khmHY99UuDw1Jv+H4FfAt8dzVcgvSFaCnlPaQTAvUqU/qO7R/fZVa4S5oJLT8rSMxTfXqqw38PpjrH9gAYpcnhxiadgOjahYz2Ez+cRrjPB+gdnjJIHmNcTJMNolBDM0lSbNjm4ckuCOtsB
 ahohJh9o
 sGg3GJj9GZOmIfnElT2UgkHkfabAbu3JBs4cYnxyBBJ2BnY6Gx/ejdJRCvXhCGH+o5bzoANLy8nxPFfLXH8CfIDVl8WNgLH5JnTlBd7kKvlgL7OXeO7czUC8pftraU3q3kYzNYHR4etURNNX1iDt+MsZNAKRfv+3uJKj40NAmpR3yefTiq1Tv9AA/+jrbSkHnFa9fdUcPgOinFM5AAWQecctUALCtj0H0zsGrfkdP8yR+t2gdYd0lxItsp9LkBpEUxeBVZGONWymDRv/eFfruj6SiEKE81UJjkS8pYP30EU++xr5I1/N6Cw/bFzeaSwRXdKXlpM0SD4bQ9xrA4a13Ax3mBub84jIoEbGFWz7Oe4SuSNyXnwixFRm06cGFzgTYzMOSKOFhfERTU7OmA9HoQPtpT8kQ40LOwDD6vqilTiydsxzwK4UByRUCuYIogvbmDsnslT8iQOVS/xRJV9Mdl03RrXqZ1I9mC7zOzq/mVD1L0aBpDC/+7vRPAZV17iQjvRzKCPezHZMvUx/O9MpjieNIwzWZJrfkrHdodVZICFq4b2sttFszbL2Eqpdht5KLWXfP8wBqRxjTwcKpDmmoUiLQZVvMIY8FA7HLCrNMJUyeUiLpB9E7B7+zn+pWfCGlOPWAyImGYbgDQLAzNxawa2QZAyt79956TVosJjhdwQOFyXAv9PnIw57V8e0BKlbeCQiLlS5G7V3/nK+rLT/kaCNOgbmRb5w6YblJtFBLYYKDb15Yp9nWlDIQvfKJG/6nPxvo+eOdyYARVjHKCRrvGhGHu0GuU3mfOaATYUlO07e1TbqN87/2gJoYsGPAePkOjCy8PdF/Qg8bdPqpHKJEu5YP0P9pAn+FDnw2ie2hqVPZo4VLOfwZ0KxnIWO6Q+3m3AEWna9hpV7q85w6tvZ7vV8wpA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the function behaves differently for HW_TAGS and as other
__kasan_*_vmalloc() are already implemented differently by shadow.c and
hw_tags.c, move it alongside those; no functional change.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/common.c  | 41 -----------------------------------------
 mm/kasan/hw_tags.c | 30 ++++++++++++++++++++++++++++++
 mm/kasan/shadow.c  | 23 +++++++++++++++++++++++
 3 files changed, 53 insertions(+), 41 deletions(-)

diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index b0df3a8d34ee..185b5bfe4753 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -620,45 +620,4 @@ void __kasan_unpoison_vmap_areas(struct vm_struct **vm=
s, int nr_vms,
 			__kasan_unpoison_vmalloc(addr, size, flags | KASAN_VMALLOC_KEEP_TAG);
 	}
 }
-
-void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
-		      unsigned long new_size)
-{
-	unsigned long old_size =3D vm->requested_size;
-
-	if (new_size < old_size) {
-		if (IS_ENABLED(CONFIG_KASAN_HW_TAGS)) {
-			unsigned long poison_start, poison_end;
-
-			if (!(vm->flags & VM_ALLOC))
-				return;
-			if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
-				return;
-
-			poison_start =3D round_up(new_size, KASAN_GRANULE_SIZE);
-			poison_end =3D min(round_up(old_size, KASAN_GRANULE_SIZE),
-					 vm->nr_pages << PAGE_SHIFT);
-			if (poison_start < poison_end)
-				kasan_poison(addr + poison_start,
-					     poison_end - poison_start,
-					     KASAN_TAG_INVALID, false);
-			return;
-		}
-
-		kasan_poison_last_granule(addr, new_size);
-
-		new_size =3D round_up(new_size, KASAN_GRANULE_SIZE);
-		old_size =3D round_up(old_size, KASAN_GRANULE_SIZE);
-		if (new_size < old_size)
-			__kasan_poison_vmalloc(addr + new_size,
-					old_size - new_size);
-	} else if (new_size > old_size) {
-		old_size =3D round_down(old_size, KASAN_GRANULE_SIZE);
-		__kasan_unpoison_vmalloc(addr + old_size,
-					new_size - old_size,
-					KASAN_VMALLOC_PROT_NORMAL |
-					KASAN_VMALLOC_VM_ALLOC |
-					KASAN_VMALLOC_KEEP_TAG);
-	}
-}
 #endif
diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 4e1c2ff51305..4cff897ec10d 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -373,6 +373,36 @@ void __kasan_poison_vmalloc(const void *start, unsigne=
d long size)
 	 */
 }
=20
+void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
+		      unsigned long new_size)
+{
+	unsigned long old_size =3D vm->requested_size;
+
+	if (new_size < old_size) {
+		unsigned long poison_start, poison_end;
+
+		if (!(vm->flags & VM_ALLOC))
+			return;
+		if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
+			return;
+
+		poison_start =3D round_up(new_size, KASAN_GRANULE_SIZE);
+		poison_end =3D min(round_up(old_size, KASAN_GRANULE_SIZE),
+				 vm->nr_pages << PAGE_SHIFT);
+		if (poison_start < poison_end)
+			kasan_poison(addr + poison_start,
+				     poison_end - poison_start,
+				     KASAN_TAG_INVALID, false);
+	} else if (new_size > old_size) {
+		old_size =3D round_down(old_size, KASAN_GRANULE_SIZE);
+		__kasan_unpoison_vmalloc(addr + old_size,
+					 new_size - old_size,
+					 KASAN_VMALLOC_PROT_NORMAL |
+					 KASAN_VMALLOC_VM_ALLOC |
+					 KASAN_VMALLOC_KEEP_TAG);
+	}
+}
+
 #endif
=20
 void kasan_enable_hw_tags(void)
diff --git a/mm/kasan/shadow.c b/mm/kasan/shadow.c
index d286e0a04543..4cd3ef4a792d 100644
--- a/mm/kasan/shadow.c
+++ b/mm/kasan/shadow.c
@@ -651,6 +651,29 @@ void __kasan_poison_vmalloc(const void *start, unsigne=
d long size)
 	kasan_poison(start, size, KASAN_VMALLOC_INVALID, false);
 }
=20
+void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
+		      unsigned long new_size)
+{
+	unsigned long old_size =3D vm->requested_size;
+
+	if (new_size < old_size) {
+		kasan_poison_last_granule(addr, new_size);
+
+		new_size =3D round_up(new_size, KASAN_GRANULE_SIZE);
+		old_size =3D round_up(old_size, KASAN_GRANULE_SIZE);
+		if (new_size < old_size)
+			__kasan_poison_vmalloc(addr + new_size,
+					       old_size - new_size);
+	} else if (new_size > old_size) {
+		old_size =3D round_down(old_size, KASAN_GRANULE_SIZE);
+		__kasan_unpoison_vmalloc(addr + old_size,
+					 new_size - old_size,
+					 KASAN_VMALLOC_PROT_NORMAL |
+					 KASAN_VMALLOC_VM_ALLOC |
+					 KASAN_VMALLOC_KEEP_TAG);
+	}
+}
+
 #else /* CONFIG_KASAN_VMALLOC */
=20
 int kasan_alloc_module_shadow(void *addr, size_t size, gfp_t gfp_mask)

--=20
2.56.1.987.g2ec0ab4260-goog


