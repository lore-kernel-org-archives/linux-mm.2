Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0DC90606A31F
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 17:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vbtcZL6G
Received: by kanga.kvack.org (Postfix)
	id 0538C6B00EF; Sat, 26 Dec 2026 12:14:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 003546B05B0; Sat, 26 Dec 2026 12:14:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E5D856B05B2; Sat, 26 Dec 2026 12:14:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7E7B76B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 12:14:18 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F09854033D
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 17:14:17 +0000 (UTC)
X-FDA: 85586782554.03.E8B0DD1
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf03.hostedemail.com (Postfix) with ESMTP id 14AE420002
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 17:14:15 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=vbtcZL6G;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798305256;
	b=v+GYvkAEZSoJ4uZDNvZlshf/4P/HnIk8SlhykX+n+eftCeRnhTB3qSrVuNjtVTyL99qcCA
	hfmrHt1+69DXfFGYm4bVnk8JJHUCiU+0Pv32NVNvHxoqZxcTC73JWs05bbuCiIc5NaqBkc
	qyntoFUUEFHF4c45sgWZdpNGcy2aqqk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798305256;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=EPISRN0mCg2Uyju3UYymFOuyqow9uhIsPuPwxk079k8=;
	b=M+aEics7CfDXOmJwfWMkgmO1lJ018EEpfgrIT6IXGNqh6R0/f+n42YIegk5KLblaXaiKDF
	PTLPVI1WQjC2pY6CQAQ3IG8pS6Pr1Uagtdu7pzfWJS7FgXuLVYqlSbT7l54pdLNBzN5oLO
	vd9PyMYJhLiVYWkKtyqgJaZs5+So9UY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=vbtcZL6G;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso35780185e9.0
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 09:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798305254; x=1798910054; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPISRN0mCg2Uyju3UYymFOuyqow9uhIsPuPwxk079k8=;
        b=vbtcZL6GqXGa3aw9xP5B69gEoAjFmsJwJ65+upEOrMYXaGd9gPJ2h51mty4lEs490W
         1/YjrFY8IS24/BTf+4vS+xHqLrBbpzL5iHEb+ib7a/PponwzEa6Cbw1TGr2/nfFQHP48
         BINluUxucF1fvlYUU6VxhL9uJ8EyQg9ZS33HU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305254; x=1798910054;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EPISRN0mCg2Uyju3UYymFOuyqow9uhIsPuPwxk079k8=;
        b=0oVoqbjXWHu2CkkMY2k8UV9rLXMhrSSMRG0bB6PvvAKis6laNG5d6Wk/mygNAAbkG8
         ygQwDb+W/UNETWJbypfsOMvCqhoNLGT9za+dqAWPtK/2YwQUqePZ89WYRa1kd9RYTf19
         siVuGVO+istK9kkFxmiDZDXcFmGRLdiSYx2fs4VFVOE2r0VHltT6qVzGfDK5pTO7MvyM
         nLliv8E3/TLrIqAXJNU0Ye3q9eDlW5UExaeU1OYEy7DAQLihE3H/JVwb9NXASfCW0qaH
         3A89CoRTedDHFB648kBDZFeLFuIkcImTGUVMKOHG2HmoqjbKSBL7wFl6qlvASe3qGmT8
         mLYA==
X-Forwarded-Encrypted: i=1; AL+hErFi/3NvADa8OviNWMi/uqzqKBnDFmtl8PXA2YT0izOAk7mDHarLt1nHt2oj7tnAYp4/tbJCJG5TDg==@kvack.org
X-Gm-Message-State: AB4q+uEizM7c2/57ExJQElRu5W0ai0t1zDWoxS3R2IHG3XYg6fofz6Dy
	uxEHNUSC33RnrDN7a28+fAaLzuFIvbsScNUqUIRdGZH2w6pXd2sANPZ+e1BjCikx0n0=
