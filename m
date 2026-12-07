Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C673606A33B
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O1BwWS5s
Received: by kanga.kvack.org (Postfix)
	id 148526B05B8; Mon,  7 Dec 2026 08:38:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 120B96B05B9; Mon,  7 Dec 2026 08:38:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0366D6B05BA; Mon,  7 Dec 2026 08:38:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 789C36B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:38:16 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E2815A86CD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:15 +0000 (UTC)
X-FDA: 85517290950.23.53B6380
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	by imf08.hostedemail.com (Postfix) with ESMTP id 14F5C16000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:13 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=O1BwWS5s;
	spf=none (imf08.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.48) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650694;
	b=DshMBk8rJvhTU1zOhQvLALCAtwFM0flZjJUVgAkpJvhKkRE+9GZnNBUh2l0AMDoltnfLOd
	tn3Ce0LlmH3YFUlrT/Zs94jmj++RKRO6WQtm+F1EuxrIeyXAd4Jtomv70nz2JVhHHRzXM4
	XlNQLF1DfaAFziHbkdUpqNIvQtqIk3E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650694;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kkY2GNiiDeEVC9Tqszs3s3sEMkdxRzo/Lpes8GdTcyY=;
	b=qcEeeRn+Q00aFFJpAXZsp6bWRI1S7+Uh7hQO216w8Fl1K+d61NhBIUxfErUYN3X5QwWORY
	i5VPhrm9i0gIhA2y95L1hHiJUZCCuRg6xf0EigPpJuFy7zTl/FXDQ022umXDazhiMyzMUI
	MpZKb/eJtvxEIOn7hHS71iJiqa3CgaU=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=O1BwWS5s;
	spf=none (imf08.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.48) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso21672635e9.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 05:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650693; x=1797255493; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkY2GNiiDeEVC9Tqszs3s3sEMkdxRzo/Lpes8GdTcyY=;
        b=O1BwWS5s0dJ6aIa4AD5JsSi0i5LPHTMYjGZ70Artp6KIXQ31LeOiFd4QI9xbpT+ONn
         nLqXO7y4fXVwIBDeMjqVclS55Ky0AxkpLdwKOHpswaCrH5Rn65v807JrwjvHcDcUDhZJ
         dDFbeUiFud7/Sp8eUwGb83ie2r4fx4VIpGIplaOBtc6Bv/RRlyHNiaRi0dFj3mwakMMd
         y2ili0SBYsdlxnpBmFr4XqKPtyHA1dSPfjedTi0w6p+mGJiioORQUICbjzX3Zfo2eAl6
         lhVoMTWMadtVZv0Tfka0rkqbAYVAJQm9X/xd4RQj5oTrtCaf9j8j7AsEZHhZhoIylmEL
         Pxgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650693; x=1797255493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kkY2GNiiDeEVC9Tqszs3s3sEMkdxRzo/Lpes8GdTcyY=;
        b=VE4zXqtXcI+SPhXty1CvdSBaCcJhH58/2Q3wp8hEz3UqH3BLn/4ssNc/Z0GFoQ6vOH
         H0+ZTAn7TL1DmlHSxN6D/6N9jqBGBHkTZnL/QJ7Xgsj1GYGUDU7bgaGJhGyEgNAyBZAS
         oUPfNMAW0EyELFJL8zLKqPGxITyDmz+zOfAwqcdgPhavPIrq+6mdlBI00qNp88YjYCaf
         qFx6QWFCSGXqn5EDgsubKNaPV33HBjCwBYIl7R0PK+r2ESj9H/PE5TPC6QNHUbfQS9PH
         tokNU4PJ5nOKLs9sTXztVstwCsphniLiZFIepPoZCWIjOQ5FwPnNBS2kK+GRnSKy2zfH
         k51A==
