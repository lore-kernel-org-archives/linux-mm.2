Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4730D606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 06:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cBU0f3Be
Received: by kanga.kvack.org (Postfix)
	id EF0306B05B1; Fri, 11 Dec 2026 01:47:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC7B76B05CC; Fri, 11 Dec 2026 01:47:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB58D6B05CD; Fri, 11 Dec 2026 01:47:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B367B6B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:47:18 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2B735A8693
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:47:18 +0000 (UTC)
X-FDA: 85530770556.26.ACBB88D
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	by imf31.hostedemail.com (Postfix) with ESMTP id 5353D20006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:47:16 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=cBU0f3Be;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796971636;
	b=0FQjAdJPXZktsM+4WsJ6quVqZsn7XCSwb5LJn2sfDht11V7V4yIOj3VJRFiZ73m5Nua0V6
	n2fL5IClAcJwoH9F5QEoixU1NtwOedDwhkRHlWiMO1nu+EU8XDuMmEQmvOBisgTGgnZVNk
	gEdjle5Ujt967KFGlBavFfUMVKu/qBw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796971636;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Qvy/R5w8zmddfRdjO4OGKUCixFH7Gfa7BU3bZuLdDYg=;
	b=RsFWvyLUKp6KonfcbiHdi0UN+QqfoSfjhMs4orO74ttUEWak1V4OgeZaGNtoWYj1eINEGN
	DdbSxYbUnYOjaQFEkfocGxf91sBtKxXtRvEXlSmmiXTm53t5/VzW78sMZPzYNXoePmcgw0
	bKWMTIxiGnGbEESj2/y0t8vxdgDucQE=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=cBU0f3Be;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b30cbfa628so2079067b3.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796971635; x=1797576435; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qvy/R5w8zmddfRdjO4OGKUCixFH7Gfa7BU3bZuLdDYg=;
        b=cBU0f3BeJfY67t4bvPv55fABvRnX6MdKbVIINudC24Q/l+5PkFrw1tovUDrM0uXb0c
         RPZqLI8BnXCkumKU5IL1sJfFJILMo+F3Q95WPnP8ZmPXjV6LqxkMsMXgezi6VSOVPY6v
         5M916dKD1wJO7Zu8TwkHCJQGHhgjBeWhnkaTc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971635; x=1797576435;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qvy/R5w8zmddfRdjO4OGKUCixFH7Gfa7BU3bZuLdDYg=;
        b=d7+DT74xCCHUkKx2tLUse/DcYT6d27KsqYblpkw+65tgniKq7JDbH4oQoXmVvY6GVb
         OftzJd/8w5j0yHRjUCBITEKuSZjShGVIjkNQ7lrWxI06pkh0cDtaWwsgSuj2TFw0OMSd
         FiLa6TkemtLivVOFCyMQs+2YWjmERMJxl16yN9u8E0xbNdXkvk//Ak28U17o5xVwSc4j
         1QPMpfBbbTgci2KzJhLIhTdwA63SqmG2WyX3pb1m2Y4FvHLWPO5MyXPNiA+schv5SUBh
         /nqE73ht/VXI9WX1HLoqPmEmV71a5cXhdvi69gu6S4GGdehvVqTGR4na2fju5kIBqJGN
         aV2Q==
X-Forwarded-Encrypted: i=1; AL+hErH8bEKQVdnAsfohEl9R6K2Cu51KAiFdHXQEzNp0cecXr+8qIe84/niE07aehVdW62g3iJbB7evqgg==@kvack.org
X-Gm-Message-State: APuU4Z+eo2YgAYh6VsmQkklZyMj4BEdxEV2zzMjiud07wED9TOMKyLsB
	DklztgkSE2VZLKqaB1wBlCD7qeE2e91spcHzp2rYna9TEhCZXPSCRhWqq2vzxR79ONw=
