Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F21D5606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=sdMMmUZ4
Received: by kanga.kvack.org (Postfix)
	id 261E36B05CA; Sat, 12 Dec 2026 06:22:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23A066B05CB; Sat, 12 Dec 2026 06:22:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 150566B05CC; Sat, 12 Dec 2026 06:22:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9BBD76B05CA
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:22:17 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2D045140C21
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:22:17 +0000 (UTC)
X-FDA: 85535092314.12.E403309
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	by imf18.hostedemail.com (Postfix) with ESMTP id DBDFD1C000F
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:22:14 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=sdMMmUZ4;
	spf=pass (imf18.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 35.162.73.231 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074535;
	b=KoDtwciXI6FtBC9RbRd7MteXnFAQy5qX+dNBxsDH5L3f2k/GF1s9AdfSMY5Frk/ShifoEf
	xV11+kAhPVpJfLmI9yM1gIhcsZcTHMe1L3hXl25ju+apNnrPb1BIViGbNWo0Nuxq33lpG0
	ffkoZibWaR5EmP4pWRf6Gu0Baz0YBKw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eyw2ErE96bjfO6loMFoZtboUVFT1irBszwYKzrQH7CY=;
	b=vTN26T6Z+fvHNEb++i74fsurLuMHGeJdOr7FGjjJtWAdBKwTG6q3zvPLG6N99pZduw8XmI
	vNgg3m6iwy3nKUuBPoZAqHVZmOYybzBc58j2efTxM1mSylkHfpO66iGV0WzwG4tWZu5okL
	7mbv43du2qiqxj3Vne7nrCdCQKtjkqk=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=sdMMmUZ4;
	spf=pass (imf18.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 35.162.73.231 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074535; x=1828610535;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=eyw2ErE96bjfO6loMFoZtboUVFT1irBszwYKzrQH7CY=;
  b=sdMMmUZ4dM7QbW1eogJXfU/6wnU8oIkaXwLRE7MfnQGcI1Db3dy1+EKv
   1/MIMBUZV5PV00eMHrkMs52fAzueimxXJGTO165XTUg7w1TzqqxFzibpa
   nioNB/QbxoXSQoNdi5yYsl4vIE3wvR/97RvoJLimXXkgMG155PM12dXmt
   OjP++3Py7gyU6N0iaHM2gGIooyTKZ5yGdJ5oSraLG3JvDEcAT98se97t5
   fs4K0UvBqVNxYTavhfncBHIwaYtJK5wGyiqvClHv62qL3vwNH7SniDB6o
   ckV58FNXFrMdh6jEGQN6Rbt1ylIc3dAAMMEF7m/AiAkkswLaImWPuHnsW
   A==;
X-CSE-ConnectionGUID: GuJosv2YTv+i0EZhQHkESg==
X-CSE-MsgGUID: fBZSaoi5QsKwYcIw50Brnw==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36581526"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:22:11 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:2838]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id c1d7214e-fa51-43d3-83fa-0119a1053c80; Sat, 12 Dec 2026 11:22:11 +0000 (UTC)
X-Farcaster-Flow-ID: c1d7214e-fa51-43d3-83fa-0119a1053c80
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:22:10 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:22:07 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	<linux-kernel@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, Andrew Morton <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, <diapop@amazon.com>, <mancio@amazon.com>,
	<mknaust@amazon.com>, <nh-open-source@amazon.com>, <kvm@vger.kernel.org>,
	<virtualization@lists.linux.dev>, <iommu@lists.linux.dev>,
	<linux-mm@kvack.org>, <linux-doc@vger.kernel.org>
Subject: [PATCH v3 13/23] nitro_enclaves: Do not report a torn down CPU pool as set
Date: Sat, 12 Dec 2026 11:14:03 +0000
Message-ID: <610f20d7de36d2b9c5aa5502c597e3cfcc7bb612.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: DBDFD1C000F
X-Rspam-User:
X-Stat-Signature: rm1m35cmn5zzp9nk9x416fhxh1epn9dz
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797074534-866600
X-HE-Meta: U2FsdGVkX1/u+8lFfy7vJDWvtkBGF57iwt1jL9kh7pEJVAF60G4HdvE5aDlLkdKIvymEd10qlagJ5Xpt9xz5yQ3YMOajzHbaV1kCJFppJE7TYH5nPpXZBs4KA5y9EnhMf9ji+ls46auwU4P0dBE5DmAimq3m1suMO2FNI+0r2W6F8QBqVCZQ42BtINtMQGZ9CA0SR4dbt3CHJoFtCRTyCTU94cwsOpgabmamFpyZK5ie/IT7wqtJs+tm79eijOGYwjWfgZkFHzfOnPATakwhpTv5JG1KPRGRc5ExftG2+naq4RySyielf8YUrhD5MJNLpGE6HlhON4xtB+t5yAvb915pn3RcG7plrmjugmWNF0x29HiTJ6X45VFpWv4ChJGsfzODFwf5F+U5fcOU99RBUzO0yEikFB2FEWnhwn1C06DThNjYfalg3P88r58ewlrgcvBStPFsdfjpVjWZFUm7ozgc883KnbUlJUkz6FwtsuwQsYofYLA5mpTAYDYsKKS4QjBJixOhfxBIBG2YP6GjG5dDZQJcx8EYv//QO2VDyPgbHMxVdk33w22Tmsdlk1a36E7Y0CyA1nhwP8VaGUOpXpYrkrcENfT2f6d4g0zkZgpWGKXA5jnN47tJ3F7pXp0dr4fW23mpwu1CYTPYl62yYlaYaQUwnyekhfgJIqbxwM4YEhB4vuKPYsfRE1iGCU+7gz9hAO/9JGUMHrUjrA9FIosX1hWC32mq11g+03ZWvnb2sW1HQL9bFNdSNMtxPIcwhc4JjOAC+KNo54L0DHQuKut94HAXHKptnzdvfJRJK9/wIbYYqsARH3oGreYkM8uwHoYLE7pAzNvw1DJ7yq0w3xOzL4BSQtE19eJ9THnI807+0FtKCSEUM9AeD1C9rKGofS9PQKT9Eq5DGDlwLAr0bqIQCIXdet9O/MauCy7i6KL6kG6j2iZP+MKf3JlnPnE1WEo4C6fPQwXS9H/Ye8d
 t7BXwVkO
 KqYKIPAOOfivKa4wIeF0bH4c/32O+4xgpiVFPGQCZ+eSAhczj0/uyRB1T7aWJ1o7BUkB7b6M6rxvhmS6BNdZKfTGnEZsrh3aTUjb3sCXi9Uo7bkPB3lJ2Fa68oG9lviy1VmMczb3wcpb/DeCULan9L+KQn9MhtYDarLDl2Shc11XyI4FI3EgbS+0x2BvVCyIQTL+T4BQlkynXBS8WKhgBR7eS+OjwbeG+yLo6vnVdmNFMumBCgoebF4pzesQXGi8jpFQN8oxSpUvb3URVkSUaoyoEBa72oTvj9H1ajbn2ocVxkRTaCXG1NW4kagdsbTSk/D55LJig+wnrxGMmQkOnpkM2R4VZXCcUjJ7+VTvYrXtwpLWcpN3bzd4KX4VwKTdubMEznjlvbkVfzcKipQVcVHcAMJiyhghviHuwysJlbjQnOu1oe7PL+mA4sEbcQ1fesWcsgTU4yln2u+LOKnWXW4UXMast/tcqQVQR6TzCQKKh9KEwUu2qB3r/qtqr9LqT9KO4Ac3/LhG2e3FF1erT898EKz47TUPlOc0HG3Rv/TyEIbo4rQCr1VwJUq3mzQrgr3V+Su2n/wHL2IopIH6MmZDe6dCjHeqC7H50BSKMm0Tg6hBbYvlxxTvUN6ePiOZ33RSESEXd/Q/Ti2NTSqnpc934HMGFjf/Wh2iN7pbxT2w+tAI6Hgf2dgg8psvh5cPMLQfiMawQ3opSXfSmIEJpaZzXYIWruzQs1P3ywgyaPYhhpZmwgq6iXeOzuy5pL2DwozCfi4fjmumzV19aNKJxnqUYjM6+YS8yxrrJ9Q9gIbe4BESOOYvObDyvIS8g0pvf37FGK7oU2fRau63HZR2qrU6dEWK2mGhiCdozYDbpJkDxCqZ4EAlPn7rcLAl9eDi+9j94tBzEOOnACgNNT9vFV7yyjSx/5JGJjqMbrT7mM3Dzp2NlnhAY4HIaEQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An admin who writes a CPU list to ne_cpus can be told that the write
succeeded while the driver is left with no CPU pool: remove_cpu()
returns 1 for a CPU that went offline after the list was checked, and
ne_set_kernel_param() only tests for a negative value. Return -EINVAL,
as for a list that names an offline CPU.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index f25e69ef3479f..03a1d066e366f 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -388,6 +388,9 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 			pr_err("%s: CPU %d is not offlined [rc=%d]\n",
 			       ne_misc_dev.name, cpu, rc);
 
+			if (rc > 0)
+				rc = -EINVAL;
+
 			goto online_cpus;
 		}
 	}
-- 
2.47.1


