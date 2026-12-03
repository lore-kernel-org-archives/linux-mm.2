Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD65A606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F+5U1amZ
Received: by kanga.kvack.org (Postfix)
	id E95CE6B05C4; Thu,  3 Dec 2026 04:29:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6D2F6B05C5; Thu,  3 Dec 2026 04:29:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D82656B05C6; Thu,  3 Dec 2026 04:29:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B0BCF6B05C4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:29:09 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 059221C3AD2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:29:09 +0000 (UTC)
X-FDA: 85502148018.10.6718E60
Received: from mta1.migadu.com (out-85.mta1.migadu.com [95.215.58.85])
	by imf17.hostedemail.com (Postfix) with ESMTP id 2510A4000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:29:06 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=F+5U1amZ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.85 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796290147;
	b=pd5fIZV7PA0KSjV0GzMS/5pz57wGmy/lMMFsS0H+M5Q3JBcj/vOZDvyAvYhDkyTmSYe7TD
	G82yH/FWb5iSJPuRITDwPO+cDmmnf02BqY0wynI+x3x+uEdYhVB9M/qRaixx/RSn+MlP3E
	t7OkHZngbvKEeBHlG+6aPeC6lSnU3G0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796290147;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xXtS8nqPI8bMiiZsI5aMJRhf4Xi82nV2lL/o/RcncNM=;
	b=JK67doVWssZu3bluC4lwXVQuaOBvdt5tONxlNKEcxqwTZkCZ3MQMC1qjF2Hp0d3++iePLg
	OLqgAs0YMM1784Nie78YeqtnM1lOqcze0q49hUyiNwUwtZOsZCGMP7R+1PLk+CkoSPF/Zs
	viljA6epfBlwkuAwXmZ3iTqEIZImces=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=F+5U1amZ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.85 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=5qs+zHZlkyqRDMqx7SNWEDLyLXIGQ6DciwEgGF1OF3Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290145; v=1; x=1796894945;
 b=F+5U1amZa2jsQ5rxrizFWQK92rJRN1mRvh3qfFu0upO+O0zqm7TAG50SE86Ku5UupiILsDXi
 faNMn8ZbwQnTf3oo0I5F2nGByjcoa6NuhuMcoJm7RczuLHIyfZlIYgsgdtxxpLa5H28qzFb5xWi
 XDybLdOaw9SjsJ1ekDEi/vTI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 092ff95cf74e0d8c;
	Thu, 03 Dec 2026 09:29:05 +0000
