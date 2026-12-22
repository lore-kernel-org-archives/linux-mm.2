Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCDCC606A684
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 23:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0lcpHfA
Received: by kanga.kvack.org (Postfix)
	id 974176B05B2; Tue, 22 Dec 2026 18:17:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 94A886B05B3; Tue, 22 Dec 2026 18:17:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8122B6B05B4; Tue, 22 Dec 2026 18:17:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4916F6B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:17:27 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6DB21161896
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:17:26 +0000 (UTC)
X-FDA: 85573182492.22.3B19BB0
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf08.hostedemail.com (Postfix) with ESMTP id 8089616000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:17:24 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=y0lcpHfA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of colinwsnm@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=colinwsnm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797981444;
	b=HLziSOEhb/b/gFl4P09LcrPJf5Vq8GJ51WyeiZ8idZ6udpQ1MfGLVwi3wIl2p/Lxtc0UhO
	XXvmHXKPkfV/xG0sJq0NEJQJCWGvOIzyRkvrwbGl3Vd+oKf32ebBSHdLV5cvjnbvUk/eLg
	nzld1KCy3b1GVahNFbmsVU1/XDRaovU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797981444;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SP01Jk28NsEINILVLtjZ65rByloJyBk5qg3YXSIcl1s=;
	b=Vzohlrhk8QNH9hB/8oi7JPlF7YkCA36UK9OPV+7uwdO0IdhVr49PYW+Hwtyb6NxwR0C5iN
	GT1WxK79KfXpBLe/T9jdiWX5VIsuZruIaYmfcQ49xJz+VIbP98Mt2HbKPu+5BDq7RncuBq
	BFCMEpewu0GtFsD5sqBJu9wD4hV/Q9g=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=y0lcpHfA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of colinwsnm@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=colinwsnm@gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so736882f8f.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797981443; x=1798586243; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SP01Jk28NsEINILVLtjZ65rByloJyBk5qg3YXSIcl1s=;
        b=y0lcpHfAsWpHxlcIgPb7FlnA20sX2SEpB0gOW8Mv1jB1aa6OwZYq6vkWrDz2ZFsv5F
         3T3nSL18jOo9naqvel9dOM2bKrI4xrJQBW3MJQWTk2rA2K+mtPKHkuJJxOn3oPuUV//y
         LVJPb4yYPsLLSti68RHgjacrV/mdgZZKyY3g5I9YScwGd5trT2pA9me614NeuYf0CBfG
         KQU0EIiTdHxDITddtBvwQmfpgb/YhJNpjYjCotIgXixfeYJuNq/ObptLAkiicKNrhV0+
         wkWbbV4q/xD8DrdqNueq7HG1Kmce1H63Y+Nyhim/4ZAlAw/rHYIK7noqJ70grTYELPWV
         nr+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981443; x=1798586243;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SP01Jk28NsEINILVLtjZ65rByloJyBk5qg3YXSIcl1s=;
        b=u6MHWG9eDoDcc10kGiRr1ZOtNFty87J9fV5VPhkYgbJ7SeyXQvPNDC6LIGHIZocVOv
         XZvdmJvZjhFJIw+oq0OIJSErloZ4FTVPcndOKZlxiJr1CAa28f9PukQl7h6Fhm0nwbOS
         Qe1UlNo4JLe/Gr0KR0dXqpUIzqYTayXB57zSHyt9Dhil5xckdSTOcoxJsS6M66raZAaf
         9HSe2v9K9P+I0H8baYXgC9pEWr0aqwff08c4OjShimJNTCjIgDOnoHAgrLGVIKeHPnGr
         G91wDZNCGr23fIfZkr6rB3m1Cjt0b+xnfWexHMD68AgT1WbxWAIjm3nmbGG1KNtFQgzo
         smww==
