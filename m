Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72AEF606A334
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHBGwUr7
Received: by kanga.kvack.org (Postfix)
	id 869C56B05B7; Tue,  8 Dec 2026 12:02:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CC556B05B8; Tue,  8 Dec 2026 12:02:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6BBD66B05B9; Tue,  8 Dec 2026 12:02:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 467246B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:02:13 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DB03C1A0175
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:02:11 +0000 (UTC)
X-FDA: 85521433662.29.87F8F74
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	by imf06.hostedemail.com (Postfix) with ESMTP id DA0B1180021
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:02:09 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NHBGwUr7;
	spf=pass (imf06.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796749330;
	b=g5EjaazlxUo8J/mE8EPPgu54tTeyb2Fg5LzeMPmxkNe9xa9jswEQubFS052q/JBFGHAPve
	m0NXgrLWuPEu+tSg5dIuhm3vGEuWKIgTyz6XDLzBKEfyrkazN8vv0GORIvSZUOPM3apZZU
	Hj6uhBT3hsApWeD0RqVnt1bMayhAeFI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796749330;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x5q1K3XpQ6KqMbisGkXlTp6BMSFOU1s8h52Ctpw/gNI=;
	b=U2FlWMd2lBARxmThqXHm/5fTXjCwRhABcItmKQ+Yrch5ALvY89GTXScW3O/7YuAxGmras0
	GZEQaktmYKNT6lVGaRXIINWrcc5XO2q+KsFRQSIchqag7y0bWcg0T6sPlu1HxxcPpa7ZMu
	goHzrB1SvgxUOQPvFkpzOnRgHF1P5gs=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NHBGwUr7;
	spf=pass (imf06.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so5480384c88.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 09:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749329; x=1797354129; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5q1K3XpQ6KqMbisGkXlTp6BMSFOU1s8h52Ctpw/gNI=;
        b=NHBGwUr7ptdhyzLYZBzJ8cw6FTCPhcyL5di5UPMGJ8sVkdYi5shNUxfQj+nua50qQv
         5cJqYShHGVmyY1BWQ6O1+xLODZQqDp7O5UsAejJSmoUyzAEGxoOcJ1JNkPLCUE2fgT76
         X2AKmTXG3utfyN+bCeIZXBAIlZcJDms/kOr4hR1EG/4lj+pLSyeZtm+yNGlIplNA9BAc
         v8JmC+yvmI/Hy375KXP8vUNBS/dNG30VaNZCvPvWNGQm1SEIM1F6CwQN+eOvvDqpy4/6
         ZIyLtjCuMNUw/LTIu2dxTUfAfpURIAdiPgGrfQBV7X54T3APhDHavTYqkAf+miuQvRVX
         yNBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749329; x=1797354129;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x5q1K3XpQ6KqMbisGkXlTp6BMSFOU1s8h52Ctpw/gNI=;
        b=GbkXhmZ69wPgTx5yAKB/LCvL1ZGcQYf82hBfLuq1XEz9SL+50KWHiYq7WZ8vUuG/UJ
         LCM72SzsOOMOB8P6L20IhIIOOJ8YFvAEbO0434gJISWJGRz9pXiSprOYKLyjOg8P4Mk1
         UsrXfM2RzYD4buJUroSSoRPeNYzi8w2WfwU6mBRi5ihc79itPHNmKQ5X8WSfuOoL0PPr
         QdsRrVTfc9duBpgATykDfd/BKc9vJTpNy6Kz7XD9QiDpj2JmNSAKtS0DPF8ithN8EXzg
         9cAoxVxgIo/jbqW78y/tGCSTvqWcsIaqbZiXiRI+41U945NFBhFZB3FW4rtyRkB40ECV
         2LFA==
X-Forwarded-Encrypted: i=1; AL+hErF21eyMNndY1nP2Q37I7mgnNUkezkYFwew9O/2PJpeUKUZsBPRx8QgGspEiJPu9s2ggPW3XIZr4jQ==@kvack.org
X-Gm-Message-State: APuU4Z83YUEAYD2nqJUyDxE43Gzt28CpV0rvE30QrVz+mP+mJ5cGSLiQ
	GHNlbO3iySA5xMZGIeeZBLQAVFYOme/LPFrIj2EjlEUBW/x5QmzAK124eZrBmg==
X-Gm-Gg: AZFdTZftEZBNYv4uBxRoAYVS3j3Xgn1PO2n9KUppF+PDm823cR8ZS0g4GV39Aiw7MeW
	y1Wua/LK+QJ9DhKV3DcePfSa5YC51Kgk/w5/gF95Ld+IHkYL4f40edcfWqoKNuRKjOZz/f+DpJ9
	U0CloE3Q0onLfbY/wHOGxMLAmGygA6D4fnNaCKsh6RgBMGtF6vaxRiqnb6srb7Bmu/HiFesfFNB
	+3Ig6Z6q0Xba/rMV0vFHDUvda60ojn06PRZcBy3h0U7ywxzLnuWmVMhLKW0ePacMSs2GSDAhZm/
	VMmIkbmW9rqcnX2RgbYXAKPA2lhWqgrjwyZu6FGInq0KRhZsbhhBOdj505K1gL2HCpGq9zhOlTx
	VM0Pp/Q9PuPp1JrwZ74y+ss2h92BUWoela4hx/zAwJrL6m5ZQuYkgLfQQ8lavsAkWoIsoDu1YiF
	/ypF8yBKLDyQDnab45q8Qbbnna74/kgUlulazgDj0vUZw1ynEJ8JBXeHJLnGlO4yqLhmYofKZdp
	eZEwKncucXn42kVNmefEPG52cJemPcJdgwlzCe7dCnZFca9jAqHrFgM0GilnWQ4LPfaTkHXVmXq
	oeBPWRsFhhDCMsFWx+pswIpGK8w2dH2nqPYBWHAmrCj0IYT+IojK/hS5Zd0=
X-Received: by 2002:a05:7022:b15d:20b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5d705cc39mr12270138c88.4.1796749328416;
        Tue, 08 Dec 2026 09:02:08 -0800 (PST)
Received: from [127.0.1.1] ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm42447117c88.10.2026.12.08.09.02.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:02:08 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Wed, 09 Dec 2026 01:58:08 +0900
Subject: [PATCH RESEND v2 1/4] mm/slub: remove always-true check in
 calculate_sizes()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-slub-calculate-sizes-dead-return-v2-1-cb6b2be5e5db@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796749321; l=855;
 i=ekffu200098@gmail.com; s=20260723; h=from:subject:message-id;
 bh=ef+NwafrCE2OA+RyHdrZQUWCQFxF/6v+yiqq+++o5UI=;
 b=FC1EhJn99j8NZiuZlFJq8aSkj9gNAIPmbVlMybwnNOU2oVM2uLE5df6LxLdZnnyQ+CC9jA4Xl
 e1SOse2BIuZCOjVpUEGIKmqjVE1ca2TlD9kO9+hxhiMtVcqG5wu6dNt
X-Developer-Key: i=ekffu200098@gmail.com; a=ed25519;
 pk=LAMITDi51RK/pAL8zOGzYEnuA92ed9a9bPklFCRuhf8=
X-Rspam-User:
X-Rspamd-Queue-Id: DA0B1180021
X-Rspamd-Server: rspam03
X-Stat-Signature: m89tr34bbsp4nnuf7qfpiwb1z7jorgow
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796749329-578291
X-HE-Meta: U2FsdGVkX18dBwRYpc/tkfQC9f9+wIyNzyXoerJcOLBb0TxyChMQS72xYxstjcAWSc4bkH+60Yy5MnGNSwxu0lmaRgCCHUPhzUOFA/+tEMSXvJBtpPje3oMVM5ZPyS6pxsSjql62wGklzlL9w0mJXU9gwQoLIerPlzyR6Zohfux0QiNSvvTTrzs4vN5nnTNs5tCWBiqnxuuJycJRHObcUXZ/krqQvRQRDwXCnuAFxc7c9VW+/+q6rUxEi4k2uzw6hk62uLnHuBrfviVVPpgKNmqSBZZvYH70EtUQEv87LDkOx8PvLm463PvjR5daHdGv70ZEB4Y3gJBED01mF7TIdUqFyV8vDIVjx6CuXci4erEAtALMaBrI64WiV/DUuk0RBufY3CKSr1odHGfu2iZjYuY3KdNtuDPQyRiY8vyV1YpFMdUmXxQxHTAY+4hiFQ18fj1LADjxLx4h1vWKKHtszCFfl7Y0sqSqYZUmTyiUF2rbJWTKt5/oJB5u1clp7ccxMA5S7UInOv2kEwxqnC2UMjnFz5DSZSwMA6hZZpaQzkaQzAUlKtpbGPFBUw7mVEYd2cEIGM2cYVxsFFNKEsmmA4IroGgHnkJyd7gG+5uvaV1u7m8aNH6ezHmijtUR4dBDdklU/I3F34uYkUI77iB/MZAeaGjFOmmw+uBg+YhgIqjGGHo8ddDNQY9o5haJIx53Yia67Nfe8rdeEFS+e9nWcJdxEPVy/ZbRSc9RtXtAfw9hK6ksKtRHGruboaHMXAYqRuq7sy83dY/fdy57eBzcMig+evPYI2OQD0VQDKyqxPgR4+9AueN0XAEyh/iqeBhCSvN/ltYBevC0xqsV2AAh9LsD5TYoT5nrnliTw6FmYkFZRBZ7KusRrCB4lAHSXo/BMcHJ/6oRa7KQu/feVq7NDWBkftP3AeJKwAQ30FG3eEintf/guAtU5CWfxLeaGz6tIyLhGMLvaDBNG/0M9/s
 S7M8NDAU
 Sxla7/B+SeqVUyVYwiWFgY2LewSNCJhHlaeBF30Ux/GBsHi3AFqzw7pm3HFV5hA7h48UiBkRpnkj1DTPpUexgTacsq6OLTkG3wnJIx1nIgbcTL6lxB1SP067sZihF3fr5sQH1padZeH6Lopl1OqmySgXucHjjXxTUmITqGSb4YojLrTmyDjCmAEYr8VsOB5f/VzhcrTcy13TqgWjvb59EDPuZf7wbvn8k3/bAkX3Kh/0/VnrasIEKk8C3naTedswTnX6BvkDqKtXwHIHOHlewG38K1H4vRnEjx3tKkpK9mLvjCqy/ltdkVAg26IJecmupbxYAFd3hx11QoTU2vC1EucUhfk57NAZwpDvdefwrDKscpnOgWrdNsUIaMtOcI1uPPsLlnILGPLSRC3HN/cKmjewZT6mfSzMG5V09zC7eYzhUh7+tNtgMXDL2r7asppE/+xBgGRC8cfXcHfRWNrAD83SlJsqXxlnVIBWzIHRa4XV5PmTmZiL9A9vziXf3ltURQeyvcr78cRzCSxEH7WPRE4EDCw20mBYkyN8P3+7UUKpQ/Rktndyjn1PRI12DGXKr5DgdsYyP4etQ1Lfz97v9hPv000UTYx08wc8rlxAq4ZSqfG8AuoPehkYVk9wCSl8lsE41P7RJA4DHCtSh2NVgCCvcn2rcjKWlzTPJFxNjQTewMa1Q3h7bEnWekQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When calculate_order() succeeds, a slab of the returned order holds at
least one and at most MAX_OBJS_PER_PAGE objects, so oo_objects(s->oo)
is never zero.

So remove the check and return 1 explicitly.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
 mm/slub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 47a664427c50..e966a0de1515 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8233,7 +8233,7 @@ static int calculate_sizes(struct kmem_cache_args *args, struct kmem_cache *s)
 	s->oo = oo_make(order, size);
 	s->min = oo_make(get_order(size), size);
 
-	return !!oo_objects(s->oo);
+	return 1;
 }
 
 static void list_slab_objects(struct kmem_cache *s, struct slab *slab)

-- 
2.53.0


