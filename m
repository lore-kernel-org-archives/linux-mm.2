Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D459606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ey4ky7HU
Received: by kanga.kvack.org (Postfix)
	id 3D4D16B0609; Tue,  1 Dec 2026 11:53:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35EBB6B061B; Tue,  1 Dec 2026 11:53:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 275296B061F; Tue,  1 Dec 2026 11:53:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EF2746B0609
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:53:23 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 86CFA1A0E3E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:53:23 +0000 (UTC)
X-FDA: 85496009886.21.88DE3F6
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	by imf28.hostedemail.com (Postfix) with ESMTP id B348FC0016
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:53:21 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ey4ky7HU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.215.174 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144001;
	b=uSa7p1SnLH6yh79TFvIXuLBA9wXNLQlMvK1sXV5Cbv1v14RUv/r0P+NaTVq2RR6ZFQWQki
	1XX3sKmHq+nidGfIzMpSiQr8fwIJpgdgpon/cSxT4mfqEm4BstY2MDANKrUAHoEgAUEfqA
	J0ul3uItUG5Bm1agKFrmLIfIceikMvs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144001;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5cyQCGU9YdvRIg4aO4ZwhMJIDkbHURzQrbAJrBznHrY=;
	b=tE1EuwdaoC0omO69isq+ul1sdK3dpa2FAYmXlzIXZVV2FWOSVMTjNAJsjeQlraGKkqR17c
	jrJD+tXUAH37sf+pPlMYNZKEngc/MK3efJZLamp6v8aQWTkk/VVPM5kTV12xBpDTX6teMP
	Oq3QNWTqkNxOq2bXaiLYHrKOCkT73qo=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ey4ky7HU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.215.174 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso6839123a12.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144000; x=1796748800; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5cyQCGU9YdvRIg4aO4ZwhMJIDkbHURzQrbAJrBznHrY=;
        b=ey4ky7HUzXhoTLxZHlqMhQRPoimlvt0wgSWrOO/vtAWCdW8u9KAFCpR6GD66aLYA91
         yAny8peRKhplgdbWbr6OG/Nc/+G72mGWoqLCy4UgaDtOwd8qc8aiEpWAWB/9wl5KAN5Q
         ceMaTxN7TnDDOlrrnaDo9q1CgfNEuxibYza4YuoRhi2zR+bDauZG1Nnwh0kZ15SDEb94
         y3MIPpA3uFOopDvrumQ9BX/kVjN13XT7ns6ALJxEPdU8OOLeSU+F5cTf4Ze/DItptooN
         SlYV3xDle7pTW5itfJiwOREpr148V6wGIg73TwpzQqroOh/viYJz4eyGEO+kYY5isjHu
         V5Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144000; x=1796748800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5cyQCGU9YdvRIg4aO4ZwhMJIDkbHURzQrbAJrBznHrY=;
        b=dlrI+UPx5TCSWzxJmhKFlsqKZoG6QQLXSMrraFTc7zmoR28dNe2JD68gM3+4MUMD+T
         jLrY6c0XNKUCIvsmzl9Hwk9rl33m/o8fq9q2dVb2Y6hMmXF0hPqe9CYOxGz6hns3lH9g
         jNZBhjYl5/Rw9bsPq8+9md1VYYBwmOqyM1yo+ib0r4ehzFszA1BZbfVkJjHRlFH+g4uj
         HcV4WRS3jrWZNpjqLub0Yx6cM3TiTchxRw/5wpPG3i6bB4OyCKzAJiXEH+Zu1kcbefsA
         isQO7WSqr79wIituizjbEcGfWaCTV+f0BNpBDrcd0u2ZEU3EeCV5NVyDLAsVfjjFpwfv
         3EZg==
X-Forwarded-Encrypted: i=1; AL+hErGj9g6GegO6eD9KyL8SLCDzIK9Xk4nlyAzlrbPzb0Nff1L5ubtPpwxmmhYLxDynDhfZHePG9zEPmg==@kvack.org
X-Gm-Message-State: APuU4Z+YJrbgk/CaQ3Y2ZLoKP6d+xCWkx6JX8waWKIaekDTi6b4EXo23
	giXiXTWmf5hwa7mTF3bthUS7E7DbumgzZp+WaMaBrlMnFnuvwfZV1/x8
X-Gm-Gg: AZFdTZfu/hUz55Wog484UOU3E8D3b+BG774FT0HOb33hv4zjIldSqbv5vKxmN99wHDx
	ekDVNgLZN5EyX/Qgp924kgUi5mX4OErH7Yl2AlcGGMx3rzQw9CzOeQNV1Lj7KzQlg4tHS6pjv/T
	V+OwjABK4TXAmUgHokRUzOC6Z/CmGFqmI6uFBUQC6gbZdje302sY/O8pia88hx/CxeJY+jJxgF/
	yB/ZliJFWTINuUZ3QQI2hv3Dy4NbkO+fQ0tbCc3AM5qMdj20hxQH1JNfMG52CWUQbCTRU0xX15R
	bhBs72eFi52VNFGMpiSjNgTD9FJrn7+CXAUo8ExXco4QhDi50giHJOY54YL7R/jpJvMEsZe/SIN
	V+U+OaFvHL9KghIb8VXbKfNcUjZwcxE/SdwzLWDiAqkdJ83UvQsoO8Li9ykOhsetNyY5rMnPubl
	NO3PQnuYLVs8euPTHBY0DL0Opja5q4+h5BFVczMmsFw5eu+SZ4S66nP7GkCk2za07+PHS1iB7Qo
	X+kdEfqP3JnxenBT9DUwxiLfV25HvRpV3VyEuWls5USgXQUTNSMIX26MNhEqXnuRSGbD0C67Oqa
	i3hWVRLsPSLipDEnCIl9Pv3mwAd3cUNfcyzdLRpudSOK39E4v0bvGxBer+eX0sXNH6ns5DC4bA=
	=
