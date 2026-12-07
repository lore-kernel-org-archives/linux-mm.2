Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE312606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nVQc8yIZ
Received: by kanga.kvack.org (Postfix)
	id ABFBE6B05BF; Mon,  7 Dec 2026 08:38:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A70096B05C0; Mon,  7 Dec 2026 08:38:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9397B6B05C1; Mon,  7 Dec 2026 08:38:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5D9B66B05BF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:38:27 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B668F409D7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:26 +0000 (UTC)
X-FDA: 85517291412.04.AA61B7C
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	by imf15.hostedemail.com (Postfix) with ESMTP id E1963A0007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:24 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=nVQc8yIZ;
	spf=none (imf15.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.218.47) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650705;
	b=ks4isj0iwsTX8IbrlieiZB2v1mRRvfwG/FmTgQ20rnTV5WiIxw+A2Qcm3N6Rr2s39DG2XC
	67lY2nRcbJT1ukIfXMhZmHuX2JYdmSNvys7S+/iRR2coj44AWCILkcQd6j8EoGe6TI9NwE
	u879TzfkP2RQG6GOOclmmaadheKpaVs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650705;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fcWwNEHkYlUPLQ8a1nsTOUqqcSFaeduCjApaxkKfvSQ=;
	b=QhqtY5hYiCdJyZ4cfFRlzS0B+/2j7l6dlRT9Yn3HSjdjQB1P4ZY7JfsYsbQcpS39B307ny
	LFB/bhL5vHpjZgOlgZa/anH1Db7gD4NYTMV67RTGnG3xdZ63mQpR4q00hz+GjPWSqvWq6x
	+k47ZvG46qHIdh5YII63QShh9rYP/iE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=nVQc8yIZ;
	spf=none (imf15.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.218.47) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5336a723adso282586766b.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 05:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650703; x=1797255503; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fcWwNEHkYlUPLQ8a1nsTOUqqcSFaeduCjApaxkKfvSQ=;
        b=nVQc8yIZPHB4Vy4b9ZUaxc2ZqkoK5huN/KL86BXTzD0dvyauwhhG1Tv8UIyYM2y3BC
         KnNCaXzP3qGQ5KsUqEwe6JoqosJ9Jr1kXGyjfu/JGiJq+tOfMf+6ol/bdpom2NNwNFyl
         LppKzxYuPnZnBTX8OCW8YDqP0Bh1aRDPYNWnDlS6l9jN/3pD3K7arCJLGzLpuzKSUmPl
         vAGiWH2Z2LwG9+Xx4SoTGnosaBdKPbepWqUOK/1BVKLnlNyeY4gusOM5FLmcpuxsKzJs
         WXyJ2Z0kTwHXxQ4vucaICi+5zLzRD9/LNd17Od1xfmDq2d1vHoSAYG8ipb/Jl2H0wtKf
         RYfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650703; x=1797255503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fcWwNEHkYlUPLQ8a1nsTOUqqcSFaeduCjApaxkKfvSQ=;
        b=wVk3SY9+or4I7t84/SwQ7VLKnKdCXneFCwx/aqDvRmSfFGiwwRtuFJWuKTku9Jg3wE
         QhWtG0NduY84HuQNDYam8FZFDJu/PE5rPDiegrtfwvSoQ7hHMYnco8FQkTapPU2vl2kr
         vbuYJhB9R5xKCXCPNkuXGoTVPQcSOE+eD5i0RBcna6U+8ntc0C8O/Dunr0EGuH/zK6Xh
         1WcP3itxG8RqlPObZAC6+4TlnJ++XYUxu/nHIhTX6fhI0P32kciWrqAfPjjoVNQ7xOFE
         XkUrWAuihCwT/klVfoKyQ6oMYAojBL+fT62FHwGoDLiRT6Erroq4fDlF9xc01/+IsgeT
         9Fcw==
X-Forwarded-Encrypted: i=1; AL+hErEtwyCatoOUjOE3I58oBlBNJ6NEauTjF1bO4HYLwdxDg1A9cVRGec8wTYUGeSsdyMER4p1/ok+Ruw==@kvack.org
X-Gm-Message-State: APuU4Z/RLZWIXGoZVL+Y86gHQYqrdwKWP/M6VGLsg/NyOI2WUy2kla3e
	/PFLzgfxMwFz0+S7ZYWGpptBpXCBBSNyaDBSDW5R+YwH0VOmz09GzyVv20FLh72Lc8Q=
X-Gm-Gg: AZFdTZerPYOTlRpabtatwvCVEpdyl9eosQRAXUUtXkyo72spxhhdhmVyiS+h1lMNYke
	UdKLTV11z9V6bboOMjwbWmNAJj4YBnqGkR8K9e4ja4vqnE9PV9yUXXM8kkLFrS/8KtnZuu01rSv
	DPv2iNbmCvu/ZpVUtFHfq3EbEwv9iY+rS9VXEbGSSjjQnrUJuTZr59NbTU9zWmqIP8yHr7cIdRC
	yL2Apdx0bcyKrDF9Ch5nQNubnoXHPx73q8PjburLEZeeMxvk8UwVADg09xIjTTKhJWWNOzKSHgj
	MUBKGCMKQFrgKhBbE+EyVSZDpCx4QUAy/VATPpmQYKF0Fh8QrgfpIBf7DAz6l0lS36tdNeB8R0L
	TV7QHODuSrUkCTU32qwCxAIMzGVd5tMZgvSwTiVzYU7LhP6my3yVlNaCg/Skk2MSNeYmz8rQne7
	R5kRHDel7UYcjj2yboB7FKPySdDSsK7f4kFl2s/yrw7E5Hz2Lm7IcHU/aMUBm541gpha5DEqBZA
	uV4UiUwozQJWiNL6kApAjkc35xGDsaqzRyBghrb0viWXXljEwMObF7sBFetLspcL39eoWtjwtuD
	ktPJ1NgQIFNosoEVDNf7aBEYPWxw9aY=
