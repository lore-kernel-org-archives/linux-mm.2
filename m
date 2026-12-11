Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F7AB606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 04:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=t9yKfuhN
Received: by kanga.kvack.org (Postfix)
	id F1A096B05B1; Thu, 10 Dec 2026 23:38:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ECAEB6B05B2; Thu, 10 Dec 2026 23:38:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE0B66B05B3; Thu, 10 Dec 2026 23:38:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B898B6B05B1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:38:18 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E6AAE1408FB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:38:15 +0000 (UTC)
X-FDA: 85530445350.09.0A9E535
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	by imf31.hostedemail.com (Postfix) with ESMTP id 1149A20006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:38:13 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=t9yKfuhN;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.169 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796963894;
	b=B7Sv+yHTwiHPO6MYLWmwriuMWI3EZXuhgwsQStxO5egrUqIOSzAeGjIExVf9F+73EYf1wM
	NQg2CfIlNXQjT4OM86fS6vY+ZF37rHPvL2837y+NqxouzVM0OJJueu5gXr19hfmqr6JATw
	5lFQ5DkgMemOnQtPlL1mIewEM+4OUWM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796963894;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=vos+WnXsukE9aC+4j+CvivqbCdhGR/773tE/nClVDwc=;
	b=brZe4SRlLU6dhMZYhPtNmNILnD6BhZyzqSdkebXRZKObA69/TlInDZEJF/TvU1+x8WqQS+
	0JkQenI3gewigcbmHmoI4qhJ7OG0t7ex/1KXkp06zEO6YGtu1PLa9JaITa0APKRFwFIPQ1
	Ia10y7cqKdRHnFOWhGzY9QIdQdA2+fg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=t9yKfuhN;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.169 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5e346b658so2506007b3.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796963893; x=1797568693; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vos+WnXsukE9aC+4j+CvivqbCdhGR/773tE/nClVDwc=;
        b=t9yKfuhN+jIv8dUUGLerfDiQObBCVCJgBujDy2beSE+T321g3TAXAxkWkZl/Hom02c
         pWGilJNwSQJVPIhog8ZfBgb/n0vKuqQ01z2OL7kTwN0yYIDhT4Qjm906eAtvePw3EIR7
         yNSWbJeEZllt5qmiH0uVBsRoqrO55OsQEYtlE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963893; x=1797568693;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vos+WnXsukE9aC+4j+CvivqbCdhGR/773tE/nClVDwc=;
        b=1EaW/Xri23JFzTl9MQPHy7VJsi1kJ1otGKM5FMKAEA2/nHCyStsJd6wTxSx6gSe/gz
         BhhSdulVaIE70qJ9XY5qANGI8Ndvc4d8t6qD7dZjC1oSJ16G4syYOaLgiRUglzcK7qR/
         Zq5lMzmpxBaJtd9gzl+WhFBSoJJPQX8e8V09CEjiyil1q7z27gu3HkuCpFkyBfKQqm/E
         TxnORYPlXL0fvs/c6n5MSzfsxtpuJP/ZM2miZ4nf6vKneADda86/rAcpAdmDsgRVL5N0
         9cRPgZ4a8k8+Pybxg6JjnfFHRyzH3uxHVLcTmCQeDxZ+i/BGQCOdS94DzyRRGmtV+Bjq
         PpmA==
X-Forwarded-Encrypted: i=1; AL+hErEFRmD3KRAjR46G3XcCPpAgd74piBLOOLNYcDreWWee9HjiD5ZhnIJXjfIrgj88hgtYGiKmNKOp7g==@kvack.org
X-Gm-Message-State: APuU4Z+H/7F2Mm4DVaXrHq6p7l7EnNRHlQhIICNeqHJQf5td41wdEFsU
	1xsrFQAMiV5y90RDScYxAIJkzY2HVUPdHJi1fagAeb2+1rx+edkJFH744PpQnl5gRt8=
