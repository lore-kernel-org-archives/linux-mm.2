Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6CFF606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SFaS8fG0
Received: by kanga.kvack.org (Postfix)
	id B1AAB6B05C7; Mon,  7 Dec 2026 21:51:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF2376B05C8; Mon,  7 Dec 2026 21:51:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A08B76B05C9; Mon,  7 Dec 2026 21:51:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 680846B05C7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:51:12 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4FD06809F3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:51:11 +0000 (UTC)
X-FDA: 85519289142.08.06D76CE
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	by imf01.hostedemail.com (Postfix) with ESMTP id 769AE4000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:51:09 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SFaS8fG0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698269;
	b=HWpe59vtpkxXMjo6JApzeWSbTUTtT882Wh9sYj1+bhoXuIq4v1VJdIvW/Te9hqb4bYTjrc
	7n17yvMTTKpKZle8LTys+/u5WQVI3eYP5Fk5jRj3LPBaDml7O0fcTFoScFMxqay2xkUHbz
	dIXoIzPpnzrDUzzhE0ihy7GC1zlwRpU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698269;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
	b=NOVeQSwn25VqrXhRPctE96Cjv4cLH/6YVVrlw4AYSG2ueOFn8tlR9qjQ+TutZXtywrQAZ/
	VRQHKSGC99UeKt7mHGrw7Ggl/bJjZU9CCdVg8WrUWeyBxSzaulFiLL+d7ihwETkKo1e0T3
	us2erk3WU72NXN8XUyss4LiTN5QTN1o=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SFaS8fG0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so689317a91.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 18:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698268; x=1797303068; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=SFaS8fG0H9ymeWD4gH1TcNJY2WQZIpP1PEexHPcEjOm4gNSH0by9C33z4gwKygZGgz
         AkMqXPkBJjs7cHxTD48cCMjDWZOtrV2HnpFEVGIhFqiu7MgJjLRGhSIS/6a9wk4WAE6C
         8B2SQkVrVvl0ahGNZZnnb9oXLL9fVRQhs6CTgqVfeeKr++we9PDo78xf7s4IhG+bdgUr
         BAcHUBRIdoeVPdvUUiV5YnbGpLKNTrzisb90xsvzqRoimKsBQP5/QeihyZLJ56PzPadC
         vewqr18IwjHxwZ1RQVCNBWrtCbkd1w3OnxkB9p3ZxwJDfzKZGBD4rdkXkfrf00gPYxNB
         g1+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698268; x=1797303068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=JSD9XMlstwJHpNr03BmTjtEQtAMYeJbeM9s7HqH1Uipxc0WVuvgeWzK+WMyDm0Nv6k
         tw9ZX+QQnQVo86y9T22AAZJZznDvg33fIdd1HsXNb8FIcxBm+s3qyC2r18RqIiciJr+X
         mk6xUUaU1AZNI9fT4oal/HG3bHbpknWwdOlm3xv2LhRmhALsZfJZPzN1wALjt9Vzu6TH
         OLjQ8mnRIB1NlqK4DI2Pwj1UC0bXkHrcKu70nHNdN1N9ZAWln7LF/Qse/4V6OQiUbn3X
         4AsYcmnvY7Cvv9/h+wqcQqLeonP4ikAXR5RYMTy3HMDZMk6s+MqXhb2l2YYzKzU9zDrA
         Ow8A==
X-Forwarded-Encrypted: i=1; AL+hErHA1eFI5+sEVgvd01tF3NwEkMa1hEvSjf914wA8FrtQTXKnEx6LQ8fXgppbdp86kPT6oywRl4zaHg==@kvack.org
X-Gm-Message-State: AB4q+uFSpQBFaQREcw5xbhZJs9dm2LnRW4IZuSQeF0CD9965uijIkotd
	8TZLaoB9EEwGhZPFvEEguh8Dm2wc4zeYSeN7fcZaWd5fCDm3Du85i1cQ
