Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A59FF606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K+aLX27C
Received: by kanga.kvack.org (Postfix)
	id D044B6B05CC; Fri, 11 Dec 2026 14:08:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDC0F6B05CD; Fri, 11 Dec 2026 14:08:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BCAE26B05CE; Fri, 11 Dec 2026 14:08:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8A3A36B05CC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:08:42 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E3060120B58
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:41 +0000 (UTC)
X-FDA: 85532638842.02.552EEC0
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by imf26.hostedemail.com (Postfix) with ESMTP id 23519140011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:39 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=K+aLX27C;
	spf=pass (imf26.hostedemail.com: domain of 3NkocawUKCJsKOJNDBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3NkocawUKCJsKOJNDBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016120;
	b=JdWB4r0EXNJ3R8CBm+EAM/0gP8EzrGDIOE/N9AZL09CHLdb7hCudtqCi1jRHwR0EhkWH9v
	UhgPWnKNxjDTqp7bc3gBoTIH4rlrB+kJDE0p+m+2Qkt1oC//XdHzWr3axi5kGg6acZyP04
	Bits36L//uOcCOcCGLvB7fbKRQnTblI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016120;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q4fkBb2mZ7PIUr0qwZVfWwxxKLnY4zbP65dk1X8KX8c=;
	b=3ARcJTnNEYQSoRUhE5sQ2Xbqqf8P+hPm5MSwJzogDYOXWNYsHiCl3KRz82aPFtMvZ6GDnk
	gT4Fnsnlhku2lQh/3Jn0x0moYvbLdp1JI6yHNu9eEsUotkkFgd9EZS5pbIv+Ks4nMIsPP1
	kl2nNYMiAdb4dF/ezGRV+70K6DL9YKs=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=K+aLX27C;
	spf=pass (imf26.hostedemail.com: domain of 3NkocawUKCJsKOJNDBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3NkocawUKCJsKOJNDBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5574beedefso127193666b.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016119; x=1797620919; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q4fkBb2mZ7PIUr0qwZVfWwxxKLnY4zbP65dk1X8KX8c=;
        b=K+aLX27Cl4tuNaw4vWLc5eiJ7BP4YSVxQUj3qIJtr9bJZ/ONoRYsgFp9dUZoa5Fi5g
         vCPy6IwNeJ2rwUC7UFhkH1Rg6a0KbO9bimRjiZaDTPJ1JAKPTEf+JfQZ/XvtSesQX5f6
         xVKepGmywcx2XmOeaZWaD8Vp1ilxMejbQ/Eqv2HPVOUAVKokEXkfBozWbh+gPcnYGv/J
         YqXUOSvJhU0t18Nu6uLmeTZUA908nLNL+J+N8A4r4e9yXsJBiCzfKMG1JfNclvloOTh3
         Yelh8GqHZnb9lnc+7JCNYE0LdKZI/VMKzZ7oj7YSJRz/YlYPw1+x6WnavBf2paLec2lL
         4qbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016119; x=1797620919;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q4fkBb2mZ7PIUr0qwZVfWwxxKLnY4zbP65dk1X8KX8c=;
        b=VsHF8nDf/5dVIW2X3L3zAweiVFjp0PW8idnjyVZs3GwV8adY8empLhFcmuk+zjXbke
         Iuz08hhcy2Oioe9TsTh9zpi3GdiXMATpCt5kTET0CPrf8uQoMbCiU8EprC3KPPvWayQe
         1BzRYHAonZ8vJHHe87VF/mZmcuCeXQgQhGdtAzLxVQ+jI3umgQnWj3m/X/fi0mADLOVh
         58WnAQsFwq2vHNC4UwfmEujUrwM0BReKjrpCCc7Fqkf6efquVLWDZyL9ceU1DZjXhKxM
         K+PXzgC5aO8dFjIoZaRwBfbX3TKMfAcyXHWwPTgZF+BPjzgy3DU8WjBIhOThlGZMItQ/
         a6KQ==
X-Forwarded-Encrypted: i=1; AL+hErGbfJsAnyMgw8Elyj12A94L90ghAtTM3uxqeWKh1t/TQKut3SkLgB2hyLEw/Fa685JA2dIaqxPijQ==@kvack.org
X-Gm-Message-State: AB4q+uGfFmkc0fVEFDSlznadJ5WXo1khYH9E839FeQGSQLtLHUC9LM5+
	VPNoCrR0gK3kgP5nck6H+8S1aPJC652JLp3PQpT90zWD39POiYEbm+awu5Jj7fqsi5DYxevsayd
	FwA==
X-Received: from ejbjo18.prod.google.com ([2002:a17:906:f6d2:b0:c55:86db:ba6d])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:728f:b0:c51:df9b:8836
 with SMTP id a640c23a62f3a-c55d1131572mr237070866b.8.1797016118418; Fri, 11
 Dec 2026 11:08:38 -0800 (PST)
Date: Fri, 11 Dec 2026 20:08:21 +0100
In-Reply-To: <20261211-kasan-optim-vrealloc-v1-0-68e5ef371b1c@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-optim-vrealloc-v1-0-68e5ef371b1c@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-optim-vrealloc-v1-3-68e5ef371b1c@google.com>
Subject: [PATCH 3/4] kasan: hw_tags: optimize vrealloc() unpoison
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
X-Stat-Signature: x1mi15h7jzdxa3awrybj71b5gnuhmxb9
X-Rspam-User:
X-Rspamd-Queue-Id: 23519140011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797016119-913158
X-HE-Meta: U2FsdGVkX18mNRvX1HmRxUFImnKP/HAmSrgrSTGbSy7IbUG3wvxBlDDOeeeFkFlfRpFXwBHK5SKCPcITNKyk63aRFLaPD9MZRADBbepRd15GtB9Gu0UY59obXTHGP7stUQNgdqH1QtoF4XrCQb7vIepGyL/8LyIl4J8dodBuGP0CkRQpUj+gtD0UQmFZJzxePAYlmN8UBZ2vxNWi4mIvK0FubWY1SPIMdhXfnQr66r9+WMz7uB5kdzMu7M71/Cqubdjpsk+jDkOizi1TZxbUImjJrz6AiyJqXkvOuHrUaER37ZthNoOfh9I6juFNji9rAPsSpQqtTz+vxWC1YBHsBtUhjPL64Y51cpsNVYaKYVN1Sq1iaqhUlau2QV82ss7XVmfxuK6w/6BriyGZnkyswkFlY1+H/2KcPU1eAOzAmatc8Jffg+U8M9WZOckMjXw1v3Mq5rOJPdUZ8aviUDtTc4x3Pv5FGE5J7+YaOIW11H+WaVYz25UCMc423OrucaVZJGAkCwVIFBtF2NsWakj9sctofFLWI9EREloPG2j7Op2V5wtIHBlbWxgTEKnGT6kY4RsnMRM4fz/E8qcX44H9+PBjGsHGB6dl7EvQS3N3aJWuXF2AMt2czXLT9LE10CIcE2FM8vF0e0wLNcfrTq/TgVKVhgeOVv1MMl4H7yo+GAsL36sgPoHJRedhJws0x+g4NEEmhi/wqi7ICf5LubtDVPs8RHzTn3YPqXp+Nq0yH7lul+oLgO4KRN/fk7tEZKPYXbAFo935tkRwZkJy0PZD68waiRGUhshxkXSrQIp+QShe1L8zs7WT2WTca/VkBmSXoLBcdkO0TVGIANCP+mVL1tPfSuQBBgd2Owj00NFpKD4IH98ytjf0/drCZNxBRxSpf6jh2kJjPNlLb+hQ4B5D1q/xaCEl/g+neFVZXAUwN9Z7fBOS8A/+DHhPUyhtgXoUL9aQ9tCznMdSflhjT6i
 hNADFRnO
 DMUtrP1STJ+OEug+jqUFHQHdV4GLEyl2l06frxNEKI1qQkqxM2ZvjL4Mdmt3UZZ8SshrtNcVWGmWGnbQWvRLpQcumWH+MX6VbGtO6ciijoJsOnsD0xn+q5Nw+KawjAKptH54Yi82QwU1AbqrcNg9ucBinLarRCkxgV8DemMjPgPgUPuByzkWwWd5JYHj7aUYaIZBVJkKo/OLAEi0JuEWmIv9XoCN6TpCWJ9ASzCnig/l5j5JCPPQeQxBkYPIOxwB+29YxTZZNPidWNuWN8pyN5TeMMbfC0Fc/4kUarBkFLIbZW0KJmLW8hTES804KklHtvBczH8UOP1hhPpXELuypMUuESYNkmYECiYdW+Vu1ZaPhvSXIV/F+Hrub3cIsAIbymgm8YcOqZ22d4VZRkckEKqOLoZxnTtSZaELRkM/v8nqZM6WIMzj8Zs3NOWFnKv46APvQ+SzR3AgLniFj8LJi3ti9bQPP+0RIjve8R6GE+vcxMNLwHC1+LmgIkhQExPH+C8NiA/k097CR8V3PxxkSXXbhUEU08okPCDFWB3ZuQbjO2Au3hJ1WKrZuqjwk8ETFw1U5or2Y2t6NbBcciDB/LXfNMzFvsqUazTMsh0Q7WaZYLZ/34lGuWE+JGKJ6zj6bOlzaqQAIWIN0GDmsrB2qiinD7+AcOj/Fj5gPc7HAwnA94Q4kCS1uq4RIMovDQTRm8pAoMtUspN7a3wFHVqmABIv8fcU5xRDCsiURStXjGL+hKEYiP2UWz9OTqnmdBU7XAwab2Ky531EEVirndwUR/vJDZb6wSYASOhgVYZFtnMcnhBAZEUoE7t6k5b8gSrX1aFH7JaBZwELtO1iGwgNL3G2Hnom4gVt8s4R55cyMRRa2IdsZeG4Xd0WFk/LQ0Kb2ynmKSBRAqdzYea8LK5jW/ZUchA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On an in-place vrealloc() grow, calling __kasan_unpoison_vmalloc():

- calls unpoison_vmalloc_pages(), which walks the vmap tree to update
  new pages, but vrealloc_node_align_noprof() guarantees there are none
- poisons (redzone) granules beyond new_size, even though they were
  already poisoned during the original allocation

So just call kasan_unpoison() on the newly-allocated part directly.

Hoist the VM_ALLOC and KASAN_TAG_KERNEL checks outside of the if-else
since kasan_unpoison(), unlike __kasan_unpoison_vmalloc(), does not
contain those checks and needs to be guarded by them.

This removes the only VM_ALLOC caller that passed a non-page-aligned
start address to __kasan_unpoison_vmalloc(), which will enable a future
optimization of that function.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 44df8ca4f624..90c0ece6b482 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -373,19 +373,24 @@ void __kasan_poison_vmalloc(const void *start, unsign=
ed long size)
 	 */
 }
=20
+/*
+ * This function assumes that no new pages were added to 'vm', which align=
s with
+ * the current implementation of vrealloc_node_align_noprof(), its sole ca=
ller.
+ */
 void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
 		      unsigned long new_size)
 {
 	unsigned long old_size =3D vm->requested_size;
=20
+	if (!(vm->flags & VM_ALLOC))
+		return;
+
+	if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
+		return;
+
 	if (new_size < old_size) {
 		unsigned long poison_start, poison_end;
=20
-		if (!(vm->flags & VM_ALLOC))
-			return;
-		if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
-			return;
-
 		poison_start =3D round_up(new_size, KASAN_GRANULE_SIZE);
 		poison_end =3D min(round_up(old_size, KASAN_GRANULE_SIZE),
 				 vm->nr_pages << PAGE_SHIFT);
@@ -397,11 +402,7 @@ void __kasan_vrealloc(const void *addr, const struct v=
m_struct *vm,
 		old_size =3D round_up(old_size, KASAN_GRANULE_SIZE);
 		if (new_size <=3D old_size)
 			return;
-		__kasan_unpoison_vmalloc(addr + old_size,
-					 new_size - old_size,
-					 KASAN_VMALLOC_PROT_NORMAL |
-					 KASAN_VMALLOC_VM_ALLOC |
-					 KASAN_VMALLOC_KEEP_TAG);
+		kasan_unpoison(addr + old_size, new_size - old_size, false);
 	}
 }
=20

--=20
2.56.1.987.g2ec0ab4260-goog


