Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67E2D606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U/97J+sR
Received: by kanga.kvack.org (Postfix)
	id 4BDF86B05BE; Fri, 11 Dec 2026 14:05:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49C3E6B05BF; Fri, 11 Dec 2026 14:05:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 35D976B05C0; Fri, 11 Dec 2026 14:05:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 062436B05BE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:05:04 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 863D840B6F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:04 +0000 (UTC)
X-FDA: 85532629728.19.F056E8B
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by imf18.hostedemail.com (Postfix) with ESMTP id C2B2F1C001A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:02 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="U/97J+sR";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of 3XUkcawUKCMAvzuyomuumrk.iusrot03-ssq1giq.uxm@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3XUkcawUKCMAvzuyomuumrk.iusrot03-ssq1giq.uxm@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797015902;
	b=uWoMiSzE5Lbo2me00NGxQl0haoHc1yeoP6IbeWt3vmid19zY/40blfIJUbWklDfVab8hpQ
	M2FSGtAM+IHSRL8w0c4yk04PTn9j0SwTGuX5P/M6E+dObS1HOcZ1RqOmgSBPnHjrXPmNg9
	fdmJvOjH9/8UXYJ0+xv/m9tmxn0Q8JE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015902;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bDLvLnl8SFT+h9HrfzD/wS43bT/s9MVfpbb8UHcW1hc=;
	b=8b5uDoKzy0a2GN5ufKEc+TLJYzhrtLTba/6cXQHwv+/tcUIUNlyubrQfKF5a/DF4Y/CxGp
	BgPQgSmTinsWQIkkTzMxgRixfQOuEicp7ke4V2PH/i3SVxb6RFrb2jqF1jEWs6NGl7BECR
	o6AhsS66DFx2LYmvgA9ulAShpmzfn2g=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="U/97J+sR";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of 3XUkcawUKCMAvzuyomuumrk.iusrot03-ssq1giq.uxm@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3XUkcawUKCMAvzuyomuumrk.iusrot03-ssq1giq.uxm@flex--ptosi.bounces.google.com
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c525afa7494so94960266b.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015901; x=1797620701; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bDLvLnl8SFT+h9HrfzD/wS43bT/s9MVfpbb8UHcW1hc=;
        b=U/97J+sRk2O8cjw8EHQ2Yz0AP/M3IY5NneWgGIz9VENXa+aDTa3Ws5JhO8I9PImOBm
         2x9oMorLoUFpl34R0TuVsHIjJOF6iVz7gAksxTzZcbQ9G2NYZv8ukJylm4HY9S1fWDIN
         1OVBjLhV/Kg+mU1xDE/OnCwCR6dxFHUtJYYxurdK/83oGjPfNwwO4LAatsnLh33vacJw
         PCaC3gq2QLivTsNUQgF7hQXl7dHjJRcdCg5pzc+fy3f7DaSFSkF1NIybNdg/jHrNBcBO
         gdd3p8G4/jIFuedL7lrxSlzkUO2tnIF1BsPb4L9UlmNH54W6/UVlhJaN0Wy5kwxVW7B8
         cUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015901; x=1797620701;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bDLvLnl8SFT+h9HrfzD/wS43bT/s9MVfpbb8UHcW1hc=;
        b=L1V7mlkDqdav9HP+GqkoZpIXbx6PHjwNrI9kyrfdL3YncdPgFodnkLiqchA0DMXPZr
         2bLsORhghN1RsInCpgK3AUOA4R+inesxZS8JsKIXTgoQVwGjvC6mVLIr30gXysP+vuYA
         3Ujq8hKsYOVJa87wzazessvK+vbFecyrSoqEDphUXjQEIl9k0915vcFc3SDPe5bImTQd
         WVLbtzvvGCxfV7Xy1i+dCaatFpv/TLMAS2K1YdV6eRunRGJNBhNDE1iJPGDHUP9G9T7t
         gfvMwkX8mFS0oIafZOf0sfadeyx/zhwdWXH3SqPHsdwWACqAjtDwHnKDv09o8abFSvjp
         8moQ==
