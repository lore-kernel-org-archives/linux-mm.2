Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F3A2606A33D
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HS9UNzOq
Received: by kanga.kvack.org (Postfix)
	id 230B06B05C1; Tue, 22 Dec 2026 11:25:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 193CF6B05C2; Tue, 22 Dec 2026 11:25:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 035826B05C3; Tue, 22 Dec 2026 11:25:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B27316B05C1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:25:09 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 30797140375
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:09 +0000 (UTC)
X-FDA: 85572143538.21.E4ABC17
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf21.hostedemail.com (Postfix) with ESMTP id 4F42F1C001C
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:07 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=HS9UNzOq;
	dmarc=none;
	spf=none (imf21.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.54) smtp.mailfrom=matt@readmodwrite.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956707;
	b=Doko/s4WjxhTW6PxOOSpVB++gYkObEjXt68c+onOu0XiV1vzET1ETwt9lcrpGLdpqfb3NG
	zkoWxjke0CvOqFDq3Ojq/MCCH17SrPpFAvSmnW6tVe+07gQTAY7akWc0m6CHm5xe9SE9yv
	SKIylz6DO5rdPVp9jRwi5FBPeU8WwuI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956707;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IPIgGCGkZsUomVZyozP+7IfyzuH5mtMUlIWom0R/4y8=;
	b=SdrjcKMydABLvpvIsyn54HGqf5T8NSY4qy7cTPUJaWrVL34+gF96afViaK7A+dqKvXCOx8
	HJSyMD1IXjvY+uxOenZbbantuFE1xm/ltFjTDWrwUF8Lw9T0x03bNscID+DDNQh108xlHO
	AR7glPjON7Hell7M+OpH1KkRGKzHaVY=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=HS9UNzOq;
	dmarc=none;
	spf=none (imf21.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.54) smtp.mailfrom=matt@readmodwrite.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso619391f8f.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956705; x=1798561505; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPIgGCGkZsUomVZyozP+7IfyzuH5mtMUlIWom0R/4y8=;
        b=HS9UNzOqJZRYJwS41ychx0enku0PTEoQWXrJ+cEmAQvTAESWYpuKH+N4fJRruFePV0
         ZJIpsatHgt8tijpmbwBYylQDPa08kV7kncqr1Mf5Hayo1un9sym2sDuv/B8NOLNxnhwp
         hJqL84unFxYso0BLxFOMyOyfrXPOBwuSlF4VsiGWwogrg9LCwe6GggN/x3Calji8UWMB
         FCUKbperrvBqXQVA9JE6NszT/UaZfW5tWsvkd5K4AYFP9Bfm9+/tvXVCRZpY0HizOTtj
         egP7/1e7qJJBic5Q9kGUdKaBJUbe/H3TvWx76vmVlICYgsEA4Yil0NtA+pXWYx6zkLUF
         53Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956705; x=1798561505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IPIgGCGkZsUomVZyozP+7IfyzuH5mtMUlIWom0R/4y8=;
        b=bGKUsajUyTcdir+5hpgvqSz8D6kcOrbnyaLnMfa3LHAAQ4sUh0TULoX5bh8N5Rh5B9
         6OSnhkmudeq5V3YoKXHTCwOeyzpEpUDlNtdoJnr9T5tnQdtN/8TWXYhXPv30KYbdz3Yb
         Bx7FExySKnP10Ecr92dd+8n1ChDWV25esJBFl81UEYa9pGZIgWtT3JnJNSoAbE2k7aa0
         9VNh5YB4kB2xedPlpy4OAgpGs39zfx4BkW/pen5hkVBuCnuBLT+HEN4ZrbyVARxgs0CI
         dVrv0M+dsTHHen7URphw5lpS6FjWP3Y3ymyJavfXODiFJ0rDMnRu3lsyIqUzVXwa7rSK
         044g==
