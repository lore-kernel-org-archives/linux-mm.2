Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0624606A683
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 18:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gn+5FDHJ
Received: by kanga.kvack.org (Postfix)
	id 0325A6B05B2; Fri,  1 Jan 2027 13:01:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F25526B05B3; Fri,  1 Jan 2027 13:01:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E14006B05B4; Fri,  1 Jan 2027 13:01:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B775F6B05B2
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 13:01:49 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B9F3FA8065
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 18:01:44 +0000 (UTC)
X-FDA: 85608674928.13.4E5385B
Received: from out-41.mta1.migadu.com (out-41.mta1.migadu.com [95.215.58.41])
	by imf19.hostedemail.com (Postfix) with ESMTP id BB18C1A0012
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 18:01:42 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Gn+5FDHJ;
	spf=pass (imf19.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.41 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798826503;
	b=cj8FcnCoeaOAt3oHjIwMwdpfx+xIPNTNI3WYpuRQn/kl5DyAkXqle5DOQ7+CDo/vEj+MJf
	uv3NIhbxBUhEMesv/lonaiUPN2AUocIUXlKMEDsDHLNRoI8fDz8dmghpL6jmdKr23WQM5r
	SnIu1qzzB6CqhpNuskbNXTGAlgcU+Dw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798826503;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V286j627QRBomiKYKZsT96j2YLyoffC5DofhElggQlE=;
	b=XvX3fIoo9xisrghVW55xzF6/vmgfU79X2osGSinxwPe5hPrzmF7ILUsWrdeEDG/sOfGO43
	LjKpppuOIEDwFnDvMURvvB1Z3I1AcIb/BuRhCetRykBrAnaH1EYYuTZe4LZQ16notJkpAn
	6X+ZTztW7ixeL4c5LUhtwpug5BMaV88=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Gn+5FDHJ;
	spf=pass (imf19.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.41 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9Y8ikfGfZ5GooscWSxk4lju2H8QzQszTP8Vn2XvhK9Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798826501; v=1; x=1799431301;
 b=Gn+5FDHJm70jxha5VjtmMAfCpRftWPLw3igOjgQVZqutIxnaAy/4+fU+d01Su6CqTozCX66K
 vZycO+SM8bNSZBa3xHQWIs8GdMMlhnCRhUDbdFKAQ90SC1Um2XeIW3xnkcorMh0Laa+pY7WqWdT
 xMT6TBTeVodjelbyk9p9UxV0=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id ee22d644487e7084;
	Fri, 01 Jan 2027 18:01:41 +0000
X-Mizu-Trace-ID: ee22d644487e7084
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Kees Cook <kees@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Mateusz Guzik <mjguzik@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [PATCH 2/2] fork: drop unused tsk from alloc_thread_stack_node_from_cache()
Date: Fri,  1 Jan 2027 18:01:32 +0000
Message-ID: <20270101180132.2483710-2-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101180132.2483710-1-bradley.morgan@linux.dev>
References: <20270101180132.2483710-1-bradley.morgan@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: dnf9r8t6by4jcp5ba7ong9c1eknj8sew
X-Rspam-User:
X-Rspamd-Queue-Id: BB18C1A0012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798826502-633258
X-HE-Meta: U2FsdGVkX19fCPC/mY2+AofT4rbOzFfV3D4XeINYJhCG1SGxjCm7oAIubOp1P5pfSKYvPzF0IK7KJH1tae1G7vSjVpzhEh3cI7jEk8OONkvuLfxzxwlxN1KM3FeSviVSUOX/NVQzYbqGgYCHysAatzajqrJF27Vfmbc/ql2v6MZDvXi9OexMbOP6+wQ85gV1zsR2n6diItCBwan90ZzVPUz5n9raf1FbzVDcf2MV8/Nn9czocRfUbhsCDUDWqmjmXP8G26pPQnJDRHBms+LMTQzFoCiBYty1rehudvjM7h12N8Idatz+uGN2VjB9sUCUDpI9h0k38ZK9ImnCgm+bfWvLXTwZp1rQJYIJQW4dPlbHxwneI1xXLANK/hY295/5Dma5r1Z9JM/Sh2PB5azUOl1ozRJHUR0GDWtGjeIh1xBHzRPIhXe273Z6wAvHJPK8NWxMOhnbpw+/eXVPb1kA0YdtOh6+tP8EKOkSiot4TsV+I/nA08F+a5gx34IHd7E9JWS/wATCpT99UNrJvzlucu6Q37h/Fozmuu9hplrwKnIB32XcRhF5sTgND+w69YEI7tepF4d4hfXZPGHHbZShZifLKdHm9DH6Hg40AYfNT9guBur5AD6EmO4zOkosZOkx8vv+RRNDHsbC8Qz7t898kgKrrOifdXKav66hRuOcGb3vB4DE8PEJBOiNOHZVcQ7faSsNFijeGcfEyn7ztUWGsNd+u7kaHR4vEFrI9Y6i4t9zAEiE1s7J7cJQweORWTJ5ldR3mAPNTTtRhdJiHaeYIZOIWZmJ0NrmDM+5RY9Xm9TLvVxLBp4R88+ofdqJGzC4BnHz1RpKeQCjfmusNlba3d08slsL/uK8v/5zdO464zHc8xX7hTFWIpj5cjURTGsa7ololRVTaVEkguTTrzhH1bvWwMF6cojj32vwyd/1m581AQiLZSSp9XD8nzlTx/HCZ6wSNHELJkn8iZHe8qM
 0NZ5VkOf
 WYOEgzNfSKfQN+mNt3eq7R6LtF+F5pk55W5qQEKMZjgD5UjXGYjSpUZboV1SHZlaULLYzSjQ2dzBfCTt/0w+KmpavUJwOR1T+VFS1goCzH3MRGwN57EmtXdmLP6cKLBx91zhdcP5cycjJ/ce4oQtYUH/oyXpc0mkCCiKUXW6EM0d429g+6ZI63ksDQa6N/tAm8ANbzM17sFSaTWYs908+EMunUkhvTIigAeYRh07OT5fp4m0PihaNEcQyNkug6nv6jTF/LR/FRa/1g7gXLtwrGsxv6CuiD+6CynNbXDlPOSW19Wk8hHJlvwDgvBmgXiDjmAiw/ysnRwmFARbQOmA8QERsvzLpiarGFo58IDCLMpLo0NHI7HE7+70qPSal8LwkOnGDP6hjD2kA/ttnym0C1VoUDvp2lkFAda7eVRDN0zw1lEIOZc/bcRxIniyhC3C4zCNLCS7I4V/5h1TM1/fr0VzknYREGueaUTyEOyWRl0zHvUQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

alloc_thread_stack_node_from_cache() takes a tsk argument. This is
useless because the helper never uses it, so drop it from the helper
and its one caller.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 kernel/fork.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/fork.c b/kernel/fork.c
index 00d5595d58a37..2a2ff1549b272 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -213,7 +213,7 @@ struct vm_stack {
 	struct vm_struct *stack_vm_area;
 };
 
-static struct vm_struct *alloc_thread_stack_node_from_cache(struct task_struct *tsk, int node)
+static struct vm_struct *alloc_thread_stack_node_from_cache(int node)
 {
 	struct vm_struct *vm_area;
 	unsigned int i;
@@ -336,7 +336,7 @@ static int alloc_thread_stack_node(struct task_struct *tsk, int node)
 	struct vm_struct *vm_area;
 	void *stack;
 
-	vm_area = alloc_thread_stack_node_from_cache(tsk, node);
+	vm_area = alloc_thread_stack_node_from_cache(node);
 	if (vm_area) {
 		if (memcg_charge_kernel_stack(vm_area)) {
 			vfree(vm_area->addr);
-- 
2.53.0