X-Forwarded-Encrypted: i=1; AL+hErHrnpDXSZWdiDj7hRYLKcpxM06yO1MrpO8uFHoI9VuITrFYGWyi4+AgEu5w6F3WoqFtK1G95t4pBA==@kvack.org
X-Gm-Message-State: APuU4Z9QSX5OfJvMF1feUG2Sq/qA8QAV+e1baGp067A858n9tmpMeI2H
	KTUHd+JT9cd1/cMAW0Frs10fuaSZWywHjPIX6Ng9sMymiH/Ye4KHSTysKgBbQIiThc0=
X-Gm-Gg: AZFdTZcymBdDVUkRQD2WBpQFb6TMJF9ul0vTL/6W/YpMh0GDS/kJJcrkBy1UxvihtJq
	TW2Yp32eziEtC2RhcIrDY9r6ydDRaiyFUqHPgVGLfJB9gNeR9I62ty8jTpLJH/NvJ7Tcq3Bt1sk
	Vw1jjpCVUOY/n6zEg6qSWab0NeFzqRYiSXXp8/eehJeCMqrosu8MPmAKcHAPzK3VZN2C/g3SehH
	BFwEEJttoLXAJ0GSNrAgxprzZWG1XDMsjLh4vTavdgCAbTg/r4D9zfUo/3SJyOGvo1Kkv+MXZCi
	FmixNsravRuAtSWL3VrNcZIO/m+VpDl9mAHFPR6RBJ57ryqcUOzDKtuJvYPo2pFu66CaVyZn26+
	LlHKoghI8stUUKvPOIwbQsgeJ36eJRIi5qkafG4eab+B88jV27LSXbTqfb9diOmoEfCsrN4WR3I
	S91O8wVgBTmY+XXpcI+zlYipOsarH9YXcawrS3hD6R8R/k2OFlPy/F02ESD8yTOIZREVJfLwLB6
	cQ/RNv3QruRg/KLE0VsXarXNLOsb+wGVcDkDOpcPEG3fx3YM6S86z8+0jvR2l9eS6cHalyOFH0C
	ZpGvQPj2L/vMUogT0GU309dR+LsWEEM=