X-Gm-Gg: AZFdTZcxA+6JuOrx/zuxNeaqtK8o9Z2wGFKeUHHQzwdUIqLQI/qbTZTC/+MWjkhfxE3
	zqxOO/Iyz+fTHFHnlLLCywlVw4nEWFHc3kJjnT570TNemB2AhSVV4yof6mpvUuiRNxzrxKc4ok8
	XWKAR3JzGuzTmB/i0naMXPdKLo2RWUQs24nLmBvJD+tR9P3IopEMk17Og0Quq2sIlypwjL+sby4
	V3HqvvVMd4OoMGrscz3tf4pkoG1fPBr0ustIaXVO4V5pRbod+L2EGOC3pO7dm163Q1Y9kaeT3iV
	lihz28oM8mRBuzr9NGUuMzayWDnJMe3Xc0k/wwq7eTKn6mN7a9QrrIJSziJMCJxQNyhrBSBlqQD
	WNTYKdnMcRmypHFtYXlAni7b/d/QgW1Qx4B1eORwlgsAbvXdC+Jk3TtPrz46y20XkRz5uOl6DWP
	t0rE+DN1dzXo56Gc9FdozJTvY1fBFdCmaeyh9AA1QsUMRdW2oF2Vi+FNbuMRljWH5EZeCIS8qzB
	zo5uf5CRffihFyRmeI0uUO4EaSUwqQNydOZXU4R4TKXXhPItz1syn04uP8pe0e2w1PUS9QnTIvT
	wQDRH7ooS2yCqKAyqtpPTEh5JI11uLNz0rWWKMdy/irzyK1ag6f1Lt4lxbxzxX4jinzY6XB8ztr
	upnnhrY07efdfrZT5Y9BUi/5Hhvoby8IUs5G0P9KpQ/+VqLh3caxcfne4mpAyV7NWTmfp4B1jjP
	HgQTsZaASSIAzrwjTCsqKKvANAVKyTOecVot/3tl0J1uLxn45jfQXir9MUqn6klV1ULuhqPf7I0
	MWCkqU7
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr261411125e9.13.1798305254050;
        Sat, 26 Dec 2026 09:14:14 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a03::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm179567095e9.0.2026.12.26.09.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:14:13 -0800 (PST)
