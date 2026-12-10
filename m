Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A906C606A338
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=md/OkWmW
Received: by kanga.kvack.org (Postfix)
	id 97C7B6B066B; Wed,  9 Dec 2026 22:14:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 905DE6B066C; Wed,  9 Dec 2026 22:14:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F5976B066D; Wed,  9 Dec 2026 22:14:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3E0E66B066B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:14:14 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1982EA81E0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:12 +0000 (UTC)
X-FDA: 85526604744.27.FE3EA0D
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	by imf10.hostedemail.com (Postfix) with ESMTP id 460B0C0010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:10 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="md/OkWmW";
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.181 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872450;
	b=XKoJ+qYMRlixX77XSdCRPOEx1xi2p5SskByauIGgWcIKAPqJYfyeWwhWBDvBNqTKG+vzlI
	eEU3KEyQecdWXQLOoTRWAUOfe4OtRBADOUE3nLDQR+W6FmEfNzADWicV85p+NTYLgJqEvB
	gXDiR81BJ/oBXLUVX7YJR9EY2p2TZ/w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872450;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=P2FnDoi58NXI2F9jrxwvcIAWB3rd7LsYTL3JSdbkLJk=;
	b=nAav+vcIrUK9vdxdou2/8qWLF3Ev6VqhurMjNgIU5lC1eQqJhMJi266wyLg5QxoT2lUBEp
	ih3ntd2YEo+bEncqPKZScpkOndnE1HP4EILSg6yN/76EIdNlPypflxqefaoDdlekOfadBg
	pxlG3LpWRpxyPOeULP0PE34xYs5wfUU=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="md/OkWmW";
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.181 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55d846e884eso1143001cf.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872449; x=1797477249; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P2FnDoi58NXI2F9jrxwvcIAWB3rd7LsYTL3JSdbkLJk=;
        b=md/OkWmWcDUBDYgiUkJhGwaT5Gb11f6LslTbVdReQvcI/ed3jnLQG8r6WLGlT4oxw8
         6cI2joMm/B2WQBMmGibFZRbnhdO6OxmeqrdGrLVz6YAWzo2PfH2uN0FzlSFBWbyG3N4O
         MIHhcWBvUhdWN6ZzCiBi5a3rph02+SDrxxS4uPEd2QIR9XF+HS98HrlYDvypLQipOTVs
         Z9BjD6EOLwSOaknoiAfBVG/sVs5yXUQu6+dEov5LqhpOiiMWQ/lLmHqcbDIpXvG+5HoI
         xMmAdbviZQVM1pSYGTkSdlfICrjdbIIy0j9V8EAW1SvQ9CQf2HBRBNY0InNgUx7+D3RW
         t8jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872449; x=1797477249;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P2FnDoi58NXI2F9jrxwvcIAWB3rd7LsYTL3JSdbkLJk=;
        b=LibrX1WJBUsya0Fi4mDdmiLjqbolzkG/phnWPWj6m4WP6/Pmlehw3/xJ3P/ueq/SxN
         Nul/p5T02I7SudSjX69bsvM2G1/1JZkwYQ0D2qz/wvc0Xw3q9ZGRgrKL/Akn1szYWyG4
         vXAHAw7wQT5en5zSgcYoLJCefNUdS9MC5RHNcOmuNszFxybxd5DJhr8i5CgH81tsQjWD
         4NQXG+0ACIrLoJsON/GjuqKOffxZYOP6XR/iWTvp+48YgGn83QkyrZ0IB90lVR/ETt1n
         ZmhrEm1Tf1uycLW/ohd8JCDP4v3s1/14GfzWb7HJ4yk0j3zuVin/An6Xxb3w51nHJ19W
         nDNA==
X-Gm-Message-State: APuU4Z/IjWsmqmBKkPy1Z3x5IeJ5TVbdwvLj1pyaZukVK+Ucu10IFfVk
	zAxipL7ZPAcHS9xDtF65Ggsl3koCUNJvu9Z9EFg4w91AZrW5pIA6CplFvzLZw8aJR+rISFd/7ML
	jqW1H
