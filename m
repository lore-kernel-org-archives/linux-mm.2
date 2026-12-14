Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E73D606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DY7+bPkq
Received: by kanga.kvack.org (Postfix)
	id ABA126B05B6; Sun, 13 Dec 2026 21:56:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A74686B05B7; Sun, 13 Dec 2026 21:56:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 909AE6B05B8; Sun, 13 Dec 2026 21:56:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EEF036B05B7
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:19 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 61F181A0238
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:19 +0000 (UTC)
X-FDA: 85541074878.05.6D98863
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 4828C140006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:17 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DY7+bPkq;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216977;
	b=2anT67VQrzhbzjvo0Vqthzu/OpywoZyp9r5KnpRDa2jmF3UQcFdRbX1OFmbFrmKIPi9FCy
	4JVilASG0Vv8YqRs+RzTYYtTSXUT3hq2hC1rkU/H158IrlEjNxrcav14EjzuucwtSCKNPe
	JIZ1wHI149dB5UhvFWKJrupNVifK0qk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216977;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f9ce4LM1sLTg96QU7h0cf3Spe1zI2FkB3MuU81VQvUk=;
	b=gzpBon0s2Ax1Wt8XfT7OPv97ptRMnxrgdNNYN7HjnhExf5qQ0rOZomgiFzxSj0wSIZspHE
	YHtMixxSeTYcRHZSX425vNQjvwlW+A9q3wPYNyK1RoqdBF8W0QchHgNTs6/hJMLH2s2YMN
	TV2mZ26f7cuL9FO+Hy/PFtoxaJbDsbA=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DY7+bPkq;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D8B3861924;
	Mon, 14 Dec 2026 02:56:16 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216976;
	b=NRdS7rZjhplSdbhvYYcNFEyjCUylPIui7FHj+ZzN+fXHL0JThrOR91lUJ+fQ9Ll4gput
	 ngNYEQTBjwXOEEwIqwlzsPjcV3qbz4Q9PJ3Z/HN92jFXvrCWvwdSvcNijS5v5Uxnuspf9
	 ELaot/6EFo/pVQHOFd/BYwhN01r8LjPj16y0Xu7SD+E4AD0lgu5QvUq3UMPNduyCapqT9
	 Dc7/oop9npPxqfnA/cYlachkZaUqFu/0VLLQWXGJq3Gjummaz7SlyZv8aSB6qKbII0M6l
	 IDYUrGuZ4MScohiDURs/WXRp4CNRbtKh/LbAEh6ymI4PdZSi+GcugkYzRCf9WpjzbWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216976;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f9ce4LM1sLTg96QU7h0cf3Spe1zI2FkB3MuU81VQvUk=;
	b=s7pmHXq1Mk3wfr/Lwj73KIwleIsWqmb0A0ppT9gKJZJJ6wXK9HhudbuiW0phn49AMKaP
	 D/oMnm793U1glsaNejP0YTbSdeQvhuEbC6AVJke+cmkznR+5zoNe71CvxTw/2tROJ/SBJ
	 etb/6LLUp+cehaqoC/atvWwpcvbVq3IkYTDyMuqfydr/XTp3TYhBrJ8I+BDbeB1wPJ6uC
	 CC/clPxMWVX1/gx42fOyUgheWlrJcoIyICcE8jDg0y1ZaelXNz2aKyuy18VvulGQqSUjU
	 R9ehnxJnBJUvSvZYJwcrBVpEnBV10AHc9sGn7FjpCOy+3kJFxFzdoHi22tE04mZ36iA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E635F1F01567;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216976;
	bh=f9ce4LM1sLTg96QU7h0cf3Spe1zI2FkB3MuU81VQvUk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DY7+bPkq3W2AfQqbeDTIU0JoN4yaf4y/iLx5HuG+LzrY+HNg72WECpRS06JgREFZA
	 NxtruJ4B333zRMJIqnzpidbm30OfCnGrJM4mDP1FQ2vpNKySxNdpGxmtPRYS4zljJd
	 CSXEBCJLxDZUmou0sn4os6wAFNL2UEoeP1TM4srKnbpqAsyByLXR7RTT5OwZwLVCys
	 ZTeRyWigdx9+egYg8NLUcOKaioxLZaD9yatD2NS+og0ej+mIZjJ1GNQxkvT4xRCP8J
	 t/7l6sYikPQVT1SeAgrElQ80KhKYHC0cMApQ7mCdVeeIQiWI8Oob1QHBvE4nnG5BA1
	 Jyd8vYn3c3org==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4999B5389B;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:07 -0800
