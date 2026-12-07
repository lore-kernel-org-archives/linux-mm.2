Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D642606A333
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EU2ULwvC
Received: by kanga.kvack.org (Postfix)
	id D7A316B05F5; Mon,  7 Dec 2026 12:04:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D517B6B05F6; Mon,  7 Dec 2026 12:04:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C19166B05F7; Mon,  7 Dec 2026 12:04:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 58C256B05F5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:04:05 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9A3E5120983
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:04:04 +0000 (UTC)
X-FDA: 85517809608.25.FBA70F9
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf02.hostedemail.com (Postfix) with ESMTP id A7E658001F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:04:02 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EU2ULwvC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796663042;
	b=tUIPQNGqhkFdOA4kPVg30GOWf0PnXjJcb99Gl4UZkh78l1fFYEAOCijdhMAgDhiPuCIKoo
	CCgZ7e5MD5xic3BJhgqZFX2tINo7PgPXNEsEzXUzdsf1L08C5j+XzdJSaN4i5LfH+o2r4F
	hNTojqTrEqxs5mqmGB9AScuzGWGcn7k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796663042;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q1smY+ueGtAXTdDOLzuZos0cWYPa4tlGeBiWeqxs4uE=;
	b=nIJWziNL7+7bAtylykxjugGpK/UrcmCgrNs60xNpYGdl+2Z0nUla/3+YiA/+ZO+MK1XXqg
	C/QR5819qmw/MlgKt/l54R0lSNQTrFr/5vwOO4I56C/tEtZbnJz8gUDs8QgTkQh76GqcAg
	YEVgykx0dR7HXq9S+r1zRpkiLOkqxHU=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EU2ULwvC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso5478067eec.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 09:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663041; x=1797267841; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1smY+ueGtAXTdDOLzuZos0cWYPa4tlGeBiWeqxs4uE=;
        b=EU2ULwvC6BsB6D2LUR3oRfb4u/tmVk8oYrv0S9MN+AHpLrOs7+GjNjDLvbl9oVM1Zz
         JHHLc4+z1vRUOgoI74pDTLHR3+vNahE3eLmYzaPgPIubj5R7Z5WanqiZ0k3QF8oJjEyT
         7U0w1ULBSGSW/4jsE23cYdzggy0zkUDKcgLYxUWeJV0yJx5cntAUT28qu/FddqYVTvUh
         gocuZHdUBaQC+8BM6BgkaQsWq0CGCygtexQATpHtSheJQmgPfmkYNzeq4oec4hmkaIlX
         LTKT+QiUd6TVkEsxJUoHTAobT/FX+PtiQ4Ymxr0VxkE5jfF2N7IKajx2e3Zo9CN5ZAQA
         wCOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663041; x=1797267841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1smY+ueGtAXTdDOLzuZos0cWYPa4tlGeBiWeqxs4uE=;
        b=nhpprtaN286MU9+YCeFHS+8vDuSzkrlNVeoegTO/xzBLVxEj/LalRX6mmGkKnfF9FW
         l0NSH6jDhFOhktP/60fkgqsFxql7/7iPB2WLsoFI8a/bFhnthK+jJRtclZEgc1tvU/7m
         06Prdu2m2MjBQPHmBv2xuvUrehs8IXkSzYwpsye5lnL3JT/Il4fLjOI0J/+29X8y7bC1
         bc5RcwQn+sVhurBh7eCL0qMJhGPXFhkKxlAqPsfjeEwSdTBYbZDPg5Ba6HkEC6xLfuES
         nMJrP2/sbhPOYG8ySa6DBogUBFmrMALIUzxFefVi64HLw+lrxp/q641DgXz9VH1vrsEZ
         /wSw==
X-Forwarded-Encrypted: i=1; AL+hErEvvI/WBjfwQzTgjcUSGx9og5DW7Bgw9WuaEeFeaU2Zs5/XhJ8vkDdxlkSKrhRcyedwoFcx0lzQxA==@kvack.org
X-Gm-Message-State: APuU4Z/pA5kvTFnn+F7E8l98qXstKOSSdfRTjm2IWtbldTNm1LGM0QIT
	yupcFRrFLYikN0WgWz03oO/rxiyy4ZRHTprjKdoKLgYTj+jpbQPFUUuI
X-Gm-Gg: AZFdTZeD2oc9SMzsIDi8DPDlB/FSNmcf/SskX/1sam8tUwvhAt19LkZhw6jPtJ7vyku
	gQ+xI1D8m40cAW0V/pm0JY+n3SJ03H8nBkmwFS8NCyP+Zxi5bIThpJM8canLzvtjr2YhOmD9F3r
	HuGqIiHazO8FJEKU5oqPlvmEnqIo5FjMDYom0pVeQnDWT1hzbVrYw3IFRUEu18aBIBf/7WubiVh
	12j1XMVMJ82XXGktEcXw/orU3BBZHFm+uVIpt2iH4dGbauKH+oCkh7KVAPv2e/Tjqg8QcX66Otl
	BJkTvuOebINNNF8OuqaqRmPe2h4n4kXLRhyTZ6NsHBthaQESo43dk+CJSk8s+cdxeb8/g7oKLGR
	/xNKBdkf3zWKVItJSkHdBXw7jZkqZ/oUWZbAXfMEUMni0H4VcAsTQJacUigiOnAeTvA9RzGGEp5
	g/wair/59KeN4kRDWSW17GFitE0sEgCMSA0Vi5lfVLH5mFzT1Zs4TS6ECtnXQReaXfBP260ObFO
	FCT+Z3VbE35jQdFnOGSPQmOSU87f54iBmQRVi27Fc98Q81PtV26RqP3Ol9CsN11rlO1CkR9LSV3
	0kruu1Tkmtvrgr06gW97sP0BCSSty5DozvmGDLLRnMImB8+y5wIv