X-Forwarded-Encrypted: i=1; AL+hErGjkAZDOu86MvDaKzQ2suZPNy4044oRSWODn7CuYyG/QWgGLtx1PGHMZ5FUNV0RvcKi3dQm/GJo9Q==@kvack.org
X-Gm-Message-State: AB4q+uGBa+YTDMFTZN+fEhJtDGYapd9Cd9XvTyLqUXapqNNApnVBezME
	ENPwOaqCY9bUcWRVBsOTs7psHjgIHGNa4RVIl8DJpdpZca7G67sHLrxB5y0KxWdLUR8=
X-Gm-Gg: AZFdTZdtR8NDzc4L02cllFfwdC9Xh11kMoCXKdOkdp8Aoc3DpUVdSMIDJtDF3EYmfkr
	gZVNP04xZenuZaob+/Y2DDmnzzMkIm4nZ1qi71RE9hjG6OlTtMU96xnQLddOmlAhj/GKZSLWxAs
	s5WOJdFToQQ4E0jAXPeHBYJ/rrgr10owOeHMAuRlqR+JsCah3yMjbZIqA1+7gYmrwCWT7yXztCH
	y8UOwVRWfXmEJgDlYPsEaKTGmU/2E//WHZ55NMWUfbBOox1fy1gCETE/B8oloCU5TZcjkoRRYcP
	mwZx/Lz6R3i0MRmsiSH7YEA2R17l513OdAw5HP6MYoji4QE1WaRBv9+CNTDlugo6TzwG4RvXHSt
	m1lKjZ0LTBou7NpRSw/7M90+x7BKkeXftTW+ZDag2NcXbWDEN7xPuZyLJLVVlkA1XyOxOrKRQXs
	w1ijgQFUvvOXermmgsLAPFszbFuFtS3kzejoEGZ9clVRhTVf/sttzs1/IYqmqmmHcsgvWc4mjyn
	ZuKyDw27pnt9y013xy9X6INIbTjK8KBJHs4/hGiWzk4wrQXTQ0G0UwYdboPtCfa4hULu20ClxgQ
	4DbPaqGw908sJtT4MrKVgu5iJUkeHMBp1nDS3hf0pDLkFpTuxoidsxL2VHEJmcOysE/JyUTt2Hv
	w/kA9MJiwt445hTXhollbk0s=