X-Received: by 2002:a17:90b:3810:b0:3b0:9a13:c5d5 with SMTP id 98e67ed59e1d1-3b41c8fed56mr40813264a91.16.1796144000348;
        Tue, 01 Dec 2026 08:53:20 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm59558436a91.13.2026.12.01.08.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:19 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Danilo Krummrich <dakr@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
Date: Wed,  2 Dec 2026 01:52:51 +0900
Message-ID: <20261201165256.1286791-4-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201165256.1286791-1-ekffu200098@gmail.com>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6a4dpfy39qwk8pgkyb7qurtsostm6s4c
X-Rspam-User:
X-Rspamd-Queue-Id: B348FC0016
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796144001-511922
X-HE-Meta: U2FsdGVkX1+ebq/e8M26I/akLw28vlaETbevefeqGQroLOf0Ok2GhEOqadH849vnMl8QUlxm53UehFSCnMI7367YlPWhOM8R8/4p2afEQY4v6XeF54znk3bq1xCqk1IDfZ6G/wAYpyLj1wp89p8QqDdbzkXN0ZGyLK0gboFx+GBWmGippUd4P+1KTjd0ztsvtfflGE//WjgR/s4OKad7zOuEHH6F1yyV2eFJCXHDr4fyCHD2YWrJs4ZRLD0v6nfRcr7/7sivI2e7t+lKqpela6tSTb9gZja1nl1sIYkt6m7PeXU/oSHLjeJb4biPsnOoGHFehkcQMqAT0yQCfmL/sFTvsbY5xhEB0wXFK9tlagoBy9heRfRPNP2Gp5AmXN0fGI/q0Zz0n9a7be1ucx+pQEFcziTnouRTYJJLKF7Wd+tDyNUcdY0Rqs5M8hZxL9k6zbnntMuBZ9/Uh7vSdgTzdx3fwrL508rIE2f9752W9qUHGYPxpAX6RlwQwXBvO89OXPPPuhUMyxzmrolJmtxUT+fRVWWcuTW3bLIjzDb4jWU5U3Q6lFwLCgiYBz1dtwdvf7+XF/7jok8ixYUnyyyGa2L6svCxXQDKw/YpeApbduaCs63xK4euNd/hZ/eHc5mj4LLqw3fxpvrg//uIzuExEl/BZ5bX0pBLx8x9VXrq7MH5ihABuCCfT+Mrq7cxFbDIjhSK56Jwf3UyruExNyHSnBhk3biLJaL3eRqYqOOqOs68g7oyjaU/R50uewlUz/ZnvZeuCCYtY73x3p/BNjrzcqyORKn3gpdxQGKVhqAejAYYGlvs+L3IR07q/7yfy8mfrd7bLGqlZHgIiP2gAonlaamY/b8jhIafeA9AaJxL2dhSzkVH2qxjPTSr40euovSsvwvILclmtcgJeOuNb1CH36r97IYYAArkmyJXnXKctN6OyJX9yxXre0F8yovafn28HOVDJVDU5EFMgExgTj0
 yxjaQxv4
 E8jSCoxitDxUVuXe2WpExwbTmaXlx+ICTlOwnl2zKiYAIcF4xO6jH1mokYygdJxCQW5UPfMEx18CUavPP2SGMlJaAAsGJuwwIaLOlF65gVSkezmFGGtNJVSjYR8OHx3UFXpvmc8sWlUCsgOSo80jTcy/NsOvsxE+4BUdebEvZqdecc3xutKOvPNOONmJEc10Jj4R5oB9tghC0n+LNn4wk0wJ5LCoZ+X2CJ2JRonpy5YvTjsPtVfqMRQH24vH8WrCX5e8NQK8p2A2oi/6N2ruR5yFnY651TMms8/+3CnSk9JqFsiK2K28F9tqypQsh1utGOeC/OWx0BkZ5idhG0tzKdtjC9TZ7rnWe+luY5fQCWJD07bJ+oEuFs4vOTxUAfPYIOMsvB3OkWMMwT0UQefaKt9RdWwXWRbF7Pqq4H+HQZV0Rel1kMpcffvB6uYcrPxymgVfb1pFxz1XIuPxcNBUJPygKx3npJaxbLK/xwVwzx/TqGNDl9FXFfkFliGlhAkT2GIipQlhgPiC/dWvB6fkcYZr6Et+LpQhvSUJ6sBsbsrqo9QyUyp2ccngeWF1XNj6u4NcpDJEePuMNFqwmjrZgnzNT11oL3wSP5ccV9lPeNzjGi0cuaH9YbWGQpfwiQl1Lfnll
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

So copy only the requested size instead, like krealloc() already does.

Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 mm/slub.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 8e6e900fc39b..9742c2825a06 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7272,10 +7272,18 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
 		if (!n)
 			return NULL;
 
-		if (p) {
+		if (!ZERO_OR_NULL_PTR(p)) {
+			struct slab *slab = virt_to_slab(p);
+			size_t old_size;
+
+			if (!slab)
+				old_size = ksize(p);
+			else
+				old_size = get_orig_size(slab->slab_cache, (void *)p);
+
 			/* We already know that `p` is not a vmalloc address. */
 			kasan_disable_current();
-			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
+			memcpy(n, kasan_reset_tag(p), min(size, old_size));
 			kasan_enable_current();
 
 			kfree(p);
-- 
2.53.0