X-Received: by 2002:a05:600c:4e56:b0:4bb:fb13:9ba7 with SMTP id 5b1f17b1804b1-4bbfb139c57mr78263075e9.7.1796650692565;
        Mon, 07 Dec 2026 05:38:12 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:11 -0800 (PST)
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
Subject: [PATCH v5 01/10] drm/locking: Zero the contended lock backtrace buffer
Date: Mon,  7 Dec 2026 13:37:58 +0000
Message-ID: <20261207133807.3175503-2-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: na41sxqz75aetbio98s5snwjmc1zpwiu
X-Rspam-User:
X-Rspamd-Queue-Id: 14F5C16000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796650693-323537
X-HE-Meta: U2FsdGVkX1/qgHo3v0uK3XZH6Xeb8O1Nv+djHubaIoEPuDXKDGhJkzqWSO1h5S7e0qL64lbSWpPUuJl0danGI8Gh26hf6RouJqz9u6dDD+ClsIo0dQfgehenDuiCH3JVcD1eX5ELNgqK21rM4s/mbGkoqZThvtv6YkrSmeEe0qZ2/s+F2GhHqdMIUeP1VkwA3UtYESBcpX19J5bhtrkif/VHTWr8CW5ER8wRn8dEu28wJT4QgV5iWiEe+D4uH4sFCFquX8nbiymm691jOQf5OdT6X0o0LfM5+6o5tH69jf0/AUUDFbuHUdyh2ey6zRe1ha9gqTYGHevM1n/R8sS3S9RBsBwZyvKjkWn3xfpUll2jmfNXldnAx8tJZEWhbHsF2922lt7WYxp3jAXIYNKRrWZZQ5hhy/JJBu7SsnbsuwVXPDKaELLV9cdnsusbJdcX+gOJeiG4xQn/pb7EmDhhaa3hLH1L7y7MdajRszWfefKoMX763JR3Lj9vo2yRApqxXdB3XL+rZ3IZ+am2p21eMsotneOY7JDsXpFTZSt/0nXgrtZ53HfkdNA4e9QJSAdfgRk2FfoHkP0RtUH8qRlOjtwvUWcEdjoNB0ugx/5WUQNLu4ldxF0Q2P2/+kwK1PjMD/pBz6N+UIsNlSH0kDFcnApYbXZygwyJTmIC3qJGEStxYFn73CQqUFC1QC9fr/WRo0N1h/SLQ4b0CxsuKh0RWaML2yWrHoF7ZDpc1qQHUDD4doNicBijDFMgIMKjphGroBkgsm5BKGtl6MnGZa+9wE13I8FAEusOG1m6UdgTCHFbpsu7eFMq6aAq27gZfhxLrmMYwr9eyOIl15zUQi7K/+QQYyN/XA5XPveP2vYoeJJXJOcCGLiQNd28sNIX9iPzU38zGEVUN97bt8W5AMZ67uVKuto8RKnRWdKvDi+DIEtFQGMJbhT8nHsmkG6PpK5IASFQKc7qO5ejqVsz4Zl
 D1WRQA7H
 AOwqAFtQI40F82pYd/rnRqWCKqv0EGmkcwi4j3ycZQI337Z/RtfFa7E0VuqiRzVkE6tJ985mgeU4UX20GDT5iZVijnrxGnXMyjbBaOPi+gV9tOzO8uAghn4mzW3WI7I6OKmR0cvW8QxaYe8/y82NJQW/66Ic0vXsp1DhHx0sn3HRKs/pg7fYiDWo+1e0fssQPt/4PvDI64N8qh9+W1bTbOZkHVKs+hFc8JbLnwCcn7lpfUbWo3dc2/xkthhKqVDRtlY2Yudx2e0Bj80i96bfyt3mCFHHXSL+m6N08yIXssauPX3jsNG+S1jZqVVNgBZA+B3hU/vH9FRB+sdFn6pr/uTrJjOhtZtf2SVx3/1h5G7Wd4es4Lq+/oMOpMioZ+qucAV+W+MDgYAkaUj8C8PJW5/iviS5eZnAqAvBxnBtFc3g3+kmGzQpsndW0AgI5u1w+tAmCL4I5a54HiIR0Bs2ucWgV7CQtZkyqTtUeAXum/6BQNR5keoQNywtIov1tl6f22scEqsdzA3VruBQgEU7AJp7t8i34aho+Pr5B6rsZXoqR0nc7mO8HK7PVZaskmuXw3Hu2zf09wMriQTT5gEfGODNbwuDYeSHi0K3XQ9LL6cShhjZKNYxAvXxkfc/0lYJChZByXKxSq1JxTXa+dPeWRPdVWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Fleming <mfleming@cloudflare.com>

__drm_stack_depot_print() prints its buffer with %s. If the GFP_NOWAIT
stack depot save failed, the handle is 0, nothing is written to the
buffer and drm_printf() prints uninitialized memory.

Allocate the buffer with kzalloc() so a missing trace prints as an
empty string.

Fixes: cd06ab2fd48f ("drm/locking: add backtrace for locking contended locks without backoff")
Reported-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 drivers/gpu/drm/drm_modeset_lock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_modeset_lock.c b/drivers/gpu/drm/drm_modeset_lock.c
index e14814c30d8c..c8efa89c69da 100644
--- a/drivers/gpu/drm/drm_modeset_lock.c
+++ b/drivers/gpu/drm/drm_modeset_lock.c
@@ -98,7 +98,7 @@ static void __drm_stack_depot_print(depot_stack_handle_t stack_depot)
 	unsigned int nr_entries;
 	char *buf;
 
-	buf = kmalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
+	buf = kzalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
 	if (!buf)
 		return;
 
-- 
2.43.0