X-Gm-Gg: AZFdTZeMz6eHryIqY2ptiKtrzO0Tbw3FVBl4Wd+xFtjgwPyPzIEPfMhR9TowVmVovVo
	0yWgMRJ8JrDQcWxMc9mlgPiJorkewekgSA6jEzPgYg2ED50Mjq75piw1g4Z7xYJTWATxQxnQolt
	lZiOSCvf9Lrz63ZDm3a+6HR1qu0HXuYP1qs83nmNUerORGY0ueAuL12pv9uLUc/MQwbUAZ6FwD3
	+Yg2a7lcr+md6fEbNbRGbQnOlkTtxU37L8H0Mo8EW/c5c3vIHIU7fNmCdeTBNXlfOn9NLLx3psj
	CY9fiUNYrm7RJgYrH0YT+XHeuLv5gp/bmQHyo8JNRNkbUYOT6vLLdBW1CFIgXlQ4TdpnmRAcA77
	QgDWrz+m3/1ON5VaXxhRr7nOOA/xEoBzhY7Qdxwhwkgu1HYP4C54Ir0thIQLXwdFVubMiCTs4yb
	Rc/+jkt/VlsftBwYfS15PfgfXQL0px5mjwNyEMSloAA/ltejF1LoVbnOI02n2CkQb28GSiOwYV2
	39ODn+aOQFFmqqDDXymXcqhHwXEsir0nimH2Lz1Gd6XrQ/zi0K63q0hjVDRH1AR4sz7MR3SpBBU
	Mr26QTuxyB06k+wEPAxom6CGpv2+IAEjvu90Qwb4LeiQhL27IestItM+4XF5beqg7f4CsyawsUx
	29U5D1tioN2hOLZn2D4xXUOmSYRLy0aybnqx+T1ti2sHsczJ7LSa8Ji87co47YtEF/2tEX4W6fQ
	377OI2UuvgKAT1kvdBzq1CDUCq4zvQ2GQEEaP/iiVk42DMUHlseKCPE9nAPrM569pvJb2TiBQJh
	oxAy1TnmMpDHDfToVQ=
X-Received: by 2002:a05:690c:102:b0:8b5:6339:20d9 with SMTP id 00721157ae682-8b75eaefd94mr7356297b3.40.1796963893017;
        Thu, 10 Dec 2026 20:38:13 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebd31fbsm5720777b3.30.2026.12.10.20.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:38:12 -0800 (PST)
Date: Thu, 10 Dec 2026 23:38:10 -0500
Message-ID: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] mm/memory: don't let apply_to_page_range() get any more users
To: Andrew Morton <akpm@linux-foundation.org>,
    "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
    "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
    Jani Nikula <jani.nikula@linux.intel.com>,
    Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
    Rodrigo Vivi <rodrigo.vivi@intel.com>,
    Tvrtko Ursulin <tursulin@ursulin.net>,
    intel-gfx@lists.freedesktop.org,
    Juergen Gross <jgross@suse.com>,
    Stefano Stabellini <sstabellini@kernel.org>,
    xen-devel@lists.xenproject.org,
    Peter Zijlstra <peterz@infradead.org>,
    Christoph Hellwig <hch@lst.de>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 1149A20006
