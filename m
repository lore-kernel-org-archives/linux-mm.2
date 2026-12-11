Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E482F606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 05:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=nG7ri+wO
Received: by kanga.kvack.org (Postfix)
	id 0F95D6B05B4; Fri, 11 Dec 2026 00:18:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AADF6B05B5; Fri, 11 Dec 2026 00:18:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F01FC6B05B6; Fri, 11 Dec 2026 00:18:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C27EA6B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:18:51 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2351940925
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:18:51 +0000 (UTC)
X-FDA: 85530547662.19.7B1B1D6
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	by imf22.hostedemail.com (Postfix) with ESMTP id 4CE24C0007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:18:49 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=nG7ri+wO;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796966329;
	b=v4YAjWhgovv13+ECTax88Goz/Yzrcszkf7RynqVH6gJbclBDaxwoqGvfAyW3cTzq/KerBi
	RiX/e8ZST/xSRpjsY6ikF8NoOyTk+wDA6h1Y6Bx7o70vs0AtHdi013a9ku4vlMeK1Ung68
	c7jcqoeUlnBDGLcrom7yzmRmmkVHSF4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796966329;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=+9PVIuASUqWrvTazSQWdqUZ+eM0y3DyDPHmYQN2VGmc=;
	b=cKBTMz1WxWmn77nklUZcjYicmKhREQ7zgu83yOwocJ7lnBRc06FdmGTQPI0xYxKaixmzuR
	SrwmpaqWaHNzetmAlAFSx3gr55jU7wDbiLOHGa+UMbGGPEUyGnqN592mACCbLgSx+FEYcF
	onRum32Qc69lSCGZ3GgxCsmgq29UF6Q=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=nG7ri+wO;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5981c4834so5079957b3.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796966328; x=1797571128; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+9PVIuASUqWrvTazSQWdqUZ+eM0y3DyDPHmYQN2VGmc=;
        b=nG7ri+wOrLo9LURCYc/4Tmab0iKLGqvrWssnjx3Q7IH1AwQfs7XGsVvWSauHyguiuh
         U3bh//buBlj9+Isvi3boqx4Vf5o33X2mV9K2yCgj2o5lug/6NUm+NPeyD+1h1fmZyUa7
         ajFfv8d2DH1n2UpvHegp/7ZdZl6qWtdCipA5w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966328; x=1797571128;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+9PVIuASUqWrvTazSQWdqUZ+eM0y3DyDPHmYQN2VGmc=;
        b=nl0RE2u4sAM/S7W/xu8e2TxQbVJuL7VgZmuFhhiE2GWUgyiuf0ok5157sPV9F/Z1QP
         l8RJrg7As6p1oRbLCSreCcV0zJx4InCGlQwJQxj/KW/C623ORtjAZi/oGn96jPuAAn9I
         8I0LQ8rY9sX71+Uycuf6wFSvArnASO3P2JBmQkAV6XSnNnjWI/sDsPOh2cglfMwr3qh/
         6cWWUDaL4qzHnKbmOQhyfD1Z/V2p9gvfw1+WLkI3l89axL91k0a1wEy0t8a9FJvLG2iF
         ZHc2B57DBIT9jdr3xSSBUT/Xq5qzFIp8XLJk9HAHvGsJJ0222+3iRylUgT9lqKnqUAre
         kxtg==
X-Gm-Message-State: APuU4Z+V5/Njvt+7VOvle+VMS+lBdX+yfPbmpHU/odMlC3FnNVnU2pHV
	XCwHvEdoLwQsmH3fzPLyhbuGmpzyosa01JsP8PwoXfTnMdUmgOlsCxDaMp1/FZotZH0=