X-Gm-Gg: AZFdTZeryedhgsqjo9u9fmnFbtdbLZO+0JHyThnaokowLL6ksoOg1lKzDE7sMiVvNuT
	8rMUqL2gB4pwaz0OnS0FNScBjshit6NQk70LOaiPUVFRLq8zLkVrdteAGFeY6S9lK6t6B8qEZUQ
	AxGnTZdmzFDs1En1AGSlZETy4iisrG7XA4g/S8hjNFlX6r2BwzC8fzINV55e/1QDdWM/5io07Mu
	9TTTfXKlHfmgABZ6dX2TuBv6wOCROASdGYc0hbVJFaezwYz0dRmSWxZfefmR+Q7l8INwNReKr3k
	shuaoeKB19mZdLJV4MO81uK/4ibEyspAPYiBai2z5yXo2bNSwF8Tjcluk2aynB5LD+1fwfwae6Y
	xVxhxYz9PB9nuEO5SiMCVB29IrJGiZiP0FQPminwfGOXvekkgC5+HbBeec5nX0lSs/1AjssdKTv
	uYdTvu/YmavSK/w03r08VbmzMdbzCwsJChDCeQebHjloENv6ho0iLYyVJHM2xqIKPSCQuZNqMsB
	tkUJBXjc15zjwZ7kLpw9U/ZJWt4TzCWJl1a/Yl3WD7jJCvd2JxbK7KbfRZCliGIiqGzQNzwp8+3
	znqRKZQmYEacvqyip1tRnrfWRUmUUQoJl7vCPTQ80A==
X-Received: by 2002:a17:90a:da83:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b5e054c1d3mr10564285a91.7.1796698268356;
        Mon, 07 Dec 2026 18:51:08 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:07 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 6/8] of: reserved_mem: add dumpable flag to opt-in vmcore