X-Stat-Signature: kka9dpifnwg5ysnt4hikufhyf4ac3jhr
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796963893-469811
X-HE-Meta: U2FsdGVkX18kL0EGwyk9fBDdIn3HcP91x338NblSiR6QEvpeWVrX5HNp2+fbi4dgq+KUetNI8Hx4puHFv39EH+3MwCCLm2XaqqQvoC/9Cyl2kWXfxI7etNScjexJ3xnmsshCM1rCE/psNc6CYN+5+zSgd9YVG1MVvnEWFGG2paboc/8yBtQGvvAlQCNi3PQNQ4Jg0O3bn8LDDnxBMu0UwB+q4H0NnZOwhSQgWPMciZA1K8464tMIbpD+bzlTBHQbVBSdIYYed+G9K1uGU8Pdi3DezrOvlzBQa/zStmYymXX/fJG5PhyY3qGd9EIX7z/xQXDIay5xbfFqKhjO7vt3ZQzd0aj9xBgocIuHKaX3Nn/nFIsbTjGv3jTfwTFi3Ha/GUqz1izCAvx2gJf6EbaKGFc3Vk0sB7pScoZXXIETYpT5Do8zRQ7PRFN6j3nXIjsCGCsdselR6KdlL1M2QcHnOzNkPiLF4YYwE9bpU4assmVzuQGbLK894hpYFyAWVM5b0TqQ/McUQvC75vfnY6hY186rttZSTs0A1medxxreD31CrZhdydFEOss/61uinkmFTDlZ6rzIuDZzjbZTKkMy925JWiZBvfpnl0QBWiqDz03bTubbKAjlNh2eZgXT1USkVdklpZETuQNFR+dKE+TFkS59nUtbNG/MAh7X4UHW1GzNFDbYdSjeB3MXOpylNkx+SiJv8+bD+uwtM55JuEbNRaYm+qjcIXRcdPdyMgB7zlW4N8KN8upVBYNOXFsmFMqUBh5I6rYyS3KYqPNUMWTzmTjZHFBnLe1nLKqqjYsRIJTHPEAaeCAlYiIQ4Szw/JcEBGWmkvB65pQaWwy1o2ustqkCE9wyJaF2bZ0Z9xoYRlt0yrQkWQ76TO8F659B+6iUcA7/9txRYmiHkBN2OaIgZUDwYEBLOTVJvsmPTMeEUg7sCs2Ntnbg/U5L185yIr7QnV2nmcSKa0xGp3w3lvF
 A4Y3BMK+
 PMj0yGrlAeySP+0rW2kDai4n8L/TMkGr0uof7zerlK3X3P1R7inDXYI2yTdc1bxfXt3MqYf1F+LCeXBrcCvY6Uus9JQ+LGWbFm1GkmdXkGuJ5Aounw/ayF3cH7nd0TMkOzBBYaCXTWKybP8nsr/77q/LpGeTmh+Dklc60GwtfDJLkO/NXFt+sdpxwNrWMhiZDW3VJPJLvh7wc31Uoe3VfBgSrUb2LPDej5GlOkUxHbAKLZ3ZXGW46q/RoL80zYudIDcCAF90woHLmuCuYoasb4A2/CpNCYTGvN+kyfQ5MCMVpQAVbCvhGOIvMarr6pwEdELYvZAuvQdS2lw+QHNgJKdmrxwJzns09mf+4UKpjQWOZLvALmbW89JClYqs/JpQgiiE/kUgKmuyQobiHsMKJGBi9VhWCC6txCS3XIz+QnGVxsGo/1ZhZq38yQQ0TDpw/YVwMq/TIbe7VG7X5VhHiRlxfyYC/TqvxSKGKjDPhT0nVDkAtjX09q9xy3VTrsrf6Uua8c/1Y36VnLb1Z12oSwKuOAdyxKBnlw41qI9gCLdpM/TATVZAhJXnjbzauUNRanX5gAUWcs98JvnFW6nP+UAf1M1VIIYMXo5kz5WFdJizdJV/DH+62zIgX3TRy01vF8FaqZe2IhYbW+t74Td4pNEkf2qTIWGDyQSlJNLhviZyLnCQaUKFgV2hnSRvKRp6zaQ7YVs/isY8z1AjuHyAbRrdCN1MQqM9UPsSu8olNJbwOanU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

apply_to_page_range() lets a driver write user PTEs directly without any
of the checks which vmf_insert_pfn() and friends do. Drivers should
absolutely not be (ab)using it.

Unexporting it needs longer term discussion about what to do with i915,
gntdev, and privcmd, but for now let's make sure the tumour cannot grow
any further in the interim.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memory.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memory.c b/mm/memory.c
index 7a0ed3a9ed2d..9abcc4e3a06a 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -3740,7 +3740,7 @@ int apply_to_page_range(struct mm_struct *mm, unsigned long addr,
 {
 	return __apply_to_page_range(mm, addr, size, fn, data, true);
 }
-EXPORT_SYMBOL_GPL(apply_to_page_range);
+EXPORT_SYMBOL_FOR_MODULES(apply_to_page_range, "i915,xen-gntdev,xen-privcmd");
 
 /*
  * Scan a region of virtual memory, calling a provided function on

base-commit: 5c05274b2f45e48d714ffe012533f104d3d67d5f
-- 
2.56.1


