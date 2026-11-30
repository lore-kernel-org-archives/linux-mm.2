Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91886606A32A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oTLTjevk
Received: by kanga.kvack.org (Postfix)
	id AA0386B05BE; Mon, 30 Nov 2026 12:20:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A77906B05BF; Mon, 30 Nov 2026 12:20:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9400F6B05C0; Mon, 30 Nov 2026 12:20:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 749FB6B05BE
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:20:05 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D0DE4160B3F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:04 +0000 (UTC)
X-FDA: 85492448328.24.01EE0F7
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id E784240013
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:02 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=oTLTjevk;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059203;
	b=gspsyGDICiOmV7sHJ3QNB7mhdSdJgDJcs6DAUcx8E5ijS9CcpSQp6Ep9gLMIljlFYa41lJ
	xZdMr4hXAJR5NNU4/AfXPPqY0RdNKSW+QFC7v+IPw6I+6yM2YNRy93X4b9kmpElWBdbbvt
	vls8093Zf6Q9xVhU+e9G/EPdUU2UsEo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059203;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JJr4pyTBUPDwtFxqouKNlkLHudO0sOE1ps0QHQE9jbo=;
	b=3J7j1JzIJRFDPymwFYSj6A5IlHKKhE9KNR28ZLXL5mGEmyXe2iXsuZgnnZ+xbg5+UvJnM2
	SlRhMpS2w3wacI87jZoJtquXMBXAEFGtrZX8RwXuc3DbDYaQ1cYQOLK/irn5tRrzMj8McE
	s7mOGSX1wm2xIOmvB1fLdeRiRMcFcXs=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=oTLTjevk;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0ECD21595;
	Mon, 30 Nov 2026 09:19:59 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 19E573F86F;
	Mon, 30 Nov 2026 09:19:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059201; bh=pfH49/wekZWH0tUlmAGPYfXLPMYhwWIki53rOu3JrVc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=oTLTjevkRafjX8BViYqMrJSCIVaxL0gHMTpkLACc5RZyEj6SboR6yVxqRSDJQEPi8
	 MT8oNaOKfDyWuBNPp+wlJaIASeI68RY6BMcF6beBPJ9kQFW5usa3M+AGiM6OJFxIH9
	 0EAVoNYGDvqCMRaKnxow2meIcesBWtxGPHZtvv1o=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:37 +0000
Subject: [PATCH v3 04/20] ARM: mm: remove custom pgdp_get()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-4-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
In-Reply-To: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
To: Russell King <linux@armlinux.org.uk>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
 Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>, 
 Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jonas Bonn <jonas@southpole.se>, 
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, 
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
 linux-openrisc@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=794; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=yi3BzhiHjasTHpKXh1MmDEBzfM1jM8lRPSh1W8s2lTo=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/3Ixq0Zgr1ANiPlHZQ8eUk2mV2nlDLPL6rj
 5TP/2LXZvuJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v9wAKCRBt1cPRWsUx
 M40gC/oDf4LbrvXFGaSoOxdnFQdllBU5V8g4dbgyuwVmlsgPXv+9roiZUajoZgXG2VopgrsdgBO
 c+GNDn4yVVpL/iZTVRoaqmLVa00Gq93vW9Aj4UZ9F91Wh3BU/phliewTJMKyMazggjE8aEIUF/F
 mjal+X2ZrrGsSRSdfsQZiRMiwxK0rI7cyZD2ovKBYOBpitRvkQNav4mMVa6Rv19nlQ6uCJnBfJj
 Tvg9ZFrp7wCkaA/rzb1kuI9WBiaLQ0Qp9njH16brf04TCbS/2Sl5BIxuCaTlFkyRhuC2szSt2dT
 6H6fIzTooFXfzefLDVfVsmHcms7iaDiQeO/4YIK/L/0OI3ULryA2aNnyos52+RdJNJ4ujA8cnii
 fImgvRLglo6bQX/qvg8SJZHKfCYmVKeCEmtws3sNe9JqxurswAM4VnqO9WaEtrS5sXURbevbh+/
 TvmdmaFpXFY190zX8md/VaqYIPPuxB4FGwoULkBvJ+NcC9r5yNrMnGWP4hkPATOuuMi1k=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: E784240013
