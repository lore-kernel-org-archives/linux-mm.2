Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9F21606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ns4OsxOR
Received: by kanga.kvack.org (Postfix)
	id 4E7DE6B05B8; Tue,  8 Dec 2026 12:02:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 470716B05B9; Tue,  8 Dec 2026 12:02:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 339D76B05BA; Tue,  8 Dec 2026 12:02:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A72F06B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:02:15 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 28CE6A015F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:02:15 +0000 (UTC)
X-FDA: 85521433830.10.186EF58
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2470C40005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:02:12 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ns4OsxOR;
	spf=pass (imf04.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.51 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796749333;
	b=sKQ8OE4V2s3lfi0++KAS0/ojcQeqWxqCvGaGN9O46weCKdF1Gg5NWvD5S+AK7gDVsZFU4h
	kj6+YmmycxIrqj9UJMaWY4hR4Tt3p09lISWD9KEwG2sLVdaj7ZhUJ+hqxbAOg7DHz9K8OP
	iB05YqdDXj84+CKu7bN02mhf5tn1few=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796749333;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4aNCuTQiXCRJZvGQfsEOtiextbS4XYNRGglr3Hc35Lc=;
	b=4REEik6qYWe1ZItCpH+gjzod3VITV7+SfMCWVcCqyJ2o4Z5N9zaV8w4h6bfLsxZspe+d2P
	cS715q4nuzkwbGkr0LfARPcGHBzQvyGNwAlsHW0phXSH/Pgv07PYXqFyk6ZvVQV0+buwUX
	rZDQYWO/TiRn2ZV0Z8pHuMuQkU4jEdY=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ns4OsxOR;
	spf=pass (imf04.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.51 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so5480511c88.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 09:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749332; x=1797354132; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4aNCuTQiXCRJZvGQfsEOtiextbS4XYNRGglr3Hc35Lc=;
        b=Ns4OsxORZD86JDv2EZ/4aS3YMabmSdbg5p8YsPllwClHih9lD0p8gtNJ9mvP2VaFxO
         zt/qUyFnE4i/yee2jbNwHzywBMthDsCBuBh+50l6k9yyNud9HYYmffATOL7LTQetwKSy
         poyAuMVsw4WJaaziwv3Yxtbl7JO3IL3OSnNz95z12VIsSLYbx3nRpJO5kv+uGgCCqZEQ
         6DyIibRGlr7eChZ8cFMjVWs5+cnXEdhEYcQGXvTREsQdRqbQe+0UPWjUZP6ok8IQ0dQK
         MuxPB5KU/hwA9yHYjLtcdQKKM1OTtLc60PjxQ04vjymIw5WJj9CbHm9ET8P5SOsjViW8
         GuEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749332; x=1797354132;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4aNCuTQiXCRJZvGQfsEOtiextbS4XYNRGglr3Hc35Lc=;
        b=xzxuqFNvgy8Dyq1Mg7VqdpEx7qqSk6xSw11jbj9maNL7S16vLcRFdNVQy7xxRLs6ON
         QhttJJNGbe8vITV3ye15B3MfCGqW+N+o0odoJ24SAQPvmt6Y2DfS0cnIDHKrRDFCRBTG
         DNWuRo53SjaZAx3Q/ddk7y5XZFFm5Ux3YvnXr+T2eYgezpZNlndFy169+MMpZjmbqz8E
         EbUT3mT0xbP7GePiyPgbB+80ODKxAQ5KQXtqEDJO03BG1G/9Hj3VI/5sFUgqi44Ixy01
         qcAUYL7BNg8P69dsKtL2/ZCtMeONpxf5YNeFymwWMHoKuuvycPXLbRJyMmaTu9bYrrWD
         YOPg==
X-Forwarded-Encrypted: i=1; AL+hErFcACHefcHJI9DFcmEjJ2F7emR9nPaXkE0HMIrQYfCqgBeLdnB4jZVrxI0NZyqKElS2bJyzIpH5LA==@kvack.org
X-Gm-Message-State: APuU4Z+unKy6otbVXXJRBGuVbHaVOw6RiThcejzT7KpluXhr5ae0Kvgm
	85ND55CGeuRQoRgg8Qr9Hrv1FdxbhKadW7fy66Xl/UMzQj7Z9ldSksKC
X-Gm-Gg: AZFdTZdUrve3NASTpmrp2WmHwvzZAtsNqQ42HONknyrhmI0MTlt2DcGun8o1j08lGec
	/EA5EX04DeDfUbH2BFckdhe0GFVVz1uR/pHbDFh5xNFVc8MoD3He1MOyR6HWtlg5ng80BVyNzFZ
	gTrDzk+1KdkV1w0NcFakQMiMql9+Jtdpok0tz5fPFV2hD1kRKlPsNbakEJ+oqzhPuSROWBOnTjn
	ngD6deM3e9qaeXMEkXt6eyUfjlu4yvFzKEPnW6zXmM0VwolFNnP6YISxFxAfUt56m+DK5omIZZ/
	OAjFnd7rVtFzrh/u5ci6Qeo33YSaw74G1Z2oz+IeMCvaOz+53TT+qLB7j6H+/uaZw9F+Gkhwj2w
	N7Fjc9jlVp/40JeXALcusUU0hVZb7aB5o5NvVqLlvSU9JaSV5U0fNEizZJoF5U0AHRKSdcpsrJ4
	JDmPkGnChQJMhxnz8gUGS+2aNaIcY93ZxwkHQvLTWNQZi9C92AXt8kU1d4PtjmWRVoMJnxMyqlF
	roRHrWhRBSiNB99h/0njU7KU645n3HygsY+NO6QvTdUmJG1JPaDlISxfnBZjZ7wgnQ1WkXCvf2v
	F2+nRGk3BaV3/E5MYKnXGKZwXd1aHRWVIpES9GkptrvNUW1hQogp753IrCM=
X-Received: by 2002:a05:7022:281:20b0:1b0:c224:5bdc with SMTP id a92af1059eb24-1b5d70def4amr13495924c88.14.1796749331601;
        Tue, 08 Dec 2026 09:02:11 -0800 (PST)
Received: from [127.0.1.1] ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm42447117c88.10.2026.12.08.09.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:02:11 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Wed, 09 Dec 2026 01:58:09 +0900
Subject: [PATCH RESEND v2 2/4] mm/slub: use kmem_cache_alloc() in
 bootstrap()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-slub-calculate-sizes-dead-return-v2-2-cb6b2be5e5db@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796749321; l=974;
 i=ekffu200098@gmail.com; s=20260723; h=from:subject:message-id;
 bh=ZP295gr2HyykWpK8dnsj9u8vIKo3S2IA69REuCl/Zk4=;
 b=KNE3nSbwc+SRhQ+hMwQsk1X4yjr5ZHcAvE/6L0fKRXMEtzl0m+TLsPdop6omPQLVwMgcmV2dT
 wXyiaoZwqrYBJYTrNhFlcEXPVpVPd0yrtSPWutaymXhuzu5eyyW4Z8U
X-Developer-Key: i=ekffu200098@gmail.com; a=ed25519;
 pk=LAMITDi51RK/pAL8zOGzYEnuA92ed9a9bPklFCRuhf8=
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2470C40005
X-Rspam-User:
X-Stat-Signature: kugt31zz4hc6jiutptjx1gxhwksjhjeh
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796749332-387918
X-HE-Meta: U2FsdGVkX19JJpQX/CC0KENQlESayq0kLzBU3gJFFno7AEbBR9OQU8RDrQsPVH3mimYNLp+uvjhlxCUkN7/3cvvqtXGwd/YLWZKmzIhEiBcAoHxQjqwegE6Fjq4kMMlYaPfKWclG5I7rMMK5sX6415QVzlA7wuAxazOZR/D6TSkG/zsoU13DVmOXcBYtVhcmHZKUlbi7NzY5YKp8L0Zc+5VbH0UNTHyM7LduN3RDr+N4IBreppZzeZm/+tGuLzXXd/kCWxJAzBXmFd9El++1bJ5DE0ukkXCS85umxo+M7WIpoccmTJ0HqXlNLifdBV6HyC6ZIHDDM2I47cBZoU5cEIzO1v4A1OZV9amH+NhBn07qGqLniEjrTnzm/pXX+/oW1wK5knhzeqMoUVsXc4R4/Q5m9et2KqMQNx/YgqWPIL38ConXRqzv90EqrWWS0PBJLkemkxxtsco07tepKqEHx7Rc+Xl0Fhvg/ruTrTkdaD3P/SRwwv1GrvfGmhU75N8M4aXxy9rbd/pP8aQsaoe25it/LvyqRD7cv+EIs7whaYG+napFlOTFoiMpoQ87+BVQ3SD5j8A3PX6hhgKUY18wp4s2nI94KtZPMtLDUPz9UiguPyYWfCp/56INNjn3//pLuXTLmEzQ5Di6fTX8K12nWrrgF1H6uMNp7D57KoU43XphvcCPKDfPzfrvtaBN6ZeiIGQVzuLcciR5scMJT+XN9CbA/BU7N5i9doWO9QczOOndAN1+UzA+FpXLanBQwmMdO1cpuDCTs4oQ7zYQw5R6nmZ6VK2KT/F1HMy6elE0J5m2dItJy105gBJVUbvJQdEORf3XLE6Ah8XWKMPM6bQ0AcnhWm9LAOWdu0yi/SMjKd74fmRNWRdZUu0k1DN/ymVa9/2cpq1xdSICKjcAGn3DIkHdCK2sTbzd1M9+iEw2n5IAgQdDRSt6m+X8+wPlNNsuUeRcVAi/LJgoR/styc1
 f4FfAPVD
 Nt6KM7vduS9TkjAEQtOSQTdE9sgGqQQFMLd1Osxgybh6sJHIMuR9PzestMryXEYktpqWtaQVWmwFRD4aRTlYX9fxuDw1tr7M6m005GOwkMHo0CQHyBehgkta3pzRBr0gAdt+MYIqJ7R9tCNrLnCdFb4O1Dlcf4FECUufpQXUGxcv/Xc1g/kaxwM/W4MDK6GKfjTaMKQoN0ELFeIcCTPUJciP7WxwihLfMTR/Ao5I7TjCluQaz/GcxJOAgcoe2MlgpTPRQ03pPwk0ipTFInq4zStuYxLziTNAUvMNYYWL+cVvKtixYZqmLIGxmdfcBm1c2XfLK2iXy3sMO5kT6J5MDkh7YwRf/LWgMijdnQ5G907/AYAK8Xqueg6slUnTihYRCNp1IEVtw1pEYV1Ft7fE+I164V0PXzfUfmoPeLWQi30ZKRvOWUM6+r0/FhD/Qv2WEEB/SuPkAApNrYQsqWScECpqiij1UF8dXE8vBoPBI588JWGsp9pNnj6uDygSLn6xRqwVZKHsW3aNIbKkjk435g68bPtSvhe83Ct8RlHlRKmFb3KtS9mVEP5Jx/enEMU0i4pIgbdAZdD8hCAFJfkqG1KToJQSNq9tpGLCt5GBLHSU8SbF7m5dFYegSffwNs5sH3aRxpvALtcIGtCok7o1QBvzHjXUTf5jdPzTP51dB+E6TGfhV1y2zlt/LRg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bootstrap() allocates a kmem_cache with kmem_cache_zalloc(), which
returns zero-initialized memory. memcpy() then overwrites the whole
object, and nothing uses it in between.

So allocate it with kmem_cache_alloc() instead.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
 mm/slub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index e966a0de1515..8e6e900fc39b 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8671,7 +8671,7 @@ static int slab_memory_callback(struct notifier_block *self,
 static struct kmem_cache * __init bootstrap(struct kmem_cache *static_cache)
 {
 	int node;
-	struct kmem_cache *s = kmem_cache_zalloc(kmem_cache, GFP_NOWAIT);
+	struct kmem_cache *s = kmem_cache_alloc(kmem_cache, GFP_NOWAIT);
 	struct kmem_cache_node *n;
 
 	memcpy(s, static_cache, kmem_cache->object_size);

-- 
2.53.0


