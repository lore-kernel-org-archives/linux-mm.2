Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA75F606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oou/lBCM
Received: by kanga.kvack.org (Postfix)
	id 00AB36B05CD; Wed, 30 Dec 2026 14:45:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EFD086B05CE; Wed, 30 Dec 2026 14:45:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEC186B05CF; Wed, 30 Dec 2026 14:45:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C17846B05CD
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:45:52 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 469541A0BE8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:52 +0000 (UTC)
X-FDA: 85601679744.06.D7BFEAF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8C68C18000C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:50 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Oou/lBCM";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659950;
	b=kHeJArq3HqbIgfogE36e2DSdkXKLL+CVginq5sm544JDEbkP8ZgqnsNmqKfW0GT51kvsgT
	q7iFkF3rWkAgjyro5RQ2lutyVts2p89/5iTccrj8B16oDYdDsnHR7WC/1Szra742abuTbG
	a4R/8chsQuI0gRByikIkt7rO1LYC9K8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659950;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2P49dV3kj2RP2qmVMa79xJOgiVdSoGcg4z8Qp4vRfbw=;
	b=qAc2lniHOgMquuZ3T0EcXr4dJqADPXFzKJrR5H6RZQunSeLrfN9HY8smQlAH8oGwKXZNXM
	vmPn+ObBNtGik/CUrbNHj9VvVYQqRqhBAKIJYx2b+4iKOZOVmojw/AYkOU3iZia8uRyKMW
	iaEaxX+q/jKdKPM2pPZV7RTQCjXAGRs=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Oou/lBCM";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3301A6111B;
	Wed, 30 Dec 2026 19:45:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A0EB1F000DD;
	Wed, 30 Dec 2026 19:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659949;
	bh=2P49dV3kj2RP2qmVMa79xJOgiVdSoGcg4z8Qp4vRfbw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Oou/lBCMIm3YeoWaTQe++uckry13qBAleZncjOFva61j/rZyoyf1E7yqNZ40YyZG0
	 c6aEoV8r020nWCHWqv53xPwQs/k00UWDFTa3/YsoN2FDYy6ugvXFVxqfU2LERl3l1q
	 j08+m0FirJe/cSuMaqW/AnfrzN5U/qMJvngn/fYgQDX7uJBL7OfWML4Q/Lmm9xKjYI
	 CDFjjQz2MB2cOCFIVxlv0+cnCjTtKoo3zf0QSxcWuyWH0o2VMXmsFO5MMMt7Ina1sr
	 ulvtbIkdRzJZsi5nTutMgA09iNQriZRtvDT7aosUkGBK/E5IFiPHgfrSDSHHeQ325W
	 aVeN2UP3vWcAg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:31 +0200
Subject: [PATCH 17/39] mm/debug: don't export dump_mm() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-17-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8C68C18000C
X-Stat-Signature: 4puimatcunkqnj56wm98h9e9yxqy1e6w
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659950-49702
X-HE-Meta: U2FsdGVkX18LUZ1V2P06aAxt9Re6MwPle3Sf0G7lwv+wFP9IhA/fDJ1xuLYFHH+nD/XKzNCsY+OCoLrOjexS7/6V9Ga/xsC7Oq2j2B0g/xCvPFyJ2nncc2yRruz0Omzr3COFGRMvVIzhx0EcOjrzC5CCM+4WVqEPuVdYVRicYqp2Z8P2HaNwcIYB5hm3HnPbKhUmTTtD9pVLgrr6SBT8eFb0OTSECmfMCAHwLbDguiY7amvP9phMD7ap4y9OR/Ibwd00cJvYSmMFHSeCKv4Ka4Vq5FZWY/ZDoPEfAbJawh/6Kdino850fHp+axUDRi0oPJ3Bgtp5ty4b0+OnWgmZBdX19KxQS2oHB2p2FRZHGdyKSjOWOaqo2rVQ1ERYBSwAzcbSc+Hf4RCCWp5qXl+Zg7nkpjHgHQhOsq7+EpJQ+uwc/uY8rrvWtDJT7pOz6jKb9lF6v28RBVjtbjfpIs/GlHVJsD0wWjs3z+QbhdsMWcEpQiUXL6AtzO5d3soAzcxkiQMIJqvMRuGaLYRkXy5Pi5YwNcPcpy73DyLb46FJC6NhnLS+W/UgizExNnjCyTaLkfzeBzSMiAerkGWcuUQkfPkPYQShhMwaQqC+TbOECX/AG4+CMy+2NujzOwbeAxkv0JfCtS+O/NsCOsqUyae0ReFV4aLfPLO8tDnryNCCWZulrNV9Da3814Yl6drbX5bHpJfjSpozvw3h5eTAney+YkI5QhV0BZ5RpN/OV/DnvcCGe1SccHvSHO2miSe4f0RaJKJp3ubCzFRRE7NaKG6z1rr5uZADUfRL/cyffcy9LGUOvcUuFOBtJRys8ZbVVH5eN75uSXio7k/YMaMn2IcGDL98bifSpKu1F8uUNgsr9nNHR1wdm/PkSvFa8PuRjZ5w03TtlSvrPYgs96j6h5G2Za2fp/41GPg/CruzW7Lu9VgoXVe1loflKpXEyBCipNZOOgv26VsD5NElYpEI5w3
 iOb9YAxa
 4j+Cx1zSh6mIAXSr7zzW1+Dsz9ZfuS1wTqtuV0n6/qJLmOHP2Iud+pqSK2jHZAmgHqQmxkyY/GksHKXpWZBqEi1dplyrVaCcCFPOEIWHBgVUzA4uhUAl21mfEpyspLecXj3v4I2VGIEzoI/6lhDe7CQiuWkxqGeqhXmSF34FZp+jOxSSxDJps33rJfzlf+vT+/gt4j2OkApSZReUKH2+CrgSYCDZFBCEM2N/j5j2ZgQiJMQN7ownfPcSrGfpUaF0YiIbPENUWuYGSJ2T7ZNDwDxcMpTG99jhvVCqAcDEaNuzdQI1zhlfUwDGJodi7ReOwZrNSLfc+WV53VfiBcf0Bq6xg/gPNRFa9dqln11Hm0Vy9BvHyv/dTLPbP/LpU+kEpk877Vx4aLhWPeisGrkaE70NHSjOXNLKBx5GFYEIuhOMmND5ou4f8TdZB4G0DhvvtMp9m1ShT7OOzIV2bg8WIw+I5TJJYm3duIuoOY7hTLS30tJA0Bb8z/ruLVUnu1UN55o6HmnO5g1Q3y/EVWQHUGLlzjK2tei5MOS8S6eKrbRiTBHgo+onp6vXe+elkPbRN8cT3FvmvYzWnQjjX+Sn9/W/qJA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mmap_lock assertions used to call dump_mm() through VM_BUG_ON_MM() and
could be inlined into modules.

The switch to the rwsem helpers in commit ba168b52bf8ec ("mm: use rwsem
assertion macros for mmap_lock") removed the last modular reference to
dump_mm().

Remove EXPORT_SYMBOL(dump_mm).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/debug.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/debug.c b/mm/debug.c
index d000878154fec..e021af9c2487c 100644
--- a/mm/debug.c
+++ b/mm/debug.c
@@ -226,7 +226,6 @@ void dump_mm(const struct mm_struct *mm)
 		&mm->def_vma_flags
 	);
 }
-EXPORT_SYMBOL(dump_mm);
 
 void dump_vmg(const struct vma_merge_struct *vmg, const char *reason)
 {

-- 
2.53.0


