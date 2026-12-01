Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB0C3606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OS5zWwIM
Received: by kanga.kvack.org (Postfix)
	id 770F66B05BB; Mon, 30 Nov 2026 23:56:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 721BA6B05BC; Mon, 30 Nov 2026 23:56:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54C286B05BD; Mon, 30 Nov 2026 23:56:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 08D726B05BB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:56:21 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3D11F140D2E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:20 +0000 (UTC)
X-FDA: 85494202920.08.9F1363D
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf05.hostedemail.com (Postfix) with ESMTP id 02696100006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:17 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=OS5zWwIM;
	spf=pass (imf05.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796100978;
	b=SeXQNj84uwJ5gYp85WPrLXo2QwNIa0Pp9AsmoMZw8+gJhJ1yr9LbYwqYwIq8yrcYwI3d6v
	F6fzr9bpoSq78+P3Yeis8ux/S4ITnVZDjMIfnr9AsUTBM2ARRTnWQFQgJIMOeg4Ok3oahD
	8S6hesrX6GcDBWCb6YjKhyyRHXCLvuc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796100978;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y0eMAoh2h+R9Dz74DQGHUnrGmlsKLEsPvDSfQspGsAg=;
	b=paBSPTBb0CPEVCbS3Dojm9dX+vZbiVVvJCiHJ2gvFckr8FUWeBoR6homeXysDXEXuxKpiY
	qo0WNFpyNFvlGngC/SsBy4sbRQwlsH3L3flCjrymITEtJEiSSDPIS2l1vHPoE/A/15k0gl
	n33NXqk4GzDvAeXqDXoNO8cEpuY7PTc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=OS5zWwIM;
	spf=pass (imf05.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100978;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y0eMAoh2h+R9Dz74DQGHUnrGmlsKLEsPvDSfQspGsAg=;
	b=OS5zWwIMDVOf7J5jc4v+LTqux3xlCCT4V/kjEpLmN+g7jlBlFqKa5oJorAnuWXbI+QMQYV
	C1Tya/kP4dbDcLBD75wg+huItrGghk8qBmx5Ql74hToTxeLfVFWquZY3ohpO8Fd4UmN4ai
	Zg+NvIg0hoLBctkLp6DZbvpJaYt1Rng=
X-MC-Rep: binary re single
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-433-oq_0Lkj2PN-kg2Mbhtb51A-1; Tue, 1 Dec 2026 04:56:15 +0000
X-MC-Unique: oq_0Lkj2PN-kg2Mbhtb51A-1
X-Mimecast-MFC-AGG-ID: oq_0Lkj2PN-kg2Mbhtb51A_1796100974
Received: by mail-lj1-f199.google.com with SMTP id 38308e7fff4ca-3acd4b46482so8577071fa.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:56:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100974; x=1796705774;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0eMAoh2h+R9Dz74DQGHUnrGmlsKLEsPvDSfQspGsAg=;
        b=Cf43KcDmoEkITvMId/IG5nyCnhIW+d1w1g2IXbtN+G0p9/5OMzi/ujD4aW3+z012rr
         IkdXSt2v/qzCX+EekWkUcx93nf2FuRj9ysz3h5xSuKpaDiG0aWmXCIOP5qNCt/df5xpz
         Xf5AtRs1aNFEkEkB47M+J159/wMOIKjFy4HZvpffGY9/POoDGiMfT0aQaAK6I6yCUXcs
         21qlQn6lv8DWBX/6ert9XnuZaLkwFS+FNy24KUgC97Vap6hFJ9x0vud4K7Ll7k8eylbT
         DfP6aOZIAwVynvLWrBMLPjxGE25wkUvxTWQKvfp1vH+wYJ5Kwfe6rL7s0Xkanh65hbvX
         /LHQ==
X-Gm-Message-State: APuU4Z8X35wRw9+53AaJByQyjVZz2TgbC7G53PRmLR2DwtzkCxMkYoDQ
	3aUCFgmGAppa+yAIa6MpWZdmh+lJQeoWbX0TbA6ikuPeyNDjelMcOI5l1hcYl93rqbMQVBJgFuq
	AedZpmOIogTmCv82eIo2KECNh3nuzBxvJHSS0CDRlXrED81qkXeo0Ik7A20Jp22lfSDRxgLn1vV
	wZI6ESa57gl3Ck/AUEP435uOhRbeRFAzxJHVe0JA==
X-Gm-Gg: AZFdTZcvIroaiIWnoppSryZOw4Hgut5oLrN42sTR2oGbd2LqaTqF/xZQmvDVdKPYR0s
	GUFdZgm0szHxknMr2dQ24Dg3i8ipMCf6e1SoArhrZvCZO/NNtUWHELbHKl4CYVjCoqa+RxoIOXm
	4rOsAT8xlN5TLGspptf0rLNZ16g3MzJYIjTSp1okPTQglqqYwUkt6I2Ai0phcSomkI0x8T+9Yhr
	UmXc9fOI4gAk1AO1AgEfeX1SPICRljad6B2Fj9khLXeDd3wftlObfQU5Sg7zmF/Imm0aMDH6jUZ
	zAQa3tTfilLe82eopClhBGjdEZnA99W2hlJSRWyOKPP0vQnijdFeTZDFb6ZJ9D7ue8UGvSHPiC/
	b9hXDF19uBOSZHlfb0yb2MTMV1gwPKlvOObCvNWi5gT19TqUtMYsv8TmogvKDmjVapN7xQA==
X-Received: by 2002:a05:6512:6c6:b0:5c0:d102:837c with SMTP id 2adb3069b0e04-5c1bc7ca42emr11281642e87.29.1796100974353;
        Mon, 30 Nov 2026 20:56:14 -0800 (PST)
X-Received: by 2002:a05:6512:6c6:b0:5c0:d102:837c with SMTP id 2adb3069b0e04-5c1bc7ca42emr11281615e87.29.1796100973807;
        Mon, 30 Nov 2026 20:56:13 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:56:12 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v18 08/14] mm/hmm: add lazy MMU mode support for migration in HMM pagewalk
Date: Tue,  1 Dec 2026 06:55:25 +0200
Message-ID: <20261201045531.3622535-9-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: E4kaqR9GMQQpAMRw7Ev7UKCLGpTCnlZClpIsXA79OOU_1796100974
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 02696100006
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 94o8pk4gn5bq6fhu79a6q88toaxr4ji4
X-HE-Tag: 1796100977-449599
X-HE-Meta: U2FsdGVkX19f62ZjMNEOO8rhpn9vWvhRhYjB6PiN1aGppRIKC2H7tw+BohBZRNaFZN6dcJSOilRJ1G/JAGXWlc41e6JzfvS9iQX6cElS7gdGvv4bG/y4/SCdR28sd1mlNQiIAm+YesqxxiW7tZDnrzuxG9ptRo+KbO3HD32WlWs3xtn34C2tAUVJeP18BXlb3zEG9WxSbC0ZhV2mW/Ju6rJGrw1SYwvxt0udobcRwjrZCc/FXbaDWEhNXwfhgRTs08vcQ2h0eCm7iyf8QOlhpGMHqe/t/xKYYpgkweQeiYhUefd/pqsPjxFP7VodrvPCO64RpELTG39sp/I8M0N28OEdsEgoYGRpQRgdOznYpBzymhceoManuI2P5wcU1xj+kqbbCH9gfhsMyJKHbiHHQhTGsO2iobFEEETfWqMYy0mDIc+LQpnxTik14CZbV6cuvGQHOXhH24f2asK9gtalbQt3/fjimTgXirnfh2CzuC0Zqag23qZQ9rBFjB4IYYckeSMrVL7iUiVsya5/CmipGuhiwOPzOh3ZsjhdCi0a/zg9I5RwDMveGu6PkLf2cGejw8BTzciQ4YPGRQFcdYwFtBwhDe1QhkGjS8tYq+U510/GCccMO89c18//CAiQLaNQOWgUtFuaslTi+oV9k/0jlSd6MXJEGwZTyKMMlhJhu4KDTPCJEDeZHg41j5mp2Xf4vAb79fUEzCKREIL4KlGY7zsBrJxXEbHQXMq4kyR89P45iEAmCu95xyJsmzcO3TYCQn2n75DKJ/iPc+prxeybFVkn+tzccC2zWdB5MNAwA6COu/SmbHoQLPx7xOGTbenbcM6eeAFeW5cFQe7GswtJtFVhtAZeM4FAO02K+e9LGThjZLtIZuk4R/ZyninqAyIAjy1dNIqKG97ZBXp4QCFBo/88RKPe2y+aFcEpZ07+sMNIrO6y+4eQGrzCcrzXfReDZeDkDawY0b4ES9Zi5l7
 I5tm6P+8
 26u7AGgCaOK4b8zWCBA+NUScO5wcjmnrwbD7cRLq41Sx5SjhW19skc5Lxnkl4W5aNPWDO53h98cDKXBFa+H8PTlcnlKP9FD204ocgbn/QlCX5k/Bqo03ZO9Bvr3CBeQwfsmvfKstLQDqQiiNJaVk8tr1HUEecgwgvFzOfVp6hmS5fccNLjQp3iwVKVp9qcxdZJ81GVbEUdBoFcufy9Vi15GSiUV9Kfh02iYFCZPGrTpMa8fTgsLf3De3U/OP89aLw15BriAGsRetmT6WVdOXX0V6sNmVJcRVkFHiN3FjuajS3u1JYODovEXLgOfHbtG5XmLUXS/3dibBqxBct8bJCGQwpZtmzWzSXCWAjh5OCZoXNj64wIQMx+eGpWNJNfnSiqbbPOgaGp5WZO/ElQF3r1+fWar5kcTDDEXH2X4hyYnRoJ62e9cxoPBt9p4mDu/o3X3GvWVqVMYJXGi51h+MuSQE8MaOVdbcsLzLDnLzxqEDqEcg6KPlmEjp0yNWo1anMbK477Qwl55ZAJ3HZOiHDj42GmFG2X8ZHmzVhx/jYfUen/om7yWXfM1+Cf+xVEtxQQMYa/+bpl6U2zuYLCsyi58qDmJxZMgaWsVhXVmUAZWjRYSqFR6ijrSQ35A0bUu7W7QUZ76jXBwCJURs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Add calls to lazy_mmu_mode_enable() and lazy_mmu_mode_disable()
while doing migration.

Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leonro@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Suggested-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 mm/hmm.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 8a2197a4db5a..d2f5909940d3 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -431,6 +431,7 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 		/* Report error for everything else */
 
 		if (hmm_vma_walk->ptelocked) {
+			lazy_mmu_mode_disable();
 			pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 			hmm_vma_walk->ptelocked = false;
 		} else {
@@ -454,6 +455,7 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	    !is_zero_pfn(pte_pfn(pte))) {
 		if (hmm_pte_need_fault(hmm_vma_walk, pfn_req_flags, 0)) {
 			if (hmm_vma_walk->ptelocked) {
+				lazy_mmu_mode_disable();
 				pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 				hmm_vma_walk->ptelocked = false;
 			} else {
@@ -476,6 +478,7 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 
 fault:
 	if (hmm_vma_walk->ptelocked) {
+		lazy_mmu_mode_disable();
 		pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 		hmm_vma_walk->ptelocked = false;
 	} else {
@@ -629,6 +632,7 @@ static int hmm_migrate_split_folio(struct folio *folio,
 		locked = folio_trylock(folio);
 	}
 
+	lazy_mmu_mode_disable();
 	pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 	hmm_vma_walk->ptelocked = false;
 
@@ -1376,8 +1380,10 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 
 	if (minfo) {
 		ptep = pte_offset_map_lock(mm, pmdp, addr, &hmm_vma_walk->ptl);
-		if (ptep)
+		if (ptep) {
+			lazy_mmu_mode_enable();
 			hmm_vma_walk->ptelocked = true;
+		}
 	} else {
 		ptep = pte_offset_map(pmdp, addr);
 	}
@@ -1435,6 +1441,7 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 		flush_tlb_range(walk->vma, start, addr);
 
 	if (hmm_vma_walk->ptelocked) {
+		lazy_mmu_mode_disable();
 		pte_unmap_unlock(ptep - 1, hmm_vma_walk->ptl);
 		hmm_vma_walk->ptelocked = false;
 	} else {
-- 
2.55.0


