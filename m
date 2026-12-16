Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2270606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 17:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pj1HqmZd
Received: by kanga.kvack.org (Postfix)
	id AC3F36B05C5; Wed, 16 Dec 2026 12:52:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A74CC6B05C7; Wed, 16 Dec 2026 12:52:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91C606B05C8; Wed, 16 Dec 2026 12:52:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7D4FA6B05C5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:52:43 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E7753A0B38
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:52:42 +0000 (UTC)
X-FDA: 85550591364.17.29959B5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 36B6B1C0017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:52:41 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pj1HqmZd;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797443561;
	b=skQIfLynACa6g4gdRqs99KZuiAV7mW4VN5xQfzEy55BOF1aGG7nXUAk5IS84XUoH3HcvFL
	rwZ2K/rYYuyH/H3lcf/HDFR8gZm/MHWDR2lF87R/gzayBvISpVC6LH8hNqE6VOTm2ALVrs
	L3R1QUk35yX/ZG2DBDNIDSXhgzB3vdA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797443561;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=22/HFWXIb05kRFyBvu+vfxd/jFSmwB5o3U90z4Q93Vc=;
	b=dgwJ9+iRwYwPP9Ts6CWsGFQbZ1LBXBviBpjPF/pqKGhWJBSpqQ14sYzMxRT+vmSjq0d0l6
	MirPe2ly4groyuhAzaguo89DpAxgHq9pR8ZakXOZAjzojYv0s+UfY7xiC/Hq1OfIEUmovZ
	nh0SUUUxYvux4cCJzUlR2qohh3P1oE8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pj1HqmZd;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 736C7468B5;
	Wed, 16 Dec 2026 17:52:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D87521F01565;
	Wed, 16 Dec 2026 17:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443560;
	bh=22/HFWXIb05kRFyBvu+vfxd/jFSmwB5o3U90z4Q93Vc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Pj1HqmZdQuNxYe/FYW1c2XL7UWoSKgbJDy1AlJkN4gObxFyKXW12s8ZLj0iYR0WED
	 JQsWSBxYkD9Zdw4pMxSuZNkrnqyjaIb/f3Ip/mQgKKAOuLzAUFCMX/auAG0eVX80te
	 HTbK9y1Vovq/d/HMCSKCyOrG26tZezm9Qv63JozQdaTVKoiV4CEVrMfKN8XAczh5G8
	 TXDSpjWrtfqSMsNYqeSen6+T+biM98pPJd2TFJ4BP8FK+911kPEEF+X0b5FsSBohL5
	 Xzd1IDR0M6KkYb/mZd8JBadgUCY5iVa36rO2g2qEOz257Mdeb3/ckCBodQADqsBvwk
	 aQaqu8IAHDYXg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Wed, 16 Dec 2026 17:52:06 +0000
Subject: [PATCH v2 4/4] mm/madvise: stop MADV_GUARD_INSTALL on a fatal
 signal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-some-more-ai-fixes-v2-4-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
In-Reply-To: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1020; i=ljs@kernel.org;
 h=from:subject:message-id; bh=HxJwIcRSvTsgleGq4QmmZDnfKhHO5ZbS0FUB5E8jqLc=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKVzp98Ez7ZYZ7qmZX/111nK+XRu6Wk19V579hnN62r2
 jFl842XdZSyMIhxMciKKbI8/yK+P0gkbF7nBX83mDmsTCBDGLg4BWAiMlsZ/kf/1glXz3tu3bLv
 ZeOyBSeKrK/dXRdptWzbThdlXU3tI2cZGba/XVt9cNHHI587Htk/dBfz2rC5cZe+4vnG35YJLfd
 6p3AAAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 36B6B1C0017