X-Received: by 2002:a05:6000:40c9:b0:4ef:f7c7:a3ff with SMTP id ffacd0b85a97d-4f00dbfcee7mr4518629f8f.20.1797956705343;
        Tue, 22 Dec 2026 08:25:05 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:04 -0800 (PST)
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
Subject: [PATCH v6 07/10] mm/page_owner: Read stack traces with stack_depot_fetch_into()
Date: Tue, 22 Dec 2026 16:24:48 +0000
Message-ID: <20261222162451.986282-8-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4F42F1C001C
X-Stat-Signature: hpj5d96fddwusa54hk379sk7dqd4hy7a
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797956707-65093
X-HE-Meta: U2FsdGVkX1/Nas9deTW53NgbSq6ydXzDgLaZ90NIKJ2xsU439Drto0SdBXcJ/sxAqvUSrcAkSGxr8V/knTl4OhOEl7mqgS/3aqWbxV1n9dYePDSrdUxpVrrNv4SlPaOd6/Sho+j5PDp/O7Gm+6NyeaM4if3epHIjnom+6/XfIPp6jJ+vf670C7TO/Fn3YnO8IPDPJrTlRi20EZgh1jeYQz+hffhdlqrI/CAaZb/MjJrVincF89pRLcPiy6mFrp5m/0d7MWw6GWrFQfV7qMX64RpUTATyevlzFtCFtnhdAiKk7ln/BGgKN85hkS4tNiuC2lyOHMjQ02HgOqgZnTn7vnq3pKEiq4cfHYt0BnwAMVaPb1OsX/qC3347QTqaNpNJyO4N90i6IsOR3B9efIsLesDaBcyOFtLz09LnMPsbLa9BH4kgZBk2VI+x6K2MqyDRErb2Zkf5ek5/j/H53yopHTdN2DFS82b8ERxXOMUUfPXUlOgrciydC0dKfES39uwkX3lK8EdevHMLBzoQPa+ZE6/0EEOAeGLLCgxxkMZy8wOEF/iYRRcAhxajcWCoYO8Ka0obm1pVGimbkb9oa5YRFt1aWywQeLcqP1e9ZGw7wubQ3PICWUOrpIwZV0p9GOUaJvSIMKmvCacsPmMmyBptbmZAEsHONoNpRghvAfCtm+/VBkep2oAZMBNkAlBTellOIsym7702rvlAJvrRynvuV4A6QVJZvSGjm506wVGETQCrQM/yZDH6aF1Mz5enRKYhokZpY/uO/R517XInJvCSb5Bi7Hcm7ZgdhhPvTli1JTVVkt42ZP7Bzy3gHA2MzmeJK9xSErZUaWhEiU1C2dTz4wRNZSzabKhMbmK4/G1K8GKiSXCxAaOoQrld4UwivpLSqJgTLgbRuaV8qXBzlTjgxCh7v4e2o44HWOm5G8tjRFBBpHtImJMhckkxOgGXWTepYexhzfP7Hm4FgWgegtx
 qZ57D/J9
 kTIVDIt+ga+B4+/0Xr9GMKB1Zl6MFpxwVZ2dWHaGBcc+bMlaH1Ejk6KiVUk3L2J+qZzburrShV4ldz3DKKZOcSkcJ0fJikvutTPurN6o3m0H2qun5VGcUBaasa+MQOLEBfVwf4u6JmrsiJZlnY4SlxohjomU7Sh1R5KtmRfCHtbT/J9G5bww82rTM4bmkcYAik4WvAHCvbUxQh1qKTYMyq4v/+Rv/xt07SWlGNniGRqv8srdaqYGJdlDuWjjnZcKzNdINhhXxWJM6TLpaVKWKpR/Hszh0yPg2tsMIxVvO2k6n5VIevtHbKLb+8I46GmBVDv+EpoSxyPTWdThaZSGWgVRl5Uj3svbtROpEaqgbYUH/kUG9mVErIkw2WCAPTtubWn5sU7ccbL2Dxo86ba0J0CYG/Ms17iESek9OUoyl3UhEJaEapCLJ8RCH68pyYPbLOhwsfiV73tqs1pUcFYn4D7IjMlL3/uFxiv9kys/cIoI42JmpPUXjBgZhvbN8p9POOddE8fbvUTBAqjRH9/oMOTlksJRc6RopH/ekW7ISCPDJsoD3jzq+bsZrqqcPOk2569LUm6xa86rhy0vBo/6HYugAWa3LPKT88jItUS4lsL76rGSf/sknN0UwYfQ7J/Q2FzWT8ut075nRLt0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Fleming <mfleming@cloudflare.com>

stack_print() reads stack_record->entries directly. A later patch
stores compressed frames inside struct stack_record, so rather than
decompressing those frames let's use stack_depot_fetch_into().

Copy the trace with stack_depot_fetch_into() into a stack-local buffer
with PAGE_OWNER_STACK_DEPTH elements, which is the maximum number of
frames page_owner saves.

Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 mm/page_owner.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/page_owner.c b/mm/page_owner.c
index cfc31c92d7657..16429e70e00df 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -1068,8 +1068,8 @@ static int stack_print(struct seq_file *m, void *v)
 {
 	int i, nr_base_pages;
 	struct stack *stack = v;
-	unsigned long *entries;
-	unsigned long nr_entries;
+	unsigned long entries[PAGE_OWNER_STACK_DEPTH];
+	unsigned int nr_entries;
 	struct stack_record *stack_record = stack->stack_record;
 	struct stack_print_ctx *ctx = m->private;
 
@@ -1083,8 +1083,8 @@ static int stack_print(struct seq_file *m, void *v)
 		return 0;
 
 	if (ctx->flags & STACK_PRINT_FLAG_STACK) {
-		nr_entries = stack_record->size;
-		entries = stack_record->entries;
+		nr_entries = stack_depot_fetch_into(stack_record->handle.handle,
+						    entries, ARRAY_SIZE(entries));
 		for (i = 0; i < nr_entries; i++)
 			seq_printf(m, " %pS\n", (void *)entries[i]);
 	}
-- 
2.43.0