X-Gm-Gg: AZFdTZdFufM8wr8ufECTh601+RBzp1wihEGAlt1Lp9usIdrIe94hJyc9OTX8WuIoSyt
	20QCs2pGDjtZ8RqnmfO98TMBrcTNCBLXpSX9D5mHsrThQkLiwQJwU58xyr1fxjrrmnJn1JAT0VI
	avIMi5YoIOOIKIxiu4UliugyX22J/xIhkzS9Zou/iJuXjKDHJNuQkiyfw5LG6l6qMqlxAKqzUw4
	VE3L8BjhhssWI4cWSjNvr1nfQ33cHYfuhZ9uqRGevwV/Ud+dW1IJWZE5eGEenXYCdxWoWt0lLMx
	w3DulrbQbMsa7dWFppQ30ipGQOEs/jSqODpcBTv37+lUpUMl2NmeHo/ukUu52Ku5KbAfKi7dsnz
	YkX/YkvUVIovaS0CQ2lX84MFoZtvM8yBYePhJpuw8KW8Wv/kNjlT966/GTPNTADufL+I845zWRF
	dGq4svERRj1KFSnPMOtina1VBgt6Afr2vX5z9MwL85vUiC+XM4lMdq4sa6syQbFkDzwLVKgmCvI
	l+lLHWLgW3LR+C2ds1Qcn6MHMQPkN1mf3VxkU5YOge+bkGFREDjwEdyJ1bbZY41dSHURMEaDmz9
	XlxowTjcNUMicYO5o1fApdBThyyzeHblo2hDWoGYKSLp3Ctdyy7FThEeE/hLeIxx9SBR466wEdf
	xQMFkTWuJ5SzRikB++Com1G/VOgTJOzWDnE9ahmnx6jJmhdA2dLMfSJ3UEh3IJ3h6oVYLHRtyaC
	oScpMw5AiCl5jBtfZV+dsc4vl+YFRbFB/uNePxWGH2iBOR6soU704+VxaED1KJgyapU3XNUjliN
	85WXEfwwnIvQJHt5uA=
X-Received: by 2002:a05:690c:60c4:b0:8b7:5eb7:973f with SMTP id 00721157ae682-8b75eb7988emr10346577b3.29.1796966328345;
        Thu, 10 Dec 2026 21:18:48 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebf019csm5995577b3.33.2026.12.10.21.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:18:47 -0800 (PST)
Date: Fri, 11 Dec 2026 00:18:45 -0500
Message-ID: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] memblock: keep KHO preserved memory out of free range walks
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    "David Hildenbrand (Arm)" <david@kernel.org>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    Mukesh Pilaniya <mpilaniy@redhat.com>,
    kexec@lists.infradead.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: goaou9fs1bjwkedm3tnif4j7j1np7b6g
