Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3857606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XL1PQWsw
Received: by kanga.kvack.org (Postfix)
	id 950546B00EF; Thu, 17 Dec 2026 12:07:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 927B76B05B3; Thu, 17 Dec 2026 12:07:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83D7E6B05B4; Thu, 17 Dec 2026 12:07:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5A7F06B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:07:05 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CC40AA7AE5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:07:04 +0000 (UTC)
X-FDA: 85554105168.22.4FF5FA2
Received: from mail-qk2-f8.google.com (mail-qk2-f8.google.com [74.125.230.200])
	by imf06.hostedemail.com (Postfix) with ESMTP id D6EF518001F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:07:02 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XL1PQWsw;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of memxor@gmail.com designates 74.125.230.200 as permitted sender) smtp.mailfrom=memxor@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797527223;
	b=DfPpHgVlDbvPOs2UVu13aOA4ps8xYfzl1lDy6j6yjMnZ9kF9yLudStyn9vLObB1L6b6MiQ
	o1kxXzCBiAwJ3ppUqxKvMXXuDCOyRPPuukhfkcyD7gR0Wd2ItsQZhfQAWhHfFNaSCVgB8d
	I8MDFqWELQEVwAuNG8afNIgrZxRIWO4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797527223;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tSAQiNahX5t6AknfT7rtk9mE0FQ5DugUdgeN3FsIsQ0=;
	b=UDd/vrbDCOpKmXp6pWcbtM/Ar5T9QhtfBSO+kKJda1RJ65c0JyZGQsyolHQWr/5n8V7D+U
	qp/SMh/O95gXJd74YlZIazKpCH75WTmyFnI0uEjgxi+IU++zCxVT/Z98JsZhgd7sZwQe+/
	X47/5c04PeJD7qXJgPrU+ON12J2/lg8=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XL1PQWsw;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of memxor@gmail.com designates 74.125.230.200 as permitted sender) smtp.mailfrom=memxor@gmail.com
Received: by mail-qk2-f8.google.com with SMTP id af79cd13be357-94968d4ab7aso57988485a.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527222; x=1798132022; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSAQiNahX5t6AknfT7rtk9mE0FQ5DugUdgeN3FsIsQ0=;
        b=XL1PQWswotlumtwOhozNiAtaYBFeR7kmY70v9Ouzt8TfvY9UH/Fy7s1LvvJWSxaZtr
         oZDtL4GN/uM2Z60aPYtb9mitVSHzZpsh8pLT7wugEeMng8YrS4W8SEiGOIieiPE/nfiY
         o1k48yzMZ5tZ/K8y7dtwl44ClSFQP+0ON7IofYyEj9JMjEYsvJ4T26mklV7vdwvEiF7U
         7RreimX8Z3uK0fJYmJyZX2+1osRsKF/IA+DZkVscI+o2aK92yFxfUmQkK5T6qtACbqda
         j88StjZbmvKN6OLAwrzwf2+am4OzfxDKW1RtOLWze66oc4nSI0FZ507e66E5oOakHoX4
         tngA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527222; x=1798132022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSAQiNahX5t6AknfT7rtk9mE0FQ5DugUdgeN3FsIsQ0=;
        b=X78+PRK7KrxixmuHA5NFctCc+XvGE2ASArE6PWRCxp4rZZtDkYMhcTHF1CuYQDAFME
         IeZ1szudnU5KWp57iTQ5w1Q9jf63tfUNM/zZSB7Aoa4d3nbmqZ+9SSrGgx9SQgbrxx0j
         ycBO626DidVT4lxhQCV3+3p1ux4GwLrH3yZoMF9gmmETYrsuCk17DD8rtiyrnr208cfB
         tq4sC4EYVe2IcxT6Jmx8zp+9G4PahGi8mi48+TBEvUarpq9fck3zLOAw2VabHcK0rsLU
         haZhZzCl29l827k/A5ahsGMlPkyAHT36nMlx9+WBDrChIDfUlkiiDqOjF+5+04B55XdZ
         /X9A==
X-Forwarded-Encrypted: i=1; AL+hErFaYEQgbeZqvmUDkH4pZHRiFqzoTjaBkfYvaQyD00VtF5Ef96dWiSC6ObFUCCN32JQN2QJgIUd8sA==@kvack.org
X-Gm-Message-State: AB4q+uGTGXdsUBlX9zZY/KWo9wEK3jqixqsy7btjMltwlEkU24vdkBIL
	9ptLfDsz+jAQ9ITdhJjj0BfWgDWOD+gC6WTNTxqeQuhDHKWBgyw50AW9
