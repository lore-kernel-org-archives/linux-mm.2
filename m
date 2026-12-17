Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E0D0606A332
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Oqu5qtPr
Received: by kanga.kvack.org (Postfix)
	id 5FDB56B05B5; Wed, 16 Dec 2026 23:42:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D5EC6B05B6; Wed, 16 Dec 2026 23:42:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C53F6B05B7; Wed, 16 Dec 2026 23:42:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 233526B05B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:42:44 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9B14B1401D3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:42:43 +0000 (UTC)
X-FDA: 85552229406.23.011366E
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf19.hostedemail.com (Postfix) with ESMTP id 45A3F1A000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:42:41 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=Oqu5qtPr;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf19.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482561;
	b=j3D0BWF2PCU5kPE1pG64inCx3VfT5xZiyCW3gNBeXScgKtXxTwaFus1LF3V8zZIWGcsiWn
	HBJi/2zz55l/Ujl2sE6ZNPD3e2tuKqOfVBZEX0BfveFVl6bZ+OAj5qflbGqAPo4/xzXy97
	VnaqmUewJ8v4D7oNQmPKxe8g0zujKYQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482561;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Prx5en9AmvAAILVnDHN3rFikpz0jXi+ynyhsqZGYMvk=;
	b=W4IMm1T88D+rlznxJqnhTfDljh4t82IEgQ5ip4FG2/uWo1K3BV873j/D30Bvey8lBCxYdT
	dEfWOZozuDLqOJlI8V6DHcegYUOf7MeSK73vfugQO7q0JOiBb/GjNZgmMaICE5F2j3Fsij
	KPuUwjyQzlWS+Gxcg71cyzo2y6KQwQU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=Oqu5qtPr;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf19.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482560;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Prx5en9AmvAAILVnDHN3rFikpz0jXi+ynyhsqZGYMvk=;
	b=Oqu5qtPruuZQAoDIAasNbcsyQYWun/L5WD27NUen7J/NHfNZhbyAdqOsa2WyHf0bSg2rxl
	tqCcTTBIj7Xc9QHENZtmAs7sMcGA8GjJk3u3p/6CGEDM4Yf5mriCAebcDPx4JfAaK3tTG3
	GogQl/ISM3m1YzHgNjCRnPZarl29uMA=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-654-o9XQC8dGO9uwK9HcLRo9JA-1; Thu, 17 Dec 2026 04:42:39 +0000
X-MC-Unique: o9XQC8dGO9uwK9HcLRo9JA-1
X-Mimecast-MFC-AGG-ID: o9XQC8dGO9uwK9HcLRo9JA_1797482558
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3ae8023da24so331681fa.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:42:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482557; x=1798087357;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Prx5en9AmvAAILVnDHN3rFikpz0jXi+ynyhsqZGYMvk=;
        b=2agSB8wsZx7AwKA9J4qmCfffyXWHJt3lMG27KXzaS//vOdYuZuXiiExYX3X2hX1tji
         KGZIdTLN4qZp5lUpHpeb8Uj2lANeF4cvk+GBblGzGladMDmRfpDxuGdBN62yMYmTBGMR
         XcOOKYLxYrFhjybv9bZ7Dwd0FlFYeFdQO4De4phAdqNMiYFZqyi4Kq0ygY45mbsVSY0b
         qy2/7BC11d8Vo0rQ5x+TBPP3oJoCZ4NEUWfFH3IxPtVn/dJsgOK195oL7UgZCE+UsTev
         sTWoHat7opToj7GXxzBVAAkx0moAHNaJRxRA/M2YYgrQhG9knz9K1P53H3crzBy+r7EK
         Zi6A==
X-Gm-Message-State: AB4q+uHa3zNZFXgCtTf6qkkErC7ZpCWvwzf4jCAjPxMX6bCB8yd1FDwx
	xIJnfNmJihAZ/itnsDZWuXJeoyYEoloYfDYBToF4XWujLYNsjJ+FxY7t6hpO6yfbWfYP8esRWKx
	mpf3Nq9TZNgSKRHjt05LYqc/4Ysr5H0bhmKhLCp6i0+mVOD6JLieP/aZ2R3+OrqjWf90JgUzJI8
	IgaYyP04oc3bxvB0NchP+udn1KrNSZ12Ivb7PUSw==
X-Gm-Gg: AZFdTZe0TySl4l0P3synhtYC1LMiNU8TureTRvlbz/n0W7+t/QW0/c0Gmmpi2AacllN
	iRhHeg04OfdvFMv4HEYM/lfQyIMTUaQ1Fe0N9D9C8K9PMcAlv+b/wPc5KgfLqYTr08H/V53OcMr
	KtDDGmWk8FcDWd4L5Q3ttkKKqGugtAipR4FotkZScC6VkEQT/3t3Wwvy49rAexXOgfsrfAp8Ayo
	VF3RAxrbHPX0O3sVE5+TvbT4Z/SqhLrP1YBl8YK223j9/Y0MmQGj56Cm7IgCDQVT0izKa4tITU4
	Bhb+QHpsfx3MqsMgb+unmQW2z0UWlGA5dSdGc6LWPDx2YF+l0/6JHgh3fJcGwfphdb5I591zaI/
	3hGt162fBxVcrrY8YlhBHeoDxFcGoODSXZiw1otN//uKL9688wYzYo2hvR/InqCsX6KxwdNeAvc
	Uek+Cz
X-Received: by 2002:a05:6512:3d0f:b0:5c1:4a8d:9f15 with SMTP id 2adb3069b0e04-5c55af0a4e9mr174069e87.17.1797482557610;
        Wed, 16 Dec 2026 20:42:37 -0800 (PST)
