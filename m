Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5202606A337
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gye/i4Bi
Received: by kanga.kvack.org (Postfix)
	id 205346B05B8; Wed, 16 Dec 2026 23:42:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B69E6B05B9; Wed, 16 Dec 2026 23:42:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07FC46B05BA; Wed, 16 Dec 2026 23:42:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9957F6B05B8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:42:54 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 124EA801F1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:42:54 +0000 (UTC)
X-FDA: 85552229868.11.8CBD4F0
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf16.hostedemail.com (Postfix) with ESMTP id DBDDF180017
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:42:51 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="Gye/i4Bi";
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf16.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482572;
	b=tLos7rAKoNcNQHlPYnmOL251xcSw0CdYstAni+S8N1wwgZ6N1pIK9O/On8JLxqBsGz7nRO
	WlWIDReLA8ghnpQi+R97zxmvnvFeH9H90SSl/UlDaqKmRh0v3Pbet/ZjYRoispjZveCbDA
	7dCQ395RPu4l9BR1ARz+TKNDKeUbb78=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/ifApK/lB0mGon4vCBeh0Vww03mfz5KM7B0PDsyPSD4=;
	b=wBeOdgmnR9i+3QluXLpFdLuVxIpRLTpcV5sc1lI/ihEw15CVlNWRuXBahp0Fh0R+mYhKc3
	tjbZQOz38eAbNVVJfDKU6LgaS1rXi2sLlYp022LRSW93L1zDtTgh7zrYXHD5uxJAex3j2y
	tzQonkXAcygEgFV1y8ONYYRGegzirms=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="Gye/i4Bi";
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf16.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482571;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/ifApK/lB0mGon4vCBeh0Vww03mfz5KM7B0PDsyPSD4=;
	b=Gye/i4BiVu7MceEn9fcqJg1F60/R0H6dlhmlTQ3endbSNVWQR+ExsGgFA78tF6OJzo80rl
	nMVLXodd1q6A0eu7+Xe+gybKGBaH4F1W/z51lA4f6v3SJ0Q8xGgzT5KoFOTD/ID7AE38O7
	iZwPkg3h45Rd972lOcAhAW7GlNGJOug=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-452-7ucyE5aYOCWz-HiGgCtXiw-1; Thu, 17 Dec 2026 04:42:45 +0000
X-MC-Unique: 7ucyE5aYOCWz-HiGgCtXiw-1
X-Mimecast-MFC-AGG-ID: 7ucyE5aYOCWz-HiGgCtXiw_1797482560
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c161813a6fso109182e87.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:42:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482560; x=1798087360;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ifApK/lB0mGon4vCBeh0Vww03mfz5KM7B0PDsyPSD4=;
        b=AZwcYlQvfwsX2Ge4rSfgJawi25ZKTGYAVFAJiDcxhtyj3YestyH2oGvwmMMxt3cJ9g
         xgKh04czlNFe80XTbiuLAsbd6SHDdX+lXGOslpNJaq6ETYK35VYw0QAH8+g8Nt2/8ngC
         IUEh0V2g+BDHPGJaZ7ozm21PrM3ZqNR5p0Pj7OuPcIK3ix3l3taO36Qu39emQae774U2
         U4+zXFZV2pDbi/sAo87zTBj1PdSrrrFXXyqIVoEYH1WIYyyE//zN2kWJ9RMQMD3O5SC0
         j9l3czjoj65K/tQ7JskiM5uzT6k1sr3YJrM8BRYdM5ZAASJ4ivQVEbIjI7sJcagxaon/
         tfHg==
X-Gm-Message-State: AB4q+uEp/d/ya2o5vKW/JuJ4RJoSx+pgK+iO7rcyS0jyxrRWOa2bpb/W
	TYcL4g6nZm1H/mDqP2Io/Vy5bGlWTzVCeUoJCNzm4PXQ0w8sJohNQWpMInzzQiRh1IU9Q7wd7LD
	sqSr4uwbuy4RW0rh4XtqB5V9AzncK3u1c7UYIob7dofr8Ee1YEJ5xg8S8qOooBTCYBaxik1j/bL
	rMtraYL2XP8tD+W0NlCRMEBAUOJ4se+q7+++j/4w==
