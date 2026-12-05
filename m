Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30DAB606A32D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 05:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=i5NHtNda
Received: by kanga.kvack.org (Postfix)
	id 304F56B00EF; Sat,  5 Dec 2026 00:03:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 28ECC6B05B1; Sat,  5 Dec 2026 00:03:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1564F6B05B2; Sat,  5 Dec 2026 00:03:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D4CE66B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:03:00 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3E460C0267
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:03:00 +0000 (UTC)
X-FDA: 85508734920.23.A862BC4
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	by imf25.hostedemail.com (Postfix) with ESMTP id 95DD5A000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:02:57 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=i5NHtNda;
	spf=pass (imf25.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796446978;
	b=d4tB4N9gsJXXuNCjZNKVrOb0mgWOIEY4nNhPsEcWMUTUkB3BDFmQguRiDrFE6i7Uxf5azf
	M9uunwb1fa1jtnhJE/7fIscMloK8rDbBQAvxsLxv6Kn5IwkQQnXWOf4Cj7mVLwtxdk6eVz
	lj2WQoCY4ngxsPmachTM6mqEc6S9w04=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796446978;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eBLdPjP/WpmuwujU2cjDqgtjIxm0pSsmxZKC7hnSDRk=;
	b=B2lBdwb77VcWcpBOKvQm1WnaTJl8XBilGPEgH2fS3KJXUWtORUQqXixb3Q9F7inrq8w3uU
	tIiDadrmowC8FhKeF+npSCJQN5iN95b+ia0JzVpJR2A3vNweuNFAmH/x34y+SFWWrmSIWM
	PXi1HIJiek88LphsfUP7Kxv7WFn49t0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=i5NHtNda;
	spf=pass (imf25.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1085431a91.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 21:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796446974; x=1797051774; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eBLdPjP/WpmuwujU2cjDqgtjIxm0pSsmxZKC7hnSDRk=;
        b=i5NHtNdaOwoNeJAcTwn/p6JFELk1U9OMj+bOOmfwcgDGh8RBQ/O6t1Dk/zCG5Ksxm+
         vWVFEkgfrqKSx7CaxZ607ANNrZecPfyMdm+YZTbfqDzXu69rVqtsNxiPVcVxJf1r7T3s
         0IY2zcr3hG8vBjBLfAGKNw3nwqsJxwwyJdHl4IMWhPWqzbIU1h3qdK9qGJvPlaJbicOh
         ibXrtUA1e60AofyRDiSEmrDFlGuzV6aAwVNkdlXkrQS700fOQsGojaVpcpxIt+Vrvvpz
         ofXigvNJs7tIkNI6ME+7Btpdgi/A0LwtjeSmFdCUcEBvaFGf/IT6J/Me6C+YNAIwovMC
         jVMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796446974; x=1797051774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eBLdPjP/WpmuwujU2cjDqgtjIxm0pSsmxZKC7hnSDRk=;
        b=kpUExLRtwiCjquyVDNDIWEEz0pXdlHexabeQIPBDU3CZX09ixbthjJ9CsX/DcRvGe+
         bjU7tAkD+i0NhBop7+XkJt5edMX1PoLv36PEuMV3RFDcl02GiOiofZgNlZoeuZeVqF3I
         kZzyDQmFNXQimOM/ZqWj54IOOQcHhPYSaK8oc3JIdpgVgqHIVjN04s6/8IAzI74rgskt
         c6v64BKS/Nt9ECKwXQeDX3YjEJwMbmpXfl0rGI9OEg3FTK2jfJ6mH5WtRk8eFnDTFkrN
         v7JFKTWMWMEFtDCy9pjL8IUJbkz7gUIW1X7cfW8zPpXeUMz3iSx3zlWVFw7xQo9rxxzC
         Wdtg==
X-Forwarded-Encrypted: i=1; AL+hErEPj5UofgFZPDr8d0jVZm3J4SqpD8ct774NuaMlqv1Gfg0t1zWZ+xKm/CgqaxxqwKDqujG5i0js9w==@kvack.org
X-Gm-Message-State: AB4q+uEF4KVJ6TMF9+Evf4HAruZls4zb7vSwrkBUdbIxTKGLxeiRYOIW
	8EIQE1NWAwfYcG830lAc8s75VOceVGrmwTougkD14XHmVg1+TE0uvEsphyL45hXF+/Y=
X-Gm-Gg: AZFdTZdGL0Nqz+bHsi2UvcFRnzrFG1w9Bi80lWq61vwWAAt5me5dk8IATve7MLZnxs6
	6siJD1FCtbuMbBjE2x2phhLqq8o5umSeBEXL4IB+Y+DboVyxdzN5HnqBmtk9JRzLJ1D/DCN7W6d
	DaQRbdVZI08JIgbueRtGn2by8CP1EzGt3b8LKdAopkb3/3jE/p3kOZeecY+ZPfXdZptVtws9DzW
	M+ntpIgT0u1W5dat0Xxf9jyxe91MsLXJLZVhLIbq02Ne0/iC1qc7ffFjmgigKxOiGNjCNuayTA+
	knK+6EhdgjKZgPP/BvGPtvHqTRIK8Ny+1FtHwFy6TZt5W+IIvJoU5pXGwCPJhQMpx3O3EOHQXDK
	nWBcQg+mkcgSnTuGXZYI9ABEor+qVaHMOHVn5vrLvP9uRJOQoUMM9PW0nvaDvs64dDHBf2HZV1q
	c0JEJlkKLTW46nPiWGidbbgO66QjiuAHW2vCAcIIpnvVIAwuZ5e2D4Z9jg5usMuvnMCsfdiP+hx
	RcQcvX0MtYZY48nXCjuyhmJh4FdYOS06itiTxFD0NyHpDBA9KLH3cch85WvGLdKKrpC9IvEb1q3
	W5Z11k4bKfcyc9jBtYuSxpSQrxqqzIrIef+irbF93qTZQY+XV2wjvt0=
X-Received: by 2002:a17:90b:528c:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b5e0695f89mr3960773a91.47.1796446974424;
        Fri, 04 Dec 2026 21:02:54 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168ca65bsm1296880a91.4.2026.12.04.21.02.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 21:02:53 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH] fixup! powerpc/mm: remove radix-specific vmemmap PMD overrides
Date: Sat,  5 Dec 2026 13:02:38 +0800
Message-ID: <20261205050238.35554-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205032627.4745-6-songmuchun@bytedance.com>
References: <20261205032627.4745-6-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 95DD5A000B
X-Stat-Signature: 58zo7mh94qph6px7pzgm5mx589nftuk1
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796446977-605056
X-HE-Meta: U2FsdGVkX188bVmzJVgA+Vsi5+XVaEyc3nlZmhJb8Q97gvVNIFEF2lTumBeuQ+PirYKT7U54YSFi8TCRhCV2dF+uOVr9yk8Ce0x+Sz2Q71oKV5O2oaICWksy05TbodieOppAMEDqYeXss1PCQ15MMDFyTjfbV0mHCYy00LwKf+AFTAkrC3MkAymd1p35bBWPDpvjwIUG4DneG5Th8PP7NTpWgeV47kckmRgM8icwKDQcmcvXprMaqHoJDvhkJBQ1TLfRuX/LIxn2tqzDZV/t45iuql5dSiK2RXDNjmeBnp/J4kO9tqOSrgJC51hgeeW3b4tVGIMoJ38+sW/6xsygDg1Dbie13gaRWkpBGYCJrKmRWv7P2nOyQwO0dtvrepXn+cNVm7eihOKnj01Ubc6dirmAC7feFLJ62smWiy3GoYD/JHdntXnqQDD8nLuPBawtS5JbNesCbX80oJNd/vKp3dYytcwu5vlyIcGR5itMbLl93u+kw25d+REjKSfGkVQ+Mi+rDTXuirkZ0CfLKSMFkRu2Rp9L6mPHqJZzWLUNnpajt+uqdy47QHfeia7tBeNIfuo5KajbGminB318aQ6WJhVMBL3k9A0vP9xYK8st+y/es6akWX5vtlTiOH/HWml3oBVtO1QQrwS11RsS1TKwhGZVQJdPaN5rMRGOK1K4rLkOCG8GTgn0zeq/OyKHzKtNp6SSXmXFwbELfLmvDO1BfjbQrJdKCKwyUCD+fRcs2HSE+vBwRN+E0pyfdax+IHmgLCAjDcWh1Obj0orAUUqoi+/30XSW9w2BLUMc261StV6R0Eo3Q93c7njGefcDvl6amin31I1xRMRT80XethCxAc6QtQvEj9wYA+MFXmg9MQlq1kvqcpzOjWgGzz7qNwoVnPKqX+NtGLn2fm/DbAaFuoY7FuYnp2iUEGT86J3n/yxtfUw9/61+WubO1YqndHB9GXuE/tg91N0sCKkuWM4
 J8fYYYhZ
 sSajuEwF02Qzc3K6P5OTLoklnCPcawbjjlu4gWbFEIiKkBMIsT5a7R0yOBSg14vCKP/r4A5kddZXHqCEU0AWaxH0SrSiPO3HezPA9LiLy5lsSq019u5LOFhLx8XEQymya+mSJMxXhDq7pJtzoHaczWWCX0P/FimZvB0T2eDNCgKYL3ylfeF6hoao46s9ZupZpWBBDW0o7PejgsIyKTLXBXKqNSPwrWbn7xhlJEljJTWirJmafHIktvoDNCuzHTPCtCWbhu6/NtnWxuqqvYEJZntvBRWwy9qo275mYTWgwBWcmU1MQwnAihrowaEqK0VgIqkUeob2n2Y1N/UXxTFt7FtMYCdRh84nYCRB3Y+61RU7IsuwFekS/fTDzB3fPn8cnYm1PcdZwYd0Xlhy28yAcjXnRSg0hPMsTUew0njQgCKLBITbq5wn7wtLApwMZUZAhn/mNYaTjzd60oRQCGplcb544snxjWrAyvdVjgCVS9fdSRi8RioaGRvbVN2FlxN6peRFvCaypmt/phugjkSJ/+QSDtS12FpB2CAS5dipICgW/tEKRgmoyYzEFWnI/BD1cHKaUNjXtqRCp8EwUuvEOkEVE0TJ/SvY96VriirOGT2ka+oznp0se30+QDrgn+GKFywsQkdW9EWPPU0pmsQQ9ekK0sLqlSa/L7OIX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removing the PowerPC radix override makes vmemmap_set_pmd() use
virt_to_phys(). With CONFIG_DEBUG_VIRTUAL, that checks pfn_valid()
before sparsemem has necessarily published the backing section's
memmap and can emit repeated warnings during early population.

Use __pa(), matching vmemmap_pte_populate() and the removed override.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
Please fold this fixup into [PATCH v2 5/7] "powerpc/mm: remove
radix-specific vmemmap PMD overrides".

 mm/sparse-vmemmap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 2dc0b3533c3e..eaaebb9746b5 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -434,7 +434,7 @@ int __meminit vmemmap_populate_basepages(unsigned long start, unsigned long end,
 void __weak __meminit vmemmap_set_pmd(pmd_t *pmd, void *p, int node,
 				      unsigned long addr, unsigned long next)
 {
-	WARN_ON_ONCE(!pmd_set_huge(pmd, virt_to_phys(p), PAGE_KERNEL));
+	WARN_ON_ONCE(!pmd_set_huge(pmd, __pa(p), PAGE_KERNEL));
 }
 
 int __weak __meminit vmemmap_check_pmd(pmd_t *pmd, int node,
-- 
2.54.0


