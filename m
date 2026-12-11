Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65F30606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5sMnxAa
Received: by kanga.kvack.org (Postfix)
	id 5A9706B05B0; Fri, 11 Dec 2026 12:03:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55A436B05B1; Fri, 11 Dec 2026 12:03:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 470316B05B3; Fri, 11 Dec 2026 12:03:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 277066B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:03:25 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9AB0BA0B6E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:03:24 +0000 (UTC)
X-FDA: 85532323128.18.AFE9B7B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id D26D740004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:03:22 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S5sMnxAa;
	spf=pass (imf04.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797008603;
	b=hgwuB4teWSLslG0ZEjgprlEh7vVQEiqB5nVskPc/It1L/tnTtuD0KdHm/chaYr99zyZwwv
	yyW2Ouy3MAh5YI7ETxTEMYs/6RcMBDEw+0cL7AYTJmSlxTYjJMwOWDkRPMwEa2BpSaqpnk
	ygjiV74dcCjXXKJbhGYtKDQ8XvgqDns=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797008603;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=5xfoGrpWxaekwdc7bayS3QXrdgbkrOtaDRv0gNfjXds=;
	b=PLMP2XlGzch4FilSK0hHvq+RQNDIDuPysv7YC9mZdpC2vDdO5R3eSRyyuskDiMu9+l15CL
	CAtuVbCmqlyfCp2j/DH886+MWqspH/QIWEJFK4sY8SOUM5qcEd3s5lAK6mRYxmf/pNNa41
	aEwoITTC37suzSW5yMp2ahI8xzolKDc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S5sMnxAa;
	spf=pass (imf04.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F3A9B43D76;
	Fri, 11 Dec 2026 17:03:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D4DD1F01562;
	Fri, 11 Dec 2026 17:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008601;
	bh=5xfoGrpWxaekwdc7bayS3QXrdgbkrOtaDRv0gNfjXds=;
	h=From:Date:Subject:To:Cc;
	b=S5sMnxAaAb/sdBW72WDOJ9dkpnWoRDVH7+K0uiY/qJUXds+oGWITb2LnhDLXJuodh
	 nmL4u+smWYPCiZtWZSJO8IBiqa1Y23xAhTjT00fWjjizdG0ZuhELRjDD0U6E/sb52C
	 QD8u2wYxgKYrdHeAXj0NRE5whUg7c5WOxDKout918P21TYIl29sZnos8tjYo41VquZ
	 MzEMM+6SKGJQ0+mfC1ohoPaJR5qhNybylRbI6d/mtekDKRsOtyx3oGEOCJxjDHLmG2
	 PFj16UllzcY1gTzJPpu826zggK36chsi/4fgapLkmcoX4UbRbYqY2h1goDIvJRMq74
	 ha1NVH/Tsdx5Q==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Fri, 11 Dec 2026 17:03:17 +0000
Subject: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
X-B4-Tracking: v=1; b=H4sIANQsHGsC/y2NzQ6CMBCEX4Xs2ZLuBip48j0MB6xbqPzUtEA0h
 He3oMdvMvPNCoG95QCXZAXPiw3WjRHolIBu67FhYR+RgSQpJETRea773mlh7FuYDE1mqJRaGoi
 Tl+cYH7pb9eMw35+sp92xN1obJuc/x9+Ce++vlogqp1ylSIU6lygywZ0xM0kpy+LaDLXtU+0Gq
 LZt+wJcHe12twAAAA==
X-Change-ID: 20261211-krealloc-fix-f41f4f290c0f
To: kernel-team@meta.com
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>, stable@vger.kernel.org, 
 "Harry Yoo (Meta)" <harry@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@suse.com>, 
 Danilo Krummrich <dakr@kernel.org>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D26D740004
X-Stat-Signature: w48ukfub8gmttwybk6zb97u617a13m4k
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797008602-773000
X-HE-Meta: U2FsdGVkX1+uHx3LG4V0f/Rmbc9IPl0SrY5Ml6+GmzX7ZqLP/wfmbBMp05cL6hBB6djcSgabdkkK3BoFS9S1DMBIKXAifSPklR2LHbrnroQud8t2qiuZmUG3VGapm93UJpI7rj9BSgSD25Pir0Vg0w5jJei8rcUww03+A2eSfIvoOOog5gXdWwdp44AM5nUYTP1HTAXwQ+OCtzK5/MJg89izSuNUjo/qxMyaZxoGD9aTxv+2ymwkG4UgYrA69ECc87IglxcL8O0jWqa4JvwE02rdYO3rGtjms5iq1cOkNph11PRrE7DxTDE/C6N+LKuo0keyE8Z7C+QBx67UQvPXFGtwA7zxdwwGQ49paNHIrHewQ9FKfGH08ZRnxDFWyzvLtw7WiS15gdLNwwYkanN0NErz/aO2J33v5x3y0fGlkVdXDGpfAgPP36LRqlGQadd/vWRNPqPIslhGwStI+4S8eLnnTP42Dw0t/fHUbKzPbd0Qq8HapInj8yvLhp79csDuYy7M1RjPaCk6HdltP0Y2S1RosG/4QZ1ThhXs6IyqOZWtg4BjgpF/anrdknO2gEkjVT+jjrYMMBYk3RvrudVCM0CQxb3vrRMKmzRu9TPgsHp4gkUbiWCBFnpalZCWiTSK1Ds66aDqOoo2uwYRRZLbIKdpbmp6jqw1AQ4+/7x9Wy4LOgxqiCeSnEc7uk+kF+3dfb8qIrcILhfH3hmBWVyAyuMomDsHSmhLuVrYsP4VzXePwkVsLIgS00FKAvrNF+V1Rt3qHanQ7o1YoQCCzTVXEhEELqNYMEV/a5gRWGy3h58X/zIhbmU08ptPXu4dXkczny0AZeAq1aWR0W7HzeNHJiDg0MR8srjwm4OP/dT6BnPMJotNE6Xkmbg04DSt1PRKDYaMQG4CXT00wfd2qjwhZFb3OiNkdlmRkKKT74j6IZdRrODA88gbhvrXHPhRQC2OMmh8Uq7ctIJ5DGoYezF
 hbo9muGx
 EhCBw6INhKXLCOpk7r85CiS5iEUeGpT1yjIcmLqAPBoLuevQLdODY1lgBXtdvAUcqekg6NxfXpu8/ymBtnDyis5YQta4v9Mq3PAaJ78wNsn+GmptGlVvcTuUyTiC9oRlA+VxGPfpd4GAivHWPGtN+XpseZyiOmI3Qq2Sn9PrzBFty/v4Ky53DlkNvWZsk/bDmgnPVLq764TqvRJtj4w7tmzJiCjyY0fybm1Oi/mY2nFXU4aOri8kYczFQbWu6x+lsekUO3NQpvm2XXiYT1fmIXyZp6/iBjFfas+ORyoHMquXilisyLRL2CHYkvLPY4n7Zgm6YhEanENNKxU4imF50xbzdg6kJuWFDQJdsI0zRVKudWEX9kwd1hAzp7EOcm9TgQPCLYjiMpIs8gWzHrjvH0TUXrmD4coQYZXU70ZK+FkKSA9yj3WARpDIsVablHvuFMWc2AZrHxS/9nEBRgGpwZJShPyO2H8AthdCgrqayKClHibVarnyfDFKyCfeovKM2ytAVFH8SxnTox0vXhf0vedqJXEFGTt9TnzaRR3FsMuyEElf3Rj9318cwYTg2bS2WzZ12JmpG9o8kQ5EhIQ/UlaxSPEzWDuWHkyMOTLTx35URbVjcDbkA4WdrQMNz1+wLS4dpOQADkWi+rG7C6OHLQlzU1J5Z4vzEs90FNZa8v7ZxcsiAcQXIAnb1K6LOUOKtjtQR9Qizbfyvgs4XT2Sl5C9GPlBHA8NBwesL9Je9kfIK/rhd2SVI1mah5UCCzUNpSc8svqilaYt8FVwEP0xt1xSfGt5BSBB1xLNxSXBdz/R5obSfi4M/CkVkQWXzkgcbuuMmu0p9RPmn2U5aceUTij8QZ2GoCsPbBjYc0Ng17GwAp6iQQXe61e9Z2ZCaSK+qtKMAZdiGhHPVgkU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sang-Heon Jeon <ekffu200098@gmail.com>

If SLAB_STORE_USER is enabled, the requested size is tracked and
kzalloc() zeroes only the requested size.

But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
the requested size up to ksize(p), which might be non-zero even if
__GFP_ZERO is set.

So copy only the requested size instead, like krealloc() already does.

Cc: stable@vger.kernel.org
Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
[ harry: use page_size() instead of ksize() for large kmalloc. ]
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
Changes in v2:
- use page_size() instead of ksize() for large kmalloc.
- Link to v1: https://patch.msgid.link/20261201165256.1286791-4-ekffu200098@gmail.com

To: Vlastimil Babka <vbabka@kernel.org>
To: Harry Yoo <harry@kernel.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Hao Li <hao.li@linux.dev>
To: Christoph Lameter <cl@gentwo.org>
To: David Rientjes <rientjes@google.com>
To: Roman Gushchin <roman.gushchin@linux.dev>
To: Michal Hocko <mhocko@suse.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: kernel-team@meta.com
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/slub.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index d4a5985e8356..e27a3f00a295 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7249,10 +7249,19 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
 		if (!n)
 			return NULL;
 
-		if (p) {
+		if (!ZERO_OR_NULL_PTR(p)) {
+			struct page *page = virt_to_page(p);
+			struct slab *slab = virt_to_slab(p);
+			size_t old_size;
+
+			if (!slab)
+				old_size = page_size(page);
+			else
+				old_size = get_orig_size(slab->slab_cache, (void *)p);
+
 			/* We already know that `p` is not a vmalloc address. */
 			kasan_disable_current();
-			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
+			memcpy(n, kasan_reset_tag(p), min(size, old_size));
 			kasan_enable_current();
 
 			kfree(p);

---
base-commit: 4eee01b1742414277e0b4ff1049f2402bdddfd54
change-id: 20261211-krealloc-fix-f41f4f290c0f

Best regards,
--  
Cheers,
Harry / Hyeonggon