Date: Sat, 26 Dec 2026 17:14:09 +0000
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, John Hubbard <jhubbard@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	bpf@vger.kernel.org, kernel-team@meta.com
Subject: [PATCH] MAINTAINERS: add FOLL_FORCE keyword to GUP entry
Message-ID: <def34702207068bcd57ae7471aabf135a128ac2a.1798304455.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: kn43jogem8ohuuyhptkpyrefpnhshhfs
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 14AE420002
X-Rspamd-Server: rspam07
X-HE-Tag: 1798305255-69499
X-HE-Meta: U2FsdGVkX1+ypg973cJZFzwikQ7TcLCTPMuvq+NKQz4ukOkM3M2FkyOu70uX+52rEq9a74BRWJqSPL9+hzlWjQd/dCFeY3DotIJdzhbh/+bajOXI/ZomhEWyeL6KkVfDiMbmZldLjIQYwtefyYNLefEGoHUJiKGCrkjrBUPhCE/n6jXpFWT04a+UQRoec3YlM32HRORXb023yfaufyfYk1se2xttlVktu32RKyX4wkqArSgdiRW9zIIQOIj/2eXQLDzvuQjIEHGwWT+OPYvQzOtWLHC/M9pEqhMgeBAPWRhcvEFMe8Z885SdGZf8WV461xaGOdAkYFuljlQ13X+hQj8fvdgjzruii5E2v/zKu9doJzBCCvHi9f3tx/azQC57VW5miQKUc9Z0eWF3ar5Fis0GXUpgjBwlRSPPka3ASAsTwHcGZPCjCAtGytO/MKFyxW0/JX+25afdrVGgYRnoJdnAqFbv7V2ONuk41NRfAZ5cBx8IOeNQTFAJ68ylBfETMWArA5cZ0o9HvrTgeOubzGQ7TMX4kDIA3VEh16nZ0Jm/N/hbf4p/SJQaCusyof7iyBLoo8s4RJVYaxlKGAUO2AG9qx1OaE7s4oPjrArjSVeui/0/PihdYtZCYQ2sQH6TQOaakQIZ/UxEdlfGhKcIaohNFs/hfesSFbSx1mHscAHR+6pFzBGzTj+rt/R4clBgvihKq++ojn7QrI4nxRwDEjzBz3nilicGGkjGJ4gnr2IQiJCNRk0tOyroeEsZONd1KSTfKKK35BMm4jDx1K9yxpEHNix9aW9e1x1csAwLGGsVBtRl760OUSWzITAw0LIfXt260ZHgv1gNu3VPQnIx+i12zlsS0Gr/4lSFgyc744FLASoq+d33PBNpKEH6PbKI6K/vmzRlHG7EIsZ6SNpJ02+lGDF0vpa8f3OdmHJYSXa9ieczgbtAOd6O2ZwUexoXID/5z4aceYva50NNrkh
 NygaTdIv
 uJpM/XS+3df5VCcs3wc4Kt6IS5gyEJho/fvQf37CJLDoElBMeN3pgX0B9KCDaOLrWmT2oXnwK2RaKCpuDsO6TtxoWlW15t96OqT6f4SQWMpkW4NWuWZIh3bejQ9G/cEsI4CpkkVxd57VkcnECgPpqy709OHQNIATpGsCPWXkmQ/rlPOonQMLmHDevAOTjF4C1qTVhGCQfYRkm1aNW6A17y6Y+ncIheYgRWHZpmu/PDGFchQ5Ai/k5CUd6/414z/AsdB5C83H0eBrwH+rhrgrFXd8uzfsLGnvl3vfmrxTfZg62vzattTP16/tNiCnub6WeOodB69DXh8/Hs80k9M0xqdmA459/CBvWktAuTm+f5H4e+6GmvIMFWg4bg5XE+rIbWXniWEwQGsuARbq72NoOgIJZujD62EH2BwWbdDBeQqbpb3GhGU4wbp1zTUdQH7jyDSe+/ZNXgC9nEJQRtc76/dZwEF/Wg3ZVINuRk1RbHcStSLyecaWAc8BS+T0H4HDOvfVjauFidZ3QZHsVXnFGrxkFtcTiEohkx4NCgbTR8TcvcFT5N/L64z4M7K4Im4pSJEHhxlP5tkLRaznMrQhwc/CyaBxg5E7gWO6+GDxyLyKg6+H/I3K4ra2wjLHOwkiFqvaudVoZIjc7qKfYHqPCHG/wiHIMPwx8R169HyQ2GQq7DbmZaHKW0T4kKYbOYQZkGEXZg2Vyl2/qwFOv4h8clQOOxA7BlbiGqPEBkjs6k9YnQaHPyAiSLZwn7vZ/tOYCY9PA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 0efac50f3e2e ("bpf: Add user memory kfuncs") recently added a new
user of FOLL_FORCE without GUP folks copied.

FOLL_FORCE is only meant for ptrace and a few similar core mechanisms,
so new users really want GUP review. Let's add it as a keyword so that
the GUP entry is picked up when a patch touches it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..e107b11f07e9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17575,6 +17575,7 @@ F:	mm/gup_test.h
 F:	tools/mm/gup_bench.c
 F:	tools/testing/selftests/mm/gup.c
 F:	tools/testing/selftests/mm/gup_longterm.c
+K:	\bFOLL_FORCE\b
 
 MEMORY MANAGEMENT - KSM (Kernel Samepage Merging)
 M:	David Hildenbrand <david@kernel.org>

base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
-- 
2.98.0