X-Forwarded-Encrypted: i=1; AL+hErEYpLDtchNyigNvSVRDGDDbDD4rvp1WF5JRuKtt588ryrrw6yEUmgNnbL8s8uqL2xJQaFBHFVxvVA==@kvack.org
X-Gm-Message-State: AB4q+uFnU7RStaPnLn3MnUZ7iaC8jzgwW0Ax7zz50jpXGQy4v80glhiB
	ICwXZv0+VQR0jcE9m027aSwvG+QdnBU49nCoLR0mwbY3tIuBLSTF2dRB
X-Gm-Gg: AZFdTZcFwrgYGJHl3/CAyuMqBnhDz+7g6ItwMMOiFVEonCU6smxz+eiWJH4igPAy21a
	1G6qXdcq4qE4/2a/9uNM2MEKKZMHQEdh6YHwkWghXBwE50eEq02r2Xtz2tYU9xI7traug7YTsbD
	ZZlZTGwWnJwL+BpvBImbvGui2Ee6rsTrtBmAMrPnEq9g9cuTJpCmzGYuMG/dxcfw8yq1xz1SkLK
	eaCFmHvfLTYOikzxABIiw9vUQJnziUiXPWgGwddYRgANJOWiglln0miHvxAGxnmmqQ+9/GbzeXr
	k9kS9HJFL7J7KO7hdv+4SVAaYKwfCUCX88MkgrqP/pKRIptgW9o8J72ezezBb9PQwWkzpbpDrBo
	dmT5zAJI+6qXDCzv20CJrDsBCtOhbZBp+u/rE4bIm8DQrwfbdpAhnqp80nCwUn2DQLxdFvmbc3Y
	rUB10Tj0lSU1tkx+y8p/D4xDlZye/b+lVMm9CNoWSKol3nLlO5hLfCeNbBCz4UOJMtsYdIOjYSO
	kHaR9gXqAfANkVxxi1ic5D4Y2UZI8QG+99zctKCzQg/YcCpBn09VPa76nyyDo37gV7pEGBXrpT3
	8ck1sOsR5UOJUGGAk0GnOioB644AtQ0gZ+3lI5YpDEmSc2S8oOPq6bkfl00TI2qp6F9Kd4537Az
	vMZ31YwLtnOav7qmXAqla19C7ZlREzlm+Y3eEtetEubF4FPZTxY/wBakjyKnc78zavEaCERSArO
	IAZtkIdzvM9+57N+FqGJk51WxhRoYGaO0Pu3WUft8D5LwnwWiEp4W86wr1vuB2PA==
X-Received: by 2002:a05:6000:1a8c:b0:4ee:ea59:1d49 with SMTP id ffacd0b85a97d-4effbcc8debmr6579772f8f.32.1797981443188;
        Tue, 22 Dec 2026 15:17:23 -0800 (PST)
