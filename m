Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F355606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xFbNiVmD
Received: by kanga.kvack.org (Postfix)
	id 005026B05B9; Tue,  8 Dec 2026 12:02:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF8B06B05BA; Tue,  8 Dec 2026 12:02:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0EF96B05BB; Tue,  8 Dec 2026 12:02:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BBB6E6B05B9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:02:18 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 391C7120170
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:02:18 +0000 (UTC)
X-FDA: 85521433956.01.88C1E17
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	by imf07.hostedemail.com (Postfix) with ESMTP id 1790F4001E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:02:15 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xFbNiVmD;
	spf=pass (imf07.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796749336;
	b=ZVx2/6E7dZD7JLE1yjMWLKBvXNmP5TIlFrv7Q1lYyU1CX//Ta0SSiF53GgjMGJtOSUrEEX
	t4geTEkAPIfZJIlApLIc52ywJI+H7Odot0t3iwkLTtEbXozS0Q0JJzQFlpr5mQVM358GVi
	mokVcOZ8hkGDremhufatwoo/33tBInU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796749336;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w453LNkfRbvTGkRW7rfROvJNR8qXqOybCF5HD9DKhD0=;
	b=Ucy4e7ahsKfILaLf2UmSIi8Y2kXH2vGvT0XuwHU8r110KtxHWjAMTTKDy3SzQMsM+HuIcY
	c/nnYb/ahvgeoPaPOkZEHTCgPksMYs2w1XJhP+OuPtW0MdMXfys4DNGTcRPOvfv16FHT3g
	jMEDtG2RPKJXpREeyByg8KmGRDgZ0PA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xFbNiVmD;
	spf=pass (imf07.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f9938cso5636245c88.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 09:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749335; x=1797354135; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w453LNkfRbvTGkRW7rfROvJNR8qXqOybCF5HD9DKhD0=;
        b=xFbNiVmD4jjkR0CeATEW/UmFaUeXWBwME2aTBMhF3SNhr3unxFF3rIm3RlnY/FayCo
         7NOfvYE/+tbSsgmabtjaAl/88JxVcdnREKhK/DtRuyEYVnUxTw1eQNgFZJI8WPY4ExVY
         EcGgDyM+aZEVO1qcGlWFpe9NKYBiTjwSMUAgMSD5mYxPMZg52bW8aACJtkkKiQZeY6J2
         KyscCwqQqn1/uiMVbCbklnO1dpHkux4Jnjg+qRh/LhxySl9KwnoJXHuG5lb1Tq1l9fx3
         dTtNENC0p+rpeLIiFfzBDUOmoEjCO500rjR4l+XiICicH5YPKIayPGRZ+B/ZnR+UmKyc
         cdEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749335; x=1797354135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w453LNkfRbvTGkRW7rfROvJNR8qXqOybCF5HD9DKhD0=;
        b=AJ8mRkpXsay90eaeCKClCiX9yYHj6Xdyiz+gE4kYnt6dLUc35ySbu5XD6Av47sEjcC
         O6bmBSr8vJ1shpeEvn7cb9Ri7Jb3U+FCfvTx5/m0J/xidwniumJVB/u+WzkF9SWCLvZ7
         jnx/lP7A2God1wwLLLABmrZ6Dfpi1mfbvSDEvDhGqAx+Fq5Xwlws6CZe7IqjajEjXejh
         KyqlnwawcGA1WHCBKXlBxBcEGni90K06OZJ84VW4aeIpqVVreF0rX3arNlxMtecB6x0H
         TqXGYRd4uQrakDNo5R9Awi1jgGe1UJk87NWniReNl0WppaJFaI+feDeB30n6MZBWYDPN
         QzMA==
X-Forwarded-Encrypted: i=1; AL+hErEpP2C41SmE+ZgffdNXZlPW63F8bCc7jUWUaLJ6f2Vxa/gDSD/pmvCARudTgmF8/0yV2aZ+GdSLFQ==@kvack.org
X-Gm-Message-State: APuU4Z8Q++GD60i3aD0cbs0DKZk/C0nd6aw6xcLKekD/cKfidUtJfIuz
	LvDCc0cemsNMU7Q85hhkoPHhdoFi14Qpycms558OxNwRcF5laljLTEZn
X-Gm-Gg: AZFdTZfq2jM95bGUy7iNeecMwlFTDPXt97W5+y8pB8Ik+RD8BLW8Czb6sxmCORPdQHr
	H1d2+cthUnPYz6FW8FeWA+WS6ECDcRrPdQW/drA8VbChmR/bgFcpbW9tEmxi36vqPlgAev8Soa6
	90YCszFPO2ZWTjObzlFPdlQS1levUKr0m+06EAAdXuG9Xlz7JKZVJzsSckc4IQiV/BuU1TaL7WI
	4Ly7Y139nbXUCiTr+r+FQ0u+d/ZAWG9Y5gpnZrYXOPVAnY+Ozdd3do7+kGNPBbImTl8w6XByu4y
	OxUdS2FRDFJDTgkF4jlUSF7NYTmk9ydeg8+Di4xs+i7Y6D7xyPL21l1H/Kp9YVR34oJapm1lmXo
	wGqVoif/FcIIekHCiV9OunIH3uU2aB4GhHbABm0jkn/gfc2f1Ib2BA8RTewPoP/N+PIuNGD56bM
	PjyaMq02etTBz7F+72qmS7rg74WN8y6eyO2/Py0pj3cCmRjVLtaQj8Yuu9izZ/patWHglrVQFk9
	2LurJO/9rguXSm5jr/1Zz7r8/xy0b4g4jyW0gsq5K/c+AzL4ZzXylA6u+ImpzHcZuB2/dxWdvjY
	Cz6F7i1kuXYVcJR4tXVmnw2yEqO/zbGwkTWSH8PSLuOiUum3XkVq7EDvibM=
X-Received: by 2002:a05:701a:ccce:10b0:1b5:7148:95b5 with SMTP id a92af1059eb24-1b5d71033ddmr13211291c88.8.1796749334766;
        Tue, 08 Dec 2026 09:02:14 -0800 (PST)
Received: from [127.0.1.1] ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm42447117c88.10.2026.12.08.09.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:02:14 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Wed, 09 Dec 2026 01:58:10 +0900
Subject: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in
 kvrealloc()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Sang-Heon Jeon <ekffu200098@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796749321; l=4730;
 i=ekffu200098@gmail.com; s=20260723; h=from:subject:message-id;
 bh=3qUoCwMrbwIPvHaFShOChKrrszEO4jcyXxh33sSBAU4=;
 b=qB0ubSH93kSAPPe5HlYxn5CTDM1ut2iMrZGLTMhYd0gsfNtwwdwcxFCr08Xr0vpEiRFoWc9L8
 40fg73R/OGtDGiwDZuvX7xS2sZYe+YKbmtfXCSwKi2kdCq19ZoOgPgh
X-Developer-Key: i=ekffu200098@gmail.com; a=ed25519;
 pk=LAMITDi51RK/pAL8zOGzYEnuA92ed9a9bPklFCRuhf8=
X-Stat-Signature: 54impken7rtxhafj4o9c8jgochsp5hnx
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1790F4001E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796749335-539195
X-HE-Meta: U2FsdGVkX18GHDHzXxD5kfAU7+EvFh43lbKN6Oep0YGjCVphe2OUHc+Lq4ElsPV4HLaX5oanjln/Cwrn0SYlXuoDTgLTv894o+f4QLLviWVO7m14z5jE1E6yrLrEomROlYvk1g1XQBrm2ornkI/q8kZiHdSu/8YHxSumflSSLOKQ+oqps5T900DcUDJhLBV/9HpsSL1n/PqISbpgUg/K34NuCWRm2oucEEAnlVWeN/CLmpzHDBF5K0NIqxDwJz7b2eMRLkR3Q/PbvsRLrLGylgxzPqLAxPl6G/4UU0UDsYino4uADe4kNXdpd9v5XIQdRFz0BibgAPv4BUQ27XDVQqflhUopVEOdupXFxVjOUZewM5Avf0smQ1k0e6CceSpvWe/2Q8sWMSx6McXYOwrjITKYP4ozdwyXyYw3e5dywdYiW4NMcfOqQa+dtDN0/9wHU/gfPwG9/nKFu8lHdzvehthCHyUpJ53yoZWNHOuI2cfly1Uj9VNBTlGzy9XG57xzPoI7P3hJBWtweXJnVniPD6eqsG35giAI/VtY7wynQ0vpJAag5EkKcHHDWc+q3d8nx5gXbAmiRdenr3Y3aj+iSRbjq8Pyd4XI7xJ9aMjDNmbPzNuP3WDQuKM4ronlQWY2IJWUJvgjKVpcLdgR52Y8H8kkDFjZspQe842OWEyGVuMuL1cqc2Nty1ZOvwxa32HmSwTCURRZEB2e4PzsjY+cqOYlxBxfrPR7kRiJ93EgD9lB81I0rzKUprVk+MK2B599cUAO3MZM93wvZ//5fjKfJq7EQQm35yqbZ4a09+Pdgq6SKZpX5vvFZ/3n2pWMBTID9lwHllGEufksKRnVHS2wjVCtyxgjqDLj0ze9LVP85zgxzzghJvNKaBf+NKYVXmFsgu4FWZ2K/9DP/6bL3w/PtrP5GAsMlFxJDMENpHnKqyIRgFmHwQN4AsN2HxACZG4lSxK5sdaS4xcMVO/bhTf
 4UbQXpNN
 AHDfgspebO0jsj5KNsxyMg6m7kLh5kxlULoJ41AyJbHlPl47uYpmssSA/KpBFRZsepCFTVqFsrZSvcLqX3TVeczYKBxHyjkzP0HInSswpI6oaby5f8CtDEGv01bA1iiNxrHgQfK/Tv2iNiPI5sGwcI2ZtJORJ8CXV48INFQn5Nl8vL95gH1Lhs4MesRQqhZ7GyXol6jELqDH8AqlPFIF9K64n8eBzrsK/wjPSaLVyq/2SQJ5pt2BdjIKl3N5DnHXRRPQHw6zyr65KGwaUWe/zKlcqIi16Ju5sqbSzOcLAQyut1yw7VQJDjRY4IBKAFDfDv31f3G+uYO5xWfch4pHvexhY71L3paWN9wDbS9H4OUIY2mTI96QsBf2GmBq1YAsJmGw3oKyf4uSgLIVvsBmJKFIN49D6eAGOtc6blrTJHyd+e8WSBaEuUwdTUegy/EwQMQfUcREZpK2mae9n13LpNmhsyghO1oCEoRkzwaT6zE6f5m6s0COv1DL1A44p0OwBdY4SUe7vmViVCRZfMIa+y5JjM9fUB0jb8qBpNkD7ccfOlS+9lUr46gPwFuwC7oN+Y/TRBhdoboNoTBurQpCcdis8fOh22Vdw9L5PtszZEdV6Y+H/nMMeDBd3xHdxToTOPzQssGL4BXnNByjBHcIhII0TPKGIUExZY/TB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If SLAB_STORE_USER is enabled, the requested size is tracked and
kzalloc() zeroes only the requested size.

But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
the requested size up to ksize(p), which might be non-zero even if
__GFP_ZERO is set.

So factor out realloc_orig_size() from __do_krealloc() and use it in
kvrealloc(). Since realloc_orig_size() returns the size of big kmalloc
objects, remove the zero handling of orig_size as well.

Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
Suggested-by: Harry Yoo <harry@kernel.org>
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
Tested with the module below, booting with slab_debug=U
kfence.sample_interval=0.

Before: repro: 10 non-zero bytes
After:  repro: 0 non-zero bytes

#include <linux/module.h>
#include <linux/slab.h>

static int __init repro_init(void)
{
	size_t i, cnt = 0;
	u8 *p;

	p = kzalloc(80, GFP_KERNEL);
	memset(p, 0xff, 80);
	kfree(p);

	p = kzalloc(70, GFP_KERNEL);
	p = kvrealloc(p, KMALLOC_MAX_SIZE + 1, GFP_KERNEL | __GFP_ZERO);

	for (i = 70; i < 80; i++)
		cnt += p[i] != 0;
	pr_info("repro: %zu non-zero bytes\n", cnt);

	kvfree(p);
	return 0;
}
module_init(repro_init);
MODULE_LICENSE("GPL");
---
 mm/slub.c | 60 ++++++++++++++++++++++++++++++++++++------------------------
 1 file changed, 36 insertions(+), 24 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 8e6e900fc39b..187d43372d0c 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7029,12 +7029,36 @@ void kfree_nolock(const void *object)
 }
 EXPORT_SYMBOL_GPL(kfree_nolock);
 
+static __always_inline size_t realloc_orig_size(const void *p, struct kmem_cache **s)
+{
+	struct page *page;
+	struct slab *slab;
+
+	if (is_kfence_address(p))
+		return kfence_ksize(p);
+
+	page = virt_to_page(p);
+	slab = page_slab(page);
+	if (!slab) {
+		size_t size = page_size(page);
+
+		/* Big kmalloc object */
+		WARN_ON(size <= KMALLOC_MAX_CACHE_SIZE);
+		WARN_ON(p != page_address(page));
+		return size;
+	}
+
+	if (s)
+		*s = slab->slab_cache;
+
+	return get_orig_size(slab->slab_cache, (void *)p);
+}
+
 static __always_inline __realloc_size(2) void *
 __do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags, int nid, kmalloc_token_t token)
 {
 	void *ret;
-	size_t ks = 0;
-	int orig_size = 0;
+	size_t ks = 0, orig_size = 0;
 	struct kmem_cache *s = NULL;
 
 	if (unlikely(ZERO_OR_NULL_PTR(p)))
@@ -7044,23 +7068,11 @@ __do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
 	if (!kasan_check_byte(p))
 		return NULL;
 
-	if (is_kfence_address(p)) {
-		ks = orig_size = kfence_ksize(p);
-	} else {
-		struct page *page = virt_to_page(p);
-		struct slab *slab = page_slab(page);
-
-		if (!slab) {
-			/* Big kmalloc object */
-			ks = page_size(page);
-			WARN_ON(ks <= KMALLOC_MAX_CACHE_SIZE);
-			WARN_ON(p != page_address(page));
-		} else {
-			s = slab->slab_cache;
-			orig_size = get_orig_size(s, (void *)p);
-			ks = s->object_size;
-		}
-	}
+	orig_size = realloc_orig_size(p, &s);
+	if (s)
+		ks = s->object_size;
+	else
+		ks = orig_size;
 
 	/*
 	 * If reallocation is not necessary (e. g. the new size is less
@@ -7083,7 +7095,7 @@ __do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
 	/* Zero out spare memory. */
 	if (want_init_on_alloc(flags)) {
 		kasan_disable_current();
-		if (orig_size && orig_size < new_size)
+		if (orig_size < new_size)
 			memset(kasan_reset_tag(p) + orig_size, 0, new_size - orig_size);
 		else
 			memset(kasan_reset_tag(p) + new_size, 0, ks - new_size);
@@ -7103,10 +7115,10 @@ __do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
 
 alloc_new:
 	ret = __kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(new_size, NULL, token), flags, nid, _RET_IP_);
-	if (ret && p) {
+	if (ret && !ZERO_OR_NULL_PTR(p)) {
 		/* Disable KASAN checks as the object's redzone is accessed. */
 		kasan_disable_current();
-		memcpy(ret, kasan_reset_tag(p), min(new_size, (size_t)(orig_size ?: ks)));
+		memcpy(ret, kasan_reset_tag(p), min(new_size, orig_size));
 		kasan_enable_current();
 	}
 
@@ -7272,10 +7284,10 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
 		if (!n)
 			return NULL;
 
-		if (p) {
+		if (!ZERO_OR_NULL_PTR(p)) {
 			/* We already know that `p` is not a vmalloc address. */
 			kasan_disable_current();
-			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
+			memcpy(n, kasan_reset_tag(p), min(size, realloc_orig_size(p, NULL)));
 			kasan_enable_current();
 
 			kfree(p);

-- 
2.53.0


