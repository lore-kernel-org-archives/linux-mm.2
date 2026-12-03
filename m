Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94700606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggtMpf6q
Received: by kanga.kvack.org (Postfix)
	id AB0336B05C9; Thu,  3 Dec 2026 06:40:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A61336B05CA; Thu,  3 Dec 2026 06:40:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94F3C6B05CB; Thu,  3 Dec 2026 06:40:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 72B076B05C9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:40:36 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 16776A7DC8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:40:36 +0000 (UTC)
X-FDA: 85502479272.14.8FD521A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 4482E40006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:40:34 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ggtMpf6q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298034;
	b=zEV8FEN/FNTOygnU8tkP5qlPBqPmZAGjZzZFdF+5mBm9Tbz6iVz5KtVw8cs14XqaSEaP+r
	F3inapBSfUhxPvEeANR911h0F5B0apcIqXaE8IqcFqHgU12Y6pruAk1xSDBFwExLnHmFN7
	kOqoStD0ujI8WAss1Ww6sBfyceCDgj4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298034;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mpslmmo7M1p9YubR+P2oBosAy4PFU4O2k+/LydEsUSM=;
	b=A7LWM4Uiekfn9qwwN5qnvN3TMuIyuHc1bRKz6Hg7LGSAyWFxKvjRMFQBcGfH/mT1cNR2Ud
	QWfgVFcX/O/ZpTr3Mp4CltBtY7NzPkajx/vinfEU3gRzAsn6jzpCbOi6x0joLM4lk7vDef
	agP/LK5v7tb/Xn9QDRHXjBC2ZN5D9E0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ggtMpf6q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61803412C9;
	Thu,  3 Dec 2026 11:40:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11E681F000C1;
	Thu,  3 Dec 2026 11:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298033;
	bh=mpslmmo7M1p9YubR+P2oBosAy4PFU4O2k+/LydEsUSM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ggtMpf6qKwDOLpjWMV0z+12CEdvzBDGMyXhr48vZ/p2NREeeZRDJ/bLtoFOKERXX4
	 8ylPX90DbU8ofS0bwjg7CDcdo3GlVzkldSz8m+dGsq0wes/gtynutvBC9i2AibujXM
	 jk9bTcJpEgSb4b+5brhwLCsC5hUsKpHqRCVYSQd1gJAc+hrgiII6cm+BhhlLKjsJsT
	 H6GSH0cTprWwbHkh/XC98MFgsXxaLK2r+l+39kFm+JZuqxs8KDPE/gAFLHPgm+1DQn
	 +eF8QrK56uwj4YNHXRJnO7G6/v3Bdj4KqC24Y0Btj25RvVZ2IJQMZxQwoDlMHg6Zyw
	 mPcbsSPye8sEw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:34 +0100
Subject: [PATCH v2 11/35] mm/hugetlb_cma: reset hugetlb_cma_size if the
 arch doesn't support it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 Sashiko <sashiko-bot@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1817; i=david@kernel.org;
 h=from:subject:message-id; bh=kwlKipZ5xk2a5/PgDdcrgCXIlnfrNs26bnjAtMPPqtE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6qY6j5ZJX7JZT/dyiszQ7HIRORI8UKRR5WdPe/lb
 1e2ZXt1lLIwiHEwyIopsgQF3zd4+XJdbbUbHzPMHFYmkCEMXJwCMBFOeYbfbMnWho5tzxlWa12b
 2vZ2muDBrfO5/q2YsFdyelnVnINC9gz/XdMOyYVJv/c/+dKv0e/3ckV/8ykvG5d93WbmwPhHtdy
 XBwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: qofcigj47e4gzrcw466b5dszh39udinh
