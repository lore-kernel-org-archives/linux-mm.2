Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3AC20606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U++WQhgD
Received: by kanga.kvack.org (Postfix)
	id 069076B0606; Tue,  8 Dec 2026 09:52:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 040776B0607; Tue,  8 Dec 2026 09:52:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E987B6B0608; Tue,  8 Dec 2026 09:52:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AF1EB6B0606
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:52:57 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0A9C740CC8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:52:57 +0000 (UTC)
X-FDA: 85521107994.01.5632E80
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 48123140013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:52:55 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U++WQhgD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741575;
	b=0yKc2grIuaOnGho+oEnhb1N8lnNOQi+KiugE9QQXQ+wEsh2TW7txNhdMM8lZ2FQwu0z79V
	//ZjM5M9M86ZUhQGYgE6BAg25xgetdA29Ush/aIQJmiMR4LEL/OXMMxCtyNaDK26psMVrM
	0POBY30B6EE7vDRRncJ02Gfr/ZGShuc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741575;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sg/qAzlnaPT13uu2OMdg+C+XF0iFmsBqfzIOlolCs+E=;
	b=UL9w3ks8LgEofccBi9ye+XVMNzoaqwjqk66Wl9QPQW9q7IlH13aGxviIUtTk+BUFOSFr6O
	S4besJTdPCQ1HA/OL3ER/xQ38uFMpu/kg8Jb6brPzOwf8ElWxllwo0aoPJAwqIWBi1oAEt
	QJuFZADr2Ftx5ghwdrEXz4allYXgql0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U++WQhgD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D9AEA61FCE;
	Tue,  8 Dec 2026 14:52:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117C31F00A12;
	Tue,  8 Dec 2026 14:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741574;
	bh=sg/qAzlnaPT13uu2OMdg+C+XF0iFmsBqfzIOlolCs+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=U++WQhgD5/mRrWMVqqjgNb7iACEHjJARYnEgEdVnlYv6C8ZYaRL9kVBfxx48ahYSl
	 cxNkuIwRzSQv25eeJ0Qlu2Zk5cQOlOrw61GcoHSJxDbms3fFVtvBcd156CsFSNVPBW
	 hqVvgh2beICDBAiqhIk+xBTcldJtLEsFmxGteLVn3mj1ZeTg6N31VeGVY4K0jF8kla
	 QsxzJLryiavQDZ58WU7Hsuc2VazEYQn5r5MfBoqHE1PJBTkc/ZakOwbf4qrEdZ5tYU
	 o7bbLwr8ES7hb/9JSVzeQHTvVFDcNiHnPm18FaNbq2GXFupEVUVLzEakhJDJe74e0T
	 b1pouIelEJAaQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:02 +0100
Subject: [PATCH v3 10/33] mm/hugetlb_cma: reset hugetlb_cma_size if the
 arch doesn't support it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-10-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2030; i=david@kernel.org;
 h=from:subject:message-id; bh=DK/e/Ek8RirfV+edapiRM6ZCJe8ZsTcvmzyai5ALWh0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCU6n7afyyox3by4sb23Rtm5u64gkiPUtfHLseBzn
 /MdK/92lLIwiHEwyIopsgQF3zd4+XJdbbUbHzPMHFYmkCEMXJwCMBEOQUaGX1fkMx+G8LbfTBA2
 5/Fc/kFtue1vqRuZ1W6ON5f+vzHpByNDT9+9i78XqZ0+unnWFI66yBVtU5d4XFZ+Y8yvXTrv9fo
 0bgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 48123140013
X-Stat-Signature: uzqz748x8pqfd5aje59f3shni6xx43jn
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741575-385912
X-HE-Meta: U2FsdGVkX18KizfP7vHfnFPZEBCFq28obnpcXeRhgbhQG/FNg9E8izBtOOa9LXGCdIDJN/WDYFN+TfJg3fLT7jvO+DByFw5+34NJMcI30TwUMkRveNjPHciTZBb41lEpB00XUqOrFsQ0ulVc+As/fm0nJdbGhllMbv+aB2f+BO2ZGORfhuq89vjgidUFHe75CaRz0StqYLAaMItJ6xldMebnD8fd7y0qlsS9kLczH6o6HsJhYr7jEitxcV0m8m6KW/W9hco6p0M7zsXy8aTApZyeS1A7NLSeeHxcGb4YPM/k2NW9GaFYBJfmOl0ayiWthFwpH3JQjEhvEG8j79okkn65A1ygzQgYnQ6PIJw9rD+WgwGyFvElovFtPjUd6/48OPVEOzWERzW0P9azJOFl+f7+EIWRYTT2TAiWMp9iUA7jjAa39+8kk82piqAaxqXKCpPpR5NZbvH++xmkJHJ02kU1Ol6weALeqWRZkclZlYdlzO95ScyTHI57cWxgZGxgyr7wTVtDj+L6MUzPfC08SMQLg015xmmKh67Chvcq2f/KabFrag5F+Clwu/h799mTPtgJkSTRIi1/oNC7u/OXbOYHaZuKf9gjLX6561zh7P5K22TjwIqacium8IngbduE4HT4T2tH1lffW+NsqJQSO6+Xfzz6dV48SPT33+iFF4NvgZx7uMLrAKkN4SZOy08BCGObmpyyzypk5Jo/AFQhvoqXruWpHQ3WTV96M90sHo2dRyEB4r8hl9f34wVcNBfSHoITso25Ox28/LV42SSv2kqfYcKshtWMd1jrly0F35oSIyN9mx/mgtuBnrgN5URe0Oe9xKVWe37ojXvv6xbItwHmgsyHdOluoTnpewqT7OG9ZNHqbpRwHsNmONuXMifXawEabBcQYe6z0wVZlITOWp+bJ109hHUGZcshnNXPlP59mI2CGjto4C3QhFs0jfoNT0RFzYTjVw7QJ0PBxs2
 wDRRXV9Y
 +ouiTvDJGyVs+eFksmPrR4DAk8UFVq6BB0W4/BolBrNQzO84kW8dGRHq+8O/zFta8SQZHaIzU1F+bWYdO+W2kCTvcL9ytPyf4QgNTi4/II7p4oIeA6f4+WOMQsrS2oQZL1aDHOod/g1htML5hP6bkfA9MSMZ+bLtByxd2RgIO45D3huXIiKugJ4x6qFkoH1ZNUE5IEz2n7J99pgUUL55yXYI/YVHziMR1EIGO89gyQ1zjmoIpHm68niQ4ykE/Op2/nsReX8HWle/mBAfqXjRJq5iQ52zaQQO5CIKZH9gYUWsaIfroQHe3i2JGgnlZOiKQKoo0nWcIpQBeOgrFgt9dhIB/TlKRGAMpT15gv9eE4V1+ZEczdJ0FDTNHEm1TOloxI8tVwwZJ630sH0t+xacmOz4arv6AEVZnXjlI86AFddwZSpklQAW54ntiKBr0HkCXWtYLBG7xMjVcE3f7TeM+mhOzCnbYzL1tombKs3uf1VIkgRHDpKXZQWLk7qPk1Lq1tHwgU+pce7UXZ36G3ybNyhtmPKSNa/UPwdM+5MS+lQH99FwdE+bvQW8xly4odXZwQsyovVh7lYCa2s3xF0bqdztUPqiXWaccyOLvEs0gN79xbxPQC/vcORqMAoj9uu2qrV7d2peMy/M+keBYU/oIPntjqvbMxUelicY2kl3J8vpyg/g=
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
Cc: linuxppc-dev@lists.ozlabs.org
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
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