Subject: [PATCH RFC 06/21] selftests/mm: add basic reserved allocation and
 free HugeTLB test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-6-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
 Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, 
 Gregory Price <gourry@gourry.net>, Hanxiang Xu <xuhx@hust.edu.cn>, 
 Hongfu Li <lihongfu@kylinos.cn>, Jianyue Wu <wujianyue000@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Josef Bacik <josef@toxicpanda.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kaitao Cheng <kaitao.cheng@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, 
 Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>, 
 Zhao Li <enderaoelyther@gmail.com>, Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=14025;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=9qliDoGreVkSzZ1vrjQzdij2Mn8V7v3+78DtluJ67Go=;
 b=DIFkgZKRIyWlq2Bvsnao2EaJ6XCXFHEr4V4U9fssFE2lrc9PXsiUb8W98bhMTLNpGcdnTXVOl
 7MlOWGZzrhvDPDeTUEEBRchRf8DRT9HBHRRL3/iVgPNNu2wOGq3Jf+3
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: btb5queit3yypcen1nm7ukp1u3s33u1h
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4828C140006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797216977-690102
X-HE-Meta: U2FsdGVkX1+E6gpZ8uGfXcEwfXVl8BiKhui7C//BOt/TWK6E16tnAapWiU+deKqN0F3b5isKSEXrwXxX3wddWEqf9IGzJSFsTqihvvVSOMiSY645IprTYD0//xoGIRsluI8j5Rohx2YEgx62WPe1C7TM44IOUaAZ0d+2oua+O5/J+lK2xp4cEcWKTiozSIT6DMGmSeEnpLE2hoFXsOgAHtu8lU0bbrN7awHpcHMA/Ec9M6xhatPbA5kj5KRYdNN9pXrh9Zge5X9RxiFPKqKPqKyW2Az5t1fqRtymHWPYhzbLcv1fy0717NY6oFTdBYkrC4D8opJ8Uz2EGK/4luYJFUtq0Mlu1LK52nmV1SXcYBm+dJt86WJSl4PL+xfpYwlw70x7jBo46TqxxA0t+XwzdY59PQkbJAo8nY3cyainmAR5d0lS68DDmiAniD21IHplXHdajsVddzRp9+6ptZuSlBoBfL5+3c4mlHg+5i+N75Fjx79q546ar0o8N3u+khhKops2wu7qLNkrqDXj0U7pRfCQYmiMa4tRkhvceDVi60ZF5wZtScJrVJqsVw6G9mwJj6//AypazMQoI1zlg1nBoIZQgKMLIpctZucnXZFdtxrhTxNHbhVAAJgElM/+zGTXPuBUOecqF7LY5PICYGujt/EzAey1e+XZ4SVD94COy9TbyV3oVbFQv8kkzIWThLHph3hWWHIEfudZau9sOY6fW7Nr/XUxfC0v19DcDu5Zq9upstU1Wb+1qbw2eOkBnchMxr/Q46vDO0iCOUpc0e7R6TaqZwEp3sZJ2r7tGNj7oXaqKWzz5w4V7x5idPYwBo2UqRiO83bop0Su3uhvUOjib8n6LzHx0tfaLsdnPmHJFVHPbHkIhIioMnvJhomzinnCG3wg1GauDaaNSjLiL0cWN/bhEJqz+/2GIUlRDjMSF1TVtNpn7i6F2eEGw6tBZpIsTc3XUlQkH01NbBTnKQ1
 aA8z2xuc
 bV9qtuhe7GyRc6qsE6Wwsd7Ej4UJx2E3sviysB7llHqHQ3nzd9SjmNNWC+lEQ/qwgoS42kO2akTDwnJ6OC1UU2EDzTY9H+ifgQeBS3ZkgxJlnyFRW+vRherf1HEulGUcgti0AbKgh1tH8nlnFbQcOIH9uS1LgCwyTEBeco5cICH4/K1ev2U5S72FpfLNBoGGfo+W2U1Lklzv8gIsWlKGBWni4SBY1PRn50WTTZ/aYSWycIhyJFviR8aS2v6w/I3vh5b73cVy870q0cmZK3XjI2B8KqzR+7NX4HuIH7+vaOnrIFUrNaeXBi4timK71IQJAUl5E+85zco+9JNVa9bnJkxz68thK8barIFcBrOvqnaCQ1BJhSUy9eK9vJnfZDodkowkIPoN/fIYWwgeaA+CeKOijw829aIk21M7UlCsU19Mn/YAomKuMSGzNInMFRFHZLKEMwqq8YA18Jyw8b1QJcJAg6dhRZxqfNOkpJl2xeg0U/D09M5s3NyelTHpkfij0gEkZH3mQZXqxG5ssPXwZmaL4i+0/8x3buEmoNGLRGfPL/v+5Wj8O4DDMSFe1a5loMimb5NzXVGrHs5utFGMF1LHMx2UhEtCsW6Jyr14kLC70D9pwpqHsh8kQjhZI5z9qIyvPfkYAsi/ILzrT0twESGFql1L7MPaLkYJpiNKWToO8nIrRsM74Q/hAW99v5nlj1qwL/t3ku+fObLTVtIUKIFcfsok1T5og2QqQyvTgX6CiH7Wd/Ny/zWLBisCti8z1ElRJUV/TtrA9/h4wQCz0YcfZ3Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Extend the HugeTLB accounting reference model and kernel helpers to track