X-Gm-Gg: AZFdTZe65QrZaqcc+T7qNSLa3BaZ8Unq1qQwZEPiFrHwi189lWBG5z9KOAmUqNhz3Pp
	8is9wyxMiWQ4ydt8nJgtaTycBwCRw96Nz4mf/d7sKEEa772MLPoLGwVvRDe9hatf8zeDJdp7ugm
	9mn4WjaNdfmIB8PlvObHI3yLz9EKnuf6C4lyG/025EF066ig+4dxwx6VzY4h7mvvIMVScYWq87f
	AInFmGr1rdkp/vWKqKx57o2qaXTpJc2177zLyvKr+HJsUfVegoTsnk8lAoIg4ubQVg9Jr5odEFy
	lrbjfvp8q61Ittmixe0FgQaLCyfd+37CWjkqFqI3fIejY7ORk7FUAfWpE4AI/zH3WQj4HJxMUYx
	L3N1TsJJeePAkDeSE4QaW7G2f87nftVJ0RCTdTQ1WSEAw+iS4Fo5e++hIlRKCVq4Zj6P/2FvflO
	9WUUAgWIfMbmUeak4QbonRB5HeMAFmU/pd2aJGJj1Q1KhDdVi5GjCZa3GnkhGo3YjeJo7U9ODnF
	JHmFpqKi6AjEtUtc4gClxnuZITRtuv1EiHOqJrnb4VgjjJhJ4TK8UF3JYp0CvN3YyXJONyehLGh
	9hk6h7nq+k/vLZrD9shweZeZ790eI8N7mlDyzthqzoJBR6+c4TAlQVDcO61GAFAhKlHKv3e8fU9
	QOWNLftfQWJMVCiPF9ZO3kJ2WDKWTRDBl+kzE3sorFQkeEn6h2ZahKyATzdzbBDJ4ITR/gbpwVi
	AwOoyCuqKDXal90D3K5qWYepQjLqAhX8P+DxIoL4H5q/VNHuB+zAbsuF7lT6W45uoBzU/71ctqa
	QpfIZ6dQ8iS8op/pQps
X-Received: by 2002:a05:690c:dc8:b0:8b3:527b:d18f with SMTP id 00721157ae682-8b75ea81a88mr10012207b3.11.1796971635287;
        Thu, 10 Dec 2026 22:47:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea5ff50sm6834687b3.4.2026.12.10.22.47.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:47:13 -0800 (PST)
Date: Fri, 11 Dec 2026 01:47:10 -0500
Message-ID: <d4e9284c8f2d445090054650cd1639ccf144c2f2.1796971445.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] x86/sgx: use the page walk API in
 sgx_encl_test_and_clear_young()
To: Jarkko Sakkinen <jarkko@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    x86@kernel.org
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-sgx@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    "David Hildenbrand (Arm)" <david@kernel.org>,
    "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
    linux-mm@kvack.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5353D20006
X-Stat-Signature: qxijnyupdui1mfetb9ke1xezf9y4e6s3
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796971636-650097
X-HE-Meta: U2FsdGVkX1+vs1zINe5kvA0ajsQiXCqVXkA6fYoHX3DMwt8lznZHLJYF6ZdAMidoe8lo1kPkcd/NdHwsKOLkRd+Rtcibnx3xMzp1wqd6udLT0WcvUVZOZeLEjoHmWv6YIm0FPcYijjWI6sO4ECtUBk9FFE3+eey+5s5mRhKL2z8Uc6qczoezJ7hJ1PfKT7GCT8Ek2lTK4ewt7etvN2FwBTBTBc8r/TJ+bJMnfQaQLJj+yMZmrijK+3g382cIdXxmaDQBiFrsoxSVv552sumAIWc6lrqfW9Nfj0k96AFdo4sqr8u7fArZZYzNDItZbPtJawEhiBMYWik9Zp1D9EqROHkCZfG9K0sHIOAexHKxSmYrnw93VPzfrrPBP0f604tAwlnf3GFqiQHiBzBE2HYxktNoku7WM9c+Gu0XmczvdgIb4q6GvJesPJ0V8BxMI6XyIRpBXoMR6Ugbmd+3Nh5U3SzT7lcayZpr1j71N7CPjCEys9XhGqrM5LDZbPLgXcp1PQ1Zvv3R/qybtHqK3NaFdCBeMbAWMahe5YmwzhiZgyVtJwwpuSSLmggS6XjGND3mscV/a7lf+eJ1YC2ivhcxzjW8THgQUhvnWQDKE8AqQGQddEqClO32u+hBW3bXb/ajogmtUdiRJQw34Dl7z9fZ9XqhAmPS9f2uk0BoRjpvSX63yQgRS1UQGln9rH7x12EJrp+JQ8N0u0w7+WMH84EHgX5hWGy2Tw0BNA2WxLA02ny9k3DGMqxJF2qkGbx/6cjFshZYRX+znkKdWma0zcjKvNHR75YpRBv4megrqyw7D3v5V7Bmli7/X9Lj7b2pj75eWNhfVA8XAQ1a+gS87Pk9/1iD5e/w+znP5HVPZTMgtR9DeKFYxSHDCYeGCnEz67JWepzcKmNJtSVrHTDgKzet120E+XENL8RWfeKxfSPtDPWMrEKWCTIzyV/z7cRYwOtpRUHb2FYq1lf/viUvXmb
 mFN1AMWL
 JDTBZZ619u2t0XEGsLa8AiRrCBtu9iAhACzweoDEhE0wP6PAwlhio94SIjkBIYIPDh17q8S2IOEogOM8VYp9f6jWTC61a0ovOFQ/yfbR6ntgoghPlciTAxxt4L/idgLoEj6UqIberGfh1IU3pz7N9wD+SH2M8yAIv+7QOfn2sm9lng6NO9m/90A31wAw4xDleUYMr7QoodlMhRBp6aqCE5ubh6ziHPoCrUvzleBz0cWXE3m/vnc43/GSHL5Ky8FVbooI3ZuHsjjmZE/JCilyzJmCzTtmevPU2+G/t6f0JafTqp9Ov8zyAgKtMP+xGXoMSeC+wsvX0j0nSxieEFwso834ksUQI36pPBNPu7/X1TeABvIkKn4HgACpLZtq0xbqRSg9VdaZCjQ8lge7HLVKeKBCYkjZY2Ye3g7w1YwXFBlU+nXrX/5+HzbSQd3uIVTmk3U8ojB+pGadeivF1UghnsJU/ufThZF7ZIiOSrjUAfLpylozwc4b+ENU7Wy0Fl140Va1YShjk7MdPhcIL8alsWcJkLeHbD4HSMuMsrwugXRPK0QShO53vDBIURGuZBpJP9PJ7FQmOuWVSJAQGw4N0ij+eHCPQo2EIKq1L8WDnxWFLYv+zSjjh0DcY0+MHMVrsBpDmMEUrHoF8+RIykpnQt0QmYpsjkCOC7QqLn5JQjv56A9+Wjjl1a3I8x8hhosuWdfoZRvkVd4ifyBiNdrwmlOHEcvvuv+yCekLOsgP/OP+idNU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sgx_encl_test_and_clear_young() uses apply_to_page_range() to find the