X-Gm-Gg: AZFdTZcgYzmAx6aMEyYWQlICArlpDCexrjzVFBjZFSBJkWw7AkH/Q6qCNjK4Ola9zhB
	zQ65E1SPs+EPk7VyGx4a3M9efEL93XhMcoa7b/YxstOGWl0CmQTLRM75T0BCXViRVe0lduaUHAe
	PMp1wYoxQPgdvFOKYB+8xQnHRA3HsM1SLawR0/ZcFso3TGB05Bc2NUDOSxl9xJQWLzXRwp4WtPp
	1ThxVV6SYhiUlJau2Y1Rj3zXYEd4/KIqJr5OTQQWoZQ8mNpwiI7N9I7n6ZOtdHjHynx4ZYu8zwU
	e3F6E5tY4db+cmBrZ7mUS3P/+vDUncSU3bFGLbblz3iqzrQhvGXWtUlYolaZVwPvqcLZypNdcN/
	doBSW09s6uuN7ENe0Uagz9Oc7bqeNLVtkAldEWGrDobUb09DxZs6QNpOBM7DDMoVHk+58Exmnrq
	5o3rj7
X-Received: by 2002:a05:6512:10c2:b0:5c5:5203:7054 with SMTP id 2adb3069b0e04-5c55af17dc5mr173013e87.53.1797482560202;
        Wed, 16 Dec 2026 20:42:40 -0800 (PST)
X-Received: by 2002:a05:6512:10c2:b0:5c5:5203:7054 with SMTP id 2adb3069b0e04-5c55af17dc5mr172983e87.53.1797482559697;
        Wed, 16 Dec 2026 20:42:39 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:42:39 -0800 (PST)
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
Subject: [PATCH v19 02/19] mm: add helper to convert HMM pfn to migrate pfn
Date: Thu, 17 Dec 2026 06:41:51 +0200
Message-ID: <20261217044208.3464597-3-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8w5301f9eDmjlK55VItaLttzgV3bBUhN05ZWteX4dgs_1797482560
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: fz6gqdkadmjp5hyd5mj5id3y1eet6xcy
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DBDDF180017
X-HE-Tag: 1797482571-815559
X-HE-Meta: U2FsdGVkX193VOdx0tPxIOzrMDmZB8ZrILT7Z0c0tBexVP1vQRsUlvFqs4hfmAJ2pyNz/NZsfS5pMv10bOF73rSpz3amvUk5W2M+DHyl5UG6Wn35aIBI6b/GVJURSHPjxJnIRSyVQSH5ew2dQqqjARIZzKccas7LvuoPftgaoDYfieNzNjS/NoEUq7yo9kGxOeYtKdbuscsZXyV50+Sft3mfOIcDqvdZVjHJfjmroTBsF3BrF1chjQnaFi9o6UN2MT4Nrh1GDAw/TYaz3gJSEJQzC/6Ptdv9xisd2zkEekEaAOoadoGu9f4ilxr0mBeXVitYcXf8WeuMNWbp4/PCCHh3GoWCDa3BnIzXBso1TAH+JRZM9jx7HuiNwUgaEJQLriDBWPAhzADzcPh6QbgAq5xLLlS7Xc5UMnuvb4392g9HtfUl0L5sw9Kh1tyNodFcreiBMK8/Dc9q3omot995KZtDHLn/WRqLDjMd7yahd0xTLlvRYtje/zwoL2He0Eg/d+Bra9wfD5jVL43ll/T1fNKdthldnSKz3lcYVQwCEoAep6A+j/nluNhQzNjGO9PssBR6ONlh1Zd83lQKdnGPxAkB8q28yCDjGXp2ve+1k4LM64Rf3WG/bANkyTQDRSfGPC0LdN5mEdkljdMCrr97Cqx5EiGMUxVV3sY2VKtIRHZFVU4hThtJmX2Na8fD1t0ZuxGNt7yNqrSjU6su5NcFclsdbo9Ktd11IhJVjP1XKNGhyRuXpQYYwE/fQApVrU73v1R4UceMxK0bnjR8nftu54RFELOfbGD9z1CSAVJ6gKQFfDSgBiDtDXwovqsvIL6QyV5U/0bHzLZGN9/269Ro/1b2orrwINooK9cMS/gqlLnlCvp8Pdkk6mzjN6d+11pKFM2yR1jkt+/Wuh5W4DBpxWws7ArSjxzi0lJ8VA4K7o8yJfBxtShZ1UPMKboadMjxnoqiDMBhBKhx0Bd94GX
 heR5ofBG
 B1wmauYbij0q+UEnV988WLCTkucRidiXKgFfi6dLhGlStLhD0Lq5lznXbBzojvIGNycqcnRKKuJNS17wK8h/iHVUgREB7VXWEubmolttLtCHxR3H6zKyAvTKNDfy4++0MMgoYsN5vVXMED+FONtnIKjj4SEP13Y+sf3jffiQ7W7A+/qO6nwp60d+UZgTOyCUPPgiIyzW79TxjR6L8rpAoOIFZ7RQj3QlDl0r+BpCu5UIeFGKNg3dFf6x4896M28oXCc6vKq/WpHL/ZoKvCtuHph9hTz/dHQqWRmQyz+v7wWrXsj9GCVv4fw0l9UEU91QOqpS9nZ2742mfH5mRbnvTrRbgoxq62wva3o34+TG678DDf27zHrRvU/2+aYu9Sq5YZGa0hFJIzR121wOlJNsUc6rMzefY7TsxwMXYIQd++Sdsj1gg1KM1tBzYFxMpFQFyAV670VihQ3PkdKQ2gPdRK7qYMmh19nHRs69T27dHLkmiYSNM/eZdwncRU30tr5xJN7HTnI2s0lWZRHlz7wc4IkpH7c1LMsMuHsaNmVZziHJLDAIAgORCYLDJfkDdw9ruFBlbvUlilNyr8hVuhShtQdG3yvHo+iNfoxuHW4ZA+aPFbtmb5PbXnaGY9bUjDpRHnvQ/C5S7vqeor34=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