X-Mizu-Trace-ID: 092ff95cf74e0d8c
X-Migadu-Flow: FLOW_OUT
From: Hao Ge <hao.ge@linux.dev>
To: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	Hao Ge <hao.ge@linux.dev>
Subject: [PATCH v6 10/10] mm/percpu: stop unmapping the CPU that failed to map
Date: Thu,  3 Dec 2026 17:27:28 +0800
Message-Id: <20261203092728.157806-11-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203092728.157806-1-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 2510A4000F
X-Rspamd-Server: rspam12
X-Stat-Signature: zpghjpdxrzhoegep9issw741n3tkry1k
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796290146-819184
X-HE-Meta: U2FsdGVkX18AY709oI0JpRpIsRbzNHzPpaSPfA50FUq/naFuoakJrPWrAYdvjgiEiDa2eN5O/SeGFk7S4M7MKH9PkJLwILzSqaZvrjrEB1hs75cObAuNTY8ICKn/kVyvSjiU0GvOIczNeTqZXT+zZP7DD2c/38rzTqEDaUzKCWQ1Ox61Q516i6A9mA13OVHmcGCWlh4R3Wcr9q0cYx14LI/dfLwQA2NaXWrVNPE2N4L86/JoHsr/d5REzK9iOyP1e+ogYQhfFpP1Vkwp08V3zb3np8CNDA2m5MBRrGkclX/tAMKf2PCX1p+hqIg6oVYpvT5ujYCyIsnCxzYs06AIJUza2ESNh/+a7uRTTqRE0kvezegxe7QIzXgqW4NiQ3R4S7So/NLCK5z9s5Vf5AXQ1wnWmYkHha15p2yEYntFQv8pBgu+XvPs1rI25YlPkkEI0S3yZur7dVmuknWE15fqBgTHN03LnlRgrd5LPXaym/ti1pSKbYFRqZBjjmuYl0FoikV/Pr1NJpW5IrICi1skr6Q2e9d2OETfGPAFdheFCKcNXERJgprQ2fdJmqqQSx8N2keT681EnUIHtAQRNkznrJIxQrn9u1vFgtlfcB6whURYZtC/D4T6R9gUGkxU0uyC8AF/ith3o8KsrOYxiXtU7v9LTZ3fW6543TXUSC+PCZjFoRLBhRlweG/tXUigTI7ujwJgJKvwmWeSRYZ9gfklAK7IMSinqTb+VUhxDf3kvzZz2+WnXRw4A4x5g+KZJnpKi9XHrIKSaUE5PfeAuKGFHigtyCAD+lBwKGWdsIlzWRtYXF8kmDCH/+1Wm/AUZWwu0v6l81UWD8/QKb4tNf+zyjKOmEjVYkHpeT6Z2liRcSwlRYHyNKCoSDY2TnX6X/uBkhH5t0nbUPnoEG1mdIbY78tAWCPKGncHFFlB5/0dUXHH9/Vjoky/P0xkBJOss2EwfN7S4+x0NMUl0p0LP1N
 mcxAcVGR
 31YiPwBMLrDIXcFi826ITABB6/QuZsF9hr+Tcb6yitl78y1GbCToEGfHcQaoitTVwoyC0EGq1e8HqBJAOvyL6ZpF9q6XcYVKOil1QVXqzPL1ftyUWFL3wTfLt5sOOo1hJil3skKiYvAQNqU4HqHclHn/UIVrCDdUVuECZkacoFevdN0qR88Bc/s4M3u5COzeTYJQr1s2SqU351zUf7r8vJqScMTuxbCllLmTwIGU97chmGGetfn1ubW2dhMWhroYT0lb1u7STjVeIDQPgdwu+RHVplYy4Y6bDL/6U4ZVaReD8FlXx0XvN61URzlWX+NnJQgUk6RvM6jfCOy5000Ee5nu/3yVtlZJhGFgPt7FvVzIxMtIonEFDuBdKrV+WTRgcb2pucER1gLhp8DXNg+s21S+RiPTisQOVpwov3PZqVJ4WvFspbR0pJMIFSJpK8m52Mhmc/lUjbNhU8UuFJ4IDfSlvhfcEDQLri5HT6oo6LpoOsgS8Vg5rzGsT3AiV4rrWAP1WAQn16af5bgA0PUh/sFXjgn+ir3JNQ6AcQdXBco7NhHDPPkL6oGMrlw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__pcpu_map_pages() clears the PTEs it installed when it fails, so
pcpu_map_pages() only has to tear down the CPUs it mapped before
the failing one.

Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 mm/percpu-vm.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/percpu-vm.c b/mm/percpu-vm.c
index 509d8901835c..59d3a336a6bd 100644
--- a/mm/percpu-vm.c
+++ b/mm/percpu-vm.c
@@ -252,10 +252,11 @@ static int pcpu_map_pages(struct pcpu_chunk *chunk, struct page **pages,
 	return 0;
 err:
 	for_each_possible_cpu(tcpu) {
-		__pcpu_unmap_pages(pcpu_chunk_addr(chunk, tcpu, page_start),
-				   page_end - page_start);
+		/* The failing CPU's partial mapping undoes itself */
 		if (tcpu == cpu)
 			break;
+		__pcpu_unmap_pages(pcpu_chunk_addr(chunk, tcpu, page_start),
+				   page_end - page_start);
 	}
 	pcpu_post_unmap_tlb_flush(chunk, page_start, page_end);
 	return err;
-- 
2.25.1