PTE for one enclave page and tests and clears the Accessed bit from it.

This is pretty wasteful given an enclave page which has been added but
not yet accessed through that mm may not have that yet, so
sgx_reclaimer_age() ends up allocating page tables just to find out that
the page is not young.

apply_to_page_range() is also an interface which we want to unexport and
eventually get rid of, and the page walk API already does everything
which is needed here.

So let's use walk_page_range_vma() instead.

Also while we're here, for a young page the function now returns 1 as
the kernel doc says, it used to return _PAGE_ACCESSED. Callers don't
care, but it seemed worth cleaning up.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
I don't immediately have a machine with SGX easily to hand so to check the
conversion I ran sgx_encl_test_and_clear_young() and sgx_vma_fault() in a
VM against a VMA set up like how sgx_mmap() does it, with an ordinary page
behind it in place of an EPC page. Testing on real SGX definitely
appreciated.

 arch/x86/kernel/cpu/sgx/encl.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/arch/x86/kernel/cpu/sgx/encl.c b/arch/x86/kernel/cpu/sgx/encl.c
index 3f0222d10f6e..38d96e06eb82 100644
--- a/arch/x86/kernel/cpu/sgx/encl.c
+++ b/arch/x86/kernel/cpu/sgx/encl.c
@@ -4,6 +4,7 @@
 #include <linux/lockdep.h>
 #include <linux/mm.h>
 #include <linux/mman.h>
+#include <linux/pagewalk.h>
 #include <linux/shmem_fs.h>
 #include <linux/suspend.h>
 #include <linux/sched/mm.h>
@@ -1109,20 +1110,17 @@ void sgx_encl_put_backing(struct sgx_backing *backing)
 }
 
 static int sgx_encl_test_and_clear_young_cb(pte_t *ptep, unsigned long addr,
-					    void *data)
+					    unsigned long next,
+					    struct mm_walk *walk)
 {
-	pte_t pte;
-	int ret;
-
-	ret = pte_young(*ptep);
-	if (ret) {
-		pte = pte_mkold(*ptep);
-		set_pte_at((struct mm_struct *)data, addr, ptep, pte);
-	}
-
-	return ret;
+	return ptep_test_and_clear_young(walk->vma, addr, ptep);
 }
 
+static const struct mm_walk_ops sgx_encl_test_and_clear_young_ops = {
+	.pte_entry	= sgx_encl_test_and_clear_young_cb,
+	.walk_lock	= PGWALK_RDLOCK,
+};
+
 /**
  * sgx_encl_test_and_clear_young() - Test and reset the accessed bit
  * @mm:		mm_struct that is checked
@@ -1148,8 +1146,8 @@ int sgx_encl_test_and_clear_young(struct mm_struct *mm,
 	if (encl != vma->vm_private_data)
 		return 0;
 
-	ret = apply_to_page_range(vma->vm_mm, addr, PAGE_SIZE,
-				  sgx_encl_test_and_clear_young_cb, vma->vm_mm);
+	ret = walk_page_range_vma(vma, addr, addr + PAGE_SIZE,
+				  &sgx_encl_test_and_clear_young_ops, NULL);
 	if (ret < 0)
 		return 0;
 

base-commit: cee9395acd8043be0644b25c34bfa86623f2b935
-- 
2.56.1