X-Gm-Gg: AZFdTZe+cDt2PwsVRabM5bPcRUt4mrlfwh73gR5H3k1zWVpvX4C/G4Q01/8LT8D8m6a
	7awNawX3rQu1APafuFu5IfEuOznwNIkJppVVv39mq+c+IuHGEBe1ix1dlf4MerJeLW8JipEZ9Nl
	tqNH+fffsSo5JLdt1dKsKKSLJ3ReViiBqbQJe5qbsOgYHZntYhKCWQ2cItoWi8hUDPFopNM5xxp
	7RZqF4o/YOP2JK6vQXJVcMMsfBS9YSeJ/gOQ7dU+G8BuQqvXhUBOTtIf/61r0phJn4GVbqBbYNA
	JEkbZPAbvtUsreKkyCLq2EgR9tzhEp4a1oU6gOo+TC33FkNK8MgUH/L8PpEUW057CrXvZSBE0sp
	OMqDS/CUG3nmv2faOYNjgMxGUJUOvj0RP+zdkCn3ayT8LW9L9OvuK2hs+kCNzeyAXcp/81Tvo/h
	Pi3AHIQF09iDc0zryOO9+3QvUkA2d/pLos3c+iRRiGIzKJeYGxa/hJUkBvc8rPUThqSvYNvlvph
	lAJc1NHpocF5qZsI3Oq/tE9t4tM451uTSoYZE0D87ujy1VUOKd0y90ckucmbzdkB6TXYERZQhZ2
	Q9VwMf6TsQux5UWgckh3NixbIpi8PNb3VcO7HesNIsTmYL5XKUh3oB5D8U2AHokHo0IE7pGXpXg
	67KfPZsM3eAs9Hta1F4GC0AKC+MYF4aAKtVFjfcm58o8xs24pMV75CnkSdA==
X-Received: by 2002:a05:620a:178c:b0:949:78c0:e186 with SMTP id af79cd13be357-94f10f576f2mr440255085a.25.1797527221896;
        Thu, 17 Dec 2026 09:07:01 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:54::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554c0dsm463324885a.20.2026.12.17.09.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:01 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 10/36] mm/vmalloc: Add get_vm_area_align()
Date: Thu, 17 Dec 2026 18:06:12 +0100
Message-ID: <7fa8d3dc32b5344a0e5202ceaa8ef6f9d563b47e.1797527075.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2929; h=from:subject:message-id; bh=hETFOYL9H2bmTH+QoZRbjKNjPtGfkB25qha3R3ttLK0=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTPXOfuUZdguOT7cQ82vOZzzm0y53VLIgOMnw1P5rf3+l J97vKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwEQmdTL8L/v79d5FRscN4Us0bl7c7v kp9WjM/fU94udUBHpjC+eG7GVk6NWb8q36mWK5NofkY42cJr+a87vXqc15f7FcdvZ/Zf057AA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit
X-Stat-Signature: th19fjj6ktazzrpe1qxbnjkz5fim3sut
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D6EF518001F
X-HE-Tag: 1797527222-249373
X-HE-Meta: U2FsdGVkX1/DKEoCq/RmUvJvbsNeV1PRoX4QLQVD3LGc0C8txYH6grpm6r+JVKaFqetxQswjOPOWVbcqS06UQbxvHxgNRhC0B4aaCMNvOY0SZMgT6DtFII5UaxBdPLKa8IK0L86C6xUJTYr7B2qHzxCChrBW1+zg9D8nftcFkuoJWbVO2+JUKj6QAhqjWzrO8CNRJg7Uhj31dyXUW513VgTEXXws0mi+BWuYiy73Y5By+IPL+mhfLRKu+HcQhyGY76gVbMQSPLi/XxKQqAKTSk8yliQkxYivKjIvT2gOUjcc8TNdCLGtS85m42i3Mo9prBeDeb5K7UkchXtzPk1kuomcN4UAEhgR1xDWA/J8sUbgokiInnJQIFe9g+YWkcy52FUMmZ01ysy/DeD+9uSaqqMc9SbIM+cianGUy1xE8LnJxymFylFnMM7tGPlCC3wIh5nF4ltT0vgNoQriJYfYnZqzqqT2Qg/hZ76hNhnxRezWX3nxMCzxIxJoAyJiPkguR0XfUaPxj86mbZeMzoPU902ZUuTPiw+bHv/BHTG6q/jRj7yVz0DzyeyfzwczHKfSH1t6GcCkF38xeZkF/+lZalpNWATSHoZ8nihJqA74npoBB5KSPr6fO3ckBS81Xdq7aH0d34oqroBYMKww50htVmIGTUCdbXLAgmrwfTPVwPbnpOYRL6QteDmGVVv/JkE4V3d21y5kpaiNZm6e72kmmq6MVTaMRyuzt7sBF4ST3ne447pEjZu5wpsBmnQeQgs6K7PSW1wGXmvbXTxGw3dyzhd1p3Rl5r2vhYvq86160RlyFIoxnHhdlhoW4tM5pw9ne5kqZX8IAchWEQT2aVYXq5If6VNzRO2D4QK1/RUDQ/UK1aLQNuEmor9tqUR4A32U9dwzDgv73w2J62ZfDs4yA756CV3iauYwKQx9s2NUrvBl9BvuvZavL5/ioAe1hSwgCgxxha4h7pPABXppi9s
 0YFgUkMz
 mEYTK0ASYMp8gPgoo6y9+g6GiKKXOsGsN0adZsZDGxNfNinOHcmXh0BlVV2oLze/YMFQhsHCGBLRPR66QWMiXiwVmS8uct5aJ+ixJ3iMZ2ao2q8aa2BDTKobUhfMQP+qFpow+svvpDjWyV0ANr05VXSI0TEdrhkKiTil9he7DkElMyt7O7++oGAwbaYPvXV/2I41eq4E+jmxVV99RG2A8zgO0MOO/UZg0j4+MORtskorIx6JX0WdyvoBe3iHNdhzJaHr63qcjX+WdRlHUmlSCaiQEr6NKtv29ij4HHHZUPSaTy32S3tn78uz6/BFhGJ/HIHxVzf9T3J+aM76Erae7i5iexMeWFkqqVtuyVv8Do5bOCfqivZOr/ZVGvGaSCJrjjhjxQ2sN41ZVVSI9SGDyjYtl/ySE3JZ/daccg8CPPQyQpWuQG+pOp9TPTNCi5zPssQ3EPynmnya63vGUWMDK7KVscGAIwjh8jaaV83Mm80vMFZiqxmp6z5AOaey0GROEKnRaYsxxT8X/gUVq8GGDmG8L8x2PRLaotl5iDux9eulZIkeTzQRvVqbxBurip/Nz+tud/PtYFLUvMfwbXfXzdzhqlHAseFFWNGaUwbwwK7vtI+qgxt+GCgwc90avXe61VgdaAU3hj71o3B4fHhjDvW8P1lxH4+WRdAvkJsNrbV0ha86W2rhEmfSShjJCScE0/im8htYIGcGBGJtomL9W8L+LLPfAow+ViQDdJXnXBqEx60SEf1iVJju18KHBxLvcLlZFeclI8T/6ZZqE6nFIwzv/ZXC9CtEU0Mb1oTBWS6jVeoNPeWT1swqQfXHzjlqDhqSIlLVblVURo2uUKvvGuRGqWEaHFPk2NYPoXJFjW8wL2EyBcMfBLwIdkA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_vm_area() does not let its caller choose the alignment of the area.