X-Rspamd-Queue-Id: 4482E40006
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298034-865956
X-HE-Meta: U2FsdGVkX1+Hh5Z7hOJ6U62onArEqykzKIBRwuVboGGvxi4rG0IVczXxJC5wLJNeT94REt5EgpCDIm2VTGgNcGTgFJi7AlpKORwjTXi7yy8P3V0GOiuxVH5403U2J8qWOQ1EXsMvFumre6/vGqN8uUo/6+/nAJ48vVPvg5O4CficdzO6Jbum8xQJwvd0CSa1+wWymrlhfHhEdh30h85tIRcbGcZ/evh+KaECb846thkJ/do3ff+RFcCke3GeS7wb8vTqfanrdPMIufizxCXT0l6IMVlCPZ1bJYDCzH9Y4wEfnvyl9WUD3ygZPV2ro4AuVa6u70sAG1Xl9FL7GGWEgeVh60KcqWyGDaMMAWP6sIh5Gtiver3qqV2KiBmJox3FIl8PtIH4DUp+631EMrlyQg82sjv0TouR+ESnAUSZjO+DDVwYEwxfWDi+nhEkAvDCy0Y39vDDHprnv2LNS8AspWzpFmCIHSCiubIo4h7rgUjco9Sh77aQAqbqrwYurwdXULKHSMa9BJGAU/UDJwOs5inT/Mq2vub/Tg1YAUDQfBnnqjv+VS5rKnw4jFPY2pyi6MjqjPQkgYB6jdSjvOIhXY1hjvQ3NbvOQrZglkeAfIAHSuA2lOJUAoalG6RBM7YUO/I9qrxfhkr/bbkqIqKZX1qVzBgQSp1xIsoHLahYfqHBozOjebxs9lbAp2m3hOihl03MA+1v9ii0ZXRomzrLFY8K3Z3qxBSeaZ9Fr/UkNDR8fbOrWpT7dLC6vCp1n2Kz8/dEzaymHhU+eWa7e6a4YHfgvkmsG0j7HMfZm5PwU8W2TJOnSUre2REnzpwec11zdpym7wVK2eff3AlqsrSUHI1Tj07NduG9CQfIRHfQJjHetQ7AqIeYfcKMCZ1sMACnoo9My7yho5cR+CAMeM5MfISqbbqSGNYCCH9SoYoKQETyIYzmgSvEGIGq/Mo/E68R98SeaFQrEDmA91Snjdz
 7jjm7wyM
 GDrHZ3M0niTP59248tgc53+2RbDxWmHzU8wI7jxXtXVUC166q/vv3pAFrP1BaSAdofr2eoOmQSN38qXCJztxWe23DKnKpOsxieV6Fdax9DaVeKK+Vqaf11li5IFPYmPa7iMMoWIXe8U1p+1xxwRs0g2H7AsAMooUHbI+/4JjlBrkwcL0ZRORfzBFSlj4BcpOcMTfzVJn7ogOV5lpW9x9J+1ln67VbloIbXjmeXl+kZQOox13nC6UNjp94ROk8HYNkW2Tw4GBn6AFl1lmz05XHttKa5h9uRwn+W5wMaHOa1UJU3ktMTDuaHY47tOPWaOp7tvSFtHDz++5cWsyAI1zYkz/zfX4akSruvux3HbX/+o++wNid7/N1NTI+Xekwah6agnaJ92yNfdOzNgefOttdxCBgXC/yD5Z7GjxSee8BlUk2vHrAcmiOs8YQXczF1DmkageRcUELkGK/E3YYoVAagdlst5SdIZO+9PhA12ZRGLHOIUaZNlS0gBA023ts7CQJgHvROJetfTZsOLS2RcIr5gUvIr1UApTefVNV2qYhPT/BeFHenQkB/C7jac6THqskC/T4QIod8CCrXFvjsnVnOpz29w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With hugetlb_cma=, hugetlb_cma_reserve() reserves CMA areas for gigantic
huge pages. If it ends up not reserving anything, it sets
hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
the hugetlb CMA area exists.

However, if the architecture does not support hugetlb CMA,
hugetlb_cma_reserve() only warns and returns, but leaves
hugetlb_cma_size as set by the command line.

Consequently, we skip the boot-time allocation of gigantic huge pages,
which matters on architectures where gigantic huge pages are allocated at
boot, like powerpc with the hash MMU in an LPAR, where the firmware
provides 16G pages. Further, we disable demotion of small huge pages and
don't clear hugetlb_cma_only, so gigantic huge pages cannot be allocated
at all.

This only affects architectures with gigantic huge pages but without
hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU in
an LPAR.

The fix is trivial, so let's just reset hugetlb_cma_size like we do on
the other paths that don't reserve anything.

This has low urgency, as it requires passing hugetlb_cma= on one of these
architectures. No need to CC stable.

Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if cma is enabled")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb_cma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/hugetlb_cma.c b/mm/hugetlb_cma.c
index 3e5a30571524a..0a63197a9fc9c 100644
--- a/mm/hugetlb_cma.c
+++ b/mm/hugetlb_cma.c
@@ -249,6 +249,7 @@ void __init hugetlb_cma_reserve(void)
 	order = arch_hugetlb_cma_order();
 	if (!order) {
 		pr_warn("hugetlb_cma: the option isn't supported by current arch\n");
+		hugetlb_cma_size = 0;
 		return;
 	}
 

-- 
2.56.1


