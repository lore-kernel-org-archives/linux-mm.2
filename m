Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EC7E606A68F
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 20:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MuFPx8py
Received: by kanga.kvack.org (Postfix)
	id 0713A6B05B0; Thu, 24 Dec 2026 15:28:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0223E6B05B2; Thu, 24 Dec 2026 15:28:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7B7F6B05B3; Thu, 24 Dec 2026 15:28:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BF6156B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 15:28:47 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3A9D2A8312
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:47 +0000 (UTC)
X-FDA: 85580015094.29.9DA431D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 9A4BC20016
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:45 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MuFPx8py;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798144125;
	b=EQGxXKvYoNSI6wRVL1Y1UH1mD3NQ+jIpXIlgnLsP1P9kkE9xGKK7TpJ4mYZrPwo81MO6a6
	zG5Hp1fweo1CEWOkFnBpLMGqH6hE9HocaLFJAiieeTxrVa4g3KkRecpNMMYR6iGfuI6pNl
	uhm8ID4naf6OosWswfvH3VRQnL/R34Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798144125;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rCBzl2PUNYesnFLODzuFEkqiMo/igTQ6rSesQkJH+6s=;
	b=KeCGQs5rWrGLXcTKyhe7TJhjYfwMLItQZ94Xr5grUdWCGq8CuZfNoMEZRu0VyH6jk4tkuT
	KTE6tSPi2mkwWI2acBV3fpr7eqcaAtmN57t8x9fLZ9DcjTPm+//AYSUR/8h6783ohFqY54
	WupT8m9aQsdiGPiV7Sng8byMgxsud34=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MuFPx8py;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1C7616125F;
	Thu, 24 Dec 2026 20:28:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 608FF1F000DA;
	Thu, 24 Dec 2026 20:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144124;
	bh=rCBzl2PUNYesnFLODzuFEkqiMo/igTQ6rSesQkJH+6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MuFPx8py0woSwHVTo/XdLMKLF8LP9G1jCQbjFFAMaEd+qeCrzWLgGIUUXXsxKj7Zf
	 YELdHxY3wcutj2yqOu8bQuW8JUFgcpwtiGJ+QsNxHrWnjyYAmJ4c6Nzvzw4vmsSEVm
	 ptHUQTsueW5s8bVpiUMS30M4l0CtB4qPfJyEkLh/AcnGpjFeWijci9G6eeRcnbrH2U
	 MJlpYPTE4L/w/ZGXyDwIzppVaHVCo4CgCbUgI6jFUaL1QbRBtfqJxhVSbLVLSjj9xB
	 Jx4y77NLnNkM47Mldms0/FluT1Qxf6D3FlYIoSBOKPZtmbAhJEdVEYoY6IRMKp/PBi
	 gRU6OLXpLUAAw==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	catalin.marinas@arm.com,
	graf@amazon.com,
	hpa@zytor.com,
	liam@infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	mhocko@suse.com,
	msalter@redhat.com,
	nivedita@alum.mit.edu,
	vbabka@kernel.org