Subsequent patches add BPF typed arenas, which reserve 4 GiB VM_SPARSE
areas and need each one to start on a 4 GiB boundary. The low 32 bits
of an address in such an area are then its offset from the start.

Add get_vm_area_align(), which passes the caller's alignment to
__get_vm_area_node(). Reserving 8 GiB and aligning within it would
waste 4 GiB of kernel address space per area. Reject an alignment that
is not a power of two or is below PAGE_SIZE, and VM_IOREMAP, for which
__get_vm_area_node() replaces the requested alignment with one derived
from the size of the mapping.

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Uladzislau Rezki <urezki@gmail.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: linux-mm@kvack.org
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/vmalloc.h |  2 ++
 mm/vmalloc.c            | 21 +++++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/include/linux/vmalloc.h b/include/linux/vmalloc.h
index 034a693777ca..54e32b76c208 100644
--- a/include/linux/vmalloc.h
+++ b/include/linux/vmalloc.h
@@ -250,6 +250,8 @@ static inline size_t get_vm_area_size(const struct vm_struct *area)
 extern struct vm_struct *get_vm_area(unsigned long size, unsigned long flags);
 extern struct vm_struct *get_vm_area_caller(unsigned long size,
 					unsigned long flags, const void *caller);
+extern struct vm_struct *get_vm_area_align(unsigned long size,
+					unsigned long align, unsigned long flags);
 extern struct vm_struct *__get_vm_area_caller(unsigned long size,
 					unsigned long flags,
 					unsigned long start, unsigned long end,
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index a4c22c569b1d..95f9e6ae5cdb 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3334,6 +3334,27 @@ struct vm_struct *get_vm_area_caller(unsigned long size, unsigned long flags,
 				  NUMA_NO_NODE, GFP_KERNEL, caller);
 }
 
+/**
+ * get_vm_area_align - reserve a contiguous kernel virtual area at an aligned start
+ * @size:	 size of the area
+ * @align:	 alignment of the start of the area, a power of two of at least %PAGE_SIZE
+ * @flags:	 vmalloc flags other than %VM_IOREMAP, which sets its own alignment
+ *
+ * Like get_vm_area(), with the start of the area aligned to @align.
+ *
+ * Return: the area descriptor on success or %NULL on failure.
+ */
+struct vm_struct *get_vm_area_align(unsigned long size, unsigned long align,
+				    unsigned long flags)
+{
+	if (!is_power_of_2(align) || align < PAGE_SIZE || (flags & VM_IOREMAP))
+		return NULL;
+	return __get_vm_area_node(size, align, PAGE_SHIFT, flags,
+				  VMALLOC_START, VMALLOC_END,
+				  NUMA_NO_NODE, GFP_KERNEL,
+				  __builtin_return_address(0));
+}
+
 /**
  * find_vm_area - find a continuous kernel virtual area
  * @addr:	  base address
-- 
2.53.1-Meta


