Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3778A606A6A5
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ulp7TLem
Received: by kanga.kvack.org (Postfix)
	id 1A8B36B06A9; Fri, 11 Dec 2026 04:43:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 180586B06AB; Fri, 11 Dec 2026 04:43:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06FAE6B06AC; Fri, 11 Dec 2026 04:43:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D62F46B06A9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:43:44 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6FE10160808
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:44 +0000 (UTC)
X-FDA: 85531215168.05.3E305B4
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	by imf11.hostedemail.com (Postfix) with ESMTP id A66B74000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:42 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Ulp7TLem;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf11.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796982222;
	b=oO4GMZu1Ks2YseJKrTcJUA+s5iIxkbsgrhlwenwauVqrHht5D0Pcqv/s0UYuZH1sAaOQY2
	k9H1DWCOHj2tTsEZgscnz8KSVUHeVEhsSFr65IF0eVVztFlC/6mDxBbuQ4n1vWJgL1Qc4F
	QIMo7jBse4ywZE8mA79AfS5g9Eq8J14=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796982222;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L//yIjULeNizQEuxeGsER8256F3Q6udzRH+S2Hb2UBk=;
	b=zDRdEVlfDDVtHnfkmO/LXeDrEvSneXDYjeR+aakJq588L6r0iqNSB++1/cUCss8TVGll9+
	k7VDXCf82gKChUewmW7kVdPSFJMtNsYg6LNXqojPylfjnGlepjBXIIsO3dXUmBjcw8BfZ+
	HR0h1dfaD0brQ8rgcIFRkb2Td61lNPU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Ulp7TLem;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf11.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04fab527eso7289585ad.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796982221; x=1797587021; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L//yIjULeNizQEuxeGsER8256F3Q6udzRH+S2Hb2UBk=;
        b=Ulp7TLemBUyFk6MLKJ47VG5NenWm5E8mD3LGS5Oe6DwHdTQKemy85cRr4QFHuNAjv7
         o44bExoguEiAlPDgBVKSlrddAXlzEeemnStw070VXfptsk8n1aRRP7/ofNpZPisE574H
         5GlOUI3uk9Kj4r977YID9BYcBE9KWjwt5ethbIcDCT3zOll5QPYiRfYOVreqM40AnOnW
         ZrLC521oLlqTeW+sqeOF8Y9oxV68jlkh65xD1tKthFLoeYzGAJqbyvYdR8gM3aMsA/YC
         UPL9Pt0MW7kGdaUG7dl5WXSmVkt8R7IDPo5Y7O6/3Oy8g2xoVL8JeikGeW0+cgjSXim8
         QZJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982221; x=1797587021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L//yIjULeNizQEuxeGsER8256F3Q6udzRH+S2Hb2UBk=;
        b=jYqZv+urmB816bewvTIo3xGVBwOvoc25AUkI2uCwI++UQxJ8duQ9poO6zaieZrmcsW
         shJ2n3gbh+ItKzu4Cbibmgs0uvErVMPZhIWA/WcmDZhicPpUQH8Si4XqgQ+UT06ooCos
         viBydEQlPIlrr0+XIHlx+3zgZiWdaP628eOM1mGJwk7v+2IekM4/UePszCilY4un7hVt
         2RcOYt36EYp7NwGNFV6AGhStPzxCIL8n/vwWpFfooC9G+vbfTxmthcvIhcz4UQRdg0P1
         +NtaLFTYmFmnhq+zyjTQTwE+lUINEccFCRQy5RcGV7Gp0NX3z9OwUWrbdzrTOa34Itin
         UiVw==
X-Forwarded-Encrypted: i=1; AL+hErGMso8fhusX5tQ0jrgaw13zYgbXwwUk9bX+YPC6+/X9CmkbeTc2/o65U3V5yyaHw3Br6VpHsnQPuw==@kvack.org
X-Gm-Message-State: AB4q+uHAMG0D386mJErj1KtWOY/xKqPts9VMF4b1tC0byjEVraMaQG5H
	2+oeuB13+7LwdL+Qt46HTLmiWqP/EonHOgI/+cYp7bRNYqMWxJplhBFXehLV1ERq7jrC47mq6Xs
	MDe0Yg84=