X-Forwarded-Encrypted: i=1; AL+hErHjNHMtwA9nhD7EyOe7xiddGXrq5MySXXXhmRF4fFJkxznybR12qnbBnJpCsk0btsM4iYGbL9aZDw==@kvack.org
X-Gm-Message-State: AB4q+uGQLV8CJ1wwRjYrGCzLYGD7/0uN1hIG0MhtoZYQkU4T0fV8Ivcj
	osCjri75Nti+CoRyroCxewZlgmct/AznCnxLuCRnNIBlAokGEp/QURj202VPk9ZQYOeBADpNRuW
	qbA==
X-Received: from ejdai4-n1.prod.google.com ([2002:a17:907:e144:10b0:c2d:c9e0:1b5a])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:1609:b0:c55:8fff:b92b
 with SMTP id a640c23a62f3a-c55d1170919mr306010266b.37.1797015901174; Fri, 11
 Dec 2026 11:05:01 -0800 (PST)
Date: Fri, 11 Dec 2026 20:04:54 +0100
In-Reply-To: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-unpoison-vmalloc-v1-2-ed7a0adbd1cd@google.com>
Subject: [PATCH 2/5] mm/vmalloc: introduce should_skip_vmalloc_kasan()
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
X-Stat-Signature: 8mpi8dkj64mmh98q3pas9cqrzebq4jgw
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C2B2F1C001A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797015902-70822
X-HE-Meta: U2FsdGVkX1/741LS7C3OXzSD4omt/wruIKgX/TRwlrOSHWj296wE9GNxLxPr3Bho73lT+PLPxNcUBYgS9dKJGeYnlK7hUTSB+/fnyN9whOcPSdV+c6bu8ZdJ52kc+ELB1F8QyOVIkBNn6EXTOw8dRy1mcIrCCPLEWV8K3kAZvsucDigqYsdq0DZk7lopYny+UF7mhHCW7pLRnUZziqTZDc/uXVFKZb0847pEVaoxJwIsiDv8241LDCrP9o+J8U6J8uvHWcJjiGNI6oqrJrZl+Ef/XyrQRJJQjBNj+TwDv3058bKFKbceifBCe9F/GCZoEpOPM6lFLnTUifwsmIOG8Uid9mjAXNbC8KdlAQEoWabp/eEzwoGHy9u594O06htPyAAjEYA72ESZo+CYFAnMRTdO63+TyCtuPeyUCiQZiF4AYD/X9EdgAFOzW9oXNi/Bj6ytslschBHuK8psNhp/7725IoyGCvxO1hr9MfEcqR2FoG8FwMMY+p7L+Vg9+cE+0XjFmJ43Z85ufDK6YYZTY+5RdMQDjOTrof0gTDzvE0DrmCOA1+LXDjPwZATUTFMianDQ/46JuAbw5wXSAYt32SCHOk50DoruvOptEc3nosu+jnIr1123WDHYUFwOEDJU/QyxO/ddrWeNUemCz6x7x8BY/Rc2Y350f3aGjeD6slLa5hw64geBFrKdQVJKVnJUoKXKJ1JN6kt/PEOFhhxdEMwtwekkG4T9WcmtPu1YtX91s1PVJwThFNoqhIoazUzfQaaaGn4baZ0f7iqmeHlQn7G+HXQ8IIvafh8yqF/0uw/DPH4aECfMf3ua9bFbPeLepyommrJa/vjrCF7gR6sJUcEvJtjhsWwRKbg8FAP7WbPP9tJzpID++sDryVuS3clYavv/5WFDxjLCyO56jBDYQNyOQH6JD2pgngxbNraAt84TvfdIZBfNB1sf3/PmV6wbyxpf3NibZ/CNeKiJ/t3
 ll+Nxret
 2Uzqm0ofILfbHNmz5xYJChXFVV4lEc1lcLHTkciWM3XrgTjL6hcqKmH3bNYHI6g6qve02bWkJ2hjkdthkTXRyqAQ6Qb43YqeLR5AER2WYmP3UZMl5onIEgtA7esboawIsyuAX84WWwjahnDnY3n1QRbBR4H4ZaX8PrbGEWYVQmpiOAAbf2gGdKp0QkxiPvSp/fxKrPPq5mz2YOY6FBrXvjqgLj2bZi0K0Oqn4i7BlYAHJqfWhHIPo1TlMyuDLGvZqSkDI+uoV5PLPepUXpWyYfD3x2aY8VCoC8NZt5Km7DH3PIXlHq+tIHEU0lfhylMrkCPP4BBUwPFYarPwP9aY9E2vGwHoLv4+ZUH+95KBrhkdTm2jlCy6p1UUG7fTD2kyCqoKGIxsZZpjMCmdbq/i7cD+ZVImy5V8vqJ7eO01hfdHCjYf71V70IpPKvjO1wkc/wUCwtYuP87Ahg4lFUK9ve220F+Czpt5wfn3LoPB/ANhEjk+dckYREvG+AY3/UlPtz+dXqJ1jYIHigOLSfGZo+9fx/aSRamwkneH0SQh3oSQruk1s7u4UKDhYFyRH94etlt54qFTI4iyskeNacNKQagNXnDvkU4pYBHIYOhp3MoA9DdwdllN8OCs/AkjPh6/NZw1+tu7XQ0/2WWh/wcUKi62/iIHvT9i0zAsST7uLvmKvToRxHODbiVI61i5RIgAShyPl6FL6xh3AG0PQE3OFqhqHNXak3Sc+tMR+VcFwcNqMZJKYFOpvKZTAtmo+XfQtffwezo2aj439ClkpANEO6kcDAj09ztFbS53rfhD1qVP9WcXnUv7l9H9V9YCGBBBF42DVMtjXm2jDORcqycowUSTlFmwPFMvRuFHTIncFlWqdV0fAkucSZELkghgbK9kfJmEvrwlQGB9MUGCnEEB8L5cOIQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extract a helper similar to should_skip_kasan_unpoison() for vmalloc.