allocated folios alongside free availability buckets, and verify
per-file block counts against model allocations.

Add a basic reserved allocation and deallocation lifecycle test across
all five subpool variants covering reserving, allocating, and freeing
pages within the minimum-size floor back to the pool.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../selftests/mm/hugetlb_accounting_kernel.c       | 78 +++++++++++++++++-
 .../selftests/mm/hugetlb_accounting_kernel.h       |  5 ++
 .../selftests/mm/hugetlb_accounting_model.h        | 96 +++++++++++++++++++---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 45 +++++++++-
 4 files changed, 207 insertions(+), 17 deletions(-)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
index 1367b6d2ee3cd..16b53c6150369 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
@@ -211,7 +211,7 @@ int kernel_reserve_pages(struct kernel_system_state *ksys, long nr_pages)
 	if (nr_pages == 0)
 		return 0;
 
-	new_size = rm->mapped_size + (size_t)nr_pages * ksys->h->hpage_size;
+	new_size = rm->file_size + (size_t)nr_pages * ksys->h->hpage_size;
 	addr = mmap(NULL, new_size, PROT_READ | PROT_WRITE, MAP_SHARED,
 		    rm->fd, 0);
 	if (addr == MAP_FAILED)
@@ -222,6 +222,7 @@ int kernel_reserve_pages(struct kernel_system_state *ksys, long nr_pages)
 
 	rm->mapped_addr = addr;
 	rm->mapped_size = new_size;
+	rm->file_size = new_size;
 	return 0;
 }
 
@@ -237,10 +238,11 @@ int kernel_unreserve_pages(struct kernel_system_state *ksys, long nr_pages)
 		return 0;
 
 	drop_size = (size_t)nr_pages * ksys->h->hpage_size;
-	if (drop_size > rm->mapped_size)
+	if (drop_size > rm->file_size -
+	    (size_t)rm->allocated_pages * ksys->h->hpage_size)
 		return -EINVAL;
 
-	new_size = rm->mapped_size - drop_size;
+	new_size = rm->file_size - drop_size;
 	if (ftruncate(rm->fd, (off_t)new_size) < 0)
 		return -errno;
 
@@ -253,5 +255,75 @@ int kernel_unreserve_pages(struct kernel_system_state *ksys, long nr_pages)
 			rm->mapped_addr = MAP_FAILED;
 	}
 