X-Gm-Gg: AZFdTZeJlKTuOMkd7qsf2h2RrrWGsQEr2vgK+5po08dS8NtMKW8GtmcbFxT+jTB/AmM
	5hTPxHzdO0S+tWOPwYOBal2QEOsD8hikLRhANyW0TbimvC+brbJXpXQmxDKDTkg7IE5dwJXLNk3
	nIFAJcTGZ7d+Lm7czFKJIZ9MKaRTGCyOFVe3Sjz+9/5lGbUgboMZuvjxPwW9g2ohZNGaSK+s07A
	kvmoM2dbAr01Hc8wuW+JXf9TAgFZ0z+0ep0JJtBp8/9QwonsgAmz6W6tGVn92HCbJWAXBLq9DDt
	7J21uW1pNnE/Ty6lGpLVzbPMy+LpTyy+Y6NS2Z3y0h7JK4GgqNgbs70k5bVC9dI8V52ls8B4ila
	wT6DB1hABjJU8SuBkw8AqyLoArdEC6tXu+cvpDfdsmHIoMMVyDB3/xPz2AvuO6XAFILe9mSBXMc
	ipYl7N9aF9gbhfcwJ6SeVFdQPYdwdnrCADlObEVYcMiqOUcSGqU5Qv20UbMFB0STw5dWeDAbTqZ
	CZSOFJwKh8vdrwff+LFRgFDdSJaZdU/lYjdW0H2HwWnYfvW8+L3ixUsjOZfgnxefxmQ1Vk0NWng
	vsCwgpWtG7szHvIAB4TupeKjqYkvkYsEk4sItHzXEkfBO16LrggyuxRrN4fGBBCSWw2NMiMzDd8
	rSd/eI2Ut/uE/Mo14O+pnvjJk4uGB
X-Received: by 2002:a05:622a:6114:b0:536:64fd:7b5c with SMTP id d75a77b69052e-55e7da75151mr75568501cf.58.1796872449253;
        Wed, 09 Dec 2026 19:14:09 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:08 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	ljs@kernel.org,
	liam@infradead.org,
	surenb@google.com,
	vbabka@kernel.org,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	david@kernel.org,
	jannh@google.com,
	akpm@linux-foundation.org
Subject: [PATCH v3 00/10] mm/madvise: refactor cold and pageout page table walks
Date: Wed,  9 Dec 2026 22:13:53 -0500
Message-ID: <20261210031403.3567263-1-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 460B0C0010
X-Stat-Signature: w7aox5s13mard5ny8xi3xp5np6q751iy
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796872450-958264
X-HE-Meta: U2FsdGVkX183mCQHxtjEd4YGRDJckkT/AGbeHEeHVueTMf6f537Q7mtC2SFxG4Xuw66mnC8TjkryheQ9eNoi14Kibtpm1PGGfLuGECE+AbokE3q31bDACUKSDzVkNr/U63PXdUyLjyOSpsB6Huo9RYFKJ6oDydnwV7tWmmIECKEz7wEEKnIx21aqL9qcBS2ZI1h4prcoV/ajRH9U1IxMgTxDFO/2dfrkGPDnOPQPPr+6mKyMUnICAP3+Xn8kWuUGoLLrs3HVe11fQtOrA70DT4tQaSJEg/L+zRnx0R8ifCaknlBAgM0KXP0bUntgVXrj/RBTah6xE9apafOUZxGDpS0FgxnqJzuxf/eWD0SO+AGSBr+Qu7iY3+S3LP6fQmcsghSb/+R4RW1FA78ipLoT/JO+CQ/TGAGS/HU5RjmLix28bVfa3wD4zQo0PASdHjCWfZd6qfRMdE6RvM3705LwhB5Ld6FATAZlLZrsn3jC03X1GU9/+MOE1MeNlCT8jzRfrwqIe4qS7/FulkUEtFCB788Ty5xhZXfUZN7N2E40+nIEVjc51RgEBc5R0vCEtKAnBESEAcJohrmiCE2Ur7V5rbLjDsmpe79aQZft5MWzKJfIP7PZZhEqy1ontSxTigPPUXHruI5hMzb7Nj2HvisP2ifUJKfFzwpf2E/nQoOBOTPGf+moYk78+cwaRsScPb/Adv0k7vFF851Brt1FEqXSxeIipLgKKg7DfVtVueroTZNWn6/iFMsxQDZdfNehLgsiKqW+fHFx7RbH4ddpL2wAmkJU8o0CfjSsGOjoAOweemCcse869u0u0zbTL07xgbyc1XR+NgUiHyTutoo6NW6jqqrWzy34aJ7VpwSpsK+xQlZFaktjDrlBf+dAWzf0nT1LzEH1wm+iNS0YC/caaGv8Sda114Fw4VhCCYIWoqn4Hp20PHX4AAL0w/YocvL3nl6aQOGYCSESYv9l2/RDUnP
 qlHD8+OI
 /THuSfC9cXWJ8JiLdRqjT8FqpZjzyREmErnLViGBgVMjZylAWbLg9v2eBkKamwx4Wb7uo3JxQziQVkqa2j8wyepRnFyQ9cvrSFPNmfgwWAJlbHYgbwvH3dMpDz5OZlv+J6pf8MXBV8gXDogckCw7AKX5ADz7nObTyXHRlSYEcoetoiRgBQgIsEburmO+XBBHqLtzXsGpPjivrWFXvDemWH8pWugJgttyw2We0R/dOKe1mttlc5cAnUJmtUB2oIlX2Fkn9tP/uyjdhn6YpXRwHbqFYjdcBhnRIthWlnNxWDScXDCHOlEfAlQtj/vzRCrlDpBDCQFWFWaAViV8Bv9A3vVECzbJEr4gxTijguXApm3eslEfhR4sIS8O8upU38S6GTq7QBr8G8R1F5P6HxIF+Kz6cl6BKRof4y5ULpkdritT1x+TeTJQCsbxBd8NxaARctaZibPBOiOzmpCWRNMJV0wcW5JqCTpaZMaQRo6Ivb70tMRV5TB1QqSx3RlD68OxItKIG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MADV_COLD and MADV_PAGEOUT share one page-walk callback that handles