X-Rspam-User:
X-Rspamd-Queue-Id: 4CE24C0007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796966329-212706
X-HE-Meta: U2FsdGVkX18idhay1TLXMfOgIEe1MI0fTTPoAOsZOG6FgGVDBG0tmEGnimulkmpXCAwitPuvaTvAC3brQK5Lx2QMVXSHclT5nPGiWPa/xOEvPKbTscA9c97BFvOmzZ1JVHorUv3JrBQD6/G13HfYSMuorBgTycNXzcadUngJWOmthPPMIQTVWvmZXh1sHb+v3U6zrFlP9keeTFs3Aej8MuIk585HThiSVPGMgDYT7WSSdSVr0yLjYqFt9t/zzp+qUK31zo/3iaGbcH1JJIp5eaG6Y7RAhwiTTDzHCSBoNUDcCykMZJzvikCNqDoQOXZC5G5T7qV2UeIiYctj8iKlV/JG/uDg6TAxeZ4F9AlZYYZQ3IfHge1KXee6m8Xemh0gtkI7VKIoMqtW5D6z9S5EDwB0RMjODbkPcC6u3y9Vh1nLU2Mfgbu32IpezPFD9fRkTXrMEa2UnlGLXNBKBZNhe0jfpRk7PWKofxGisei5/WscrZZ+W/n6IjX2B0DXGJA3Wdu9uwoTspaknV+E0YejPCMw+NMn1ZuzgnLfuRVbjzTuX6gIyyotZyqp8ASX229qfZcJPLSO86zIzr+3RRzOa5OBQgx0p7AZET3WJG0Rf01BFCyH8162B1iT6wiP7y0mDE7AXWY1QQzGhooKWqXzDWIJt4xr+jjh6lZKxC77joKW1QBLdYXrnROijPJDp40BPobqy7kXEu0dkG0HyycjWWGwMXWTNiMTLsCs07jSHURnFrLmptnKiwR4S8FA+XkOGTai6MfsouJsX3w/2NG94D9jI+cXiIVs7EYLSB32vAD7h0Ncy73f62H5hdvA7qThFgX2swA+2L2dw1stkoVbb0vfE5guiKVcbcmqzVxws43zCS7ULF0sQ5n6tpxQldv//3n9TLNL9+yGVHjWzAMwh2N+OjSLQgUvu5Css4gTtb4ISrZGeAHBtKNH9olF2y3OPVxkZ5wXaUVJnace1kY
 91dFIFpS
 LSRoFrtczu746Xwj0vI7oiMndI8vRBewhtctz5lsSBhiYHxl56dXj6KQiWRDlHbFJiCzNS6Hgs3vFwrbi20WatyMPS4FRNP5HZPrfqtwgsk6iKRm9rDmzL0gxkaSiP77dWBaBCOG3vQ56o6nyACC4wTttWw0qKJ2YAxiGF3VkfH4YT9alA0rDzjoFs563zPMPxP9ClrDaL7kJmFVYkT3s25MQUVnfmFb2TsvXKAfk/0YgjtXjQLAQ+6BnpVhYu/yX3uA0rCt8orJSSDWRNDn5SNayT17ITHE8MqoIj7R6Sty1p4YC3a9UtO9PNkNElvJrZ0N6/dEgIP0/RdNLiaWdDTOeZhNk1ukNl7MicDUnrjszsto1ROoKocgBNizLcippu7VT37cz7yGEF96SjnlThwx+XWyfE1e3q//ThNO7U9VNEO54/emGvtdmkIXq96vzwccwwDoiKogFxP3cc6NOou1zrsnjt8Kg6NjrgPNZ2RYCV6l+XBlLjEOgm9UEcRxHPS+Fbjkl+NaPq1pY8Us5iWOWYgqnOpni9XvDtySQxoOXRG7nLPbMxKQnUycg0wyv4CHqR/gjaAtosax7eIqAeBG7arFutAghQ+hJv4tmFjscHxGQCQDYECweuYyUE1PoR6yP34b6jM9P1AZO0NnYIuFjQ64MzgEMbTrvWOr52yDJji8RDJgQzViPq0mnrUnLpFZtoEjMeoPAIFeie4Ytof+rTE+FA2NKM+kqjjrR/jgiMm0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a KHO kexec, the memory that the previous kernel preserved isn't
reserved in memblock until kho_memory_init(). Until then memblock only
allocates MEMBLOCK_KHO_NOPRSRV memory. for_each_free_mem_range() and co
are not constrained to that however, so code walking free memory also
gets this listed.

This happens for example in cma_declare_contiguous_multi(), which
Suseendran found [0]. When the hugetlb_cma area doesn't fit in one
range, the fallback can build it on top of preserved memory, and the
pages are then handed out as HugeTLB or movable pages. For example with
a 2G reservation and test_kho's test ranges:

    hugetlb_cma: reserve 2048 MiB, up to 2048 MiB per node
    cma: Reserved 2048 MiB in 2 ranges
    hugetlb_cma: reserved 2048 MiB on node 0
    [...]
    WARNING: kernel/liveupdate/kexec_handover.c:529 at kho_restore_page+0x137/0x150, CPU#0: swapper/0/1
    test_kho: KHO restore failed

early_memtest() is another such case, and with memtest= it writes its
patterns over the preserved memory before any of it has been restored.

Let's try to fix this more systemically than previous patches by having
both iterators only walk what memblock considers allocatable.

Note that calc_nr_kernel_pages() is an exception since it needs the
whole list of ranges, otherwise the hash tables will come out too small.

With this applied the reservation above correctly fails (because the
fallback no longer finds 2G free), and test_kho restores its data.

Link: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com [0]
Fixes: d59f43b57480 ("memblock: add support for scratch memory")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
This is the memblock change that I asked about in [0]. If we go this
way then "mm/memtest: don't overwrite KHO preserved memory" [1] isn't
needed any more, since memtest= on a KHO boot then tests the KHO bootmem
instead of being skipped.

