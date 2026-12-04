Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACAC5606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XBI3aBMw
Received: by kanga.kvack.org (Postfix)
	id A41136B05CE; Fri,  4 Dec 2026 01:50:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1D146B05D0; Fri,  4 Dec 2026 01:50:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 954476B05D6; Fri,  4 Dec 2026 01:50:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 63F976B05CE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:50:29 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E3570140261
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:50:28 +0000 (UTC)
X-FDA: 85505376936.08.E489FD7
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	by imf28.hostedemail.com (Postfix) with ESMTP id 55103C0009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:50:25 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=XBI3aBMw;
	spf=pass (imf28.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796367027;
	b=DQcyDRWVrDXtb/kgvW9Tv8sjc2OGFyqY3/ERS+0Co6d72mQaihbamd2Dv+KBY7x+LJBJUR
	PQCSX+kbL0AtzPT5Eh2bDtGJo6p2KPlTeAgxVQ40x071+nSOEOQ6ySwfsSK6HMOKxbXd40
	VSVITf0bdjpG/29K+9cKP87b33ppDQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796367027;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=X7kq4sQpM8FECME9MiLAzm5RU5M1jxkunnHFTGLmy+8=;
	b=lAoxRJgPPAJqDbAP/ZvDH7I1TZquBV3OkYphBuxf20zjBYXiojLCys3D+Bdr8/LMiX7U8h
	GRFRmSF9i6C9Fy7pqWoW0teTSd0LGpLDLd3Z8WtOfC7o4YI+NekymG5yQGyiIZD7kqL6QF
	OOMFcQAatmZJ2MedTJGNr381XEt6i6w=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=XBI3aBMw;
	spf=pass (imf28.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso394251a91.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 22:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796367024; x=1796971824; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X7kq4sQpM8FECME9MiLAzm5RU5M1jxkunnHFTGLmy+8=;
        b=XBI3aBMwU8Fnix9RAV4f6vjP8i8SIXSeleM7IqJkYInFoj7WSwcK26kVUVg3kgcL+Y
         UNLbcfMEiunmAH6pGO3gD7RBY7DO48xtqPkkaCZfSulMV16a6bCkgOc50fAqnqQV7Y5Y
         9ctEnOdiv8zSEeBQoyvrmV2ZSc3XsQnmntBx0VXy53imvFk9xAzqqhVHY8BNqpIDa2H4
         C7IhjfNy/hTdy++uvkwVdh65NPJG3AeDvysfui3augSysl/mo3+NP8K+j+0LaAjhE6lU
         FYJwBhwnbIqwLXQ3t4hGdvHH04DcOk/LauqnO1xOhBZe82UDFyWOZCy21au94z2qXmiI
         8l+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367024; x=1796971824;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X7kq4sQpM8FECME9MiLAzm5RU5M1jxkunnHFTGLmy+8=;
        b=sZukYN0MVnGkPJGGg3d9y0W+/nPDIUuIa9opNypIXiDsI8aZ/u3rmC89vCd/RhrEWk
         FhuZ9jOtJ3N9KiMG329Fm7DHZJYv4T8xiSJTp6L+MtUu/C2Y3LSfXQ/FCvHQSBgwoa3d
         NM7w7qsxp5W8mhG1Y08RDTEAT2IvtPnyHj0RediYDOd/fa42ogONbbgXSwM4QEFlLM77
         mhcUz3j4GVaShqz/mOgyJveig34Oyp/t7W0GOw1of4sjJ6hA3GU6u7EHSiBS6GkfvEKF
         bS31eL/zbcVbD4mPN6thK5Zk0FenwmZUrdkf2U0PkreUWSdgkjz562+Uge+mluNWda5s
         Vmxw==
X-Forwarded-Encrypted: i=1; AL+hErHe1AoVaMNUf/9QooFDYIMQZgMj3Fdi0Vf7fTNh6DgEkPKvmq6yVo/p4Y/C3mEuSJSfL4OnJ3bdAg==@kvack.org
X-Gm-Message-State: APuU4Z/uvyxNJg9J5SMB76mvNTpjkkBE3g2ajDFgHyciHdqdLlKWJYrb
	GniH8b7sFP8ygKbnJ4wJJHMswtNhJVSjZyOGXMy97bDTvp0TiTQwBy1dPGTtjglGeoA=
X-Gm-Gg: AZFdTZeYrcAxP79meDzSzyyKeig8ZjIFvtyFueKSHhoQV6x2/fcbALe3VviNYiCC8d1
	c056gdtisK+VKOJhsNiOaeXqEmWnwA9gHCY93Qv4pC//fSSifTk2lXmMbofmhHVHcelmXW8nZWY
	Al0/Q9wZJ5eyAv1Z3DA1bYdPpV0zmui/VN8uU3UiplL1WdK1EdDMFMyoERfOCHkvGROHL60x/1D
	lMIeMbsTsQHalSgstKs5aFLaPSxBynRO5UwnABGXyjDbFr/7gTKfKCPqAXPbXU998qx06sH8bMA
	9Hi2eu4tZFwu3+zb9ka5/vuUJuw+NXQcFIuc2bOQ4kUP5wgM7UmfZ2cTm6wDFzfCcwXSo+wlDKl
	iPRhDLeDXPzgZbaUCMQwFdZElyNFtvcCiQAwHK7Kyk9nlFbvyhy90rnDEphCiAyXwNJnS+ZPcfj
	shp1RqJgSosavid7D4k/hZ9Cgpb/v1DWIcntqT5Vz1bsPpNmSyyapec13kiaT7tFHKK6bVaq5/+
	3+e24IGTwMt6c1xd89cssPNUTkTQqy74KXTCvWsXIdyhvP4kuRasxw66PxCY+gWd1DhrcymRCzh
	SafwOVLNa1IENfkKjKLKC3Os0Bu2ETRADvno2p3kx6A720yZYKU=
X-Received: by 2002:a17:90b:4e8f:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b5e06a6307mr966925a91.53.1796367023917;
        Thu, 03 Dec 2026 22:50:23 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm7847684a91.10.2026.12.03.22.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:50:23 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 0/2] mm: Track vmemmap optimization state in shared backing pages
Date: Fri,  4 Dec 2026 14:50:07 +0800
Message-ID: <20261204065009.1392156-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 55103C0009
X-Rspamd-Server: rspam03
X-Stat-Signature: phpnjt3b9eks76798j5ahe14qp389fqj
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796367025-330108
X-HE-Meta: U2FsdGVkX191oWyo3kfVd5o0SJsbD8Ha/PniUnv2Hq87SG3saqV90Ctk3lTmPwMnPwu4cMmCy1h3TImOEtUBro/IsNamLSqEV5YSQpA+89NY4k49+yMuop7ObxRsCHBW3XlAcoI6TMUqHaMq8/7x/fcCAd8Apzp/Fodp06tYew5Ky9jSD1P8C2F/gDAkfJdwr4YywhUldgnsbeEyZv+la/YcmizCUDOiNNGSE/N11ml3uAKWGzfjnaCH8iWyczZkgixvTnaI+uVjFy7OIXIkCVTAb+auTy/klFr0VlVEQFbWE7EPXQRgawACdtWEMHCumLsTQQLhXrbN2oTpu31FL7bPGAgCG5vMakRo5T92JcCSUx50NcpzLhyZy9r6Gy65jXGV/eKihKn8ZA9knyG0VY9irHzci0jguYpgMm8CvFGlmqLlvXkYHHTr8/kY4wwCPdzFCBD6rx7zx78mQN94OcHPm7ysHlac330ADBx4Cl+yofTyDcRRuziHrNWzGso3ti7MWpGdvtUYfUWV1mmo5rPOtk15UXPUyz6TGqvUSKMmUkkgaX5W/M5JAA10tAOPznzGkxHZmmvyIJQk3np5MTe0uT1gGRzXc3V4V8lkZazlrpkcFgNl9Vkh7O/nuR8+zlY0OxWhFp1dvFMHfgK3fMhoLnUj4p92q8r46QX9ceCfId6fyTIN73eOCTkcyyQ4ABkKzuiGSCFBadEkHgrEiUcfY2ksgXL5IujpUnql7qIVVPbCXwMutOgM8EnNVglTZMiAoXhJyBl4YvDXITf8ECmYFC4BZ/6Fs++1BX4lvc6wsZxW9xl8qUrJpqgwtpCYNfeb9YCqAtrwDWbzGt0pKrnEpvHWb0hfilmcTiL8JgwV5GKV/07t+tgJI40rmhuUosHHbNgM5/iQ+31qiym3Nb6wHJJhUDPaTyc2/zAugZmFTEuP0jh2Af2rmqa1hyzzI+EvPchTWyLSAEAZQm4
 0u4CYgN1
 kQUw98WBafKEh3PYZsJis0HCmn7+XvlT6sIVOU5PB6ZpDnLt2/ihiVsa229iTJX4JrebAhHgf7Rxzy9DBHvNAWiwf0yCQm5LQXYJ35KckTPdODI6A05LWqRFzs9BgAt0WWvfc/DTXY/se8CVFrRqRS57tW6hYx4U4MpEypMrhLkBtNSt3gxAlDPdDNpsQoOHyDODJCCE8DdQCE0gExuiZESrTJ6PJKX09+8U0TWRUXNoT0cL6jhg5rPC4hsYEpYUBVnCadIQgEOgToqn6CcaXhCQ7VvZA+mXbz124oZY/0m50LoO5WuF1b11O3O145hF+aEI7BgzDVHxtPjP7LbolJIlx/O+JOP5Xyh38ItBKTSoOUFPifX4OmNn9ovokNYIR/zNE/Dx4dFs1KNU6dqjnCfO8derI2mWJgdRIzmQmlnP4mq5WiuvCh8guGEwo+ZDY8yL2i0bQGtwbkIEZzPOas24DQKheraPos+3sw66i6wey48GOziM8rSBRPLQuEAbImH5ZZw9XZzF/+xwoLQ5eCuuheEHsbLHmXwW/ipstdptM9fxs1RMc7ZQrGiQuR2Y8Fgy1JZi0I8vn+Pc79ZCX0VHc+EqGakoH+YUaLOs2Yr54Sax7n/HsHm4L9PRL3YPmRgpC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Folio-based vmemmap optimization currently requires HugeTLB to maintain
HPG_vmemmap_optimized separately from the vmemmap mapping.  The runtime
update is counterintuitive: when TLB flushing is deferred, the flag must
be set before remapping so that it is copied to the replacement head
page, then cleared if optimization fails.  Boot-time HugeTLB setup also
needs an explicit transfer from section metadata into the flag.

The same representation is useful to future shared-vmemmap users [1].
The FS-DAX prototype currently determines whether a metadata page still
uses shared backing by looking up its vmemmap PTE and comparing the mapped
backing page with the shared template.  A future revision can instead
test the common flag directly through the vmemmap address, avoiding
page-table identity as the state representation for shared metadata.

Reuse PG_owner_2 in the first struct page slot of each shared backing
page, and provide folio_vmemmap_optimized() as the common query.  Patch 1
introduces the generic state representation and query.  Patch 2 switches
HugeTLB to it and removes the private flag and its explicit state updates.

[1] https://lore.kernel.org/20260903122128.12264-4-songmuchun@bytedance.com

Muchun Song (2):
  mm/vmemmap-optimization: track optimization state in shared vmemmap
    pages
  mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized

 include/linux/hugetlb.h              |  3 --
 include/linux/page-flags.h           |  6 ++++
 include/linux/vmemmap-optimization.h | 12 ++++++-
 mm/hugetlb.c                         | 15 ++++-----
 mm/hugetlb_vmemmap.c                 | 47 ++++++----------------------
 mm/memory-failure.c                  |  4 +--
 mm/sparse-vmemmap.c                  |  1 +
 7 files changed, 36 insertions(+), 52 deletions(-)


base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
-- 
2.54.0


