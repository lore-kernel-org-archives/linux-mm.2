Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43B45606A686
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gMfA8dYR
Received: by kanga.kvack.org (Postfix)
	id 4957B6B05C4; Fri, 11 Dec 2026 14:38:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 446046B05EF; Fri, 11 Dec 2026 14:38:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3823F6B05F0; Fri, 11 Dec 2026 14:38:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1CF4E6B05C4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:38:45 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A28EF40B74
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:38:44 +0000 (UTC)
X-FDA: 85532714568.07.16D4523
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by imf04.hostedemail.com (Postfix) with ESMTP id CFF6E40004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:38:42 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=gMfA8dYR;
	spf=pass (imf04.hostedemail.com: domain of 3QVEcawUKCLQjnimcaiiafY.Wigfchor-ggepUWe.ila@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3QVEcawUKCLQjnimcaiiafY.Wigfchor-ggepUWe.ila@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797017922;
	b=VyX8y/NsUH+MicHmbG8KFnYXPib8jtKVkwWp8XbhuLngmqnnN7cuRyAUmfMSbIZr6284Cn
	SbMXmx40Pe6jfcun1mqp5F4njWdWeLO/ohDjPa+SfS8y91uWx8hoYrecVPsxns13KUsrek
	9XwdNtp3zIxxBcN6j1TGnCAFREkDcJk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797017922;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+7KHZ/rIv075cQ8aqCpVDItqx7hbUwjQeb/CrEGBc8o=;
	b=jU+3GMafbRUa0TzdwFhACOH8xeVt8U/9ow5GX2hkWEDA2kJk7iY0kie7Pa/dHQN0QfeTHY
	/P49o9EfQZxGNPhszC03w0ARkCsPcMW1LHSjUQW+SGoLaKcP0+3W+dO4w5lQ6NFcVwsPrw
	1QrJ87YYjdgotpSBilVbftX1YeVtWbg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=gMfA8dYR;
	spf=pass (imf04.hostedemail.com: domain of 3QVEcawUKCLQjnimcaiiafY.Wigfchor-ggepUWe.ila@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3QVEcawUKCLQjnimcaiiafY.Wigfchor-ggepUWe.ila@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5596c1c291so87204466b.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017921; x=1797622721; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+7KHZ/rIv075cQ8aqCpVDItqx7hbUwjQeb/CrEGBc8o=;
        b=gMfA8dYRdvOY0UkLiwYUX+3WOadY7S/k+b8uWO+gmZpkzfO3gyRrlkO3eNoeH/oza8
         iOOx377h09ze5n/IHcMM9jsKrVQ79urAGoICTwV46SnAZDDS2hIq0+c8fxWTzxCBOiUZ
         XnfsABKrBJY4cFTWBHthl0OhMauKe/ZRaMmdFKXn6csyrBUPS9F324LLELvRowdkaf66
         LyZmwDsdF3Gxi8L4zmbfn1XzBzS0aR+aQ1HClT4cLGnCnFw+qUQ8HbtoILgmkh/xyLib
         AuJd9im1y2vDqVK8zWElez/UgCFFXTznWsKSsqKT7kvbK9dCbPzFLxoxBAGplC16dsQ/
         A3YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017921; x=1797622721;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+7KHZ/rIv075cQ8aqCpVDItqx7hbUwjQeb/CrEGBc8o=;
        b=uJwl/b2Nd4tj9RP2zP0X6tYXFB4p8BY7gyJUpZfSUE0UzZqPcsK/pgxW8yZ1+c78ys
         5Fgx+uN0RIczN2woXEjips3jtwM7wBfnyqg20kmTn/QsneN79NxfV+x69VG1UIieZmkL
         S+DiH5UNjDixlSTgkrEEeJJd0N6cy5vwphqGu7EUBokQnbh3Xd5fQ45TMzgWaRuZVOtV
         h9WRwQzyRFECh7WGQV04KOGYXzumRU5u2uleo26DhqQV0StAKsg7SEMe0QNxTFxbifOa
         a1f8McI5JP9Suh9sopXWEuGGAeu+UmlfK/3w/Rna3O921bw1tUbe8VAh5Y6w7v9QHqQV
         e4GA==
X-Forwarded-Encrypted: i=1; AL+hErHZakR5Kg2rerUFxZbQ1DA9JTMHTduh8DF4FhQ6/W4EZJTPeG2gB52tVkJf0MPKbSaRBWW3ijyS5g==@kvack.org
X-Gm-Message-State: AB4q+uHHU6ZwLNrXjlaRUUikMty0VKPEi+JVk4QT3RlWrurbNIcG/FdS
	PDw0Sspe6xDQaaECymAG4PGlCi+JWDes2eBom2bFlcNPiPtxC9hVXtraMfWgcfSvxY5a6DiioHa
	Odw==
X-Received: from ejqk20.prod.google.com ([2002:a17:906:5794:b0:c55:9173:2d09])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3f96:b0:c55:8af2:d1d5
 with SMTP id a640c23a62f3a-c55d1209954mr259303666b.39.1797017921353; Fri, 11
 Dec 2026 11:38:41 -0800 (PST)
Date: Fri, 11 Dec 2026 20:38:28 +0100
In-Reply-To: <20261211-mm-dedupe-init-on-free-v1-0-5cbb12ae5325@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mm-dedupe-init-on-free-v1-0-5cbb12ae5325@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-dedupe-init-on-free-v1-1-5cbb12ae5325@google.com>
Subject: [PATCH 1/2] mm: Fix user_alloc_needs_zeroing() comment & flow
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Alexander Potapenko <glider@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Barry Song <baohua@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Hugh Dickins <hughd@google.com>, Kees Cook <kees@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Samridh <samridh@modal.com>, Usama Arif <usama.arif@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ujkuaa9mowq68zx1bup4arkxbacedh53
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CFF6E40004
X-Rspamd-Server: rspam01
X-HE-Tag: 1797017922-750535
X-HE-Meta: U2FsdGVkX18451uY2ZFurlTHrNMM1R6BQHv/BO1PkJtHPKrEpjU7YBuYrnOmvSCJ5XsHTKwRaWbQfSENdc5fr600cFclfws4SkY+Ee48LgQySf2paU1aWfsnN8w0ZiA43cjYTKGLrWnJUtsKOlC/iseWBTaLxbUHCmGdQePZg7iwuvaJI4n4ZM6l05q/BIMzPhMwhBGsw+jFMXDoPWzxTpX+E831xfuenWfa3dNdg6hfQqlbi1IYosLNynclR8KVQxYD8B4kcHs8t4wIl1LPL7f+Xxx50vEX8jiXA6YeLmLuKidg+JaQUH64DczyGRkRB7OvjcpJr7Gaexke1UILeR0PWaG2rM7D7Pd/d2NX5+NMQlnksOiLFVZcBL3IaO0ogOAjo0mpJ4vLh75ofGqV6nL30nfCzs0vXVnY1DjoEtgbXI/Pc/+L23KUpZTjNqlaDSviQe0lA1C0bOIkhvonZEJ6JKNdWoksdltvQhrUywwW7VZi0GQJZjddN+yjxcAk+/+ggOCvAj6VIuSk1hgX18nZ8igxRCJrPPJj+gUV3dmDJ+iooIuEHcdy/rqKTimEV7upssPQmYNkXNvvOE0kNBkLdVgBQzJWS53EdBATXf6zYUhnP/wy3D4m+ZvI9OKeuZy68aML5wYAo1NhOQm/uzebZtsnVT/VBe+9rGIvM2sUFOS7C1ALbEdJbgykKgrFxMVpKniWQv2mp5gTE9m0bBVe+P9KlhIY/St2fkNCjgHfgHVn0GfKzoK+jtSemqawCyCyZYc/PRPuR1lYEutpf2glNH5yOYpRrEam92YRh3xCKijuHi1LwWXP2O1NcXz4gOHKs6bBWy/HxiETYVV+UaGwCvzU8kaARpY5Y4EI3u8PQT7E5nnOryt7rQ+5qCZ1YEiCn5p8aL7hDqSkYq3obGuA1YSw1doWvYUgYIRvUALgUwj7JZnaum4cMVishZ1JmVlvu7MXOa80hKu/C3x
 13GsNiRT
 GlLJPdT97VkfVUuWwAgZutR8zVYEd8zeGfJ7jJqqLOv5C5rTtfU8g+DcHbK+VSgHTcTFbRYTkARPiwciqlujiOAjRfU1JbHJ7kUMBqNYELRiWhQWcVwdczh4XzmDTh5PhafTlOfKvmj4I28rxroxr0faaW2e3LPLb6qc8XaYxxcyylN+0/Gsz/qtm6J+0/2R2Jw4wpa78jkRkwIKhAelJguheUYg/AYxg4MkpToUlmtG8cqfVRDLe4P5WqSyysGA/3eFGwSOeYYmjAh9VYjej70nju7BQB6ZGYn7n4+W0qvtXDgsXC85z2dHgy5A+n5ThceXER20rAtOkja7OxsUt3aaHgRetr76mxOfh+KLe+GuIE6yQPFMGhGM1DWl7WVFIldJHtEL9VHF56TLMN0B9aNACAR+TNI0CPowplUD34udKa5Wcchn3Qv+/YxmirRdSWlERnUFN9C1/T4GaBDLVEz31MNnQeo2aquCUvf7A12xWcwgTO1pttrFrAfFu8A1pGZqb94reiCQHSGTiR21MSZT1GcyA6kG8qTi7deKK8KlZkykH9sD6pXbILQgVaPkPxolKETPWGWVbgQSxfQ5zZlnYo6tnolz7xpcbGQGyNuZjFe2d2RawvM4ZCOsl/iIoBO8OrhDWvriBl/LZYWc55YeN+6mjMlSQ/6n5kAk+/IZrfd66MmkP0mUEPyIzPaxyOwJd/940wKILr+h4kAwlLlDF+lTiN3KqYzhUiiWzZ4kTK/g0eq1aSf0D4WPQM2pY7jTS1qe98vGrb0mmzIilemxRGAncjbdGDj3feFiE+2GCnYxNuW4YHpuZXCIU9AIK6LOx1wxS5KNOKPl8YgpEvKaSoDMf36QOX9x2QrkFgRE0jLIMhG4/htfPFBAmHfif4ta0TKRAFFFsK3lFUrteysVdkt58HDucmZ3D5C2BR3FQBohH8BTC9+JpTigy4Yj79t7i
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The comment was introduced stale by commit c51a4f11e6d8 ("mm: use
clear_user_(high)page() for arch with special user folio handling"),
which referred to the polarity of alloc_zeroed(), the helper it was
replacing.

So fix the comment and split user_alloc_needs_zeroing() into its two
conceptually separate parts: either the user alloc needs zeroing because
of a hardware property (early return) or because of an allocator policy
(default return); no functional change intended.

Use want_init_on_alloc(0) instead of the open-coded equivalent.

This prepares for future changes to the helper.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/mm.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 3826e51b1bc5..f098b81f1d55 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5672,12 +5672,12 @@ static inline bool user_alloc_needs_zeroing(void)
 	/*
 	 * for user folios, arch with cache aliasing requires cache flush and
 	 * arc changes folio->flags to make icache coherent with dcache, so
-	 * always return false to make caller use
-	 * clear_user_page()/clear_user_highpage().
+	 * make callers use clear_user_page()/clear_user_highpage().
 	 */
-	return cpu_dcache_is_aliasing() || cpu_icache_is_aliasing() ||
-	       !static_branch_maybe(CONFIG_INIT_ON_ALLOC_DEFAULT_ON,
-				   &init_on_alloc);
+	if (cpu_dcache_is_aliasing() || cpu_icache_is_aliasing())
+		return true;
+
+	return !want_init_on_alloc(0);
 }
=20
 int arch_get_shadow_stack_status(struct task_struct *t, unsigned long __us=
er *status);

--=20
2.56.1.987.g2ec0ab4260-goog