[0]: https://lore.kernel.org/r/axmdfizO_6qL_Hgy@chrisdown.name
[1]: https://lore.kernel.org/r/c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name

 include/linux/memblock.h | 16 ++++++++++++++--
 mm/memblock.c            |  9 +++++++++
 mm/mm_init.c             |  4 +++-
 3 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..d3a5c3779d0f 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -336,10 +336,14 @@ void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
  *
  * Walks over free (memory && !reserved) areas of memblock.  Available as
  * soon as memblock is initialized.
+ *
+ * The walk only covers memory that memblock itself can allocate.
  */
 #define for_each_free_mem_range(i, nid, flags, p_start, p_end, p_nid)	\
 	__for_each_mem_range(i, &memblock.memory, &memblock.reserved,	\
-			     nid, flags, p_start, p_end, p_nid)
+			     nid,					\
+			     (flags) | memblock_free_range_flags(),	\
+			     p_start, p_end, p_nid)
 
 /**
  * for_each_free_mem_range_reverse - rev-iterate through free memblock areas
@@ -352,11 +356,14 @@ void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
  *
  * Walks over free (memory && !reserved) areas of memblock in reverse
  * order.  Available as soon as memblock is initialized.
+ *
+ * The walk only covers memory that memblock itself can allocate.
  */
 #define for_each_free_mem_range_reverse(i, nid, flags, p_start, p_end,	\
 					p_nid)				\
 	__for_each_mem_range_rev(i, &memblock.memory, &memblock.reserved, \
-				 nid, flags, p_start, p_end, p_nid)
+				 nid, (flags) | memblock_free_range_flags(), \
+				 p_start, p_end, p_nid)
 
 int memblock_set_node(phys_addr_t base, phys_addr_t size,
 		      struct memblock_type *type, int nid);
@@ -613,9 +620,14 @@ static inline void memtest_report_meminfo(struct seq_file *m) { }
 #ifdef CONFIG_KEXEC_HANDOVER
 void memblock_set_kho_noprsrv_only(void);
 void memblock_clear_kho_noprsrv_only(void);
+enum memblock_flags memblock_free_range_flags(void);
 #else
 static inline void memblock_set_kho_noprsrv_only(void) { }
 static inline void memblock_clear_kho_noprsrv_only(void) { }
+static inline enum memblock_flags memblock_free_range_flags(void)
+{
+	return MEMBLOCK_NONE;
+}
 #endif
 
 #endif /* _LINUX_MEMBLOCK_H */
diff --git a/mm/memblock.c b/mm/memblock.c
index 0f466fcfc719..4b9dd0682d7d 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -2573,6 +2573,15 @@ __init void memblock_clear_kho_noprsrv_only(void)
 {
 	kho_noprsrv_only = false;
 }
+
+/*
+ * The memory that the previous kernel preserved is not in memblock.reserved
+ * until kho_memory_init(), so we need to skip it until then
+ */
+enum memblock_flags __init_memblock memblock_free_range_flags(void)
+{
+	return kho_noprsrv_only ? MEMBLOCK_KHO_NOPRSRV : MEMBLOCK_NONE;
+}
 #endif
 
 #ifdef CONFIG_KEXEC_HANDOVER
diff --git a/mm/mm_init.c b/mm/mm_init.c
index 0744c433cfd2..0609ec6b46a8 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -1342,7 +1342,9 @@ static void __init calc_nr_kernel_pages(void)
 	unsigned long high_zone_low = arch_zone_lowest_possible_pfn[ZONE_HIGHMEM];
 #endif
 
-	for_each_free_mem_range(u, NUMA_NO_NODE, MEMBLOCK_NONE, &start_addr, &end_addr, NULL) {
+	__for_each_mem_range(u, &memblock.memory, &memblock.reserved,
+			     NUMA_NO_NODE, MEMBLOCK_NONE, &start_addr,
+			     &end_addr, NULL) {
 		start_pfn = PFN_UP(start_addr);
 		end_pfn   = PFN_DOWN(end_addr);
 

base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2
-- 
2.56.1