Subject: [PATCH v1 1/7] kho: free restored vmalloc pages on failure
Date: Thu, 24 Dec 2026 15:28:33 -0500
Message-ID: <20261224202839.438231-2-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9A4BC20016
X-Stat-Signature: fmupw1spzqn5xf5teao8f45bi37bb7pw
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798144125-15997
X-HE-Meta: U2FsdGVkX1/SKZM6Q+N0RAm7yZOXq3XEeWGVvsDilB8WzmCPsl/0DYmdPg5l61J7Ll5ts/b5dkZVtvQodwRwKGPMO6I7UoVS1WG7MhlKaIVT4GEhpSzOlAqRvFzmHzLZCU2nFegC+teJws0KQpDn/ngLR5xnkOhbk9CU4CzacLG9WBlwlIKC8hPYV7dg1x0aF57XXILDhpEQ8w7nA5Kr95jst06krOVNBbCTc9nSilc+b8xeBWPd/ccc6WfSyLswX3yMoTmmFbH7SS6C8woTPurVGbj3zA2i0sCsxOz6y6YYlZtwQz2ZZbzhcUv3YIHClcrYtk02Ao2l1zBu3wxRL/LnAx9PeYmNvaei5JhQ42aC/7MFTScuoTnDQkM1TsZXkYuvj9E7d9oHy5OPazm2L0jXvT63bttMkagOvJgkV4lvPKC5bl2ucMxOL+KgSWMfEtQfQ6e/hR1+bo0aVhSrXWlsfo0KrwBnvlFxvqIUJEKqK6/TuBwhvailMrCW/+gPT6pqixyeRKDE70TxC3GspgvmL10AyGfWTm9O4ATY+BA8cEqqJEXoqKiO2wahP66yiJeVOzRrb3gP2fdltP459bCMqB5q1M8oEVBTUZq4BDon/zKAo6NOM1fUB22jZCSiE58B9ezRsc+8SnIfw27FvJym58RyrYWhoKr784alx50f1gDhnqx1wP/Ao+nCgKApPT87yb0cakOJ6oYmzOyI+qk+72tdTvw/MDc27f60J2uO9otBmJPnQ6ndSvV9QSXVGISF5AVVTr6HGixL5erWjOgHBMqvIV311fcPFOWihRThwCf8Md55ivTHZfAFOpEDgnIKDkc36NC0cnhTcnS9deqKiyaZIh5MB6WvR68JtMEy/iqf4Qb+em+/0aEkL4x5phDvd5c48msbsuhU92axf2txq1IWT717OXPBXCjPlXrE7gtqATj5J6aPNQAxw+j/nx2w/OOROwy2nuiLx+7
 AGnLp0iS
 uIpytNLsGzNcpkUN0PJuKPMX7rnrJUNEe8QeSmQfD7cvxkK7HA7mWx0l4fa0YVCLlGW7Xkif3a6A9/aPJaS6gkdbIucdtWHf2qiX8hH3NhRdY3FGyUKE5vC1NO/ahVRV+1kAJ6nTu7OJzydLjgdWvKe+BRV9biE/246ruOthw6yQDAv1eWRY8gvTsURnyvgUYrTyf3ctUht0J0eaniYRXXsDWln9SuxJ6GyPHtkXMfZy213AtaPMYMDCzOejV3tAN6ztiFOeGCIfpUvmREFB/Q1q6S/PPnivPEZpomUqmvo0t73vJtwCjiVS6V2mw0xtH3hOJSBYMSsnwxID/ySAtdrw+ojiXy80nUnEDm65yiT9BfRuTj7HK+pd3KNax6mylghBhvA5acJGvHRZ65ORQA2bJHr3NBnAZ8RpkXSxIYPWqDxBO5dXMON1HtKqWKP04c71pNBQCw2IRZ8QVeX8xX2CfwGytkt/JmpA1RnVQCLRuy2SzoPO3xEGHXg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kho_restore_vmalloc() can permanently leak the physical pages backing
an entire vmalloc allocation even when the handover metadata is valid.
It restores all the pages before reserving the virtual address range
with __get_vm_area_node() and populating the page tables with
vmap_pages_range(). Either step can fail under memory pressure.

Restoring a run clears its kho marker and sets each page's reference
count to one. The error path frees the array of page pointers but
never drops those references. The caller gets NULL and has no mapping
to pass to vfree(). Retrying the restore cannot recover the pages
because the kho marker is gone.

Call free_pages_bulk() before freeing the array. Release only the idx
pages recorded so far, since a later chunk can fail before the array
is full.

Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..f185cf24f7d9 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -15,6 +15,7 @@
 #include <linux/crash_dump.h>
 #include <linux/kmemleak.h>
 #include <linux/count_zeros.h>
+#include <linux/gfp.h>
 #include <linux/kasan.h>
 #include <linux/kexec.h>
 #include <linux/kexec_handover.h>
@@ -1575,6 +1576,7 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
 err_free_vm_area:
 	free_vm_area(area);
 err_free_pages_array:
+	free_pages_bulk(pages, idx);
 	kvfree(pages);
 	return NULL;
 }