X-Rspam-User:
X-Stat-Signature: m8w9j94zru1mss4ff6tt4qjmbd48wfhz
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797443561-100367
X-HE-Meta: U2FsdGVkX1/yGkU5RNX3woAGRbSapkVevZo2R1ycYfudeYIiohRLdn/LXg+A9z970GHGnRvsKpElhbw5DcvxabD7BCebruLbzsOrHgm7+OQpojC8hjxCLeHlC3NFb2GLJueMqwkVNowVXLKG50VyrFdoSgVz5lVwy4BHHSJPfSOmsXMVMDrJ1HhXUQ2y88EK+P/IWnL1i5Kq8VPvCuXAmwxVyx3v30uc4TUPZ+gWRA9T+P2GtVjyFF+TGuC5rkIqy3O75EswPgES6DFmQBF8liUhYPrn9vcocce7Ik/V9HCkGD3woiJmVkEWoojHDbB5AxXX1zaZorX8NeZsh6PEA7jucXCwK9Pa+mBzMec8p8l89yvGIX5a2lNm75HIrdBHS49WDY5tPJvfHO5B603KwLKK4E8/gN9Cme7O7u5vV0w6XjqJ4qncLLhxQbkf9e3z2x+u+v+RQDXDL/JeM7jlPe3BbHfiqgFuZsO7Q+CuVvjvhV7d1Pw5EtQ8YvHEfgeIPnJ1/fwWGm5Nvfc88k4OnF+YHUJm185lWRGSIE+ZAbfL2D8Af6UPoDz2RdrDQb+Cv8C/WjhzvuSGB/vHDvEOuK65/sec+CtMOJk96Z5eESCaN9laoFG1QMwdh0czQikQDvaRx1TzoSUs7rILxyET9b4vSS/AXmkAQ6r2u8RByjpADT2npu9pjMkzowTb68GOAuTrlp51uHksvpTZ2k5EkjfOv5ROrnA7MTcQaStf/iEyzyuyCQUrweq+8kjWSWo5j6ouUqlxX6WQRjXYaUdj4m9/Lpa6SAnhpAyQSGybuOO1a7rCn+LUgghBhKlmvMRP3YrwDYWSKtrrNN9sUdFA1EkW9/J9JH8Dth4DgJLBRtuczY7ct5gKgHE4hj+RfKOgO3vyca/dGIXsSYdqLs6vecki3C1l7m4Zdalprk+gIYSqN3mNLllODF/4Ga5T/Fi6S4p/4z0Ndt5Sx4pNNzy
 1Uwq/28m
 zTHU4ZNOISW8qnQCRX6oQM3UcMeDAypaZnaO5EBA11VmyxNCpsvo8Aq4UzLgIizQ3R8WR6b4wxezitMZR4XDxzMP4mJm6MpTmOL600FPRK77dmoKw0oPVRvSAQhZvMTa4dJkqZxPWRuKN/Npmlug3PkLvdWsEg+87ms9++eTRROH+KaN4CWXZwtrCP1zBIOYUSOGJ0O7hZjIsFulLOeSfTt1c1Orvx6DTY3hcqVvEEyxC5WVJ44l4lUt8Q1DX4cHhZp2LrHgTSjvBJJeYVcwbJR5zh0LdZEm10LrYNzbbMzGDCEd8uen1e70jzWs0cxw1XkLyvOB4u43FZC2fSAPiWSC0KCEv2uiklG+bxB/Xv1lgXU9uxVSgohE8tfwI7Nl1VP0WSYpIix7j93f36F3M9K+UPMadU01pPNzQ56k+y1bB0fns239yl/SHUVDnANMwMOdcEyzU20yxx7/nreZo30K2MSjgZPuj4yY9o16dZLOj+vpvOovtEZn2ViPGg3dnGOg7hlpaDSj0xLE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

madvise_guard_install() walks its whole range in one go, allocating a
PTE table for every empty PMD entry, and nothing in the walk checks for
a signal. A killed task therefore populates page tables for the entire
range before it can exit.

Bail out of the walk at each PMD entry if a fatal signal is pending.

Fixes: 662df3e5c376 ("mm: madvise: implement lightweight guard page mechanism")
Signed-off-by: Chris Mason <mason@kernel.org>
[ ljs: trim commit message ]
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/madvise.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/madvise.c b/mm/madvise.c
index d59d1ef7581c..1a204d907d6a 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -1113,6 +1113,9 @@ static int guard_install_pmd_entry(pmd_t *pmd, unsigned long addr,
 {
 	pmd_t pmdval = pmdp_get(pmd);
 
+	if (fatal_signal_pending(current))
+		return -EINTR;
+
 	/* If huge return >0 so we abort the operation + zap. */
 	return pmd_trans_huge(pmdval);
 }

-- 
2.56.1