X-Stat-Signature: ckeh59jx3xb6bcxrcmwwnd65spsjesh1
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796059202-845480
X-HE-Meta: U2FsdGVkX18pliI939NyQQKovDHaH2U/Yk/vjLizgQJyNJx7c0s1z5ubVtAcgdqiEntO2mJwqv8YPziDXtigBGidvc4lNiiE9+eD6ZpWwq6GmvMMNf79Q6Bd4ftohyHYMxnEtEfMVnetNNZ+KUBI7kNGJDw/Sg6MPjA+la7J02ZZLt1SywDdHciFCxVoHAponkogNDzBOPHBuyLPJsljzn+zjLguWWOVq6CeH8dMDXfV8UCDBuqDD8beEYNSvp30/120QIthP9v2hvpQNnGhLlfFQDSkuCzlh6aozLncROWOhSJA6BdWhcMN9t9dga4mlUT6naAnL57YmiB1M9gXaFjpu1T2PLg9IaoNKAxBRm2z4C887FMCafi9PNW4yO6QSlX9AOJ9xoPBIyfvQilNkMzLywTPjh9LZU/0NZLg/d1WYiwFrGdCHw7e6Nnjb7JYINtnrGtoFuKJa0+mpIWI119iYVSai+IoUUAHg8HIAE05KkYTHluv4OTr0zOeblIE3OSLVBNob2nXn66Gia3MUAvtxyGtFHwbgOuK7KHeAVEJVB0evYgejj5XfVVL8e1DlJNYv1KC/K6b7ERu+kE9h21kwe3NdllNl3RLkhyGODdVq1ib8+aBOedM03UpiOOwBvvQzmLjG8kYx3R7vJ0I6NO6DOQqNgR97fSIv0Q5bz3iEfyY2tlS48vvdjIknnUjdP6JdcfgrD5G4O2owt6utu6FEzc/69BIsilHguGuyelLwZevRyXrVZO5i8Nvn45b2lbBsUhPK2h/x2fkRJ2fil0jRekdMM4ljDoJH7rowwv7G5Chthqx9C2o0NyXj1nXueeB7pFEzDHROinoPBbnHgOf0hRF2AZXmtVg2XiZbnxddIN/tII9ziA1YS3PeRBxPE9AVp8eCRgMcaCw3IBdTj4Puuf0jYrf0+h7XkRA1xUaotL48tOxARz6gHuJQQqIfmk+yuqtXFQt8wqlsvY
 L28Q2FQW
 RsT1QSfLVu33edN/7Fg13Lx40AZ2pADwR0dySFwjdflwKcwmr80OD8d9kYyR3JPpoNa1lIs34XBoKoUSOYt/6WqKqG/TbYlkAm0+qEWciIqjpFhH2YCWWIIgL3tVXOfW28uAu+19FN7LuQYRP7bNe8CbelEJbZ7u3yOEBdSyW/ZOoIfeyAZFyNCDX087Hijn2pM/H0bOBh9M4bC0Mfrk3BGducNUicVZK/Zf5bZGVLy4YIBRDLN8rGxZoGW5FH+dCndcPQTP+S77geI3FUwCfuIpADGH3ZaeBROW3KpeiWvmls6vdevBj+FOJm2C6Y0alFuUj5GPMaOwjyaTXDpWHFQEOGXochb2HaIYnREEJugi2W8/s1oSN9kwS5qbpvvMI9tHIFqMjbNBePbwsvN8mmLeGNlXZO/gRR1PbbsDExRFfjfk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

Now that pgd_t is no longer an array and rely on the common
code pgdp_get(), which is a static inline function that returns pgd_t.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/arm/include/asm/pgtable.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm/include/asm/pgtable.h b/arch/arm/include/asm/pgtable.h
index 8dd17d20faa33..ff3868acea945 100644
--- a/arch/arm/include/asm/pgtable.h
+++ b/arch/arm/include/asm/pgtable.h
@@ -134,8 +134,6 @@ extern pgprot_t phys_mem_access_prot(struct file *file, unsigned long pfn,
 
 extern pgd_t swapper_pg_dir[PTRS_PER_PGD];
 
-#define pgdp_get(pgpd)		READ_ONCE(*pgdp)
-
 #define pud_page(pud)		pmd_page(__pmd(pud_val(pud)))
 #define pud_write(pud)		pmd_write(__pmd(pud_val(pud)))
 

-- 
2.43.0