Note that __GFP_SKIP_KASAN is 0 when !IS_ENABLED(KASAN_HW_TAGS), such
that the way skip_vmalloc_kasan is computed checks that HW_TAGS is
not disabled twice (once in kasan_hw_tags_enabled(), second in the mask)
which can be simplified to kasan_enabled() and the GFP flag check. This
future-proofs the helper for a hypothetical decoupling of KASAN_HW_TAGS
from __GFP_SKIP_KASAN.

Furthermore, as "hw_tags_enabled() && !skip_vmalloc_kasan" i.e.

  hw_tags_enabled() && !(hw_tags_enabled() && (gfp & __GFP_SKIP_KASAN))

is equivalent to

  hw_tags_enabled() && !(gfp & __GFP_SKIP_KASAN)

which expands into

  IS_ENABLED(HW_TAGS) && kasan_enabled() && !(gfp & __GFP_SKIP_KASAN)

so simplify the expression with our new helper, since it is the inverse
of those last two operands; no functional change.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/vmalloc.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index d4bac018571f..941787791d09 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4196,6 +4196,14 @@ static gfp_t vmalloc_fix_flags(gfp_t flags)
 	return flags;
 }
=20
+static inline bool should_skip_vmalloc_kasan(gfp_t flags)
+{
+	if (!kasan_enabled())
+		return true;
+
+	return flags & __GFP_SKIP_KASAN;
+}
+
 /**
  * __vmalloc_node_range - allocate virtually contiguous memory
  * @size:		  allocation size
@@ -4247,7 +4255,7 @@ void *__vmalloc_node_range_noprof(unsigned long size,=
 unsigned long align,
 	kasan_vmalloc_flags_t kasan_flags =3D KASAN_VMALLOC_NONE;
 	unsigned long original_align =3D align;
 	unsigned int shift =3D PAGE_SHIFT;
-	bool skip_vmalloc_kasan =3D kasan_hw_tags_enabled() && (gfp_mask & __GFP_=
SKIP_KASAN);
+	bool skip_vmalloc_kasan =3D should_skip_vmalloc_kasan(gfp_mask);
=20
 	if (WARN_ON_ONCE(!size))
 		return NULL;
@@ -4299,7 +4307,7 @@ void *__vmalloc_node_range_noprof(unsigned long size,=
 unsigned long align,
 	 * kasan_unpoison_vmalloc().
 	 */
 	if (pgprot_val(prot) =3D=3D pgprot_val(PAGE_KERNEL)) {
-		if (kasan_hw_tags_enabled() && !skip_vmalloc_kasan) {
+		if (IS_ENABLED(CONFIG_KASAN_HW_TAGS) && !skip_vmalloc_kasan) {
 			/*
 			 * Modify protection bits to allow tagging.
 			 * This must be done before mapping.

--=20
2.56.1.987.g2ec0ab4260-goog