X-Gm-Gg: AZFdTZf915Qwmih+fKDiERMMN9b925cJlABNoGuV1BTJ1dUbOetrL0Fy6vt2uhjCgxt
	t2qFbZzsWz7fgVpd9kXEzYfsvQkHoF63a+48z7n1b6d6hukxS1DkNElxTk2mqnWMi0dSWXo6E+q
	qem+L4tkvbsouQf1WxZrNPK/COETF0Vv2Nq6oP8CPFgonxLq0wsnLPnOW5miDu1TkBdit8cuPZ9
	eVw3pEkfJlYDahQ5JsSqM3pxuKS13l7k/1BkVb0ZOE5FapKwnjEhxQohWIJOFlQ4tGTMpFmwZhf
	q04du1MMLAhVd570maC9tvFawZCwE5pV6mFqCVEAOO4bVATIsZLmOmZH3KZ7icnbR5zTaTnH30d
	zK7iWF+uxRmDdiIYhmJrHStzp5GD/3061jRIRmNhiSHP9eS8eGaGuTFTOeK3WX6kJcpndby9Vui
	dn1rWb+wtJfsm/dXowbnGfwqnQLuNZdT7QLzMW3FWk2cR0bBBBlGlpLav4iO+U5Oe0QmSIlcvik
	mCY9lNEhEc+3ZRXVpoBf+Oj7uR19WTBdtpajZ0D5PIBd/2l7mBY/xIIIPfdKM+DbfUmoA2bdNlL
	wFsagnRgFuCBBS7/KQiKhw11Yrs8i5x13n2fIF+6BvmTeYlQ5w==
X-Received: by 2002:a17:90b:35c6:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b8ba7e2395mr1734634a91.40.1796982221495;
        Fri, 11 Dec 2026 01:43:41 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm1335869a91.2.2026.12.11.01.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:41 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 3/7] mm/hugetlb_vmemmap: rename vmemmap remap lock helpers