X-Received: by 2002:a05:7300:3aa5:b0:386:a728:6c11 with SMTP id 5a478bee46e88-3875211c357mr12283780eec.17.1796663041153;
        Mon, 07 Dec 2026 09:04:01 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm66347611eec.7.2026.12.07.09.03.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:04:00 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Harry Yoo <harry@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Danilo Krummrich <dakr@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	"Jose A . Perez de Azpillaga" <azpijr@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH v2 2/4] mm/slub: use kmem_cache_alloc() in bootstrap()
Date: Tue,  8 Dec 2026 02:03:03 +0900
Message-ID: <20261207170310.2766044-3-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207170310.2766044-1-ekffu200098@gmail.com>
References: <20261207170310.2766044-1-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: yeca6dpzoq55s4486b7sc9gz5cy5w83q
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A7E658001F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796663042-252076
X-HE-Meta: U2FsdGVkX1/UnAVpAhT14uq6UwqIwfkBK9QLA0dTlZ2lTXLOlsUwqbJ8OVOGeH03PdLPxmdpnOKtaV2PiSeI/azWUiUcsaxhACyMNmLfdr7jFVjKYEw8OI1+IKuYFDN+wEU0ZcPKrLX47YuyoZ1/w3Q8KsaV9A04Bt5O/m6W3nt3w9BQjtg0KZRGvtrEkCa3VdXI9qU8MR3DS6ba4/oBqGT0+tte2K82k1nUJFzCk2676FZI0BnUwHCgvD1Ellp/z8rp3OL++VKGKkIWYedqM8qdfmiY6Xv5KcrfNeTdGUvwQvWUs21VkE1dDi7mXOilA1Eal5py+vOcsqffuKkKBEZpbQxV0ZoQ3n1/99r4SkJ7c5Wpx9mQihX8zwS/qZhtt481V4XedyK+PPRA013Oy3rZ8QAKhHjBJ86fYIfvO2MXHpnAxdVIIulMEl62RhpIDv4H4kIlGCMByOYdFFhRya7xCEef589TGhDrJb6om4qSFtjj3QTN0TZAgVbFQKnmwLHOmyQsldTuFW7IYyvrrJPYb6XCrWuCEUU5sMPKCb4ceHTFpwVJ6eOOYrxwI/Yqkh1tubAIPAgLbdCeym48409uFvD+aoe8EMjQ1gfY6QmfLsE66+uFhni2Ve6vYdRp/x2wXBEOYJDuFa7u8sTP//IbM2sgnS9ECJrCxDmZMF8BwuVvK8CB4L+QP6C600S1K4fhGx26T43RLGaN0UU+rGZONHY+Xd8rTOkBMUQ7fyc+rNzTWQniXST1HjMqYrGsvynefw7k5QbBVce9FlCT+S9qWyhtLmTRevzbtqCLm1j4K8O+OPuKSvE16HkPbs7GdU7hpQO/IwPioXU7o68+2VWlauuJokIWlyD+SbDP4h3wcktfJ4HcLdYG7wMBFPqRvIdTHYdeStNQ7P/oYt+lc8vFNdienOHhGORrM5JrIVFO4zcGUWzEBjXP/felG1TRYj3IJNL8kH7Z/V3XZpr
 SbtuV+tb
 s43lw6xotXmmxnKaqe3iKehXcXHrs4o1l5mRmHmQp4X1gDGAlvD563yiUWo2NLX9nEf6gZjAeEFhPNhE9WQwCKo0P9H/fp4MVXzYxId0fiNUe1FXFZ2kzxpVq0Iq7iBYwnA14FskfFKEKl6rrq19+e7h5VOqQK0wQVdFH9J0V0S6fHz9yu+0+DR0/3pFfOwVffROJIf/blc8Nezf4z6CrYdm1EMj3/xG5Xmz/7OewhSpElubXucHwzIw0ZiIIDLYEVbNfvMqtTzMnEP3jP1EPgCRT19qIvWlyfbfMdvgYRiFZsF/iFVL8RgPSllU40ALX30t2AkfyfoOjQpQ3NrUDnIV23nhxcEIdjW9qjSinQYemuFvOXsuYCw/uAW4XGKqhjiULoUiJkUlgreBulESLpedzcVX44diPmObrcMzX2538ph8kRiChaQR4X6SfCfHSawJ+40iEyRNEaHgd95F3b7+QkcwrCCLuU4KuE3thw+4Xmp2anBYQ7M3PcrnZpdQ2k9KmJKBCEnyPy4KnGcTyt4mbP8FFYabOGlD8ywliS/FaL9aYHa+xltGHMfWDWC4wlOTcJL5VkfQAPFHT0+g348KyLU93GcEtX+3Hk5TsMNzfTpttnc40WGY6juG4J53NIUYM38KkvTmEcW30KYSaZlZWMtRIUa7MMVAbpnKWaigfBFU=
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