X-Received: by 2002:a05:6512:3d0f:b0:5c1:4a8d:9f15 with SMTP id 2adb3069b0e04-5c55af0a4e9mr174042e87.17.1797482557021;
        Wed, 16 Dec 2026 20:42:37 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:42:35 -0800 (PST)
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
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Suren Baghdasaryan <surenb@google.com>
Subject: [PATCH v19 01/19] mm/Kconfig: changes for migrate on fault for device pages
Date: Thu, 17 Dec 2026 06:41:50 +0200
Message-ID: <20261217044208.3464597-2-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 2vufSndncpzlcJRqvQPh2nb-f5uEag22FIT_4kLw1Bs_1797482558
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 45A3F1A000B
X-Stat-Signature: tf9ndssb1zeca43kj48ddtsbz96e7x47
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797482561-629464
X-HE-Meta: U2FsdGVkX18VHboksYVGa8YSIFy/tc65zYSZK3BUHxbblDYne5NiRi4HMRkzYK8txANUn0NtUHXBrFMjaipTINxEU53tybJ2+UpwRwpXkA98oSOY7fwm/R7xM7ev0pxVo1LaDs8RUDvAHzwi2mo+jHJCroM20EFNBOTGtAmigcXxVrJNN6KzXVa+H+5ozd2gIh61Q2xssKjtuEJHu7w4t8xcrOogNFpCv8E89/MI1Hg0/Cvd2KZq3V4A8JWpviB0gDI6zSlaKFOf85Vy3YwSeW5zDTQ6JfdLwtSKyi4wHogA2z/88hHw/WgIGqX6CHsFLtxTs4HNzzr+wZbFBYIRW2CTlVUqJpuDvVcf3ZlmeQSnNgSPQKYzGfhAXugYNriJTqZvED7xilP9t1JoAJIxSTqEoBnhfdsS+sJQazaXliIMqnUcSSJUtSTqRKOl2AxyhNIFZQKSAeLrNB4aYnyEzDEdbVNGgxm+UlgtRQRTzy/CFZbyw4laQW7zVJvdp0ELz/XJicWFJAb5G5Zc+Jkw1k/sDsxGg7UxSTj1/5l7+2OfatH6VdA5AO0dTQtUkYqT7Neb9MInpTjN8hD3Cipz8NOAUtOBUX2s79pEs8MO46Lzs3X5577VS3nOLkW9ukNz827fGjOysCzLnBIWB1tPEFPS8axj0sCO62ZpJ6LL9YsA6bLPKFiYN++UO4BheKY51pdaIdDXs7AEHt62oS10uGVTANbk3siAgdvKITgHX+LMC9/MeiX9PjDmTpxf6hPSjfnoA71FNCFpHNktnqU+lIha/ze7xGvipW7KPFbJWvieHl4yJOBsEfjFUVt/HQsFTbomIYEj2JZWJS2g0CUcJcizdBd8JeixpCqYQEj41ldu5+hnCGVLJ7wSO8wCTlf3MxYP1RMhc9RFM6wZSnm5NFzttbNKEbMf96LVLHsii5z/QrCRWup8CBDcqKVF2pCoTqgu2+vCC+xnjwmP+Ys
 X+7KAnuF
 WPkPPPJ39X3seYEx5pFRbx9F3neF+BP+T1xeLRu2a+Sul8OHSGg7NDsx281AW0hHfpu7CJn5JmQaefXpM9/pT/HlurNMDZmwHvGaj6HW6wuvCqMOoqTWbjNjCeh9DN8xdddZUzUcjqx5KenqDbcfFiOkw7iixoHzZbfgixJrH4Y6DRe2fsmsc7afoI4GCBiXq01Ueu2V0VkEhi6wPFD0vSG9KAZf6sbHGutfUsdFkb/yi9gjoTj60wNU6Smfr3ixkDQNU0wxG69qTSfiiz17ADkIf5Q79j4xzg8qfdGUyaYc/3pjDklbgpknQnmM7O1Ypn8BE9ZzL+y3YvRJ3cXGr40Q5dO0HXKOZkBswNp+RQ77DSi1ceeqDStPzEFQq/PQNfQUL9s041xIRJ5aHvmMaybscG8GG0Mxj/Bnp5h+AEUluz61kemWvWJZXDQeSKr8dLS2w2w6FiGSNj+LbukP5ivcX9lBfhajh4JxsG+OTpM0nNogOyLm1pHFzG/8q+AoqaJKTDH0t3IvOV8F8ibIvQW9CZ8CWbHnJzkNXwrFtOKAA+jHHMz4CJDzvllCoOp6EadCWbjozeuc1u2dV3MDHSaBejoIhyx8SLORXPRB7AAeaPWWczbov9SSfn8MWS846Lh3MfUeck4SU8dMSkGg+UGppbjWrHH0uYWJbz1c4uQJn5kVrcDmNeyvYgMOY5K8ZeRm8sNI97M6jRPdZ9o5vPEQ4DgcnilJomxEq40/qOJMXHaObVY2fIaWbzHqmqkXuG1Hfg3n9toQieJpvhlKyM0NiFSTNtbUI6zmtxdxXVnxL0eYoyKgYRy1kfDP0jWExuILd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

HMM depends on MMU notifiers. With the unified HMM/migrate_device
page table walk migrate_device needs HMM enabled.
Enable them explicitly to avoid breaking random configs.

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Balbir Singh <balbirs@nvidia.com>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index afff1b25b543..6fa03655b575 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -682,6 +682,7 @@ config MIGRATION
 
 config DEVICE_MIGRATION
 	def_bool MIGRATION && ZONE_DEVICE
+	select HMM_MIRROR
 
 config ARCH_ENABLE_HUGEPAGE_MIGRATION
 	bool
-- 
2.55.0