Date: Tue,  8 Dec 2026 10:49:30 +0800
Message-ID: <20261208024932.2843062-7-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ok6mejrisrg3ifg8s5xq89q3rqxkiitj
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 769AE4000B
X-HE-Tag: 1796698269-273068
X-HE-Meta: U2FsdGVkX18RZ24MDYqSw2iDaxHobIuFFFrsqyzNqM1U10uipjYAZ65va9enWnQg2UsJoJ8tr4s9sn/irrju9KDoGuBsEjgcc8GKfzgLNFAR8LVXN1zkDHDm3Hby29Fv9SSJZlnCcbCpJHKZ6zzRIaT/9tqPnP4TGUfDss5YgqT+uvTwhSiTvlTs3EWSyfFQhOTqzF5tj5Q0pezAsUch3B6ScQ1bStL6tR/lTjb/i/v2mTFXk0AAS69I0X2vJvOSIzE9LI0F7aNuMNAgdLz5wRhUHSQIOfBlfeR4Xy5x02wZXdOOfmxYhOwOJJKoJjRNHCOaI9C32/DbIlBcCSOTjQnfAyFPfpwIxj/aWGpV/M0tLW0QDTZ0IWdb3AJoRIhV9nKdfPWU8PviZh+/K1AHrFm0ViHGdC3Fvtk3NzSav3kx5/Q0BlDq8uP7R/uHcNr31yVyANGfO7oJzroDmkosXi23jtl4R0Z8WIJuR2bRe0zDajrQkggJ2q2/JyesVz0L8QhCuxdTHYFZGBY8Yk5eff80Ax1oMJkgEk0vjlgMBUYONU6H2kHtjaomk+cSxyVO564gU4IY+ESTImuLrVVx4NWTT/vqOF83wQahqxgpuzgCURYgz9lyGDjwskjgiT1ehrXi58TTT/i7OIIrZ/Ti5sWDAnGPXNeiW7yng8y+TBpGIctOljQxBShR2M1GXVgIAim0jEDQJaQAfmmOcdsqD4hxADWkGGHfOUEnpL7Gb4Y7wlHLVV5oBmHE+TpRjL5Ef5R9X8y+6pk1EUE7QzioTTYKqLw/nIiVJYHM5uHUVfEvKtnlJzz/WG+27AOpHj4ui6DUpEngWzaqHPXHmWPoO3cyV6blU8DYV0IuGjKKUn9sOneoeKETtiT7CdF6J3Ukak2j4uDRYbI0+pd/doyYiUUzEyXDWLf+EYD+ivsKgVKq+Z/kWwdyl+I3bFOM4ZeadfpiRLpuv5ir55rE5nG
 mH781359
 sIswAUp/q/gT9L7FzRfMUWCv/aucq7dZHfkA1K8qxkcDXqujN6SW0GCupQkA8lYi9uAgjMb8ntTOCB8MwvxJRtc5cHrLoVDto3Yrco62mba01pEjmKjt6R+UfdzqZtVG5H+Cn7AVszoekyEmhpAxFSjYXS8vlx7LTUJ+yic8QV/RWCtSdoiBn8APbVT/DVfpWpsIO2kSBYMEZmFzRfPAFJoR9wxBQlD1djhnCGb1x56O2Fn0kTBExLSPcSnshS03Zr4A+9LsnEux998NOcXScjORawxYomwLYpvIiVJsuMtN857/6TnpADWOwfDO3yTYYM9SS7k1ZlPeSYWMWXbf0y6qOMollWVgmzKcR7oubEsm9c/yMju0+sPjd+CRIXyCMHabyZa+YT6BSF1WYlS2qs+wQA6vO4/SaR7SY1ADxClAlTR1Lk24w2HJADTnoDoD3d0651a6N1KtJk/+kE0pc+xPwd1N+HsvG+HKhyi+U/xGuOOcSkWzN0ESXWeZifroGcm8cr8hOc/iBpg1wp+o+X+0/Zq/NGUa4P56bcctR3i/PNIxzJuCCjqaSjmIFoe+OdKzUGCEHWls9hhgAJGma9nxvS44jFgJ0EazhoTgjQu6c7Msx/iaj/vkCXRWGQQ1MllUahpxgo7dlDN0Zf7CaB9fz+CpmzireyXCzQUPgIjlFghynT9BMTswzNzyTeRBDvD5fn/4B29gztjGw9XLyOXYdcjII3hhfwnyBCFieUk+86gV7YdhwY/TgDzFtpHDyCib7KJjn6R3EIyfEQbCfbhBYTvMhEDWrlRZCDsIhQh6nHNm82Ct4xuaEcKJgnstv2IIScl85mWtGICa2cohtiTBcH0//y9ZDS8fJte7h+QEoB3eMI5sUiaRA0k/s69SyBo/jJKC0lGLMdQ2Fx6pgJ920pGdihooQnLtzl3J72b/4HwQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

Add a 'dumpable' flag to struct reserved_mem to decide whether a
reserved area should be included in the kdump vmcore. Non-dumpable
regions are later marked MEMBLOCK_NODUMP; the filtering itself happens
in memblock, keeping the arch kdump code independent of the DT API.

Most reserved regions are owned by devices and do not contain data
useful for kernel crash analysis, so dumpable default to false.
Reusable CMA regions are different: their pages are handed back to the
buddy allocator and may contain key data for crash analysis, so set
dumpable to true in rmem_cma_setup().

Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 include/linux/of_reserved_mem.h | 1 +
 kernel/dma/contiguous.c         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/include/linux/of_reserved_mem.h b/include/linux/of_reserved_mem.h
index 7a940d1815b6..caac366bcb66 100644
--- a/include/linux/of_reserved_mem.h
+++ b/include/linux/of_reserved_mem.h
@@ -15,6 +15,7 @@ struct reserved_mem {
 	phys_addr_t			base;
 	phys_addr_t			size;
 	void				*priv;
+	bool				dumpable;
 };
 
 struct reserved_mem_ops {
diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 865d7cd2f0e1..ff92dfb09649 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -555,6 +555,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 		dma_contiguous_default_area = cma;
 
 	rmem->priv = cma;
+	rmem->dumpable = true;
 
 	pr_info("Reserved memory: created CMA memory pool at %pa, size %ld MiB\n",
 		&rmem->base, (unsigned long)rmem->size / SZ_1M);
-- 
2.43.0