Received: from fedora.fritz.box (p200300c58f494d002acd6003b0229372.dip0.t-ipconnect.de. [2003:c5:8f49:4d00:2acd:6003:b022:9372])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm18771863f8f.37.2026.12.22.15.17.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:17:22 -0800 (PST)
From: =?UTF-8?q?Colin=20Sch=C3=A4fer?= <colinwsnm@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] fs/proc/task_mmu: skip non-CoW VM_PFNMAP VMAs in smaps
Date: Wed, 23 Dec 2026 00:17:08 +0100
Message-ID: <20261222231710.319374-2-colinwsnm@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222231710.319374-1-colinwsnm@gmail.com>
References: <20261222231710.319374-1-colinwsnm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 8089616000A
X-Stat-Signature: 96hqys3ie9mousnjjw68hf9ox6pruz8u
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797981444-291765
X-HE-Meta: U2FsdGVkX1/ZU986MkmhA9YrBjlgCwa470zQpmiuuQPNLlVyyiGlJz1hOcO9938paZ4sn/QHZCR3u69UJL0nv6tZipCWX3EboBf/4L5wZ/yvVeHXFEKz5SIP44vnNVQRVuUq6KD723OySbpD/Bi8Ob3MtbKgUVTYFlE6r9cMFF4iu2s1ICLgohm5MMPc4Y+KrdMqJGqXG/mgrK/9BBykLFykuQh+CyYyatGeGJPCGB/q6Tdvsde5C01Sl7pZlsAwZwRXCWfnFwkjKr91WgyjSIo3FjWeFY0qmG6LuDDrxvFuPGhs/0QvNPu7nHV5D336hdAQN9oMkpGBDsVNwyiGcMMwlS3nFhv+M5CT40okTHxXAJGMpDCMA4GfBNrzDgBU+uPRNxtkPWFAvIYWu9ki10ej0m0Y6Pw+iDMh7pT/rSqWK8XD2lSP5JbajVlGzfflonl80RRCpOClacX35q5iXzUC9awlwG7w3adJ+paE8k3opSdLRJkEzc0dwrizY7fa8Z0ipBgm3lIFvLx0FSDeW2eK8kikc+lQYoFtVMHlcCqZxpnwBcKu6Uvu7wWzt/CT++sFKIEA8Hnl+StVQbdx9MtAlSSB9EzBpPe7h2N81Rqoz2OP4nMBCrM9XBgyQUU6qnEHZOVyYc6nYaxVBS3kzsJvZ76AJ/ody8eKnXk7H2l/YSkyNlHJIa3xtkvj7XOQc9iPXw567pIfXbOhjhe5PdTleOKp67ncRJS3+F+5my7d3J1RP8rcsymS7Rr6m9xmOe1Q7LpbrWskUZb3CSABzDyRlwZeqOojhz7z2yxOgxAE8vtXYhpxhqwy90uVO87E6JNr/b6BWU1VxzMAHCgNAN9+qmIGHlDnvnN0hw/uddehp31aZj+UU2Vzazki0DroU9p7lgE/Pzvg9q/3YdK5j2yHZNXglcthmE1tkN3v67s2UppbtKQmkx4vGQcD1iO2rI1PjxXjArSmqAwK//F
 ALpK1azp
 edHMgQs9isbMuR/tbKWUSQL/ehfRxEBbQKu0U+7Pf8n+BzWOB+wopDTKmyMsJ+alCuNyOtj+46VEERY17pAOaNqZHoP/rq1EYdtxtGa2XTOH+qQ8ItWZeJ/Okuo32JMnQWPFeunIDIU8gzqT+puruI2CIqnlb+KWGKKkyMjP9eb0qpuSsqrKGAT/HJlebuwAS/upg/aaHcsk2vxKrMBPP+FgCrfmodD3w/lxy/kLQr/T4knTh1OiG/W0u/ammM+mayZrit7OOYrJVjzTTdN7vULL4gH0nWE4o9i25vh9uD5JPetLFq5lQze02ZcPQJmGgLaXJa7erYHnceFhxi2AGS5e9ucAXUSQnRr55XbTqIJpDbRCsN/qKLFlOzx+oe2zP8YQ9+d/vjOrNjeN2Q/XBRneEE+lacEAaDKk5eFVtGDc5vtMAhm5qUTQ5FsBvx2bZRO+KTOXbz66YVXYGBWHf722NOT+97vivtypb7P2XvPnENkJe2D4cluXkgr7r9XVpYJC6378SOMrxxWbAXAdAgscXM4ES8ztDcsV4/AeAoc5Sz5jceW6OQNp8C/JUfoBQQU57l9h93xASssA0AEvoWkJNBgr7BWpYRo8gb4ezjVLp2+3rwWGZ05hAeYIhx5ajcMoW3Bi7PTceTLP8W8mfOQGytO2zWvz0fHfGclhB11/dDzJb3Ymbp8oGfssm9YPxGCSt80PI3XXswxT75K0mvODzcXXjlP/suNUKhafqdobziJhkq/c6lK7Ba8jYEFmA9ux1tk+pIts4SSc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unlike walk_page_range() (which skips VM_PFNMAP VMAs in
walk_page_test()), clear_refs_test_walk(), and pagemap_scan_test_walk(),
smap_gather_stats_range() calls walk_page_range_vma() directly and walks
every PTE of VM_PFNMAP mappings.