Date: Fri, 11 Dec 2026 17:43:16 +0800
Message-ID: <20261211094320.1731184-4-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211094320.1731184-1-songmuchun@bytedance.com>
References: <20261211094320.1731184-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: A66B74000D
X-Stat-Signature: 19s1ku795oyhi4na48m8r96oonnx5hkk
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796982222-653129
X-HE-Meta: U2FsdGVkX18Yb27aYW16JLPgpmfvsJTxT1oWdcLASTiTsL3I5PqneTU5vjZhEdacUqIXlW6hAZDo7obBndhTS2jqdlb6BjHngFIZSCFtyITOL3RskW5gsoQvGv3XDDIK4yLtnjqDpJwhsGzDujyjGT0XZwpKW5LA3SvLLOtThgxxbgn5Zyk20Xyb/s1uoJ1JLlL8uWJBPzMdMudGjf5hDLFGHB2hvbcrXSSnGnPFMDrXiipSbC51BJtbSEojF4ZNjTfymQcYOmdhQl3XnCT/powrcS2OV8rxvXRQK67QYdBqt9wEJGlngtYXWDKCjpQNf7BXoRfotuP+j3LvPwk61OFqRDNSoVh+JFdjdx7quMiHsW27dToq6wiHRR5g64Cuc3Mdwf2bgL1XbRuhpBrEyqrK+O/Nq51XSMcVs5tZP7S5wOh5W1Yf/GW9r+lEz13KkSATZIQxOUdszIOC9la6CQem0Js6uGDZ5Dgo5W7fALbUf9UeK/AM9aFSR9HSOP4QCIyYXfqLZdKWsGaJjVzLJJ7IlsRRF71MtdSluEL5MAEpNnazYwZdFoGXK3aP267MKmLn1pSVOfbVBW5xJ+v5V0rbT70LW8V2efTWhRHcFadJvIxXRcxUJutP5MeQR3ERxMDPWW+MS22ovdF2jhJnma/Fg74OCUzE+kuBMi2KIBKpK+klzv8kuwC00Pf2ge+6KuFS3iMLK9S7gSLiKDqpKyKd0v9tcQLS85yGGVFiU5NmfcULLRgauvvMXtidFFFIYLwND3PozyinP/grLDRSTFSaP7j9hsQ9k6N6S/F6PAVaHcD09vRJljLwozCDD/yitucGdvz3yaTynEdt/MrBFKs/jPcsslhtUnoOgrMwBt+YIGT2T044MFYo59Tu3d+6YGLZA5Ri4cUzkzuRnH4XoPidZKpH7Xyqr+iico0P9YB2pX6pfaED2H6sb6Jcm3Kv6+dPdI8ww3wIH87YbyP
 YrU1OcMp
 vrhGmTQfUc65kY3LxsCZhkzk3kO662Uvm1i3t9seRTvQrvy1nIwu1flA9D1YLNkblNR7Cpe9iECM+IAWXU3Dq2SbadZawF4XLCa3CtvK9reZKo7FlXmVPaAdjJHFO6b0Xk9dAKPPaTzvLdlmtFk6v52+fp/PlPs2hSe+QXklqlTwt51lrnMhKi+wgmOUaRcwcOiVSicWtQnxNFu4+s3w8CRIwz3hJeWan4Q95bLfLdQCZmwlfDZTMAw+ISXCkGBSKHpOlD5ZxP/d9rj3aRz3i6HnufhHbWSZTQSoTrojRUpA0RDQ4lannfk6EmuU2MSTcczlBVUH9sLniFGgsl/Xj2e/tAeuAcDtO44Rw11DaW/nysgrDjXNJg4b+UGJzi4KVbrduPz6aZka0jlV3ydVjlf5z00J4uCitITlhxbQ3kQ+hKjI7ziuLAkAI4XsXkLms3W4OVN8oxYBgkK53SUAXQTP2DMHBQq+dVyTAWy+i0CrjwYXGTBptC7Juro1qPYwQPvcim6vBR+WNftSrHUnu0OIW/ObSRqvpFzzDH1ewWFkTNNRP6msMcrL1x598alBfhbifZQeXSOtMSBmvE1Sw0cy0F68DubCMZfOs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The write lock helpers operate on vmemmap_remap_rwsem, but their names
still carry a hugetlb-specific prefix. Rename them to match the
semaphore and the vmemmap_remap lock guard.

No functional change.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
---
v2:
- Collect Reviewed-by from David Hildenbrand and Qi Zheng
---
 mm/hugetlb_vmemmap.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index c75faf3e5510..bd00037e4d42 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -22,12 +22,12 @@ void hugetlb_vmemmap_optimize_folio(struct folio *folio);
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list);
 void hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order);
 
-static inline void hugetlb_vmemmap_write_lock(void)
+static inline void vmemmap_remap_write_lock(void)
 {
 	down_write(&vmemmap_remap_rwsem);
 }
 
-static inline void hugetlb_vmemmap_write_unlock(void)
+static inline void vmemmap_remap_write_unlock(void)
 {
 	up_write(&vmemmap_remap_rwsem);
 }
@@ -53,11 +53,11 @@ static inline void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list
 {
 }
 
-static inline void hugetlb_vmemmap_write_lock(void)
+static inline void vmemmap_remap_write_lock(void)
 {
 }
 
-static inline void hugetlb_vmemmap_write_unlock(void)
+static inline void vmemmap_remap_write_unlock(void)
 {
 }
 
@@ -67,7 +67,7 @@ static inline void hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsi
 #endif /* CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP */
 
 DEFINE_LOCK_GUARD_0(vmemmap_remap,
-		    hugetlb_vmemmap_write_lock(), hugetlb_vmemmap_write_unlock())
+		    vmemmap_remap_write_lock(), vmemmap_remap_write_unlock())
 
 static inline bool hugetlb_vmemmap_optimizable(const struct hstate *h)
 {
-- 
2.54.0