X-Received: by 2002:a17:907:94c7:b0:c55:5645:dd03 with SMTP id a640c23a62f3a-c555645df56mr200100366b.37.1796650703483;
        Mon, 07 Dec 2026 05:38:23 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:22 -0800 (PST)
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
Subject: [PATCH v5 07/10] mm/page_owner: Read stack traces with stack_depot_fetch_into()
Date: Mon,  7 Dec 2026 13:38:04 +0000
Message-ID: <20261207133807.3175503-8-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: E1963A0007
X-Rspamd-Server: rspam03
X-Stat-Signature: oi77gqhjy18go4zno7bwzi41c14to7s1
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796650704-665095
X-HE-Meta: U2FsdGVkX187Nialha1BIzACEodahPlu1Fm3Mjz4ebqqreplawMUQmXINPgAEhQzUUeEs7wsuZd0LhOxiVGu/P5DVrEOOaOMk3QylHqQeWiVzoxHfB5UtGDSA1ngJKEj86cUn2Eaf32iRcsP9Lgn59w8RlOEFAao+vKTXnOdej1qmJtostM7awjfrgl6V8DkXNcTxUXPSHHVJKCCwjqNZZTvnSGx9tbdlPX3cMjf6o1sJCAIHqqmZN34g60tSzP7jDGwgpb9vdayWhRaEigGFH6SmUO38NEyc+oXZ1zOsoh8O0vpnMGXjagN+QsmC/5+iubJcNCm0RDX4iMcxj7b0xumRoQyXsnbjTd+DmnmpH3el6lt001uLHeWydcnTr1jvlDYF0z12f17jdeoLyz4rhtmvewGnDamxFDt2+V+3m/SYNYm4miaMIToPjxAOMeGfJPqkv75HuL4pE+J3RwQBPTgVENFMBYl+Ezpc01UwFZeK4YHlRafu2ppq+L5EE1UDGLrDfMkiZSOYRaRLdWi4jlA5GAQb7zX95r82TuNsDsQNprm1YHKVaa9rxKQwMZSj+G5BSKB+htuX3kQ3rI9Yl1coHvyG2zQnX3l/giNv3MbYMuXwTDr+V0uKuZzRJq54zwnGOF4+g6+0U+xRvaQg4kxwgkJyxOEXixC23QdtlISVuYs05gn3sz83hj2igkpkztl0Y8x9U5zpH2qumJ1+ql887vtvmdhbVZfYM1TiNQ3SNKsyA+bMwNQ0isUOX2puUAcsspiAnfMSlEtAlqxxqH0LQ8x16G+qqxaMdhQphXhf6XS6C+ql2E2TEXEmEBmCfvWdqqfwfXEQ47Uf4xHZI08UHnpnqwmgkNUeJ8t+Mch0dyq4AvNUrY1CrlTcN96nm9lnBK+QJbyITMj3/Pso3ZORJtrEIlgCXRB/UO8eUPg81nAt6dwnkd6TD7tj2bCcEQDipbYcgEM+W4vIUH
 lxf8rsjk
 POvkZEz4TKqRQnlTn+xGq4ieA3HsVFwnXBXzyVrZpjWeaj2xup/rhJjZH38MMt/AFHFSe87pzft6W+GtNng1WvKBZxg9SVQF0wo83FG/93HorzwZDvRHuRmHR/v6/i9y/eopk5xqjY9392Z7rgAV5wzoIuWMlTZrGK0n9PKIWQMseGe3xLhLD33JjoIXaflupspyCbXUBWojrHOhd68yl9Jnw30pVt67yeXA0XmdIEXIEXbhKQjHVPvSaLGhuWfxSOuxsfct2qFKOWz1v4RHEqF0eT5YBzgQCQPxn1afRS7YSTzSQPMhidF2gjD/bTawFvcZ9gPnAuY3lyn7Z5EjRbBkY/4y0IikCzCUsk29pdJ8s+5pTMyWG/xFiA3/wwNy0Kirb4hrQeCgkHLIbO6rdCGJW1MuANgdxU3hpFV7I/FJYCu8Q+foXvIAcRgnHj1SE9XsLvRd9QHPyhJ2DtB6sOK3mc8wRUgCrj3NkEEvma3QvCsPJmgZqqrIKDTunuma/QHuwwngcCDROEPjUtxFe8Zp4xAFZrSKi/+lisCUnqorT+QB874yjt/AlKn9RxcqBl6rFH3ek2WJ+W0zyw9hmUTSXuEQJM9KeHvJf3fttc27qDEheRDuCFJE12fokeXx5j5ZkGuhi0UCO09A=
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
index cfc31c92d765..16429e70e00d 100644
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