Core mm treats non-CoW VM_PFNMAP VMAs (without VM_MIXEDMAP or
vm_ops->find_normal_page()) as special PFN mappings with no normal
struct pages, swap entries, or hugetlb folios. Walking them (for
example, large GPU/DRI /dev/dri/renderD* VRAM mappings) drops and
reacquires the RCU read lock, takes the page table lock for every PMD,
and inspects hundreds of thousands of PTEs only to account zero bytes.

Skip non-CoW VM_PFNMAP VMAs before drop_rcu() (while still walking CoW,
VM_MIXEDMAP, and find_normal_page() VMAs, making this more conservative
than walk_page_test(), clear_refs, and pagemap_scan). show_smap() still
emits all VMA header, Size, and VmFlags lines unchanged.

Note on drivers/infiniband/core/uverbs_main.c: after device
disassociation, rdma_umap_fault() installs a normal disassociate_page
into a shared VM_PFNMAP VMA without clearing VM_PFNMAP (an existing
quirk that already breaks !CONFIG_ARCH_HAS_PTE_SPECIAL and is skipped by
walk_page_test(), clear_refs, and pagemap_scan). With this change,
smaps/smaps_rollup will also skip such disassociated RDMA VMAs.

Benchmarking /proc/<pid>/smaps_rollup on a 512 MiB MAP_SHARED /dev/mem
VM_PFNMAP process (CONFIG_STRICT_DEVMEM=n, CONFIG_XEN_PV=y, GCC 16.2.1)
in QEMU/KVM (-cpu host, 2 vCPUs, AMD Ryzen 5 7600, median of 40 runs):
  mitigations=on:  2.047 ms -> 0.012 ms (down to baseline process floor)
  mitigations=off: 0.497 ms -> 0.004 ms

Google Antigravity (Gemini) assisted with profiling analysis, patch
drafting, changelog writing, and the QEMU/KVM test harness.

Signed-off-by: Colin Schäfer <colinwsnm@gmail.com>
---
 fs/proc/task_mmu.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 1a3e04c4fd78..876fddc7afcc 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -1270,6 +1270,21 @@ get_smaps_shmem_walk_ops(struct proc_maps_private *priv)
 	return &smaps_shmem_walk_vma_lock_ops;
 }
 
+static bool smap_should_skip_pfnmap_vma(const struct vm_area_struct *vma)
+{
+	if (!vma_test(vma, VMA_PFNMAP_BIT))
+		return false;
+	if (vma_test(vma, VMA_MIXEDMAP_BIT))
+		return false;
+	if (vma_is_cow_mapping(vma))
+		return false;
+#ifdef CONFIG_FIND_NORMAL_PAGE
+	if (vma->vm_ops && vma->vm_ops->find_normal_page)
+		return false;
+#endif /* CONFIG_FIND_NORMAL_PAGE */
+	return true;
+}
+
 /**
  * smap_gather_stats_range() - Gather mem stats from a portion of the @vma.
  * @priv: proc maps private state.
@@ -1295,6 +1310,15 @@ static void smap_gather_stats_range(struct proc_maps_private *priv,
 	if (vma == get_gate_vma(priv->lock_ctx.mm))
 		return;
 
+	/*
+	 * Non-CoW VM_PFNMAP mappings without find_normal_page() are treated by
+	 * core mm as special PFN mappings with no normal struct pages, swap
+	 * entries, or hugetlb folios; skip walking their page tables (e.g.,
+	 * large GPU/DRI VRAM mappings) and avoid dropping RCU for them.
+	 */
+	if (smap_should_skip_pfnmap_vma(vma))
+		return;
+
 	/* Might sleep. Drop RCU read lock but keep the VMA locked. */
 	drop_rcu(priv);
 
-- 
2.56.1