+	rm->file_size = new_size;
+	return 0;
+}
+
+int kernel_allocate_reserved_pages(struct kernel_system_state *ksys,
+				   long nr_pages)
+{
+	struct kernel_resv_map *rm = ksys->rm;
+	unsigned long hpage_size;
+	long total_pages;
+	long i;
+
+	if (!ksys->h || !rm || rm->mapped_addr == MAP_FAILED || nr_pages < 0)
+		return -EINVAL;
+	if (nr_pages == 0)
+		return 0;
+
+	hpage_size = ksys->h->hpage_size;
+	total_pages = rm->mapped_size / hpage_size;
+	if (rm->allocated_pages + nr_pages > total_pages)
+		return -EINVAL;
+
+	for (i = 0; i < nr_pages; i++) {
+		size_t off = (rm->allocated_pages + i) * hpage_size;
+
+		memset((char *)rm->mapped_addr + off, 1, 1);
+	}
+
+	rm->allocated_pages += nr_pages;
+	return 0;
+}
+
+int kernel_free_pages(struct kernel_system_state *ksys, long nr_pages)
+{
+	struct kernel_resv_map *rm = ksys->rm;
+	unsigned long hpage_size;
+	size_t alloc_size;
+	size_t new_size;
+
+	if (!ksys->h || !rm || rm->fd < 0 || nr_pages < 0 ||
+	    nr_pages > rm->allocated_pages)
+		return -EINVAL;
+	if (nr_pages == 0)
+		return 0;
+
+	hpage_size = ksys->h->hpage_size;
+	alloc_size = (size_t)rm->allocated_pages * hpage_size;
+	new_size = alloc_size - (size_t)nr_pages * hpage_size;
+	if (alloc_size == rm->file_size) {
+		if (ftruncate(rm->fd, (off_t)new_size) < 0)
+			return -errno;
+		if (rm->mapped_addr != MAP_FAILED &&
+		    rm->mapped_size > new_size) {
+			if (munmap((char *)rm->mapped_addr + new_size,
+				   rm->mapped_size - new_size) < 0)
+				return -errno;
+			rm->mapped_size = new_size;
+			if (!new_size)
+				rm->mapped_addr = MAP_FAILED;
+		}
+		rm->file_size = new_size;
+	} else {
+		if (fallocate(rm->fd,
+			      FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE,
+			      (off_t)new_size,
+			      (off_t)((size_t)nr_pages * hpage_size)) < 0)
+			return -errno;
+	}
+
+	rm->allocated_pages -= nr_pages;
 	return 0;
 }
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.h b/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
index 9a825bbddca81..9e1eba31c35d8 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
@@ -12,7 +12,9 @@ struct kernel_subpool {
 
 struct kernel_resv_map {
 	char file_path[128];
+	long allocated_pages;
 	size_t mapped_size;
+	size_t file_size;
 	void *mapped_addr;
 	int fd;
 };
@@ -45,5 +47,8 @@ int kernel_destroy_resv_map(struct kernel_system_state *ksys);
 
 int kernel_reserve_pages(struct kernel_system_state *ksys, long nr_pages);
 int kernel_unreserve_pages(struct kernel_system_state *ksys, long nr_pages);
+int kernel_allocate_reserved_pages(struct kernel_system_state *ksys,
+				   long nr_pages);
+int kernel_free_pages(struct kernel_system_state *ksys, long nr_pages);
 
 #endif /* _HUGETLB_ACCOUNTING_KERNEL_H */
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_model.h b/tools/testing/selftests/mm/hugetlb_accounting_model.h
index 6efdb598b2992..dfa2ad8423307 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_model.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_model.h
@@ -1,15 +1,18 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Pure-userspace reference model and actions for HugeTLB reservation
- * accounting across a single hstate, subpool, and reservation map.
+ * Pure-userspace reference model and actions for HugeTLB reservation and
+ * allocation accounting across a single hstate, subpool, and reservation map.
  *
- * Accounting model: free hugepages are partitioned into availability buckets:
+ * Accounting model: a single hstate is a conserved tree of physical hugepages
+ * partitioned into allocated folios and free hugepages, where every free
+ * hugepage belongs to exactly one availability bucket:
  *
  *   nr_hugepages  (physical hugepages in this hstate)
+ *   |-- allocated  (faulted / fallocated folios currently in use)
  *   `-- free_hugepages  (unallocated folios on hugepage_freelists)
  *       |-- system_available   (unclaimed)
  *       |-- subpool.available  (promised to subpool's min_size)
- *       `-- resv_map.available (promised to mapping)
+ *       `-- resv_map.available (promised to mapping, not yet allocated)
  *
  * Global resv_hugepages exposed via sysfs is the promised portion of
  * free_hugepages:
@@ -34,13 +37,17 @@ struct model_subpool {
 	long max_hpages;
 	/* Unused min_size reserve held by this subpool (spool->rsv_hpages). */
 	long available;
-	/* Total reservations currently used from this subpool (spool->used_hpages). */
+	/* Total reservations and allocations used from this subpool. */
 	long used;
+	/* Allocated folios currently belonging to this subpool. */
+	long allocated;
 };
 
 struct model_resv_map {
 	/* Unconsumed reservations currently held by this mapping/file. */
 	long available;
+	/* Allocated folios currently owned by this mapping/file. */
+	long allocated;
 };
 
 struct model_hstate {
@@ -48,6 +55,8 @@ struct model_hstate {
 	long system_available;
 	/* Total physical hugepages in this hstate (h->nr_huge_pages). */
 	long nr_hugepages;
+	/* Total allocated folios currently in use in this hstate. */
+	long allocated;
 };
 
 struct model_system_state {
@@ -86,10 +95,11 @@ static inline void assert_model_invariants(struct __test_metadata *_metadata,
 
 	ASSERT_GE(h->nr_hugepages, 0L);
 	ASSERT_GE(h->system_available, 0L);
+	ASSERT_GE(h->allocated, 0L);
 
 	/* Core tree conservation law */
 	total_free = sys->h->system_available + total_resv;
-	ASSERT_EQ(total_free, h->nr_hugepages);
+	ASSERT_EQ(h->allocated + total_free, h->nr_hugepages);
 	ASSERT_LE(total_resv, total_free);
 
 	if (sys->spool) {
@@ -98,6 +108,9 @@ static inline void assert_model_invariants(struct __test_metadata *_metadata,
 
 		ASSERT_GE(spool->available, 0L);
 		ASSERT_GE(spool->used, 0L);
+		ASSERT_GE(spool->allocated, 0L);
+		ASSERT_LE(spool->allocated, spool->used);
+		ASSERT_LE(spool->allocated, h->allocated);
 
 		ASSERT_EQ(spool->available, max(floor - spool->used, 0L));
 
@@ -105,11 +118,16 @@ static inline void assert_model_invariants(struct __test_metadata *_metadata,
 			ASSERT_LE(spool->used, spool->max_hpages);
 	}
 
-	if (sys->rm)
+	if (sys->rm) {
 		ASSERT_GE(sys->rm->available, 0L);
+		ASSERT_GE(sys->rm->allocated, 0L);
+		ASSERT_EQ(sys->rm->allocated, h->allocated);
+	} else {
+		ASSERT_EQ(h->allocated, 0L);
+	}
 
 	subpool_used = sys->spool ? sys->spool->used : 0;
-	ASSERT_LE(subpool_used, resv_map_avail);
+	ASSERT_LE(subpool_used, resv_map_avail + h->allocated);
 }
 
 #define ASSERT_MODEL_INVARIANTS(sys) \
@@ -257,23 +275,32 @@ static inline int action_create_resv_map(struct model_system_state *sys)
 	return 0;
 }
 
-/* Mirrors evict_inode() or hugetlb_vm_op_close() releasing reservations. */
+/*
+ * Mirrors evict_inode() or hugetlb_vm_op_close(): frees allocated folios and
+ * releases unconsumed reservations upward.
+ */
 static inline int action_destroy_resv_map(struct model_system_state *sys)
 {
 	struct model_subpool *spool = sys->spool;
 	struct model_resv_map *rm = sys->rm;
 	long unconsumed_resv;
+	long allocated;
 
 	if (!rm)
 		return -EINVAL;
 
 	sys->rm = NULL;
 	unconsumed_resv = rm->available;
-	if (spool)
-		spool->used -= unconsumed_resv;
+	allocated = rm->allocated;
+	sys->h->allocated -= allocated;
+	if (spool) {
+		spool->allocated -= allocated;
+		spool->used -= unconsumed_resv + allocated;
+	}
 	free(rm);
 
-	subpool_return_availability(sys->h, spool, unconsumed_resv);
+	subpool_return_availability(sys->h, spool,
+				    unconsumed_resv + allocated);
 
 	return 0;
 }
@@ -334,4 +361,49 @@ static inline int action_unreserve_pages(struct model_system_state *sys,
 	return 0;
 }
 
+/* Mirrors faulting or fallocate()-ing pages already reserved in @sys->rm. */
+static inline int action_allocate_reserved_pages(struct model_system_state *sys,
+						 long nr_pages)
+{
+	struct model_subpool *spool = sys->spool;
+	struct model_resv_map *rm = sys->rm;
+
+	if (!rm || nr_pages < 0 || nr_pages > rm->available)
+		return -EINVAL;
+	if (nr_pages == 0)
+		return 0;
+
+	rm->available -= nr_pages;
+	rm->allocated += nr_pages;
+	sys->h->allocated += nr_pages;
+	if (spool)
+		spool->allocated += nr_pages;
+
+	return 0;
+}
+
+/* Mirrors truncating / hole-punching allocated pages. */
+static inline int action_free_pages(struct model_system_state *sys,
+				    long nr_pages)
+{
+	struct model_subpool *spool = sys->spool;
+	struct model_resv_map *rm = sys->rm;
+
+	if (!rm || nr_pages < 0 || nr_pages > rm->allocated)
+		return -EINVAL;
+	if (nr_pages == 0)
+		return 0;
+
+	rm->allocated -= nr_pages;
+	sys->h->allocated -= nr_pages;
+	if (spool) {
+		spool->allocated -= nr_pages;
+		spool->used -= nr_pages;
+	}
+
+	subpool_return_availability(sys->h, spool, nr_pages);
+
+	return 0;
+}
+
 #endif /* _HUGETLB_ACCOUNTING_MODEL_H */
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 51ffdbf02cd6e..577af110835ff 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -120,8 +120,10 @@ static void assert_kernel_matches_model(struct __test_metadata *_metadata,
 
 		ASSERT_EQ(fstat(ksys->rm->fd, &st), 0);
 		ASSERT_EQ(st.st_size,
-			  (off_t)(sys->rm->available * hpage_size));
-		ASSERT_EQ(st.st_blocks, (blkcnt_t)0);
+			  (off_t)((sys->rm->allocated + sys->rm->available) *
+				  hpage_size));
+		ASSERT_EQ(st.st_blocks,
+			  (blkcnt_t)(sys->rm->allocated * (hpage_size / 512)));
 	}
 }
 
@@ -172,6 +174,7 @@ FIXTURE_TEARDOWN(accounting)
 	if (self->sys.h) {
 		EXPECT_EQ(model_resv_hugepages(&self->sys), 0L);
 		EXPECT_EQ(model_free_hugepages(&self->sys), TEST_NR_HUGEPAGES);
+		EXPECT_EQ(self->sys.h->allocated, 0L);
 		free(self->sys.h);
 	}
 
@@ -334,4 +337,42 @@ TEST_F(accounting, reserve_oom_preserves_state)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Basic reserved allocation and free lifecycle across all subpool variants:
+ * allocate within min_size, full free back to zero, and teardown.
+ */
+TEST_F(accounting, allocate_and_free_reserved)
+{
+	ASSERT_EQ(kernel_mount_subpool(&self->ksys, variant->min_hpages,
+				       variant->max_hpages), 0);
+	ASSERT_EQ(action_create_subpool(&self->sys, variant->min_hpages,
+					variant->max_hpages), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_create_resv_map(&self->ksys), 0);
+	ASSERT_EQ(action_create_resv_map(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Reserve and allocate 1 page (within min_size floor when min == 2). */
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Freeing the allocated page restores the subpool floor cleanly. */
+	ASSERT_EQ(kernel_free_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_free_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_destroy_resv_map(&self->ksys), 0);
+	ASSERT_EQ(action_destroy_resv_map(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_umount_subpool(&self->ksys), 0);
+	ASSERT_EQ(action_remove_subpool(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+}
+
 TEST_HARNESS_MAIN

-- 
2.56.1.987.g2ec0ab4260-goog



