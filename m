Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C2CB606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GiifHmG9
Received: by kanga.kvack.org (Postfix)
	id 9F3616B05C4; Tue,  1 Dec 2026 09:19:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A45A6B05C5; Tue,  1 Dec 2026 09:19:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8937F6B05C6; Tue,  1 Dec 2026 09:19:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0EF9A6B05C4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:34 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7833A409F9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:33 +0000 (UTC)
X-FDA: 85495622226.10.EFAF2F7
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf08.hostedemail.com (Postfix) with ESMTP id 4BEC316001B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:31 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=GiifHmG9;
	spf=pass (imf08.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796134771;
	b=E3dGy6EJvcPwbS2z1ctcQLZtq8cEQoGpl962qDNYa67aYyNaOmp5IRmlSRFc09ZvwAhqg0
	Ukc6+QfOfZBQpLE1Ykr4zZs2x+tnWiq+AGYOLeIBul48s3tHD3i9X72RYjqf07MTlSK8Cw
	XlMAlFmdFwbTEhSsKgWTajrq54+ib5E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796134771;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=or2Zi54xW9aYwItCvkbxLcOE6cdIiBgVCumTQWS3XgU=;
	b=aPXpZsOQfo2My5QvS5eLkht42Q9gA0XXd8nSWTjCkZRsKyA8F3VJX/tayENCdTnCnNou/O
	j5TwRUMOkPMfN0tyl2LE9N2laTrDMNov8u3VTdDsGc/kGm+/24StEFKpV6vYz+Ewa64mu/
	A711727+RfLaifdt3ajYJKjVFwSqsGA=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=GiifHmG9;
	spf=pass (imf08.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796134772; x=1827670772;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=or2Zi54xW9aYwItCvkbxLcOE6cdIiBgVCumTQWS3XgU=;
  b=GiifHmG9NV2lXSQXCZL/gMR9ZWRgTzVToVB0XC6X2yJBpPJ22GIFBp+O
   fOtjXjTxULcwgRdzT4tJIgbROLvjkRMm1l4Hzcw1eFstY80v6cEUVpo37
   SZ3p29AIU7C5aK1J9UQvd/kQTpILItUzXuMrqIplqz8w713jfuLa/ZGDH
   p1kAJ8WvPWKRYKxb72vY3YbYviB2kdckVtuZWcpzkgJcEk1iQ1PZ2uR6s
   vxG8zEUbDle5cjNnBErhlGO9bmOTVDVBdD+f8KB+gyTKcwwe0jN3MZAG5
   3Fcl8ELeKwty1X0RxD86YUFrY5As28fifTUAxlugBKEvAEqqa2HKU6e4i
   A==;
X-CSE-ConnectionGUID: sAlvLrA+R8uHPR9wk7mCgQ==
X-CSE-MsgGUID: kjcv6SSLS8GiTdJ/WzzmwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5019336"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5019336"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:19:27 -0800
X-CSE-ConnectionGUID: 6nllzXUPTkWl7s72wjqtbg==
X-CSE-MsgGUID: oZNxkylrRCyyOxr+LIZFsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13380777"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa005.fm.intel.com with ESMTP; 01 Dec 2026 06:19:24 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Shivank Garg <shivankg@amd.com>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Karim Manaouil <kmanaouil.dev@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Teja Vojjala <tejavojjala@google.com>,
	Pravin Tamkhane <pravintamkhane@google.com>,
	Kinsey Ho <kinseyho@google.com>,
	Wei Xu <weixugc@google.com>,
	Matthew Wilcox <willy@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Vinod Koul <vkoul@kernel.org>,
	Bharata B Rao <bharata@amd.com>,
	SeongJae Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Dave Hansen <dave.hansen@intel.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	Rik van Riel <riel@surriel.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Fan Ni <nifan.cxl@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Nathan Lynch <nathan.lynch@amd.com>,
	Frank Li <Frank.li@nxp.com>,
	Dan Williams <djbw@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Mike Day <michael.day@amd.com>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Daniel Byrne <daniel1.byrne@intel.com>
Subject: [RFC PATCH 09/10] dmaengine: add DMA_PREP_CACHE_CONTROL
Date: Tue,  1 Dec 2026 06:12:58 -0800
Message-ID: <20261201141259.2124188-10-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201141259.2124188-1-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 4BEC316001B
X-Rspam-User:
X-Stat-Signature: x6szh15rf7rcqdwaer97d9grg4dhikzw
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796134771-162100
X-HE-Meta: U2FsdGVkX1/NV6zTAEoRzaltjXMEml8n+S4ZrXh1JFj9UozNwPwPFW1F6Vg+dU1/OLj3+KKNV2KsoxYOJrJQawZOXXboOuij1kKU2FXP6/762hCZkFiaDCd52jIPoxPPwThAlZ7qFgjO310JPC9hqaRXAkdm9h2dJYgKinNxtPh0lbUJakMNkQh1zt9Ay8RYjgaHZBvQkB6Xu8b9e4fIeRWUwHv/qv7eOCGhQhPMf6gQM480MSmVC4MrSr9ffhE8zfG7PCUiKQwINQ/lgkZBg75BvZQyEbfaQsMvuec+OA7NiA3YP6uKXTcE/CQUnaGNXthcIW27nChtWMmf/LphdCtHBRXypuSLoj1GwZxyx09xfxjy/w9II8lQrVnaLYy+u3KQfeBxu8YE0+/nCjgnGiNUwNXkn1OXtUR17jMCD7z1oMUy7+J9egCwB687yioEj9sLJ9JuIV19YNnhRMnyHWMKt/ddiQ9b2CJkJwc15VbXnjp/f2yruRusZeJSjXi9AEaFnKi6PiqgZ88cL/AzpjCR+hqZrIWcwqOrCT0irua4972zmcc4Ve2voIYjJV1NgTXLT45idDwJdXDTqwTrfqrAE1Y/8af7akYbLnAJOtadwLeE3UFpLOei7wnbhxezS/QgLgETn1Z+UysCJbaj0uk7Uc2u9pf0EIJlr04Ro4BcGcjbZcC14m5uECu3PL95IZADLc274U12HqpGIMzDJgf7pLxIeR12nzPrYrdGjHV+/cYuy2TAJL9DK7HOLwAcFgF9VdXeyP0NfZBWdm5DGRMbo31nihPYkE7vD5MWLtO4w7+zRaViZ12YrIWRel6VPI1udEHmpLI2w5M4+lT5y0BIFGASHTtWJqTZX/VKW29N7ZnE45rfChbpZA+ezpvm/a0MECqjBFQ+M0YC3zrIA88EfYtBV33FNNBx7U4DitOkoUBu6uSdEcIN9ck0oc+pMnexgcxRHv1HPIsQIM0
 tAnVe0NJ
 Aa42TqX65fYv0OkD+8nog6O6NB7+4iq+GSL/zXlmPaGBc5PDc6oZ17haTzNbe/nFQ7wd9b/+hr7Mf+pGriMgkdLCrfpW+3P/INw8OejcynCZCAMbnr0MH+w5pUV9x4z/tz9K5ZJ/YYNidvpB2Kh0eesvKtZc1iDjLotzmYgTpMLAU7Dq4fUyquVpROvA86do6aR1yQb+dPcHp3xBHnQRoTPrlEWH4fN6GbtN8eEJRzXT9zsKSwGns5F+1te1p5P4lj+l1RUXn6kJgl0ITbWggXzlkmdM69Uk+Vw9IiOrfme7Ag6+1pKMQHkcRgsEK63mf0q6OpRVudgMOtqVvc0UwvQCDwjj4zJI1Lr4QdcMgG7G4M1CQPAoa308HpFZGkqHNqbB4hdNW3PqRQxx3H/ugvbcqlRw7mq/VBt7x6YUuCCHL/Pc/rrM5JzWJFZeFGAwjpbaOt9tWHdZb1bLKRM7WOT9quoaQPMY8kIMhQUWR1sxzAhQKKlszSScpzQ570ncojoIGCJTZOnvcIVI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Let clients request the provider's cache-control hint per descriptor.
On DSA, IDXD_OP_FLAG_CC steers the copied data toward the LLC on
write. This helps a consumer that reads the data immediately and
hurts one that does not. Since the right setting is workload
dependent, we expose it as a prep flag instead of hard-coding it in
the driver.

The flag is advisory, and no provider acts on it yet. The idxd side,
which maps it to IDXD_OP_FLAG_CC on MEMMOVE descriptors, needs idxd
changes that are not posted yet.

Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
No provider acts on the flag in this series.

 include/linux/dmaengine.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
index 5df4bfc000a6..0b9235bd493a 100644
--- a/include/linux/dmaengine.h
+++ b/include/linux/dmaengine.h
@@ -201,6 +201,9 @@ struct dma_vec {
  *  transaction is marked with DMA_PREP_REPEAT will cause the new transaction
  *  to never be processed and stay in the issued queue forever. The flag is
  *  ignored if the previous transaction is not a repeated transaction.
+ * @DMA_PREP_CACHE_CONTROL: tell the driver to direct destination writes into
+ *  cache (cache-allocating) rather than bypassing it. The flag is advisory
+ *  and drivers that cannot honour it will ignore it.
  */
 enum dma_ctrl_flags {
 	DMA_PREP_INTERRUPT = (1 << 0),
@@ -213,6 +216,7 @@ enum dma_ctrl_flags {
 	DMA_PREP_CMD = (1 << 7),
 	DMA_PREP_REPEAT = (1 << 8),
 	DMA_PREP_LOAD_EOT = (1 << 9),
+	DMA_PREP_CACHE_CONTROL = (1 << 10),
 };
 
 /**
-- 
2.43.0