The unified HMM/migrate_device pagewalk does the "collecting"
on the HMM side, so we need a helper to transfer pfns to the
migrate_vma world.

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
 include/linux/hmm.h     | 39 ++++++++++++++++++++++----
 include/linux/migrate.h |  3 +-
 mm/migrate_device.c     | 61 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 97 insertions(+), 6 deletions(-)

diff --git a/include/linux/hmm.h b/include/linux/hmm.h
index 6f04e3932f5b..0ff4b4a69282 100644
--- a/include/linux/hmm.h
+++ b/include/linux/hmm.h
@@ -13,6 +13,8 @@
 
 struct mmu_interval_notifier;
 
+struct migrate_vma;
+
 /*
  * On output:
  * 0             - The page is faultable and a future call with 
@@ -27,13 +29,25 @@ struct mmu_interval_notifier;
  * HMM_PFN_P2PDMA_BUS - Bus mapped P2P transfer
  * HMM_PFN_DMA_MAPPED - Flag preserved on input-to-output transformation
  *                      to mark that page is already DMA mapped
+ * HMM_PFN_MIGRATE    - The entry is to be migrated. Note, HMM_PFN_MIGRATE
+ *                      alone without HMM_PFN_VALID denotes the
+ *                      empty page.
+ *                      This flag optionally together with HMM_PFN_COMPOUND
+ *                      are indicators for migrate_hmm_range_setup() to
+ *                      setup the migrate pfns.
+ * HMM_PFN_COMPOUND   - With HMM_PFN_MIGRATE: the entry is collected whole, a
+ *                      large folio or, without HMM_PFN_VALID, a pmd sized
+ *                      hole (the map order only tells how the CPU maps a
+ *                      page, and holes have none)
  *
  * On input:
- * 0                 - Return the current state of the page, do not fault it.
- * HMM_PFN_REQ_FAULT - The output must have HMM_PFN_VALID or hmm_range_fault()
- *                     will fail
- * HMM_PFN_REQ_WRITE - The output must have HMM_PFN_WRITE or hmm_range_fault()
- *                     will fail. Must be combined with HMM_PFN_REQ_FAULT.
+ * 0                   - Return the current state of the page, do not fault it.
+ * HMM_PFN_REQ_FAULT   - The output must have HMM_PFN_VALID or hmm_range_fault()
+ *                       will fail
+ * HMM_PFN_REQ_WRITE   - The output must have HMM_PFN_WRITE or hmm_range_fault()
+ *                       will fail. Must be combined with HMM_PFN_REQ_FAULT.
+ * HMM_PFN_REQ_MIGRATE - For default_flags only, request to migrate the range,
+ *                       according to hmm_range.migrate.flags
  */
 enum hmm_pfn_flags {
 	/* Output fields and flags */
@@ -48,11 +62,24 @@ enum hmm_pfn_flags {
 	HMM_PFN_P2PDMA     = 1UL << (BITS_PER_LONG - 5),
 	HMM_PFN_P2PDMA_BUS = 1UL << (BITS_PER_LONG - 6),
 
+	/*
+	 * Migrate request. Device migration needs ZONE_DEVICE, only 64 bit:
+	 * elsewhere the flags are 0 and the pfn field keeps its width.
+	 */
+#ifdef CONFIG_DEVICE_MIGRATION
+	HMM_PFN_MIGRATE    = 1UL << (BITS_PER_LONG - 7),
+	HMM_PFN_COMPOUND   = 1UL << (BITS_PER_LONG - 8),
+	HMM_PFN_ORDER_SHIFT = (BITS_PER_LONG - 13),
+#else
+	HMM_PFN_MIGRATE    = 0,
+	HMM_PFN_COMPOUND   = 0,
 	HMM_PFN_ORDER_SHIFT = (BITS_PER_LONG - 11),
+#endif
 
 	/* Input flags */
 	HMM_PFN_REQ_FAULT = HMM_PFN_VALID,
 	HMM_PFN_REQ_WRITE = HMM_PFN_WRITE,
+	HMM_PFN_REQ_MIGRATE = HMM_PFN_MIGRATE,
 
 	HMM_PFN_FLAGS = ~((1UL << HMM_PFN_ORDER_SHIFT) - 1),
 };
@@ -107,6 +134,7 @@ static inline unsigned int hmm_pfn_to_map_order(unsigned long hmm_pfn)
  * @default_flags: default flags for the range (write, read, ... see hmm doc)
  * @pfn_flags_mask: allows to mask pfn flags so that only default_flags matter
  * @dev_private_owner: owner of device private pages
+ * @migrate: structure for migrating a range of a VMA
  */
 struct hmm_range {
 	struct mmu_interval_notifier *notifier;
@@ -117,6 +145,7 @@ struct hmm_range {
 	unsigned long		default_flags;
 	unsigned long		pfn_flags_mask;
 	void			*dev_private_owner;
+	struct migrate_vma      *migrate;
 };
 
 /*
diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index c6cce7925b9b..b778f8bba5a3 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -3,6 +3,7 @@
 #define _LINUX_MIGRATE_H
 
 #include <linux/mm.h>
+#include <linux/hmm.h>
 #include <linux/mempolicy.h>
 #include <linux/migrate_mode.h>
 #include <linux/hugetlb.h>
@@ -203,7 +204,7 @@ void migrate_device_pages(unsigned long *src_pfns, unsigned long *dst_pfns,
 			unsigned long npages);
 void migrate_device_finalize(unsigned long *src_pfns,
 			unsigned long *dst_pfns, unsigned long npages);
-
+void migrate_hmm_range_setup(struct hmm_range *range);
 #endif /* CONFIG_MIGRATION */
 
 #endif /* _LINUX_MIGRATE_H */
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index b4660eeb975a..1afd146b71ce 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -1567,3 +1567,64 @@ int migrate_device_coherent_folio(struct folio *folio)
 		return 0;
 	return -EBUSY;
 }
+
+/**
+ * migrate_hmm_range_setup() - prepare to migrate a range of memory
+ * @range: contains pointer to struct migrate_vma to be set up.
+ *
+ * When collecting has been done with hmm_range_fault(), this
+ * should be called next, and completes range->migrate by
+ * populating migrate->src[] and migrate->dst[]
+ * using range->hmm_pfns[].
+ * Also, migrate->cpages and migrate->npages get initialized.
+ * After migrate_hmm_range_setup(), range->migrate is good
+ * for the rest of the migrate_vma_* flow.
+ *
+ * Called with the mmap lock still held from hmm_range_fault(), which must
+ * stay held until migrate_vma_finalize(), in sleepable context and without
+ * the driver's notifier lock: unmapping the collected pages can sleep and
+ * invalidate. Each collected entry holds a locked folio reference, released
+ * by migrate_vma_pages() and migrate_vma_finalize().
+ */
+void migrate_hmm_range_setup(struct hmm_range *range)
+{
+	struct migrate_vma *migrate = range->migrate;
+
+	if (!migrate)
+		return;
+
+	migrate->npages = (migrate->end - migrate->start) >> PAGE_SHIFT;
+	migrate->cpages = 0;
+
+	for (unsigned long i = 0; i < migrate->npages; i++) {
+		unsigned long pfn = range->hmm_pfns[i];
+
+		/*
+		 * We are only interested in entries to be
+		 * migrated.
+		 */
+		if (!(pfn & HMM_PFN_MIGRATE)) {
+			migrate->src[i] = 0;
+			migrate->dst[i] = 0;
+			continue;
+		}
+
+		migrate->cpages++;
+
+		/* HMM_PFN_MIGRATE without HMM_PFN_VALID denotes the special zero page */
+		if (pfn & HMM_PFN_VALID)
+			migrate->src[i] = migrate_pfn(pfn & ~HMM_PFN_FLAGS);
+		else
+			migrate->src[i] = 0;
+
+		migrate->src[i] |= MIGRATE_PFN_MIGRATE;
+		migrate->src[i] |= (pfn & HMM_PFN_WRITE) ? MIGRATE_PFN_WRITE : 0;
+		migrate->src[i] |= (pfn & HMM_PFN_COMPOUND) ? MIGRATE_PFN_COMPOUND : 0;
+		migrate->dst[i] = 0;
+	}
+
+	if (migrate->cpages)
+		migrate_vma_unmap(migrate);
+
+}
+EXPORT_SYMBOL(migrate_hmm_range_setup);
-- 
2.55.0


