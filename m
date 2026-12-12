Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9117606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cFnBXCVb
Received: by kanga.kvack.org (Postfix)
	id 745E06B05B6; Sat, 12 Dec 2026 06:06:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71D6D6B05B7; Sat, 12 Dec 2026 06:06:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60D4B6B05B8; Sat, 12 Dec 2026 06:06:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2726D6B05B6
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:06:23 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A0358120C27
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:06:22 +0000 (UTC)
X-FDA: 85535052204.06.47D0F41
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	by imf25.hostedemail.com (Postfix) with ESMTP id CC10DA000F
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:06:20 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cFnBXCVb;
	spf=pass (imf25.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.134 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797073580;
	b=u4j8pKdCLHdOTuIECEyIL3e1VSpp57+wnrhKb2gjEWeo7Pfpg2Nd73oam2pkKLXBjHAxyM
	sYhJY1BFLHZlifSBFWLff0EmVCiWyaHuYxOC3NOfiLsHzG6Qo2T97PKb/cIADUrtCw28mR
	/arkAJ/qa/d0IjL+M5fNd7LVGHPm7E4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797073580;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=csW10t/ceE8ekAi8iypG4oSe8TDfuPqs/gJaM/Qs8D0=;
	b=lyAv8ETJSrHwFvWT/pcBNrzxdwbs/Eu3rJElMRLXCyH4xnN14L/7YmgPkitUxmVc3XxjJ3
	qN5gpXUi/fVYrnXdEEp3uV4YjEFAtM0MAutuXkvJp6XZCdibUoZPxfMVxza9OH7rKsuJh9
	ofEmVklvgp/6KQFP2l+coRX790TCkz8=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cFnBXCVb;
	spf=pass (imf25.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.134 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso7885105ad.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073580; x=1797678380; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csW10t/ceE8ekAi8iypG4oSe8TDfuPqs/gJaM/Qs8D0=;
        b=cFnBXCVb/v/+Dj/5I/z3cu0oxdC8X1Q2FKpVz86z2XyTid7my9Slqs0dkiN6k789V+
         8TkPqRWZHBhuwuFw4gyXBrXP8PtXRFYz0eqpAffVLZ+IeENKCKrYTqZeER0OUiTJ0OcS
         WB9hJJHkCR/9zjCFUSAqG+La7HvS81B/YwdRq6/Wf4wngRzhda3ZuIZpL/aLPs7BaxUA
         lo0qIcZud7l7/pnoYtFBIp6D65wZTns7zvYbPeqeGIos0Sr+dQK8NiFP+6YcMeg5/LVf
         4GXulz3J34Z8/mEfYCyTxgNdhIS+nLn7y8zOT3t2Yu5btgMLQ2FsjH7Bjwxg1BC89Ag7
         w/1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073580; x=1797678380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=csW10t/ceE8ekAi8iypG4oSe8TDfuPqs/gJaM/Qs8D0=;
        b=I721Qw9Pd5jQhQh61zuSuPfCND1VstkI38l8waTy77DVFJykEZxWWj964HsqdA1Idj
         daay7gcUifbW5ceuMdTK4WMJMHV/V9ZDjfMx3HwSu6mvYFXt2DZOeS6gNmrIjOf6jnVl
         IgJtD6tK5SdQ++oHHQztrjS/PLf7BQlDKdD5QVZznoSAymCkYlXdzWQKDUUg4+o1yUqJ
         4jcD5/YKoMbg4Z7w7D3yjXcpzf2LPACeNsSZ/5WfENKwOWjrakV9Gq+fqwJRU+F93UQY
         VrFi1FXVtd3eBkjIHcnPV6Fgr2etpVSuCwuXV5SkMNp8GpqHJLyUuzcbek09QgAAJAyu
         Zbmw==
X-Forwarded-Encrypted: i=1; AL+hErH03eEKgoAA9NYqgd73ucjo6vBGJEzUua6TfMxKxhlsSK035yp02N3nxStiyXy6ebsyrnqN2RLsYA==@kvack.org
X-Gm-Message-State: AB4q+uFkGeM0bemoISWsUMmGH8AKhA+1nsgAN62wmUZVVsqZXYjDKXNM
	PU2bpVziHFuRiA43266lQk0unDSMazMajh61O9nUxt4HgfACyQAxI41B
X-Gm-Gg: AZFdTZfkH/IFZNe5ZTiyrm+pJjzM7+uiisUI8veQpvIv45HoHDfNsu4HnDFyz9EuLI9
	anxwqc8oyUhnhJXveup+3geh7EHZWCEpTPG0ZYpgW0AZ3xaj7XW83WB5FwUHTUjoMEPRtwzEWpN
	P0cUEAF5WawSAtoQllpjNeQV/UQZL1IQ2DIoDwGtiQ96C4COHAOcLf9hcsdANpbd1m1DPhCMg4W
	UYSCVUiLDxkR+96istS20q/CHJouBzadaB2/ON6fxh/0s7vCcfQb3rIU+EOql9CVmHPQMDmI33k
	Y2jyYbwvjd/sLhOpuvyIf/ao3n6x/p1tD0a/rmnHejJye086lvfyYSR3L3B8yt/xQoK6O+O3E7A
	LFhNeSXwZhtGDPC/Cicwkjgjaz3jKpPL4J+5W5W3M2ipFaCEwW5ZqG/Jq6l0JAI4SMyCCeZoMaU
	IXYEDup40S3dSDHWTAKnnwO0dVYBXm7orxuFeJw5vv+V0oR2KlKCnPu9lvQuFbx6acVItc51AQ9
	DLZosfaCabr3THWlqqqMKjJmq0Rmka7YXvfHH1r/FFu5axgGjTVUW7wG6gBk69L73UTu9wKnQCM
	ZOe9k5KdquDToSxtTL8ovcetsz7LVH5R8CfYA9jzBugxzHdpFnIi4s9C1jTHhpciXlcG57RcoOR
	zLC3MhHJcomEe
X-Received: by 2002:a17:902:f606:b0:2ed:107a:4f5d with SMTP id d9443c01a7336-2f49f38de86mr10952905ad.1.1797073579683;
        Sat, 12 Dec 2026 03:06:19 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm964145ad.51.2026.12.12.03.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:06:19 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [RFC PATCH v6 4/4] mm: swap: allow reclaim for synchronous multi-page swapin
Date: Sat, 12 Dec 2026 19:05:48 +0800
Message-ID: <20261212110548.2540976-5-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CC10DA000F
X-Rspam-User:
X-Stat-Signature: ihtuog9faziazphu5wfoj1r5m8z3p5s9
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797073580-899731
X-HE-Meta: U2FsdGVkX19zy3ItvSOi9JFjFg+t8OH3iLMTzAAcVc7dSy4OlYQ1HMOcTXFFtxDyoqi/A2UncIBOOC0N0NP0FGOEwvB+7Wd5RGncvUkzGz3PwUO9N2XbjaR7/lXdLHrgWqRCndaowc7/7n6t3Z3jGbS02St6yWAZrvikv5hXQ1aZ/CY4U/gblHMQMsT8BfxAhB8exoBlyI6tu5/y+dVJ3op/3OHF6wdooBdFcSdZouHCUFykGbRiQWd4K9SSB5NlB3wQGGtrNqK4LmffRLA9J8niqwHleEERvu132IXVChZ50AFnXCI98u/CAJ4lQ1TPNbtZBBFWcD4ygBkyxdC8h3BQfCGSCk13BnrHP3C1GwVIczQDXBhgjYLsVhRTLxtYru1LIvIhQp6ltXkZ41krkEwnSiXjmv2dTD6nC0cCj+5OaHOBZ8h9G8Kr77lNLdOtMVPlCgMRWQmu1dbFvCRhj8xzZljhfk3RBVeuX/EIZ4D2picP7CJ5rVtxMcNgIq81jcoOg0yQSiz1Ie699bybVLCqpuYtFZoZz6KewzGcZDeilIxQziy2SlRasPUi/S42CivZnJ701GcQ8YIWiE8ZoVAlyQUOd7/nxJ0uIN/n9Nuj5xrr4D49Kw8LQd0jir5SamJgsXn9f7ATHYLjYcc8lxHpltvCsa7HftzgmziI1QxXgWuZI2Db20bMbsfea+/hjClZ4MjN119pnAAI4wqbJIVn979AVxCkluP1Ecgjftd3uHz2y1ZKtvd2BbZNXEj1jVZ+x+Lta1hrTTd1i+VDJsRlNGeaecorYIAED8BRfj559ezmrSzIY31ZAgb8VnM+dXFnJDMYrGo50fMfYRppqXrnx3Kz+KM4Cwcf2Q5LV4bJTnRKto8Kik84bvShVCqOmbDcUQ/8KnoIDsTBkiT1XgVyXa4BRhE/+mpS+Khi2c0ZMdfvXa/9jIOaBTyK4KwxBN/1KZXPl9n0pMT4Tqm
 EgNKhLIr
 L1pLMqOq7+sYNTc+zVkSJJL/8PAtyB6xRGwZet8ApZgXeSgYc96nzOvkLqR6leFt/kpaYnMOw5CVwUL67c+gE53rDJttmRVYZIOQ2Pv0F0OvVrEBASYZqcvi9h/HoKYx1lxn1DJKWGvs+dCv5BcF9HxxutwDy3naMcbOzqPxPTzmrWGTdj6HZKp/gPa/PjjUOdY8mgyP+h/+05SLIPq4Iy7ghF97ryi9OuTRvBsWA/mESpiDMfYPOIOGAHGdX13uQSPuZKyHkc5DqOL/JnaHmmivtoo2JFpLVWlN6s31MAybjqKLVXRRNa4JnDxU8EgDT9B1W4Yn3UjLbJrvD2XFAH/m3vL/4RVLgOi3opoEx3m+qe8fJqWD85eEuYCmyE+2GKb5SqesQqsgzMaA83bYrbBjuq9UFcIrgbxl2OCmwNSjGTtMhMYUAQ9S6zJlnWkAknUkhyXBAoVBzGPqSMslMDaB99/+gUw+mSdkopccfmEb5KnhSFQhgg6JzQiP83UZE9mL8TScM9RydqFj6dFn3UShxgw7CZe00OqGOo/uZD6DDFzLT0XmYc3y4uhGRfpmLroMIrIVOM+qeIIW1G6m3LA5K548EJLKK5YcZFEG8IEadcTbLi8B6kQ21PF0IqX89h956eIiZVi1AEoJ5zroCYcTNSKBAM3PPBYCD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>

Synchronous swap devices such as zram complete swap I/O in the faulting
context. With multi-page compression enabled, a block of up to
PAGE_ALLOC_COSTLY_ORDER pages is stored and decompressed as a single
object.

For anonymous memory the swapin allocation inherits the VMA's THP gfp
mask, which drops __GFP_RECLAIM for VMAs without MADV_HUGEPAGE.
Under memory pressure, the allocation fails and falls back to order-0,
requiring the entire block to be decompressed just to swap in an order-0
page.

Allow reclaim for swapin allocations up to
PAGE_ALLOC_COSTLY_ORDER to improve the allocation success rate and avoid
partial reads. Shmem is left unchanged because this path only handles
anonymous memory.

Signed-off-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
---
 mm/swap_state.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/mm/swap_state.c b/mm/swap_state.c
index 886b58bea86b..cc55089c59a9 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -462,6 +462,17 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 	if (mpol || !vmf) {
 		folio = folio_alloc_mpol(gfp, order, mpol, ilx, numa_node_id());
 	} else {
+		/*
+		 * zsmalloc can store a compressed block in up to
+		 * PAGE_ALLOC_COSTLY_ORDER pages.  Allow reclaim for
+		 * those orders so the block is swapped in as a whole,
+		 * rather than falling back to a partial read.
+		 *
+		 * This only applies to anonymous memory.  Shmem keeps the
+		 * THP gfp mask and is left unchanged.
+		 */
+		if (order <= PAGE_ALLOC_COSTLY_ORDER)
+			gfp |= __GFP_RECLAIM;
 		address = round_down(vmf->address, PAGE_SIZE << order);
 		folio = vma_alloc_folio(gfp, order, vmf->vma, address);
 	}