huge PMDs, PTE-mapped large folios, ordinary PTEs, folio splitting and
deferred PAGEOUT reclaim. Its control flow makes page-table lock
ownership and split retries hard to audit.

This series splits the callback along what each part owns, with no
intended change in behavior:

 1-3   rename the callback, share the folio filter and LRU handling,
       and use pmd_is_valid_softleaf()
 4     factor the folio split and release used by both paths
 5-6   separate the huge-PMD path
 7-9   separate PTE-batch processing, the scan under the PTE lock, and
       PTE lock ownership
 10    share the mmu_gather and page-walk setup between madvise_cold()
       and madvise_pageout()

Helpers used only by MADV_COLD and MADV_PAGEOUT take the madvise_lru_
prefix.

Testing was done in a virtme-ng guest with 4 CPUs, two NUMA nodes, a 2G
swap disk, 16 hugetlb pages, THP set to always, CONFIG_DEBUG_VM and
CONFIG_PROVE_LOCKING. 

---

v3: rebase on mm/mm-new
    patch 1 - pmd function rename conflict
    patch 2 - VM_MAYSHARE conflict
    both trivial, nothing substantially changed

v2: https://lore.kernel.org/linux-mm/20261014183024.2075709-1-gourry@gourry.net/
v1: https://lore.kernel.org/r/20260922235830.2350770-1-gourry@gourry.net/

Tests:
[0] https://lore.kernel.org/linux-mm/20261014175756.2035176-1-gourry@gourry.net/
[1] https://lore.kernel.org/linux-mm/20260922235830.2350770-2-gourry@gourry.net/

Gregory Price (Meta) (10):
  mm/madvise: name the shared LRU PMD callback
  mm/madvise: factor shared LRU folio handling
  mm/madvise: use the PMD softleaf validity helper
  mm/madvise: factor the cold and pageout folio split
  mm/madvise: factor huge-PMD folio processing
  mm/madvise: separate huge PMDs from the PTE walk
  mm/madvise: separate PTE-batch folio processing
  mm/madvise: separate the PTL-held PTE scan
  mm/madvise: make cold and pageout PTE lock ownership explicit
  mm/madvise: share cold and pageout walk setup

 mm/madvise.c | 452 +++++++++++++++++++++++++++++----------------------
 1 file changed, 255 insertions(+), 197 deletions(-)

-- 
2.56.1


